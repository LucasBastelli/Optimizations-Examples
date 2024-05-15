#include <stdio.h>
#include <stdlib.h>
#include <omp.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <string.h>
#include <unistd.h>
#include <sys/time.h>

int main() {
    int n = 100000000;
    double sum = 0.0;
    float *a = malloc(n * sizeof(float));

    if (a == NULL) {
        printf("Fail malloc\n");
        return 1;
    }


    for(int i = 0; i < n; i++) {
        a[i] = 0.5;
    }

    struct timeval begin, end;
    gettimeofday(&begin, 0);
    //#pragma omp parallel for reduction(+:sum)
    for(int i = 0; i < n; i++) {
        sum += a[i];
    }

    gettimeofday(&end, 0);
    long seconds = end.tv_sec - begin.tv_sec;
    long microseconds = end.tv_usec - begin.tv_usec;
    double elapsed = seconds + microseconds*1e-6;
    printf("Time: %f\n", elapsed);
    printf("Sum = %f\n", sum);

    free(a);
    return 0;
}