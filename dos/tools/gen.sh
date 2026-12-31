#!/bin/bash
cd $(dirname $0); mkdir -p ../work/gen/$1; ../work/venv/bin/python qbout.py $1 $2
