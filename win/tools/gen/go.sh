bash tools/gen/b4.sh ${1:-0} ${2:-60}; magick build/vbmake.png -crop 500x560+96+120 build/v.png
