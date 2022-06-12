#ifndef _SCATTER_WRAPPER_H_
#define _SCATTER_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_wordcloud(char* text, char** black_list, size_t len);

char** c_tokenize(char* text);

#ifdef __cplusplus
}
#endif

#endif