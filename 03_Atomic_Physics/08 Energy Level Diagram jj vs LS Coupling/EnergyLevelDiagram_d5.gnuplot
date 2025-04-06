set terminal postscript portrait enhanced color  "Times" 12
set autoscale                          # scale axes automatically
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set palette defined ( 0 "#FF0000", 1 "#FF00FF", 2 "#0000FF", 3 "#00FFFF", 4 "#00FF00", 5 "#FFFF00", 6 "#000000", 6.5 "#808080" )
set cbrange [0:6.5]

set xlabel "x" font "Times,12"
set ylabel "Energy (eV)" font "Times,12" offset -3

set out 'EnergyLevelDiagram_d5.ps'
set size 1.0, 0.625

set label "^{6}S" at  -0.1,-6.4484176984127 font "Times,14"
set label "^{4}G" at  -0.1,-2.6360614217687 font "Times,14"
set label "^{4}P" at  -0.1,-2.0436547936508 font "Times,14"
set label "^{4}D" at  -0.1,-1.703519739229 font "Times,14"
set label "^{2}I" at  -0.1,-1.0147462290249 font "Times,14"
set label "^{2}D" at  -0.1,-0.26574785147769 font "Times,14"
set label "^{2}F" at  -0.1,-0.15589969160998 font "Times,14"
set label "^{4}F" at  -0.1,-0.045357473922901 font "Times,14"
set label "^{2}H" at  -0.1,0.2437581723356 font "Times,14"
set label "^{2}G" at  -0.1,0.45067527210884 font "Times,14"
set label "^{2}F" at  -0.1,0.98355609070295 font "Times,14"
set label "^{2}S" at  -0.1,1.7828788185941 font "Times,14"
set label "^{2}D" at  -0.1,2.6417203560091 font "Times,14"
set label "^{2}G" at  -0.1,3.5742580385488 font "Times,14"
set label "^{2}P" at  -0.1,5.8390002675737 font "Times,14"
set label "^{2}D" at  -0.1,6.8076919648564 font "Times,14"
plot for [i=2:504:2] "EnergyLevelDiagram_d5.dat" using 1:i:i+1 notitle with lines lc palette z
