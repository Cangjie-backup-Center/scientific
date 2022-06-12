#include <matplot/matplot.h>
#include "scatterwrapper.h"
#include "wordcloud.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

void c_wordcloud(char* text, char** black_list, size_t len) {
    string str_text(text);
    vector<string> vec_bl_lst;
    for (size_t i = 0; i < len; i++) {
        vec_bl_lst.push_back(string(black_list[i]));
    }
    wordcloud(str_text, vec_bl_lst);
}

char** c_tokenize(char* text) {
    vector<string> tokens = tokenize(text);
    int sz = tokens.size();
    char** ptr = (char**)malloc(sz * sizeof(char*));
    for (int i = 0; i < sz; ++i) {
        ptr[i] = (char*)tokens[i].data();
    }
    return ptr;
}

#ifdef __cplusplus
};
#endif