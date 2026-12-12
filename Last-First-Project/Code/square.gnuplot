set term png

# Uncomment next line to output into a file directly
#set output "Figures/square.png"

set title "Example: y = x^2"
set xlabel "x"
set ylabel "y"

set key top left # Place key in top left

# Short form of gnuplot commands
# Same as using 1:2 with lines linewidth 2 title "blah blah"
plot "Data/square.dat" u 1:2 w l lw 2 t "x^2"
