#ifndef __TEST_MDL_DATA_HPP__
#define __TEST_MDL_DATA_HPP__

constexpr int N = 500;

constexpr float eigvals_3_sources_real[N] = {3.990812415052478, 0.8554222322192139, 0.1959812224162522, 0.1031100350442048};
constexpr float eigvals_3_sources_imag[N] = {-3.4453303558988415e-16, 1.495740999851679e-16, 4.1537058098834077e-19, 3.206652870966493e-17};

constexpr float eigvals_2_sources_real[N] = {4.180403855942288, 0.5021837884201645, 0.10433270343348534, 0.09641081592430105};
constexpr float eigvals_2_sources_imag[N] = {-4.480963360364727e-17, 4.752956726519957e-17, 4.433664474158402e-18, 9.293324885572562e-18};

constexpr float eigvals_1_sources_real[N] = {4.633293358670038, 0.11383925108032013, 0.09930283470968301, 0.0911159293438439};
constexpr float eigvals_1_sources_imag[N] = {-7.507670494241326e-17, 2.1000397260612732e-16, -6.565795512284245e-17, -1.0245838112069677e-16};

// compare to result of mdl - not true value
constexpr int mdl_3_sources = 3;
constexpr int mdl_2_sources = 2;
constexpr int mdl_1_sources = 1;

#endif //__TEST_MDL_DATA_HPP__