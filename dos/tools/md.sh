#!/bin/bash
# md.sh PROG MODULE PROC...: differences with the local variable offsets masked
cd $(dirname $0); MASK=1 ../work/venv/bin/python mc.py $1 $2 -v ${@:3} | grep -v procs
