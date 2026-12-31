# source me: isolated Wine environment (own prefix, own headless display :78)
P=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
G=/home/retroreverse/agent/dedos/reconstructions/wg-cs-client/toolchain/wine; export PATH=$G/bin:$PATH; unset WINEARCH WAYLAND_DISPLAY
export WINEPREFIX=$P/build/wine WINEDLLOVERRIDES='winemenubuilder.exe=d;mscoree=d;mshtml=d' WINEDEBUG=${WINEDEBUG:--all} DISPLAY=:78
pgrep -f 'Xvnc :78' >/dev/null || { (setsid Xvnc :78 -geometry 1024x768 -depth 24 -SecurityTypes None -localhost -rfbport 5978 >$P/build/xvnc.log 2>&1 &); sleep 2; }
shot(){ magick import -window root "$1"; }
