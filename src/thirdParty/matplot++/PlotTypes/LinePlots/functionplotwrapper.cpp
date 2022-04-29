#include <matplot/matplot.h>
#include <cmath>
#include "functionplotwrapper.h"
#include "lineplotwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_fplot(func f, double start, double end, char* line_spec) {
    string_view str_line_spec(line_spec);
    auto handle = fplot(f, std::array<double,2>{start, end}, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif