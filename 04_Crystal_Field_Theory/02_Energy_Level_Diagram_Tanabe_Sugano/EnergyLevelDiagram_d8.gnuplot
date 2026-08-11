set terminal postscript portrait enhanced color  "Times" 12
set autoscale                          # scale axes automatically
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set palette defined ( 0 "#FF0000", 0.5 "#FF00FF", 1 "#0000FF", 1.5 "#00FFFF", 2 "#00FF00", 2.5 "#FFFF00" )
set cbrange [0:2.5]

set xlabel "10Dq (eV)" font "Times,12"
set ylabel "Energy (eV)" font "Times,12" offset -3

set out 'EnergyLevelDiagram_d8.ps'
set size 1.0, 0.625
set label "^{3}F" at  -0.3,-1.2443360657596 font "Times,14"
set label "^{1}D" at  -0.3,0.41383019954649 font "Times,14"
set label "^{3}P" at  -0.3,0.75396525396826 font "Times,14"
set label "^{1}G" at  -0.3,1.3463678820862 font "Times,14"
set label "^{1}S" at  -0.3,5.1587301587302 font "Times,14"
plot for [i=2:90:2] "EnergyLevelDiagram_d8.dat" using 1:i:i+1 notitle with lines lc palette z
