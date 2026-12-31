#!/bin/bash
cd <repo-path> python3 tools/fixn.py $1; python3 tools/probe.py $1 || python3 tools/err.py
