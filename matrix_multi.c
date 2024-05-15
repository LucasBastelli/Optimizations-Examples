#include<stdio.h>
#define N 512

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
    int a[N*N], b[N*N], c[N*N];

    // fill matrices a and b with appropriate values
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            a[i*N + j] = 2;
            b[i*N + j] = 2;
        }
    }

    multiply(a, b, c);

    // Displaying the result
    int sum = 0;
    for (int i = 0; i < N; i++) {
        sum += c[i*N + i];
    }
    printf("Sum of the principal diagonal: %d\n", sum);

    return 0;
}
