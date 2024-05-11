#include <stdio.h>
#include <omp.h>
#include <immintrin.h> // For AVX

int main() {
    int n = 1000000;
    float sum = 0.0f;
    float a[n];
    int AVX_size = 256;
    int variable_size = sizeof(sum);
    int positions_to_jump = AVX_size/variable_size;

    // Inicializando o vetor
    #pragma omp parallel for
    for(int i = 0; i < n; i++) {
        a[i] = i * 0.5f;
    }

    // Sum elements
    __m256 vec_sum = _mm256_set1_ps(0.0f);
    #pragma omp parallel for reduction(+:vec_sum)
    for(int i = 0; i < n; i+=positions_to_jump) { // i+=8 because its using float and AVX256 -> 256/32 = 8
        __m256 vec_a = _mm256_load_ps(&a[i]);
        vec_sum = _mm256_add_ps(vec_sum, vec_a);
    }

    // Reduce for only one value
    float* p = (float*)&vec_sum;
    for(int i = 0; i < positions_to_jump; i++) {
        sum += p[i];
    }

    printf("Sum = %f\n", sum);

    return 0;
}
