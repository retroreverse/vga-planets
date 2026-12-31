#!/bin/bash
cd /home/retroreverse/agent/dedos/reconstructions/games/vga-planets-winplan; python3 tools/fixn.py $1; python3 tools/probe.py $1 || python3 tools/err.py
