#!/bin/bash
# pkhex_edit.sh in.sav out.sav MODE : edit a save with the real PKHeX.Core writer (/workspace/pkhex-edit)
set -e
in=$1; out=$2; mode=${3:-all}
export DOTNET_ROOT=/workspace/dotnet PATH=/workspace/dotnet:$PATH DOTNET_CLI_TELEMETRY_OPTOUT=1
tmp=$(mktemp -d)
head -c 32768 "$in" > $tmp/in.sav
tail -c +32769 "$in" > $tmp/footer.bin
dotnet /workspace/pkhex-edit/bin/Release/net10.0/pkhex-edit.dll $tmp/in.sav $tmp/out.sav $mode
cat $tmp/out.sav $tmp/footer.bin > "$out"
rm -rf $tmp
