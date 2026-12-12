// Main Farinella and Cordelli Simulation
// Joseph F. Mesch
// ENR304-01
// Started 12th December, 2026
// Due 21st December, 2026

#include <stdio.h>

int main(void)
{
	// simulation numbers taken from Farinella and Cordelli's paper p.369-370: items i. thru vi.
	double A = 100.0;								// insertion rate of spacecraft into orbit
	double x = 3.0e-10;							// collision rate
	double alpha = 1.0e4;						// mass distrubution
	double beta = 70.0;							// number of unintentional collisions per year
	double N = 2.0e3;								// Large objects
	double n = 5.0e4;								// small fragments
	double dt = 0.1;								// time step
	double tmax = 500.0;						// max run time in years
	double t;												// basic variable for time

	for (t = 0.0; t <= tmax; t += dt)
	{
		printf("%.2f\t%0.6e\t%0.6e\n", t, N, n);

		// dN and dn variables
		double dN = A - x*n*N;
		double dn = beta*A + alpha*x*n*N;

		// differentials
		N += dt * dN;
		n += dt * dn;

		// mitigations for negative numbers
		if (N < 0.0) N = 0.0;
		if (n < 0.0) n = 0.0;
	}
	
	return 0;
}
