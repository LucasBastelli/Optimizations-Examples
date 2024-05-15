#include <stdio.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <sys/time.h>

#define SIZE 1000
#define THREADS_PER_BLOCK 256

__global__ void add(int *a, int *b, int *c) {
    int idx = threadIdx.x + blockIdx.x * blockDim.x;
    if (idx < SIZE) {
        c[idx] = a[idx] + b[idx];
    }
}

int main() {
    int a[SIZE], b[SIZE], c[SIZE];
    int *dev_a, *dev_b, *dev_c;

    // Aloc the memory in GPU
    cudaMalloc((void**)&dev_a, SIZE * sizeof(int));
    cudaMalloc((void**)&dev_b, SIZE * sizeof(int));
    cudaMalloc((void**)&dev_c, SIZE * sizeof(int));

    //Fill the array
    for(int i = 0; i < SIZE; i++) {
        a[i] = i;
        b[i] = i;
    }
    struct timeval begin, end;
    gettimeofday(&begin, 0);
    // Copy the arrays to memory GPU
    cudaMemcpy(dev_a, a, SIZE * sizeof(int), cudaMemcpyHostToDevice);
    cudaMemcpy(dev_b, b, SIZE * sizeof(int), cudaMemcpyHostToDevice);

    // Run add function on GPU
    add<<<(SIZE + THREADS_PER_BLOCK - 1) / THREADS_PER_BLOCK, THREADS_PER_BLOCK>>>(dev_a, dev_b, dev_c);

    // bring back array c to CPU
    cudaMemcpy(c, dev_c, SIZE * sizeof(int), cudaMemcpyDeviceToHost);
    
    gettimeofday(&end, 0);
    long seconds = end.tv_sec - begin.tv_sec;
    long microseconds = end.tv_usec - begin.tv_usec;
    double elapsed = seconds + microseconds*1e-6;
    printf("Time: %f\n", elapsed);
    // print the array
    for(int i = 0; i < SIZE; i++) {
          printf("%d\n", c[i]);
      }

    // Free the GPU memory
    cudaFree(dev_a);
    cudaFree(dev_b);
    cudaFree(dev_c);

    return 0;
}
