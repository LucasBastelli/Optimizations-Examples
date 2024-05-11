#include <immintrin.h>
#include <stdio.h>
//FOR AVX-512 change every 256 for 512
int main() {
    // Two arrays
    int a[8] = {1, 2, 3, 4, 5, 6, 7, 8};
    int b[8] = {9, 10, 11, 12, 13, 14, 15, 16};

    // load the values on AVX2 registers
    __m256i vec_a = _mm256_loadu_si256((__m256i*)a);  // for float uses '_mm256_loadu_ps' and for double uses '_mm256_loadu_pd'
    __m256i vec_b = _mm256_loadu_si256((__m256i*)b);
    //To create float vector uses '__m256f' and for double uses '__m256d'

    // Multiply the arrays
    __m256i vec_c = _mm256_mullo_epi32(vec_a, vec_b); //for float uses '_mm256_mul_ps' and for double uses '_mm256_mul_pd'

    // print the result
    printf("Vetor C: ");
    for(int i = 0; i < 8; i++) {
        printf("%d ", ((int*)&vec_c)[i]);
    }
    printf("\n");

    return 0;
}
