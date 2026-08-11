set autoscale 
set xtic auto 
set ytic auto 
set style line  1 lt 1 lw 1 lc rgb "#000000"
set style line  2 lt 1 lw 1 lc rgb "#FF0000"
set style line  3 lt 1 lw 1 lc rgb "#00FF00"
set style line  4 lt 1 lw 1 lc rgb "#0000FF"

energyshift=857.6

set ylabel "resonant energy (eV)" font "Times,10"
set xlabel "energy loss (eV)"     font "Times,10"

set out 'RIXSL23M45_Spec.ps'
set terminal postscript portrait enhanced color  "Times" 8 size 7.5,5

set multiplot 
set size 0.25,1.0
set origin 0,0

set ylabel "E (eV)" font "Times,10"
set xlabel "XAS" font "Times,10"
set yrange [energyshift-10:energyshift+20]
set xrange [-0.3:0]
plot "XAS.dat"  using       3:($1+energyshift) notitle with lines ls  1

set size 0.8,1.0
set origin 0.2,0.0

set xlabel "Energy loss (eV)" font "Times,10"
unset ylabel 
unset ytics
set xrange [-0.5:2.5]

ofset = 0.25 
scale=3

plot for [i=0:120] "RIXSL23M45.dat"     using 1:(-column(3+2*i)*scale+ofset*i-10 + energyshift) notitle with lines ls  4,\
     for [i=0:120] "RIXSEffL23M45.dat"  using 1:(-column(3+2*i)*scale+ofset*i-10 + energyshift) notitle with lines ls  2
unset multiplot


