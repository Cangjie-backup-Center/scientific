#ifndef _WORD_CLOUD_H_
#define _WORD_CLOUD_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_wordcloud(char* text, char** black_list, size_t len);

char** c_tokenize(char* text);

int64_t c_tokenize_sz(char* text);

#ifdef __cplusplus
}
#endif

#endif