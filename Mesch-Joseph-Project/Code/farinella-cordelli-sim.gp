set term png
set output "~/Orbital-Debris-Project/Mesch-Joseph-Project/Figures/farinella-cordelli-sim.png"

set title "Farinella and Cordelli Debris Simulation"
set xlabel "Time (years)"
set ylabel "Large objects (N)"
set y2label "Small fragments (n)"

set key top left font ",12"
set grid
set ytics nomirror
set y2tics

plot "~/Orbital-Debris-Project/Mesch-Joseph-Project/Data/farinella-cordelli-sim.dat" \
     using 1:2 with lines linewidth 2 linecolor rgb "blue" title "Large objects (N)" axes x1y1, \
     "" using 1:3 with lines linewidth 2 linecolor rgb "red" title "Small fragments (n)" axes x1y2
