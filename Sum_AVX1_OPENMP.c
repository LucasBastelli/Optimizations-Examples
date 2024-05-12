#include <stdio.h>
#include <stdlib.h>
#include <omp.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <string.h>
#include <unistd.h>
#include <sys/time.h>
#include <immintrin.h> // For AVX

#define NUM_THREADS 16



int main() {
    omp_set_num_threads(NUM_THREADS);
    int n = 100000000;
    float sum = 0.0;
    float *a = malloc(n * sizeof(float));

    if (a == NULL) {
        printf("Fail malloc\n");
        return 1;
    }
    int positions_to_jump = 8;
    __m256 vec_sum[NUM_THREADS];
    __m256 final_sum = _mm256_setzero_ps();
    // Initializing the array
    #pragma omp parallel for
    for(int i = 0; i < n; i++) {
        a[i] = 0.5;
    }

    //Start timer
    struct timeval begin, end;
    gettimeofday(&begin, 0);
    // Sum elements
     // NUM_THREADS é o número de threads que você está usando

    #pragma omp parallel num_threads(NUM_THREADS)
    {
    int id = omp_get_thread_num();
    vec_sum[id] = _mm256_setzero_ps();

    #pragma omp for
    for(int i = 0; i < n; i += positions_to_jump) {
        __m256 vec_a = _mm256_load_ps(&a[i]);
        vec_sum[id] = _mm256_add_ps(vec_sum[id], vec_a);
    }
    }

    #pragma omp for
    for(int i = 0; i < NUM_THREADS; i++) {
        final_sum = _mm256_add_ps(final_sum, vec_sum[i]);
    }

    // Reduce for only one value
    float* p = (float*)&final_sum;
    #pragma omp parallel for reduction(+:sum)
    for(int i = 0; i < positions_to_jump; i++) {
        sum += p[i];
    }
    gettimeofday(&end, 0);
    long seconds = end.tv_sec - begin.tv_sec;
    long microseconds = end.tv_usec - begin.tv_usec;
    double elapsed = seconds + microseconds*1e-6;
    printf("%f\n", elapsed);

    printf("Sum = %f\n", sum);


    return 0;
}
