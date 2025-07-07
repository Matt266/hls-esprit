#ifndef __TEST_DOA_RETRIEVAL_DATA_HPP__
#define __TEST_DOA_RETRIEVAL_DATA_HPP__

constexpr int N = 10;
constexpr float Delta = 0.040000;
constexpr float frequency = 3750000000.000000;
constexpr float c0 = 299792458.000000;

// for reference
constexpr float angles[N] = {-52, 6, 36, 69, 22, 8, -49, 10, -3, 29};

// for actual comparison
constexpr float angles_est[N] = {-52.00000000000001, 6.000000000000001, 36.0, 69.00000000000001, 22.0, 8.0, -49.000000000000014, 
  10.000000000000005, -3.000000000000001, 28.999999999999996};

#endif //__TEST_DOA_RETRIEVAL_DATA_HPP__