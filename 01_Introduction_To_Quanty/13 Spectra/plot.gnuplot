set xlabel "E (eV)" font "Times,12"
set ylabel "Intensity (arb. units)" font "Times,12"

set out 'plot.ps'
set size 1.0, 1.0
set terminal postscript landscape enhanced color  "Times" 12

set style line  1 lt 1 lw 3 lc rgb "#FF0000"
set style line  2 lt 1 lw 1 lc rgb "#FF8000"
set style line  3 lt 1 lw 3 lc rgb "#0000FF"
set style line  4 lt 1 lw 1 lc rgb "#0080FF"

set style line  5 lt 1 lw 3 lc rgb "#800000"
set style line  6 lt 1 lw 1 lc rgb "#808000"
set style line  7 lt 1 lw 3 lc rgb "#000080"
set style line  8 lt 1 lw 1 lc rgb "#008080"


plot "PES_Gamma_dn.dat"   u 1:(-$3) title ' PES Gamma dn' with lines ls  1,\
     "PES_Gamma_up.dat"   u 1:(-$3) title ' PES Gamma up' with lines ls  2,\
     "PES_X_dn.dat"       u 1:(-$3) title ' PES X     dn' with lines ls  3,\
     "PES_X_up.dat"       u 1:(-$3) title ' PES X     up' with lines ls  4,\
     "IPES_Gamma_dn.dat"  u 1:(-$3) title 'IPES Gamma dn' with lines ls  5,\
     "IPES_Gamma_up.dat"  u 1:(-$3) title 'IPES Gamma up' with lines ls  6,\
     "IPES_X_dn.dat"      u 1:(-$3) title 'IPES X     dn' with lines ls  7,\
     "IPES_X_up.dat"      u 1:(-$3) title 'IPES X     up' with lines ls  8
     
plot "PES_Gamma_dn.dat"   u (-$1):(-$3) title ' PES Gamma dn' with lines ls  1,\
     "PES_Gamma_up.dat"   u (-$1):(-$3) title ' PES Gamma up' with lines ls  2,\
     "PES_X_dn.dat"       u (-$1):(-$3) title ' PES X     dn' with lines ls  3,\
     "PES_X_up.dat"       u (-$1):(-$3) title ' PES X     up' with lines ls  4,\
     "IPES_Gamma_dn.dat"  u ( $1):(-$3) title 'IPES Gamma dn' with lines ls  1,\
     "IPES_Gamma_up.dat"  u ( $1):(-$3) title 'IPES Gamma up' with lines ls  2,\
     "IPES_X_dn.dat"      u ( $1):(-$3) title 'IPES X     dn' with lines ls  3,\
     "IPES_X_up.dat"      u ( $1):(-$3) title 'IPES X     up' with lines ls  4
