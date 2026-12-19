set term png
set output "~/Orbital-Debris-Project/Mesch-Joseph-Project/Figures/35-year-sim.png"

set title "1991-2026 Debris Simulation"
set xlabel "Time (years)"
set ylabel "Large objects (N)"
set y2label "Small fragments (n)"

set key top left
set grid
set ytics nomirror
set y2tics

plot "~/Orbital-Debris-Project/Mesch-Joseph-Project/Data/35-year-sim.dat" \
     using 1:2 with lines linewidth 2 linecolor rgb "blue" title "Large objects (N)" axes x1y1, \
     "" using 1:3 with lines linewidth 2 linecolor rgb "red" title "Small fragments (n)" axes x1y2
