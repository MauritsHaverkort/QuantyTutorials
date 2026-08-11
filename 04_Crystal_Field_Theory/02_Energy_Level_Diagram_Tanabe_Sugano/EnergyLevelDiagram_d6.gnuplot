set terminal postscript portrait enhanced color  "Times" 12
set autoscale                          # scale axes automatically
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set palette defined ( 0 "#FF0000", 0.5 "#FF00FF", 1 "#0000FF", 1.5 "#00FFFF", 2 "#00FF00", 2.5 "#FFFF00" )
set cbrange [0:2.5]

set xlabel "10Dq (eV)" font "Times,12"
set ylabel "Energy (eV)" font "Times,12" offset -3

set out 'EnergyLevelDiagram_d6.ps'
set size 1.0, 0.625
set label "^{5}D" at  -0.3,-3.8690536190476 font "Times,14"
set label "^{3}H" at  -0.3,-1.3520478163265 font "Times,14"
set label "^{3}P" at  -0.3,-1.0596156859525 font "Times,14"
set label "^{3}G" at  -0.3,-0.6859470430839 font "Times,14"
set label "^{1}I" at  -0.3,-0.093543414965985 font "Times,14"
set label "^{1}G" at  -0.3,0.11276448215524 font "Times,14"
set label "^{3}D" at  -0.3,0.24659463945578 font "Times,14"
set label "^{1}S" at  -0.3,0.77671268390353 font "Times,14"
set label "^{1}D" at  -0.3,1.1104016866712 font "Times,14"
set label "^{1}F" at  -0.3,1.9047589047619 font "Times,14"
set label "^{3}F" at  -0.3,2.9562747228702 font "Times,14"
set label "^{1}G" at  -0.3,3.8526470189786 font "Times,14"
set label "^{1}D" at  -0.3,6.5851725446213 font "Times,14"
set label "^{1}S" at  -0.3,9.6654641868447 font "Times,14"
plot for [i=2:420:2] "EnergyLevelDiagram_d6.dat" using 1:i:i+1 notitle with lines lc palette z
