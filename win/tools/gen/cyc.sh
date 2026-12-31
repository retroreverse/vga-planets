python3 tools/gen/nmw.py; bash tools/gen/go.sh 0 60; python3 tools/gen/co.py;  python3 tools/gen/op1.py; python3 tools/segcmp.py build/WPNT.exe ref/WINPLAN.EXE > build/sc.txt; grep "^==" build/sc.txt | wc -l
python3 -W ignore tools/gen/wd.py build/WPNT.exe > build/wd.txt; grep -B0 -A40 "diffs [1-9]" build/wd.txt | grep -v "diffs 0"
