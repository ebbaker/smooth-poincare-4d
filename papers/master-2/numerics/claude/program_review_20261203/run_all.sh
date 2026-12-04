#!/bin/bash
# Reruns every check of this folder from its own directory and rewrites runs/*.txt.
# Needs GAP (4.12 was used) and Python 3 with sympy. Bounded coset enumerations; a few minutes in total.
cd "$(dirname "$0")" || exit 1
mkdir -p generated runs
: > runs/RUNLOG.txt
echo "GAP $(gap -q -c 'Print(GAPInfo.Version,"\n");QUIT;' 2>/dev/null | tr -d '\n')  $(python3 --version)  sympy $(python3 -c 'import sympy;print(sympy.__version__)')" >> runs/RUNLOG.txt
run_gap () { timeout 1500 gap -q "$1" 2>&1 | grep -v "^$" > "runs/$2.txt"; echo "$2 exit ${PIPESTATUS[0]} lines $(wc -l < "runs/$2.txt")" >> runs/RUNLOG.txt; }
for f in e70_replay e70_tietze_s1 check816 marking_check ring816 a4_hand a4_images family; do run_gap "$f.g" "$f"; done
python3 -B a4_sympy_check.py > runs/a4_sympy_check.txt 2>&1; echo "a4_sympy_check exit $? lines $(wc -l < runs/a4_sympy_check.txt)" >> runs/RUNLOG.txt
python3 -B engine_base_check.py > runs/engine_base_check.txt 2>&1; echo "engine_base_check exit $?" >> runs/RUNLOG.txt
python3 -B scan.py  > runs/scan_ring_checks.txt 2>&1;  echo "scan.py exit $?" >> runs/RUNLOG.txt
python3 -B scan2.py > runs/scan2_ring_checks.txt 2>&1; echo "scan2.py exit $?" >> runs/RUNLOG.txt
for g in generated/*.g; do n=$(basename "$g" .g); run_gap "$g" "$n"; done
echo ALLDONE >> runs/RUNLOG.txt
