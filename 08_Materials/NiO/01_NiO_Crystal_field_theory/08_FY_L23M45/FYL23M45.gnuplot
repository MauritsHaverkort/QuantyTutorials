set autoscale 
set xtic auto  
set ytic auto 
set style line  1 lt 1 lw 1 lc rgb "#000000"
set style line  2 lt 1 lw 1 lc rgb "#FF0000"
set style line  3 lt 1 lw 1 lc rgb "#00FF00"
set style line  4 lt 1 lw 1 lc rgb "#0000FF"

set xlabel "E (eV)" font "Times,10"
set ylabel "Intensity (arb. units)" font "Times,10"

set out 'FYL23M45.ps'
set terminal postscript portrait enhanced color  "Times" 8 size 7.5,6
set yrange [0:0.6]

set multiplot layout 3, 3

plot "FYL23M45_XAS.dat"  u 1:(-$3 )  title 'z-polarized Sz=-1' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$2)  title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$4)  title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$6)  title 'FY - z out' with lines ls 4
plot "FYL23M45_XAS.dat"  u 1:(-$5 )  title 'z-polarized Sz= 0' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$8)  title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$10) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$12) title 'FY - z out' with lines ls 4
plot "FYL23M45_XAS.dat"  u 1:(-$7 )  title 'z-polarized Sz= 1' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$14) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$16) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$18) title 'FY - z out' with lines ls 4

plot "FYL23M45_XAS.dat"  u 1:(-$9 )  title 'r-polarized Sz=-1' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$20) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$22) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$24) title 'FY - z out' with lines ls 4
plot "FYL23M45_XAS.dat"  u 1:(-$11)  title 'r-polarized Sz= 0' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$26) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$28) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$30) title 'FY - z out' with lines ls 4
plot "FYL23M45_XAS.dat"  u 1:(-$13)  title 'r-polarized Sz= 1' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$32) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$34) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$36) title 'FY - z out' with lines ls 4

plot "FYL23M45_XAS.dat"  u 1:(-$15)  title 'l-polarized Sz=-1' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$38) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$40) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$42) title 'FY - z out' with lines ls 4
plot "FYL23M45_XAS.dat"  u 1:(-$17)  title 'l-polarized Sz= 0' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$44) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$46) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$48) title 'FY - z out' with lines ls 4
plot "FYL23M45_XAS.dat"  u 1:(-$19)  title 'l-polarized Sz= 1' with filledcurves y1=0 ls  1 fs transparent solid 0.5,\
     "FYL23M45_Spec.dat" u 1:(4*$50) title 'FY - x out' with lines ls 2,\
     "FYL23M45_Spec.dat" u 1:(4*$52) title 'FY - y out' with lines ls 3,\
     "FYL23M45_Spec.dat" u 1:(4*$54) title 'FY - z out' with lines ls 4

unset multiplot
