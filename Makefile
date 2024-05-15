CC = gcc
CUDAC = nvcc
CFLAGS = -O3 -Wall -mavx2 -fopenmp
CUDAF = -O3
PROGRAMS = AVX2_FloatMultiply avxintmu Sum_AVX1_OPENMP normal matrix_multi matrix_multi_AVX CUDA_add CUDA_multi CUDA_multiply_multigpu

all:	$(PROGRAMS)

AVX2_FloatMultiply: AVX2_FloatMultiply.c
	$(CC) $(CFLAGS) -o AVX2_FloatMultiply AVX2_FloatMultiply.c

avxintmu: avxintmu.c
	$(CC) $(CFLAGS) -o avxintmu avxintmu.c

Sum_AVX1_OPENMP: Sum_AVX1_OPENMP.c
	$(CC) $(CFLAGS) -o Sum_AVX1_OPENMP Sum_AVX1_OPENMP.c

normal: normal.c
	$(CC) $(CFLAGS) -o normal normal.c

matrix_multi: matrix_multi.c
	$(CC) $(CFLAGS) -o matrix_multi matrix_multi.c

matrix_multi_AVX: matrix_multi_AVX.c
	$(CC) $(CFLAGS) -o matrix_multi_AVX matrix_multi_AVX.c

CUDA_add: CUDA_add.cu
	$(CUDAC) $(CUDAF) -o CUDA_add CUDA_add.cu

CUDA_multi: CUDA_multi.cu
	$(CUDAC) $(CUDAF) -o CUDA_multi CUDA_multi.cu

CUDA_multiply_multigpu: CUDA_multiply_multigpu.cu
	$(CUDAC) $(CUDAF) -o CUDA_multiply_multigpu CUDA_multiply_multigpu.cu

clean:
	@rm -f $(PROGRAMS) *.o
	@rm -f $(PROGRAMS)
	@echo "cleaned"