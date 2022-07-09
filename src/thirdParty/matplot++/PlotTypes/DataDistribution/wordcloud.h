#ifndef _WORD_CLOUD_H_
#define _WORD_CLOUD_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    char** tokens;
    int64_t size;
} Tokens;

Tokens c_tokenize(char* text);

void c_wordcloud(char* text, char** black_list, size_t len);

char** c_wordcount_tokens(char* text, char** black_list, size_t len);

int64_t c_wordcount_sz(char* text, char** black_list, size_t len);

size_t* c_wordcount_count(char* text, char** black_list, size_t len);

#ifdef __cplusplus
}
#endif

#endif