# Optimizations-Examples
Some codes to exemplify optimizations using CUDA, OpenMP and AVX

    -mavx2 for compiling AVX2 and -mavx512f for AVX-512.

Why you can't multiply 2 arrays with 8 32bit integers and get 8 32bit integers?

  Because it can results in 64bit integer and will not fit the array.

But why you can multiply 2 arrays with 8 32bit float and get the 8 32bit float?

  Floating-point numbers are represented using a standard called the IEEE 754 standard. A 32-bit floating-point number (or float) is represented with 1 bit for sign, 8 bits for exponent, and 23 bits for the fraction (also known as the significand or the mantissa). When you multiply two floats, the exponents are added and the significands are multiplied. The result is also a float, not a double (64-bit floating-point number). The product fits into a float because the standard defines rules for rounding the result to fit into the 23-bit significand.
  In other words, when the result get bigger than 32bits, it will round to fit the 32bit again!
