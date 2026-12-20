// Joseph F. Mesch
// ENR304-01
// Started 12th December, 2026
// Due 21st December, 2026

#include <stdio.h>

int main(void)
{
	// simulation numbers updated to ESA's 2026 findings
	double A = 4000.0;
	double x = 3.0e-10;
	double alpha = 1.0e4;
	double beta = 70.0;
	double N = 11300.0;
	double n = 1.5e6;
	double dt = 0.1;
	double years = 500.0;
	double t = 0.0;

	for (t = 0.0; t <= years; t += dt)
	{
		printf("%.2f\t%0.6e\t%0.6e\n", t, N, n);

		// dN and dn variables
		double dN = A - x*n*N;
		double dn = beta*A + alpha*x*n*N;

		// differentials
		N += dt * dN;
		n += dt * dn;
	}
	
	return 0;
}
