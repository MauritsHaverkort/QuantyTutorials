set autoscale   # scale axes automatically
set xtic auto   # set xtics automatically
set ytic auto   # set ytics automatically
set style line  1 lt 1 lw 2 lc 1
set style line  2 lt 1 lw 2 lc 3
set style fill transparent solid 0.2


set xlabel "E (eV)" font "Times,10"
set ylabel "Intensity (arb. units)" font "Times,10"

set yrange [-3:3]

set out 'SigmaTensor.ps'
set size 1.0, 1.0
set terminal postscript landscape enhanced color  "Times" 10

set label "H_{p} = (              )" at screen 0.15,-0.05 font "Times,24"
set label "3 ,1+I, 2" at screen 0.25,-0.01 font "Times,20"
set label "1-I, 5 , 2" at screen 0.24,-0.05 font "Times,20"
set label "2 , 2 , 6" at screen 0.25,-0.09 font "Times,20"

set multiplot layout 3, 3

plot "spec.dat" u 1:2  notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:3  notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:2  title 'Re[{/Symbol s}_{xx}]' with lines ls 1,\
     "spec.dat" u 1:3  title 'Im[{/Symbol s}_{xx}]' with lines ls 2
plot "spec.dat" u 1:4  notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:5  notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:4  title 'Re[{/Symbol s}_{xy}]' with lines ls 1,\
     "spec.dat" u 1:5  title 'Im[{/Symbol s}_{xy}]' with lines ls 2
plot "spec.dat" u 1:6  notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:7  notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:6  title 'Re[{/Symbol s}_{xz}]' with lines ls 1,\
     "spec.dat" u 1:7  title 'Im[{/Symbol s}_{xz}]' with lines ls 2
plot "spec.dat" u 1:8  notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:9  notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:8  title 'Re[{/Symbol s}_{yx}]' with lines ls 1,\
     "spec.dat" u 1:9  title 'Im[{/Symbol s}_{yx}]' with lines ls 2
plot "spec.dat" u 1:10 notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:11 notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:10 title 'Re[{/Symbol s}_{yy}]' with lines ls 1,\
     "spec.dat" u 1:11 title 'Im[{/Symbol s}_{yy}]' with lines ls 2
plot "spec.dat" u 1:12 notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:13 notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:12 title 'Re[{/Symbol s}_{yz}]' with lines ls 1,\
     "spec.dat" u 1:13 title 'Im[{/Symbol s}_{yz}]' with lines ls 2
plot "spec.dat" u 1:14 notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:15 notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:14 title 'Re[{/Symbol s}_{zx}]' with lines ls 1,\
     "spec.dat" u 1:15 title 'Im[{/Symbol s}_{zx}]' with lines ls 2
plot "spec.dat" u 1:16 notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:17 notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:16 title 'Re[{/Symbol s}_{zy}]' with lines ls 1,\
     "spec.dat" u 1:17 title 'Im[{/Symbol s}_{zy}]' with lines ls 2
plot "spec.dat" u 1:18 notitle with filledcurves y=0 ls 1,\
     "spec.dat" u 1:19 notitle with filledcurves y=0 ls 2,\
     "spec.dat" u 1:18 title 'Re[{/Symbol s}_{zz}]' with lines ls 1,\
     "spec.dat" u 1:19 title 'Im[{/Symbol s}_{zz}]' with lines ls 2

unset multiplot
