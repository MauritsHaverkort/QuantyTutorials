set autoscale 
set xtic auto  
set ytic auto  
set style line  1 lt 1 lw 1 lc rgb "#000000"

set xlabel "10Dq (eV)" font "Times,12"
set ylabel "Energy (eV)" font "Times,12"

set out 'EnergyLevelDiagram.ps'
set size 1.0, 0.625
set terminal postscript portrait enhanced color  "Times" 12

plot for [i=2:46] "EnergyLevelDiagram" using 1:i notitle with lines ls  1
