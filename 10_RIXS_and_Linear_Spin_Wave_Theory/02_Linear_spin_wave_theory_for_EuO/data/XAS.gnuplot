
set xlabel "E (eV)" font "Times,12"
set ylabel "Intensity (arb. units)" font "Times,12"

set out 'data/XAS.ps'
set size 1.0, 1.0
set terminal postscript portrait enhanced color  "Times" 12


plot "data/XAS_Hz.dat"  u 1:(-$3 ) title 'z polarized' with lines ls  1,\
     "data/XAS_Hz.dat"  u 1:(-$5 ) title 'left polarized' with lines ls  2,\
     "data/XAS_Hz.dat"  u 1:(-$7 ) title 'right polarized' with lines ls  3

