#include <immintrin.h>
#include <omp.h>
#include <stdlib.h>
#define N 512


void multiply(float* A, float* B, float* C) {
    #pragma omp parallel for
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j+=8) {
            __m256 sum = _mm256_setzero_ps();
            for (int k = 0; k < N; k++) {
                __m256 a = _mm256_broadcast_ss(&A[i*N+k]);
                __m256 b = _mm256_load_ps(&B[k*N+j]);
                sum = _mm256_add_ps(sum, _mm256_mul_ps(a, b));
            }
            _mm256_store_ps(&C[i*N+j], sum);
        }
    }
}

int main() {
    // Exemplo de tamanho de matriz
    float *a = (float*)aligned_alloc(32, N * N * sizeof(float));
    float *b = (float*)aligned_alloc(32, N * N * sizeof(float));
    float *c = (float*)aligned_alloc(32, N * N * sizeof(float));

    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            a[i*N + j] = 2;
            b[i*N + j] = 2;
        }
    }
    // Inicialize A e B como desejar

    multiply(a, b, c);

    int sum = 0;
    for (int i = 0; i < N; i++) {
        sum += c[i*N + i];
    }
    free(a);
    free(b);
    free(c);

    return 0;
}
