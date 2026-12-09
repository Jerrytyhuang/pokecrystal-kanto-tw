// Minimal headless mGBA driver for the kanto-tw harness.
// Line protocol on stdin; binary/line replies on stdout.
//   run N KEYS      run N frames with key bitmask KEYS -> "ok FRAME"
//   r8 ADDR SEG     raw read (SEG -1 = current bank) -> "v"
//   rd ADDR SEG LEN -> hex string
//   shot            -> 160*144*4 raw bytes (RGBX)
//   ssave PATH / sload PATH   savestate to/from file -> "ok"
//   sram PATH       dump cart RAM -> "ok"
//   srestore PATH   load cart RAM from a file -> "ok"
//   watch ADDR SEG FRAMES  step until a byte changes -> "hit PC OLD NEW SP" (find who wrote it)
//   pc              -> "pc"
//   quit
#include <mgba/flags.h> // before core.h: USE_DEBUGGERS changes the mCore vtable layout
#include <mgba/core/core.h>
#include <mgba/core/config.h>
#include <mgba-util/vfs.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static color_t video[256 * 256];
#include <mgba/core/log.h>
#include <stdarg.h>
static void nolog(struct mLogger* l, int cat, enum mLogLevel lvl, const char* fmt, va_list args) {
	(void) l; (void) cat;
	if (getenv("MGBA_LOG") && (lvl & (mLOG_FATAL | mLOG_ERROR | mLOG_WARN | mLOG_GAME_ERROR))) { vfprintf(stderr, fmt, args); fputc('\n', stderr); }
}
static struct mLogger quiet = { .log = nolog };

int main(int argc, char** argv) {
	mLogSetDefaultLogger(&quiet);
	if (argc < 2) { fprintf(stderr, "usage: mgba_server ROM [SAV]\n"); return 1; }
	struct mCore* core = mCoreFind(argv[1]);
	if (!core || !core->init(core)) { fprintf(stderr, "no core\n"); return 1; }
	mCoreInitConfig(core, NULL);
	core->setVideoBuffer(core, video, 256);
	if (!mCoreLoadFile(core, argv[1])) { fprintf(stderr, "load fail\n"); return 1; }
	if (argc >= 3 && argv[2][0]) {
		struct VFile* vf = VFileOpen(argv[2], O_RDONLY);
		size_t sz = vf->size(vf);
		void* buf = malloc(sz);
		vf->read(vf, buf, sz);
		vf->close(vf);
		struct VFile* mem = VFileMemChunk(buf, sz);
		core->loadSave(core, mem);
	} else {
		// a sized, zero-filled cart RAM (mGBA's blank default): savedataRestore() on an
		// empty save crashes the MBC3 game later
		core->loadSave(core, VFileMemChunk(calloc(1, 0x8030), 0x8030));
	}
	core->reset(core);
	setvbuf(stdout, NULL, _IOFBF, 1 << 16);
	char line[1024];
	while (fgets(line, sizeof(line), stdin)) {
		char cmd[32] = {0}, arg[900] = {0};
		long a = 0, b = 0, c = 0;
		sscanf(line, "%31s", cmd);
		if (!strcmp(cmd, "run")) {
			sscanf(line, "%*s %ld %ld", &a, &b);
			core->setKeys(core, (uint32_t) b);
			for (long i = 0; i < a; ++i) core->runFrame(core);
			printf("ok %u\n", core->frameCounter(core));
		} else if (!strcmp(cmd, "r8")) {
			sscanf(line, "%*s %ld %ld", &a, &b);
			printf("%u\n", core->rawRead8(core, (uint32_t) a, (int) b));
		} else if (!strcmp(cmd, "w8")) {
			sscanf(line, "%*s %ld %ld %ld", &a, &b, &c);
			core->rawWrite8(core, (uint32_t) a, (int) b, (uint8_t) c);
			printf("ok\n");
		} else if (!strcmp(cmd, "rd")) {
			sscanf(line, "%*s %ld %ld %ld", &a, &b, &c);
			for (long i = 0; i < c; ++i) printf("%02x", core->rawRead8(core, (uint32_t) (a + i), (int) b) & 0xff);
			printf("\n");
		} else if (!strcmp(cmd, "shot")) {
			unsigned w, h;
			core->desiredVideoDimensions(core, &w, &h);
			for (unsigned y = 0; y < 144; ++y)
				for (unsigned x = 0; x < 160; ++x) {
					uint32_t p = video[y * 256 + x];
					unsigned char px[4] = { p & 0xff, (p >> 8) & 0xff, (p >> 16) & 0xff, 255 };
					fwrite(px, 1, 4, stdout);
				}
		} else if (!strcmp(cmd, "ssave") || !strcmp(cmd, "sload")) {
			sscanf(line, "%*s %899s", arg);
			size_t sz = core->stateSize(core);
			void* buf = malloc(sz);
			if (cmd[1] == 's') {
				core->saveState(core, buf);
				FILE* f = fopen(arg, "wb"); fwrite(buf, 1, sz, f); fclose(f);
			} else {
				FILE* f = fopen(arg, "rb"); fread(buf, 1, sz, f); fclose(f);
				core->loadState(core, buf);
			}
			free(buf);
			printf("ok\n");
		} else if (!strcmp(cmd, "sram")) {
			sscanf(line, "%*s %899s", arg);
			void* s = NULL;
			size_t sz = core->savedataClone(core, &s);
			FILE* f = fopen(arg, "wb"); fwrite(s, 1, sz, f); fclose(f);
			free(s);
			printf("ok %zu\n", sz);
		} else if (!strcmp(cmd, "srestore")) {
			// srestore PATH: replace the cart RAM (checkpoints carry it; mGBA states don't)
			sscanf(line, "%*s %899s", arg);
			FILE* f = fopen(arg, "rb");
			if (!f) { printf("err\n"); fflush(stdout); continue; }
			fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
			void* buf = malloc(sz);
			fread(buf, 1, sz, f); fclose(f);
			bool ok = core->savedataRestore(core, buf, sz, false);
			free(buf);
			printf("ok\n");
		} else if (!strcmp(cmd, "watch")) {
			// watch ADDR SEG MAXFRAMES: step instructions until the byte changes -> "pc old new"
			sscanf(line, "%*s %ld %ld %ld", &a, &b, &c);
			uint8_t old = core->rawRead8(core, (uint32_t) a, (int) b);
			uint32_t f0 = core->frameCounter(core);
			int hit = 0;
			while (core->frameCounter(core) - f0 < (uint32_t) c) {
				core->step(core);
				uint8_t now = core->rawRead8(core, (uint32_t) a, (int) b);
				if (now != old) {
					uint16_t pc = 0;
					core->readRegister(core, "pc", &pc);
					uint32_t sp = 0; core->readRegister(core, "sp", &sp);
					printf("hit %u %u %u %u\n", pc, old, now, sp);
					hit = 1;
					break;
				}
			}
			if (!hit) printf("nohit\n");
		} else if (!strcmp(cmd, "pc")) {
			uint16_t pc = 0;
			core->readRegister(core, "pc", &pc);
			printf("%u\n", pc);
		} else if (!strcmp(cmd, "quit")) {
			break;
		} else {
			printf("err\n");
		}
		fflush(stdout);
	}
	core->deinit(core);
	return 0;
}
