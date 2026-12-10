#include <stdio.h>
#include <math.h>
#include <stdlib.h>
#include "simulation.h"

#define PI 3.14159265358979323846
#define SYSTEM_SAMPLE_RATE 192000

void main(void) {
	printf("Hello World!\n");
	FILE *f = fopen("output.txt", "w");
	if (f == NULL) {
		printf("Error opening file!\n");
		return;
	}

	int size = SYSTEM_SAMPLE_RATE;
	double *input = new double[size];

	// Create the input sinusoid
	for (int i = 0; i < size; i++) {
		double t = (double)i/SYSTEM_SAMPLE_RATE;
		input[i] = 0.1*sin(220*2*PI*t);
	}

	// Create impulse
	/*
	for (int i = 0; i < size; i++) {
		if (i == 0) {
			input[i] = 1.0;
		}
		else {
			input[i] = 0.0;
		}
	}
	*/

	simulation_t *simulation = new simulation_t;

	// Write output
	fprintf(f, "output.txt\n");
	for (int i = 0; i < size; i++) {
		double output = simulation->tick(SYSTEM_SAMPLE_RATE, input[i]);
		fprintf(f, "%.6e\n", output);
	}

	fclose(f);
}