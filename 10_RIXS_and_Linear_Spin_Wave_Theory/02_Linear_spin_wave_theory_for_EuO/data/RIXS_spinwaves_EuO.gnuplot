
set terminal postscript enhanced color
set out 'data/RIXS_spinwaves_EuO.ps'

set xlabel "Rotation angle {/Symbol q}[degree]"
set ylabel "Energy [meV]"
plot 'data/RIXS_spinwaves_EuO.dat' using ($1/100*90):2 title "Single magnon dispersion" with lines

set ylabel "Intensity [a.U.]"
OppList = "OppR_{A1g} OppR_{T1u} OppR_{Eg} OppR_{T2g}"
stateList = "elastic 1magnon 2magnon"

do for [i = 0:2]{
    
    do for [j = 0:3]{
        
        plot 'data/RIXS_spinwaves_EuO.dat' using 1:(column(3 + i + j*3)) title "Intensity contribution: ".word(stateList, i + 1)." ".word(OppList, j + 1) with lines
    }
}

#set pm3d map interpolate 0, 0

set ylabel "Energy [meV]"
set cblabel "Intensity [a.U.]"
plot 'data/RIXS_spinwaves_EuO_w_k.dat' using 1:2:(column(3)) title "S_w_k: 1 magnon" with image
plot 'data/RIXS_spinwaves_EuO_w_k.dat' using 1:2:(column(4)) title "S_w_k: 2 magnon" with image

plot 'data/RIXS_spinwaves_EuO_w_k.dat' using 1:2:(1 - exp(-(column(3) + column(4))*10)) title "RIXS Spectral function" with image

