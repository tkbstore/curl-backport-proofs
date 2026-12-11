/*
 * CVE-2025-0167 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2025-0167.md）の翻訳単位の前置き。D1・D0（curl-7_88_1 の系統）。
 * 構成: DEBUGBUILD・CURLDEBUG は定義しない（DEBUGASSERT は何もしない）。Windows でない（FOPEN_READTEXT は "r"、lib/curl_setup.h）
 * - マクロの展開: lib/curl_ctype.h（ISBLANK・ISSPACE。字句のまま）、lib/curl_memory.h（free・strdup は Curl_cfree・Curl_cstrdup。
 *   curl では大域の関数ポインタだが関数として宣言する。CVE-2023-28319 の件と同じ）、lib/curl_setup_once.h（Curl_safefree）、
 *   lib/strcase.h（strcasecompare）
 * - FILE は不完全な型。呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define DEBUGASSERT(x) do { } while(0)
#define FOPEN_READTEXT "r"
#define ISBLANK(x)  (((x) == ' ') || ((x) == '\t'))
#define ISSPACE(x)  (ISBLANK(x) || (((x) >= 0xa) && ((x) <= 0x0d)))
#define free(ptr) Curl_cfree(ptr)
#define strdup(ptr) Curl_cstrdup(ptr)
#define Curl_safefree(ptr) do { free((ptr)); (ptr) = NULL;} while(0)
#define strcasecompare(a,b) Curl_strcasecompare(a,b)

typedef _Bool bool;
typedef unsigned long size_t;
typedef struct _IO_FILE FILE;

extern FILE *fopen(const char *path, const char *mode);
extern int fclose(FILE *f);
extern char *Curl_get_line(char *buf, int len, FILE *input);
extern int Curl_strcasecompare(const char *first, const char *second);
extern int Curl_timestrcmp(const char *first, const char *second);
extern size_t strlen(const char *s);
extern void Curl_cfree(void *p);
extern char *Curl_cstrdup(const char *s);
