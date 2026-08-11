  set xlabel "r" font "Times,12"
  set ylabel "Pnl" font "Times,12"
  set out 'Au2p.ps'
  set xrange [0:0.4]
  set size 1.0, 1.0
  set terminal postscript landscape enhanced color  "Times" 12

  plot "Au2p.dat" using 1:($2 ) title '2p' with lines ls  1,\
       "Au2p.dat" using 1:($3 ) title '2p_{1/2} - large' with lines ls 2,\
       "Au2p.dat" using 1:($4 ) title '2p_{3/2} - large' with lines ls 3,\
       "Au2p.dat" using 1:($5 ) title '2p_{1/2} - small' with lines ls 4,\
       "Au2p.dat" using 1:($6 ) title '2p_{3/2} - small' with lines ls 5