CC = gcc
CFLAGS = -O3 -Wall -mavx2 -fopenmp
PROGRAMS = AVX2_FloatMultiply avxintmu Sum_AVX1_OPENMP normal

all:	$(PROGRAMS)

AVX2_FloatMultiply: AVX2_FloatMultiply.c
	$(CC) $(CFLAGS) -o AVX2_FloatMultiply AVX2_FloatMultiply.c

avxintmu: avxintmu.c
	$(CC) $(CFLAGS) -o avxintmu avxintmu.c

Sum_AVX1_OPENMP: Sum_AVX1_OPENMP.c
	$(CC) $(CFLAGS) -o Sum_AVX1_OPENMP Sum_AVX1_OPENMP.c

normal: normal.c
	$(CC) $(CFLAGS) -o normal normal.c

clean:
	rm -f $(PROGRAMS) *.o
	rm -f $(PROGRAMS)