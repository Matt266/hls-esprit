#ifndef __TEST_MDL_DATA_HPP__
#define __TEST_MDL_DATA_HPP__

constexpr int N = 4;
constexpr int numberSnapshots = 500;

constexpr float eigvals_3_sources_real[N] = {4.212323444057486, 0.8347821518995928, 0.19176097879311954, 0.10133814102491427};
constexpr float eigvals_3_sources_imag[N] = {1.929300143017735e-17, -9.247136689464589e-17, 1.7226093675549365e-16, -1.5478205934538401e-16};

constexpr float eigvals_2_sources_real[N] = {4.576162963821194, 0.52874027781359, 0.09997921138028658, 0.09430662472458425};
constexpr float eigvals_2_sources_imag[N] = {1.0064241775239663e-16, 6.402553396904539e-17, -3.7190862436254966e-17, 2.7675056234987573e-17};

constexpr float eigvals_1_sources_real[N] = {4.3888813493197985, 0.1070285429364147, 0.10062076546173701, 0.09198224677696878};
constexpr float eigvals_1_sources_imag[N] = {7.622292434695832e-17, 4.4757698158079946e-17, 1.1588491618271127e-16, -1.3335815792619773e-16};

// compare to result of mdl - not true value
constexpr int mdl_3_sources = 3;
constexpr int mdl_2_sources = 2;
constexpr int mdl_1_sources = 1;

#endif //__TEST_MDL_DATA_HPP__