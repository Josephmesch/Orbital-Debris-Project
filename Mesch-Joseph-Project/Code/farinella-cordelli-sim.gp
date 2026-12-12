set term png

set output "~/Orbital-Debris-Project/Mesch-Joseph-Project/Figures/farinella-cordelli-sim.png"

set title "Farinella and Cordelli Debris Simulation"
set xlabel "Time (years)"
set ylabel "Number of Satilites"

set key top left 

# Short form of gnuplot commands
# Same as using 1:2 with lines linewidth 2 title "blah blah"
plot "~/Orbital-Debris-Project/Mesch-Joseph-Project/Data/farinella-cordelli-sim.dat" using 1:2 with lines linewidth 2 title "large objects",\
"" using 1:3 with lines title "small fragments"
