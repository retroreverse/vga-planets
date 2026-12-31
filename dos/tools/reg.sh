#!/bin/bash
# reg.sh: regenerate the finished programs into work/reg and compare procedure counts
cd $(dirname $0)
for p in ${1:-INSTALL SENDMESS UNPACK MAKETURN RCONFIG VCR REF HCONFIG CPLAYER MASTER PLANETS}; do ./go.sh $p > ../work/reg_$p.txt; echo $p $(grep -h "^match" ../work/reg_$p.txt); done
