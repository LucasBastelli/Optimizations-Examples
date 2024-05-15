#include <stdio.h>
#include <cuda.h>

#define N 512 // matrix size is NxN
#define THREADS_PER_BLOCK 512

__global__ void matrixMul(int *a, int *b, int *c) {
    int index = threadIdx.x + blockIdx.x * blockDim.x;
    int row = index / N;
    int col = index % N;

    int temp_sum = 0;
    for(int i = 0; i < N; i++) {
        temp_sum += a[row * N + i] * b[i * N + col];
    }
    c[row * N + col] = temp_sum;
}

int main() {
    int a[N*N], b[N*N], c[N*N];
    int *dev_a, *dev_b, *dev_c;

    // allocate device copies of a, b, c
    cudaMalloc((void**)&dev_a, N*N*sizeof(int));
    cudaMalloc((void**)&dev_b, N*N*sizeof(int));
    cudaMalloc((void**)&dev_c, N*N*sizeof(int));

    // fill matrices a and b with appropriate values
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            a[i*N + j] = 2;
            b[i*N + j] = 2;
        }
    }

    // copy inputs to device
    cudaMemcpy(dev_a, a, N*N*sizeof(int), cudaMemcpyHostToDevice);
    cudaMemcpy(dev_b, b, N*N*sizeof(int), cudaMemcpyHostToDevice);

    // launch matrixMul() kernel with N*N threads
    matrixMul<<<N*N,1>>>(dev_a, dev_b, dev_c);

    // copy device result back to host copy of c
    cudaMemcpy(c, dev_c, N*N*sizeof(int), cudaMemcpyDeviceToHost);


    // calculate the sum of the principal diagonal
    int sum = 0;
    for (int i = 0; i < N; i++) {
        sum += c[i*N + i];
    }
    printf("Sum of the principal diagonal: %d\n", sum);

    // cleanup
    cudaFree(dev_a);
    cudaFree(dev_b);
    cudaFree(dev_c);

    return 0;
}
