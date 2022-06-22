#include <stdio.h>
#include <dlfcn.h>


int main() {

    double (*func1) (double);
    double (*func2) (int, double);
    double (*func3) (double, double);

    void* handle = dlopen("./libcephes.so", RTLD_LAZY);

    if(handle) {

        func1 = dlsym(handle, "psi");
        float res1 =  (*func1) (2.0);

        printf("psi(2.0): %f\n", res1);

        func2 = dlsym(handle, "stdtr");
        float res2 =  (*func2) (5, -3.0);

        printf("stdtr(5, -3.0): %f\n", res2);


        func1 = dlsym(handle, "gamma");
        float res3 =  (*func1) (2.0);

        printf("gamma(2.0): %f\n", res3);

    } else {
        printf("open error\n");
    }
    
}