#include <stdio.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <malloc.h>
#define N 2048

void multiply(int a[], int b[], int c[]) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            c[i*N + j] = 0;
            for (int k = 0; k < N; k++)
                c[i*N + j] += a[i*N + k] * b[k*N + j];
        }
    }
}

int main() {
    int *a, *b, *c;
    a = (int*)malloc(N*N*sizeof(int));
    b = (int*)malloc(N*N*sizeof(int));
    c = (int*)malloc(N*N*sizeof(int));


    // fill matrices a and b with appropriate values
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            a[i*N + j] = 1;
            b[i*N + j] = 2;
        }
    }
    struct timeval begin, end;
    gettimeofday(&begin, 0);
    multiply(a, b, c);

    // Displaying the result
    int sum = 0;
    for (int i = 0; i < N; i++) {
        sum += c[i*N + i];
    }
    gettimeofday(&end, 0);
    long seconds = end.tv_sec - begin.tv_sec;
    long microseconds = end.tv_usec - begin.tv_usec;
    double elapsed = seconds + microseconds*1e-6;
    printf("Time: %f\n", elapsed);
    printf("Sum of the principal diagonal: %d\n", sum);

    return 0;
}
