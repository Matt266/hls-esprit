#ifndef __TEST_MDL_DATA_HPP__
#define __TEST_MDL_DATA_HPP__

constexpr int N = 4;
constexpr int numberSnapshots = 500;

constexpr float eigvals_3_sources_real[N] = {3.9823606444934176, 0.7933209594563926, 0.2067574787814378, 0.100168989552176};
constexpr float eigvals_3_sources_imag[N] = {8.249181238876762e-17, 8.22298107915016e-18, -4.748282188270013e-17, -6.253187907406397e-17};

constexpr float eigvals_2_sources_real[N] = {4.652042390286488, 0.5434709203002818, 0.09542055193079425, 0.08893587372923217};
constexpr float eigvals_2_sources_imag[N] = {1.374733926031155e-16, 1.3260283699705093e-17, -2.1639748952197757e-16, 1.94749278751656e-16};

constexpr float eigvals_1_sources_real[N] = {3.7147570928089038, 0.10707370665106758, 0.10118353406924813, 0.08604729907104326};
constexpr float eigvals_1_sources_imag[N] = {2.285508350384152e-17, -5.949642695120572e-17, -2.2531320665692652e-17, 4.3015657538118486e-17};

// compare to result of mdl - not true value
constexpr int mdl_3_sources = 3;
constexpr int mdl_2_sources = 2;
constexpr int mdl_1_sources = 1;

#endif //__TEST_MDL_DATA_HPP__