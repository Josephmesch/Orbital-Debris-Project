set term png
set output "~/Orbital-Debris-Project/Mesch-Joseph-Project/Figures/35-year-sim.png"

set title "1991-2026 Debris Simulation"
set xlabel "Time"
set ylabel "Large Objects"
set y2label "Small Fragments"

set key top left
set grid
set ytics nomirror
set y2tics

plot "~/Orbital-Debris-Project/Mesch-Joseph-Project/Data/35-year-sim.dat" \
     using 1:2 w l lw 2 lc rgb "blue" t "Large Objects" axes x1y1, \
     "" using 1:3 w l lw 2 lc rgb "red" t "Small Fragments" axes x1y2
