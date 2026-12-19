set term png

set output "~/Orbital-Debris-Project/Mesch-Joseph-Project/Figures/mitigation.png"

set title "Mitigation Simulation"
set xlabel "Time (years)"
set ylabel "Number of Satilites"

set key top left 

plot "~/Orbital-Debris-Project/Mesch-Joseph-Project/Data/test-debris-sim.dat" using 1:2 with lines linewidth 2 title "debris impact rate"
