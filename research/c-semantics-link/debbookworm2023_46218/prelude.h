/*
 * CVE-2023-46218 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2023-46218.md）の翻訳単位の前置き。4つの翻訳単位で共通。
 *
 * 出典: input/（auto/build.py の出力）。U1 上流 2b0994c29a、U0 上流 006977859d、D1・D0 は curl-7_88_1 に Debian の series を当てたもの
 * ビルドの構成: USE_LIBPSL・CURL_DISABLE_VERBOSE_STRINGS を定義する。DEBUGBUILD・CURLDEBUG は定義しない
 * - 構造体は、対象の関数が触るフィールドだけに減らした（lib/cookie.h・lib/urldata.h）
 *     struct Cookie      next、name、value、path、spath、domain、expires、（D だけ expirestr、maxage）、creationtime、prefix、
 *                        tailmatch、secure、livecookie、httponly。U の cookie.h ではこの4つは BIT（1ビット）、7.88.1 では bool。
 *                        どちらも bool にした（関数は 0 と 1 しか書かない）
 *     struct CookieInfo  cookies[COOKIE_HASH_SIZE]、next_expiration、numcookies、lastct、running、newsession。
 *                        COOKIE_HASH_SIZE は cookie.h にあり input/ に無いので 63 とした（配列の長さは配置にしか効かない）
 *     struct Curl_easy   req.setcookies
 * - マクロの展開: lib/curl_setup_once.h（TRUE・FALSE・Curl_nop_stmt・ISBLANK）、lib/curl_log.h（infof の CURL_DISABLE_VERBOSE_STRINGS の版）、
 *   lib/cookie.h（MAX_NAME 4096・MAX_NAME_TXT "4095"・MAX_COOKIE_LINE 5000・MAX_SET_COOKIE_AMOUNT 50）、lib/cookie.c（COOKIE_PREFIX__*）、
 *   lib/strcase.h（strcasecompare・strncasecompare）、lib/strtoofft.h（CURLofft）、include/curl/system.h（CURL_OFF_T_MAX）
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）。strstore・freecookie・cookie_tailmatch（U）・tailmatch（D）・
 *   cookiehash・sanitize_cookie_path・remove_expired・bad_domain・invalid_octets は lib/cookie.c の static 関数だが、切り出しの対象でないので extern にした。
 *   引数の数は版ごとの宣言のとおり（DEBBW_UP で分ける）
 * - sscanf（D の HTTP ヘッダの解析）は、可変長引数の宣言の代わりに、呼び出しの引数の型どおりの4引数の関数として宣言した
 *   （Certora/clean の呼び出しの規則が、宣言より多い引数を評価できないため。この件の逸脱）
 */
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define Curl_nop_stmt do { } while(0)
#define infof(...) Curl_nop_stmt
#define DEBUGASSERT(x) do { } while(0)
#define USE_LIBPSL 1
#define CURL_DISABLE_VERBOSE_STRINGS 1
#define ISBLANK(x)  (((x) == ' ') || ((x) == '\t'))

typedef _Bool bool;
typedef unsigned long size_t;
typedef long time_t;
typedef long curl_off_t;
#define CURL_OFF_T_MAX 0x7FFFFFFFFFFFFFFFL
#define CURL_FORMAT_CURL_OFF_T "ld"

#define MAX_NAME 4096
#define MAX_NAME_TXT "4095"
#define MAX_COOKIE_LINE 5000
#define MAX_SET_COOKIE_AMOUNT 50
#define COOKIE_HASH_SIZE 63
#define COOKIE_PREFIX__SECURE (1<<0)
#define COOKIE_PREFIX__HOST (1<<1)

typedef enum {
  CURL_OFFT_OK,
  CURL_OFFT_FLOW,
  CURL_OFFT_INVAL
} CURLofft;

struct Cookie {
  struct Cookie *next;
  char *name;
  char *value;
  char *path;
  char *spath;
  char *domain;
  curl_off_t expires;
#ifndef DEBBW_UP
  char *expirestr;
  char *maxage;
#endif
  int creationtime;
  unsigned char prefix;
  bool tailmatch;
  bool secure;
  bool livecookie;
  bool httponly;
};

struct CookieInfo {
  struct Cookie *cookies[COOKIE_HASH_SIZE];
  curl_off_t next_expiration;
  long numcookies;
  int lastct;
  bool running;
  bool newsession;
};

struct SingleRequest {
  unsigned char setcookies;
};

struct Curl_easy {
  struct SingleRequest req;
};

typedef struct psl_ctx_st psl_ctx_t;

extern time_t time(time_t *);
extern void *calloc(size_t, size_t);
extern void *malloc(size_t);
extern void free(void *);
extern size_t strlen(const char *);
extern size_t strcspn(const char *, const char *);
extern void *memchr(const void *, int, size_t);
extern void *memrchr(const void *, int, size_t);
extern void *memcpy(void *, const void *, size_t);
extern char *strchr(const char *, int);
extern char *strrchr(const char *, int);
extern char *strdup(const char *);
extern int strcmp(const char *, const char *);
extern int strncmp(const char *, const char *, size_t);
extern char *strtok_r(char *, const char *, char **);
extern int sscanf(const char *, const char *, char *, char *);
extern int curl_strequal(const char *, const char *);
extern int curl_strnequal(const char *, const char *, size_t);
#define strcasecompare(a,b) curl_strequal(a,b)
#define strncasecompare(a,b,c) curl_strnequal(a,b,c)
extern CURLofft curlx_strtoofft(const char *, char **, int, curl_off_t *);
extern time_t Curl_getdate_capped(const char *);
extern bool Curl_host_is_ipnum(const char *);
extern const psl_ctx_t *Curl_psl_use(struct Curl_easy *);
extern void Curl_psl_release(struct Curl_easy *);
extern void Curl_strntolower(char *, const char *, size_t);
extern int psl_is_cookie_domain_acceptable(const psl_ctx_t *, const char *, const char *);

extern void freecookie(struct Cookie *);
extern size_t cookiehash(const char *const);
extern char *sanitize_cookie_path(const char *);
extern void remove_expired(struct CookieInfo *);
extern int invalid_octets(const char *);
#ifdef DEBBW_UP
extern void strstore(char **, const char *, size_t);
extern bool cookie_tailmatch(const char *, size_t, const char *);
extern bool bad_domain(const char *, size_t);
#else
extern void strstore(char **, const char *);
extern bool tailmatch(const char *, const char *);
extern bool bad_domain(const char *);
#endif
