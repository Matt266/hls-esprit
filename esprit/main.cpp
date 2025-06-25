
#include "test_covariance.hpp"
#include "test_evd.hpp"

int main () {
    int ret=0;
 
    ret = test_covariance(1e-6);

    if (ret != 0) return ret;

    ret = test_evd(1e-6);

    return ret;
}