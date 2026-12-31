#!/bin/bash
# vbmake.sh SRCDIR MAK OUTEXE [timeout] [CDIR]: compile a VB3 project with the period VB.EXE /make.  Sources are staged in a fresh C:\<CDIR> (default WINPLAN).
SRC=$(realpath "$1"); OUT=$(realpath -m "$3")
. "$(dirname "$0")/env.sh"; C=$WINEPREFIX/drive_c; D=${5:-WINPLAN}; rm -rf "${C:?}/${D:?}"; mkdir -p "$C/$D"; cp "$SRC"/* "$C/$D/"
E=$(tr -d '\r' < "$SRC/$2" | sed -n 's/^ExeName="\(.*\)"/\1/p'); T=${4:-60}; [ -n "$(find "$C/$D" -maxdepth 1 -iname "$E")" ] && { echo "source dir already holds $E"; exit 2; }; cd "$C/$D"
timeout $T wine start /wait /d "C:\\$D" /b 'C:\vb3\VB.EXE' /make $2 >/dev/null 2>&1 & p=$!
for i in $(seq $((T*5))); do sleep .2; kill -0 $p 2>/dev/null || break; [ $i = $((T*5-5)) ] && shot $P/build/vbmake.png; done; wait $p
F=$(find . -maxdepth 1 -iname "$E"); [ -n "$F" ] && cp "$F" "$OUT" && stat -c '%s %n' "$OUT" || { wineserver -k; echo "NO OUTPUT (screenshot build/vbmake.png)"; exit 1; }
