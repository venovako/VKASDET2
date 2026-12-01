#!/bin/bash
# Usage: ./ddet-phi.sh RUNS
#export TSC_FREQ_HZ=1296996000
echo '"RUN", "N", "ddets", "infs", "DDETs", "INFS", "MINRELERReps", "MAXRELERReps", "ydets", "zdets", "ZDETs", "NZERO", "ERR"' > ddet-phi.csv 2> ddet-phi.err
for ((R=1;R<=$1;++R))
do
	printf '%2d, ' $R >> ddet-phi.csv
	./ddet.exe 1073741824 256 >> ddet-phi.csv 2>> ddet-phi.err
done
unset R
