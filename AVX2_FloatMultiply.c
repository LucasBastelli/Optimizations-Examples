#include <immintrin.h>
#include <stdio.h>
//FOR AVX-512 change every 256 for 512
int main() {
    // Two arrays
    float a[8] = {1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0};
    float b[8] = {5.0, 5.0, 5.0, 5.0, 5.0, 5.0, 5.0, 5.0};

    // load the values on AVX2 registers
    __m256 vec_a = _mm256_load_ps(a);  // for float uses '_mm256_load_ps' and for double uses '_mm256_load_pd'
    __m256 vec_b = _mm256_load_ps(b);
    //To create float vector uses '__m256' and for double uses '__m256d'

    // Multiply the arrays
    __m256 vec_c = _mm256_mul_ps(vec_a, vec_b); //for float uses '_mm256_mul_ps' and for double uses '_mm256_mul_pd'

    // print the result
    printf("Vetor C: ");
    float *c = (float*)&vec_c;
    for(int i = 0; i < 8; i++) {
        printf("%f ", c[i]);
    }
    printf("\n");

    return 0;
}
