  set xlabel "r" font "Times,12"
  set ylabel "Pnl" font "Times,12"
  set out 'Ni3d4s.ps'
  set xrange [0:5]
  set size 1.0, 1.0
  set terminal postscript landscape enhanced color  "Times" 12

  plot "Ni3d4s.dat" using 1:($2 ) title '3d' with lines ls  1,\
       "Ni3d4s.dat" using 1:($3 ) title '4s' with lines ls 2