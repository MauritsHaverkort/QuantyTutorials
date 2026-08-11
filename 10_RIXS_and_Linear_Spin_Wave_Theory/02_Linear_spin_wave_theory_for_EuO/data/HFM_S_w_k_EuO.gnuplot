
set style line  1 lt -1 lw 1 lc rgb "#FFFFFF"

set terminal postscript enhanced color
set out 'data/HFM_S_w_k_EuO.ps'

set ylabel "Energy [meV]"
set cblabel "Intensity [a.U.]"

unset xtics

set bmargin screen 0.05

set arrow from 25, graph 0 to 25, graph 1 nohead front linestyle 1
set arrow from 50, graph 0 to 50, graph 1 nohead front linestyle 1
set arrow from 75, graph 0 to 75, graph 1 nohead front linestyle 1

set label "{/Symbol G}" at 0, screen 0.03
set label "X" at 25, screen 0.03
set label "M" at 50, screen 0.03
set label "R" at 75, screen 0.03
set label "{/Symbol G}" at 100, screen 0.03

set yrange [0:12]

plot 'data/HFM_S_w_k_EuO.dat' using 1:2:(column(3)) title "S_w_k: 1 magnon" with image
plot 'data/HFM_S_w_k_EuO.dat' using 1:2:(column(4)) title "S_w_k: 2 magnon" with image

