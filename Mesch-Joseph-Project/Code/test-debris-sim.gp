set term png 
set output "~/Orbital-Debris-Project/Mesch-Joseph-Project/Figures/solution.png"

set title "Test Scenario"
set xlabel "Time"
set ylabel "Large Objects"
set y2label "Small Fragments"

set key top left 
set grid
set ytics nomirror
set y2tics

plot "~/Orbital-Debris-Project/Mesch-Joseph-Project/Data/test-debris-sim.dat" \
     using 1:2 w l lw 2 lc rgb "blue" t "Large Objects" axes x1y1, \
     "" using 1:3 w l lw 2 lc rgb "red" t "Small Fragments" axes x1y2
