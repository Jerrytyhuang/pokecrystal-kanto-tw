; Pokemon Mansion (Gen 1 / Yellow), ported from pokeyellow audio/music/cinnabarmansion.asm
; for the Kanto TW round-1 Pokemon Mansion maps.
Music_CinnabarMansionGen1:
	channel_count 4
	channel 1, Music_CinnabarMansionGen1_Ch1
	channel 2, Music_CinnabarMansionGen1_Ch2
	channel 3, Music_CinnabarMansionGen1_Ch3
	channel 4, Music_CinnabarMansionGen1_Ch4

Music_CinnabarMansionGen1_Ch1:
	tempo 144
	volume 7, 7
	vibrato 11, 2, 5
	duty_cycle 2
.mainloop:
.loop1:
	note_type 12, 6, 2
	octave 5
	note E_, 1
	note E_, 1
	octave 4
	note B_, 1
	note B_, 1
	note C_, 1
	rest 2
	octave 5
	note B_, 2
	note E_, 2
	octave 4
	note C_, 2
	note B_, 2
	note E_, 2
	note C_, 1
	octave 5
	note B_, 1
	rest 2
	sound_loop 14, .loop1
	note_type 12, 10, 5
	rest 16
	rest 16
	rest 15
	octave 4
	note C_, 1
	octave 5
	note B_, 1
	note B_, 2
	sound_loop 0, .mainloop

Music_CinnabarMansionGen1_Ch2:
	duty_cycle 2
	pitch_offset 1 ; Gen 1 toggle_perfect_pitch
	vibrato 10, 2, 4
	note_type 12, 12, 2
.introloop:
	rest 16
	rest 16
	sound_loop 4, .introloop
.mainloop:
	note_type 12, 12, 2
.loop1:
	sound_call .sub1
	sound_loop 3, .loop1
	octave 3
	note E_, 4
	note D#, 4
	note B_, 4
	note A#, 4
	note G_, 4
	note G#, 4
	rest 4
	note A#, 4
	note E_, 4
	note D#, 4
	note B_, 4
	note A#, 4
	note G_, 4
	note G#, 4
	note G_, 4
	note D#, 4
	sound_loop 0, .mainloop

.sub1:
	octave 3
	note E_, 4
	note D#, 4
	note B_, 4
	note A#, 4
	note G_, 4
	note G#, 4
	note A_, 4
	note A#, 4
	note E_, 4
	note D#, 4
	note B_, 4
	note A#, 4
	note G_, 4
	note G#, 4
	rest 4
	note A#, 4
	sound_ret

Music_CinnabarMansionGen1_Ch3:
	note_type 12, 1, 1
.mainloop:
.loop1:
	octave 2
	note B_, 2
	rest 2
	octave 3
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note C_, 2
	rest 2
	octave 3
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	sound_loop 8, .loop1
	note E_, 16
	note D#, 16
	note G_, 16
	note G#, 8
	note D#, 8
	sound_loop 0, .mainloop

Music_CinnabarMansionGen1_Ch4:
	toggle_noise 1
	drum_speed 6
	rest 16
	rest 16
	rest 16
	rest 16
.mainloop:
	drum_note 5, 2
	drum_note 5, 2
	drum_note 6, 4
	drum_note 5, 2
	drum_note 5, 2
	drum_note 6, 4
	drum_note 5, 2
	drum_note 5, 2
	drum_note 6, 4
	drum_note 5, 2
	drum_note 5, 2
	drum_note 7, 4
	drum_note 5, 2
	drum_note 5, 2
	rest 2
	rest 10
	rest 8
	drum_note 7, 8
	sound_loop 0, .mainloop
