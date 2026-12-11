/*
 * CVE-2024-2398 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2024-2398.md）の翻訳単位の前置き。4つの翻訳単位で共通。
 * DEBBW_UP は上流（U1・U0）、DEBBW_AFTER は修正後（U1・D1）で定義する。
 *
 * 出典: input/（auto/build.py の出力）。U1 上流 deca803999、U0 上流 1347cf255b、D1・D0 は curl-7_88_1 に Debian の series を当てたもの
 * ビルドの構成: CURL_DISABLE_VERBOSE_STRINGS を定義する（CURL_TRC_CF・DEBUGF は何もしない文）。DEBUGBUILD・CURLDEBUG は定義しない
 * - 構造体は、対象の関数が触る欄だけに減らした（U と D で配置を揃えるため、stream の構造体は push の3つの欄を先頭に置いた）
 *     U: struct h2_stream_ctx（lib/http2.c）  id、resp_trailers、push_headers、push_headers_used、push_headers_alloc、status_code、bodystarted
 *        struct HTTP（lib/http.h）            h2_ctx
 *     D: struct HTTP（lib/http.h）            stream_id、header_recvbuf、trailer_recvbuf、push_headers、push_headers_used、push_headers_alloc、
 *                                             status_code、bodystarted
 *     struct Curl_easy  req.p.http（lib/urldata.h の union p はメンバ1つの struct にした）
 *     struct Curl_cfilter  conn。struct connectdata  host.name、remote_port、given。struct Curl_handler  defport
 *     nghttp2_frame（nghttp2.h では union）は hd だけの struct、nghttp2_frame_hd は stream_id・type だけ
 * - マクロの展開: lib/curl_memory.h（free・malloc・realloc は Curl_cfree・Curl_cmalloc・Curl_crealloc。curl では大域の関数ポインタだが、
 *   関数として宣言する。CVE-2023-28319 の件と同じ）、lib/curl_setup_once.h（Curl_safefree、Curl_nop_stmt）、lib/strcase.h（strcasecompare）、
 *   lib/curl_printf.h（aprintf・msnprintf）、lib/curl_setup_once.h（STRCONST）、lib/http2.c の H2_STREAM_CTX（U。定義のまま）、
 *   nghttp2.h の定数（/opt/homebrew/include/nghttp2/nghttp2.h の値）、CURL_TRC_CF・DEBUGF（CURL_DISABLE_VERBOSE_STRINGS の版）
 * - failf: lib/sendf.h では `#define failf Curl_failf`（可変長引数）。この関数の呼び出しはどれも引数2つなので、固定の2引数の Curl_failf2 にした
 *   （CVE-2023-28319 の件と同じ逸脱）。curl_maprintf・curl_msnprintf・Curl_dyn_addf は可変長引数のまま（場面の経路では呼ばれない）
 * - CF_DATA_CURRENT(cf) は extern の関数 Curl_cf_data_current(cf) にした（lib/cfilters.h ではマクロ。場面の経路には無い）
 * - recvbuf_write_hds（U）・decode_status_code（D）は lib/http2.c の static 関数。切り出しの対象でないので extern にした
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
#define NULL ((void *)0)
#define TRUE 1
#define true 1
#define false 0
#define FALSE 0
#define Curl_nop_stmt do { } while(0)
#define DEBUGF(x) do { } while(0)
#define DEBUGASSERT(x) do { } while(0)
#define CURL_TRC_CF(...) Curl_nop_stmt
#define STRCONST(x) x, sizeof(x) - 1

typedef _Bool bool;
typedef unsigned long size_t;
typedef unsigned char uint8_t;
typedef int int32_t;
typedef unsigned int uint32_t;

typedef enum {
  CURLE_OK = 0
} CURLcode;

#define NGHTTP2_PUSH_PROMISE 5
#define NGHTTP2_ERR_TEMPORAL_CALLBACK_FAILURE (-521)
#define NGHTTP2_ERR_CALLBACK_FAILURE (-902)
#define NGHTTP2_FLAG_NONE 0
#define NGHTTP2_PROTOCOL_ERROR 1
#define CURLH_PSEUDO (1<<4)
#define EXPIRE_RUN_NOW 1

#define HTTP_PSEUDO_AUTHORITY ":authority"
#define HTTP_PSEUDO_STATUS ":status"
#define H2H3_PSEUDO_AUTHORITY ":authority"
#define H2H3_PSEUDO_STATUS ":status"

typedef struct nghttp2_session nghttp2_session;
typedef struct {
  int32_t stream_id;
  uint8_t type;
} nghttp2_frame_hd;
typedef struct {
  nghttp2_frame_hd hd;
} nghttp2_frame;

struct dynbuf { char *bufr; };
struct dynhds { size_t hds_len; };

#ifdef DEBBW_UP
struct h2_stream_ctx {
  char **push_headers;
  size_t push_headers_used;
  size_t push_headers_alloc;
  int32_t id;
  struct dynhds resp_trailers;
  int status_code;
  bool bodystarted;
};
struct HTTP {
  struct h2_stream_ctx *h2_ctx;
};
#else
struct HTTP {
  char **push_headers;
  size_t push_headers_used;
  size_t push_headers_alloc;
  int32_t stream_id;
  struct dynbuf header_recvbuf;
  struct dynbuf trailer_recvbuf;
  int status_code;
  bool bodystarted;
};
#endif

struct SingleRequest {
  struct {
    struct HTTP *http;
  } p;
};

struct Curl_easy {
  struct SingleRequest req;
};

struct Curl_handler { long defport; };
struct hostname { char *name; };
struct connectdata {
  struct hostname host;
  int remote_port;
  const struct Curl_handler *given;
};
struct Curl_cfilter {
  struct connectdata *conn;
};

#ifdef DEBBW_UP
#define H2_STREAM_CTX(d)    ((struct h2_stream_ctx *)(((d) && \
                              (d)->req.p.http)? \
                             ((struct HTTP *)(d)->req.p.http)->h2_ctx \
                               : NULL))
#endif

void *nghttp2_session_get_stream_user_data(nghttp2_session *session, int32_t stream_id);
int nghttp2_submit_rst_stream(nghttp2_session *session, uint8_t flags, int32_t stream_id, uint32_t error_code);

void Curl_cfree(void *ptr);
void *Curl_cmalloc(size_t size);
void *Curl_crealloc(void *ptr, size_t size);
#define free(ptr) Curl_cfree(ptr)
#define malloc(size) Curl_cmalloc(size)
#define realloc(ptr, size) Curl_crealloc(ptr, size)
#define Curl_safefree(ptr) \
  do { free((ptr)); (ptr) = NULL;} while(0)
void *Curl_saferealloc(void *ptr, size_t size);

void Curl_failf2(struct Curl_easy *data, const char *fmt);
#define failf(a, b) Curl_failf2(a, b)

char *curl_maprintf(const char *format, ...);
#define aprintf curl_maprintf
int curl_msnprintf(char *buffer, size_t maxlength, const char *format, ...);
#define msnprintf curl_msnprintf
int Curl_strcasecompare(const char *first, const char *second);
#define strcasecompare(a,b) Curl_strcasecompare(a,b)
int strcmp(const char *s1, const char *s2);
int memcmp(const void *s1, const void *s2, size_t n);

CURLcode Curl_headers_push(struct Curl_easy *data, const char *header, unsigned char type);
void Curl_expire(struct Curl_easy *data, long milli, int id);
struct Curl_easy *Curl_cf_data_current(struct Curl_cfilter *cf);
#define CF_DATA_CURRENT(cf) Curl_cf_data_current(cf)

#ifdef DEBBW_UP
CURLcode Curl_dynhds_add(struct dynhds *dynhds, const char *name, size_t namelen, const char *value, size_t valuelen);
CURLcode Curl_http_decode_status(int *pstatus, const char *s, size_t len);
CURLcode recvbuf_write_hds(struct Curl_cfilter *cf, struct Curl_easy *data, const char *buf, size_t blen);
#else
CURLcode Curl_dyn_addf(struct dynbuf *s, const char *fmt, ...);
CURLcode Curl_dyn_addn(struct dynbuf *s, const void *mem, size_t len);
int decode_status_code(const uint8_t *value, size_t len);
#endif
