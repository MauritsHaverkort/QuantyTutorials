set terminal postscript portrait enhanced color  "Times" 12
set autoscale                          # scale axes automatically
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set palette defined ( 0 "#FF0000", 1 "#FF00FF", 2 "#0000FF", 3 "#00FFFF", 4 "#00FF00", 5 "#FFFF00", 6 "#000000", 6.5 "#808080" )
set cbrange [0:6.5]

set xlabel "x" font "Times,12"
set ylabel "Energy (eV)" font "Times,12" offset -3

set out 'EnergyLevelDiagram_d3.ps'
set size 1.0, 0.625

set label "^{4}F" at  -0.1,-2.5340196054422 font "Times,14"
set label "^{4}P" at  -0.1,-0.53571828571429 font "Times,14"
set label "^{2}H" at  -0.1,0.1530552244898 font "Times,14"
set label "^{2}D" at  -0.1,0.38835334195176 font "Times,14"
set label "^{2}F" at  -0.1,2.1513565442177 font "Times,14"
set label "^{2}D" at  -0.1,4.8327290934224 font "Times,14"
plot for [i=2:240:2] "EnergyLevelDiagram_d3.dat" using 1:i:i+1 notitle with lines lc palette z
