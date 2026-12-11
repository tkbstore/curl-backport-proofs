/*
 * CVE-2025-0167 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2025-0167.md）の翻訳単位の前置き。U1・U0（上流 0e120c5b92 とその親）。
 * 構成: DEBUGBUILD・CURLDEBUG は定義しない（DEBUGASSERT は何もしない）。BUILDING_LIBCURL（Curl_dyn_* の名前のまま、lib/dynbuf.h）
 * - マクロの展開: lib/curl_ctype.h（ISBLANK・ISSPACE。字句のまま）、lib/curl_memory.h（free・strdup は Curl_cfree・Curl_cstrdup）、
 *   lib/curl_setup_once.h（Curl_safefree）、lib/strcase.h（strcasecompare）
 * - struct dynbuf（lib/dynbuf.h、DEBUGBUILD でない版）は4欄のまま
 * - struct store_netrc（lib/netrc.h）は filebuf と loaded だけ（filename を除いた）。
 *   逸脱: BIT(loaded)（unsigned int loaded:1、lib/curl_setup_once.h）は clightgen のビットフィールドを避けるため unsigned int loaded にした
 * - file2memory は lib/netrc.c の static 関数。切り出しの対象でないので extern にした
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define DEBUGASSERT(x) do { } while(0)
#define ISBLANK(x)  (((x) == ' ') || ((x) == '\t'))
#define ISSPACE(x)  (ISBLANK(x) || (((x) >= 0xa) && ((x) <= 0x0d)))
#define free(ptr) Curl_cfree(ptr)
#define strdup(ptr) Curl_cstrdup(ptr)
#define Curl_safefree(ptr) do { free((ptr)); (ptr) = NULL;} while(0)
#define strcasecompare(a,b) Curl_strcasecompare(a,b)

typedef _Bool bool;
typedef unsigned long size_t;
typedef enum {
  CURLE_OK = 0
} CURLcode;

struct dynbuf {
  char *bufr;
  size_t leng;
  size_t allc;
  size_t toobig;
};

struct store_netrc {
  struct dynbuf filebuf;
  unsigned int loaded;
};

extern void Curl_dyn_init(struct dynbuf *s, size_t toobig);
extern void Curl_dyn_free(struct dynbuf *s);
extern CURLcode Curl_dyn_addn(struct dynbuf *s, const void *mem, size_t len);
extern void Curl_dyn_reset(struct dynbuf *s);
extern char *Curl_dyn_ptr(const struct dynbuf *s);
extern CURLcode file2memory(const char *filename, struct dynbuf *filebuf);
extern char *strchr(const char *s, int c);
extern int Curl_strcasecompare(const char *first, const char *second);
extern int Curl_timestrcmp(const char *first, const char *second);
extern void Curl_cfree(void *p);
extern char *Curl_cstrdup(const char *s);
