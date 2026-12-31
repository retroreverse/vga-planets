#!/bin/bash
cd $(dirname $0); for p in $1; do rm -f ../work/gen/$p/*.BAS; ./gen.sh $p ; grep -H "??" ../work/gen/$p/*.BAS | cut -c1-200; ../work/venv/bin/python mc.py $p $2 $3 $4 $5 $6;  done
