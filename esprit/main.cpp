#include "test_welford_covariance.hpp"
#include "test_evd.hpp"
#include "test_ls.hpp"
#include "test_doa_retrieval.hpp"
#include "test_mdl.hpp"
#include "test_esprit.hpp"
#include "test_top.hpp"
#include "test_measured.hpp"
#include "test_ewma_covariance.hpp"
#include <iostream>
#include <limits>

int main () {

    std::cout << "Float Machine precision: " << std::numeric_limits<float>::epsilon() << std::endl;

    int ret;
    printf("Running Test Cases...\n");

    ret = test_welford_covariance(1.2e-6);
    printf("Welford Covariance Return Value: %d\n", ret);
    if (ret != 0) return ret+10;
    
    ret = test_evd(1.2e-4, 180, 180);
    printf("EVD Return Value: %d\n", ret);
    if (ret != 0) return ret+20;
    
    ret = test_ls(1.2e-5);
    printf("Least Squares Return Value: %d\n", ret);
    if (ret != 0) return ret+30;
    
    ret = test_doa_retrieval(1.2e-4);
    printf("DoA Retrieval Return Value: %d\n", ret);
    if (ret != 0) return ret+40;
    
    ret = test_mdl();
    printf("MDL Return Value: %d\n", ret);
    if (ret != 0) return ret+50;
    
    ret = test_esprit(5);
    printf("ESPRIT Return Value: %d\n", ret);
    if (ret != 0) return ret+60;
    
    ret = test_top(8);
    printf("Top Return Value: %d\n", ret);
    if (ret != 0) return ret+70;

    ret = test_measured(8);
    printf("Measured Return Value: %d\n", ret);
    if (ret != 0) return ret+80;

    //ret = test_ewma_covariance(1.2e-6);
    //printf("EWMA Covariance Return Value: %d\n", ret);
    //if (ret != 0) return ret+90;

    printf("Finished All Test Cases!\n");
    return 0;
    
}