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
    string_view text_view(text);
    vector<string> tokens = tokenize(text_view);
    int sz = tokens.size();
    char** ptr = (char**)malloc(sz * sizeof(char*));
    for (int i = 0; i < sz; ++i) {
        ptr[i] = (char*)tokens[i].data();
    }
    return ptr;
}

int64_t c_tokenize_sz(char* text) {
    string_view text_view(text);
    return tokenize(text_view).size();
}


static std::pair<std::vector<std::string>, std::vector<size_t>>
    c_wordcount(char* text, char** black_list, size_t len) {
    string_view text_view(text);
    vector<string> vec_bl_lst;
    for (size_t i = 0; i < len; i++) {
        vec_bl_lst.push_back(string(black_list[i]));
    }
    return wordcount(text_view, vec_bl_lst);
}

char** c_wordcount_tokens(char* text, char** black_list, size_t len) {
    auto [tokens, count] = c_wordcount(text, black_list, len);
    int sz = tokens.size();
    char** ptr = (char**)malloc(sz * sizeof(char*));
    for (int i = 0; i < sz; ++i) {
        ptr[i] = (char*)tokens[i].data();
    }
    return ptr;
}

int64_t c_wordcount_sz(char* text, char** black_list, size_t len) {
    auto [tokens, count] = c_wordcount(text, black_list, len);
    return count.size();
}

size_t* c_wordcount_count(char* text, char** black_list, size_t len) {
    auto [tokens, count] = c_wordcount(text, black_list, len);
    int sz = count.size();
    size_t* ptr = (size_t*)malloc(sz * sizeof(size_t));
    for (int i = 0; i < sz; ++i) {
        ptr[i] = count[i];
    }
    return ptr;
}

#ifdef __cplusplus
};
#endif