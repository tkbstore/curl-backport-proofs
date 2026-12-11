/*
 * CVE-2026-92392 trixie（research/backport-proof-debian/cases/trixie/CVE-2026-92392.md）の、Debian（D1・D0）の翻訳単位の前置き。
 *
 * 出典: input/D1・input/D0（curl-8_14_1 に Debian の series をこのパッチまで／直前まで当てたもの）
 * ビルドの構成: CURL_DISABLE_VERBOSE_STRINGS 相当（CURL_TRC_M は何もしない）
 * - 構造体は、対象の関数 multi_done が触るフィールドだけに減らした（並びは curl の宣言順を保つ）
 *     struct Curl_easy        conn、state（done・netrc）、req（newurl・location）、mstate、multi
 *     struct connectdata      handler
 *     struct Curl_handler     done（関数ポインタ）
 *     struct multi_done_ctx   BIT(premature)（lib/multi.c の原文のまま）
 *     struct store_netrc      触るフィールドが無いので、メンバ1つにした（番地を渡すだけ）
 * - マクロの展開: TRUE は 1、FALSE は 0、FALLTHROUGH() は空、
 *   Curl_safefree(p) は do { free(p); (p) = NULL; } while(0)、CURL_TRC_M(...) は何もしない文
 * - CURLcode・CURLMstate は使う値だけ（include/curl/curl.h・lib/multihandle.h と同じ値）
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）。
 *   process_pending_handles・multi_done_locked は lib/multi.c の static 関数だが、本体は入れず extern の宣言にした
 * - 逸脱: free は curl_memory.h では Curl_cfree（関数ポインタの大域変数）を通るが、extern の関数 free とした。
 *   Curl_cpool_do_locked の宣言の型は、呼び出しの形から書いた
 */
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define FALLTHROUGH() do {} while(0)
#define CURL_TRC_M(...) do {} while(0)
#define Curl_safefree(ptr) do { free((ptr)); (ptr) = NULL; } while(0)

typedef _Bool bool;
typedef unsigned long size_t;
typedef unsigned int curl_bit;
#define BIT(x) curl_bit x:1

typedef enum {
  CURLE_OK = 0,
  CURLE_WRITE_ERROR = 23,
  CURLE_READ_ERROR = 26,
  CURLE_ABORTED_BY_CALLBACK = 42
} CURLcode;

typedef enum {
  MSTATE_INIT = 0,
  MSTATE_CONNECTING = 5,
  MSTATE_PROTOCONNECT = 7
} CURLMstate;

struct Curl_easy;
struct Curl_multi;

struct Curl_handler {
  CURLcode (*done)(struct Curl_easy *, CURLcode, bool);
};

struct connectdata {
  const struct Curl_handler *handler;
};

struct store_netrc {
  char *filename;
};

struct UrlState {
  BIT(done);
  struct store_netrc netrc;
};

struct SingleRequest {
  char *newurl;
  char *location;
};

struct Curl_easy {
  struct connectdata *conn;
  struct UrlState state;
  struct SingleRequest req;
  CURLMstate mstate;
  struct Curl_multi *multi;
};

struct multi_done_ctx {
  BIT(premature);
};

extern void free(void *);
extern void *memset(void *, int, size_t);
extern void Curl_async_shutdown(struct Curl_easy *data);
extern int Curl_pgrsDone(struct Curl_easy *data);
extern CURLcode Curl_xfer_write_done(struct Curl_easy *data, bool premature);
extern void Curl_conn_ev_data_done(struct Curl_easy *data, bool premature);
extern void process_pending_handles(struct Curl_multi *multi);
extern CURLcode Curl_req_done(struct SingleRequest *req, struct Curl_easy *data, bool aborted);
extern void multi_done_locked(struct connectdata *conn, struct Curl_easy *data, void *userdata);
typedef void Curl_cpool_conn_do_cb(struct connectdata *conn, struct Curl_easy *data, void *userdata);
extern void Curl_cpool_do_locked(struct Curl_easy *data, struct connectdata *conn,
                                 Curl_cpool_conn_do_cb *cb, void *cbdata);
extern void Curl_netrc_cleanup(struct store_netrc *store);
