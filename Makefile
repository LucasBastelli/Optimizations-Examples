CC = gcc
CFLAGS = -O3 -Wall -mavx2 -fopenmp

PROGRAMS: AVX2_intMultiply Sum_AVX1_OPENMP

AVX2_intMultiply: AVX2_intMultiply.c
	$(CC) $(CFLAGS) -o AVX2_intMultiply AVX2_intMultiply.c

 Sum_AVX1_OPENMP: Sum_AVX1_OPENMP.c
	$(CC) $(CFLAGS) -o CUDA_add CUDA_add.c

clean:
	rm -f $(PROGRAMS) *.o
	rm -f $(PROGRAMS)
