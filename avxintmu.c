#include <immintrin.h>
#include <stdio.h>
//FOR AVX-512 change every 256 for 512
int main() {
    // Two arrays
    int a[8] = {1, 2, 3, 4, 5, 6, 7, 8};
    int b[8] = {9, 10, 11, 12, 13, 14, 15, 16};
    long long result[4] = {0, 0, 0, 0};
    // load the values on AVX2 registers
    __m256i vec_a = _mm256_loadu_si256((__m256i*)a);  
    __m256i vec_b = _mm256_loadu_si256((__m256i*)b);

    // Multiply the arrays, only the lowest four elements of the array (1, 3, 5, 7)
    __m256i vec_c = _mm256_mul_epi32(vec_a, vec_b); //the highest part, use _mm256_mul_epu32
    _mm256_storeu_si256((__m256i*)result, vec_c);
    // print the result
    printf("Vetor C: ");
    for(int i = 0; i < 4; i++) {
        printf("%lld ", result[i]);
    }
    printf("\n");

    return 0;
}