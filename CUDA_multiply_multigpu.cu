#include <stdio.h>
#include <cuda.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <malloc.h>
#include <cuda_runtime.h>

#define N 2048 // matrix size is NxN
#define THREADS_PER_BLOCK 2048
#define TILE_WIDTH 16
#define NUM_GPUS 1

/*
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
*/

__global__ void matrixMul(int *a, int *b, int *c) {
    __shared__ int aTile[TILE_WIDTH][TILE_WIDTH];
    __shared__ int bTile[TILE_WIDTH][TILE_WIDTH];

    int row = blockIdx.y * TILE_WIDTH + threadIdx.y;
    int col = blockIdx.x * TILE_WIDTH + threadIdx.x;

    int temp_sum = 0;
    for (int sub = 0; sub < gridDim.x; ++sub) {
        aTile[threadIdx.y][threadIdx.x] = a[row * N + (sub*TILE_WIDTH + threadIdx.x)];
        bTile[threadIdx.y][threadIdx.x] = b[(sub*TILE_WIDTH + threadIdx.y) * N + col];
        __syncthreads();

        for (int i = 0; i < TILE_WIDTH; ++i)
            temp_sum += aTile[threadIdx.y][i] * bTile[i][threadIdx.x];

        __syncthreads();
    }

    c[row * N + col] = temp_sum;
}



int main() {
    int *a, *b, *c;
    a = (int*)malloc(N*N*sizeof(int));
    b = (int*)malloc(N*N*sizeof(int));
    c = (int*)malloc(N*N*sizeof(int));
    int *dev_a[NUM_GPUS], *dev_b[NUM_GPUS], *dev_c[NUM_GPUS];
    dim3 dimGrid((N + TILE_WIDTH - 1) / TILE_WIDTH, (N + TILE_WIDTH - 1) / TILE_WIDTH);
    dim3 dimBlock(TILE_WIDTH, TILE_WIDTH);
    // fill matrices a and b with appropriate values
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            a[i*N + j] = 1;
            b[i*N + j] = 2;
        }
    }
    // allocate device copies of a, b, c
    for (int i = 0; i < NUM_GPUS; ++i) {
        cudaSetDevice(i);
        cudaMalloc((void**)&dev_a[i], N*N*sizeof(int) / NUM_GPUS);
        cudaMalloc((void**)&dev_b[i], N*N*sizeof(int) / NUM_GPUS);
        cudaMalloc((void**)&dev_c[i], N*N*sizeof(int) / NUM_GPUS);
        cudaMemcpy(dev_a[i], a + i*N*N/NUM_GPUS, N*N*sizeof(int) / NUM_GPUS, cudaMemcpyHostToDevice);
        cudaMemcpy(dev_b[i], b + i*N*N/NUM_GPUS, N*N*sizeof(int) / NUM_GPUS, cudaMemcpyHostToDevice);
}

    
    struct timeval begin, end;
    gettimeofday(&begin, 0);
    // copy inputs to device
    for (int i = 0; i < NUM_GPUS; ++i) {
        cudaSetDevice(i);
        matrixMul<<<dimGrid, dimBlock>>>(dev_a[i], dev_b[i], dev_c[i]);
    }

    // Copy the result back to the host from each GPU
    for (int i = 0; i < NUM_GPUS; ++i) {
        cudaSetDevice(i);
        cudaMemcpy(c + i*N*N/NUM_GPUS, dev_c[i], N*N*sizeof(int) / NUM_GPUS, cudaMemcpyDeviceToHost);
    }



    // calculate the sum of the principal diagonal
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

    // cleanup
    // Free device memory
    for (int i = 0; i < NUM_GPUS; ++i) {
        cudaSetDevice(i);
        cudaFree(dev_a[i]);
        cudaFree(dev_b[i]);
        cudaFree(dev_c[i]);
    }

    return 0;
}
