#include "test_covariance.hpp"
#include "test_evd.hpp"
#include "test_ls.hpp"
#include "test_doa_retrieval.hpp"

#include "top.hpp"

int test_covariance(float tol);

int main () {
    int ret=0;
 
    ret = test_covariance(1e-6);

    if (ret != 0) return ret+10;

    ret = test_evd(eigvec_iters, 1e-4);

    if (ret != 0) return ret+20;

    ret = test_ls(1e-4);

    if (ret != 0) return ret+30;

    ret = test_doa_retrieval(1e-4);

    if (ret != 0) return ret+40;

    return ret;
}