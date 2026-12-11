/*
 * CVE-2025-10148 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2025-10148.md）の D の翻訳単位の前置き。
 * 対象の関数は curl 7.88.1 の lib/ws.c の ws_packethead。
 *
 * ビルドの構成: USE_WEBSOCKETS。DEBUGBUILD は定義しない（CURL_WS_FORCE_ZERO_MASK の分岐は無い）。
 *   CURL_DISABLE_VERBOSE_STRINGS を定義する: infof は lib/curl_log.h のとおり Curl_nop_stmt（lib/curl_setup.h の `do { } while(0)`）。
 *   （Curl_infof の呼び出しは可変長引数に3つ目以降の引数を渡し、Certora/clean はその呼び出しを評価できないため。）
 * - 構造体の削減: struct Curl_easy は req・set・state の3つ（7.88.1 の lib/urldata.h の並び）、
 *   struct SingleRequest は共用体 p の http だけ、struct UserDefined は upload_buffer_size（unsigned int）だけ、
 *   struct UrlState は ulbuf（char *）だけ、struct HTTP は ws だけ（lib/http.h）、
 *   struct websocket は contfragment・mask・xori（lib/ws.h の並び。ほかの欄は関数が触れない）
 * - マクロの展開: CURLWS_*（include/curl/websockets.h）、WSBIT_*（lib/ws.c）、TRUE・FALSE、
 *   Curl_rand は 7.88.1 では関数（lib/rand.h）
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
typedef unsigned long size_t;
typedef _Bool bool;
#define TRUE 1
#define FALSE 0

#define CURLWS_TEXT       (1<<0)
#define CURLWS_BINARY     (1<<1)
#define CURLWS_CONT       (1<<2)
#define CURLWS_CLOSE      (1<<3)
#define CURLWS_PING       (1<<4)
#define CURLWS_PONG       (1<<6)

#define WSBIT_FIN 0x80
#define WSBIT_OPCODE_CONT  0
#define WSBIT_OPCODE_TEXT  (1)
#define WSBIT_OPCODE_BIN   (2)
#define WSBIT_OPCODE_CLOSE (8)
#define WSBIT_OPCODE_PING  (9)
#define WSBIT_OPCODE_PONG  (0xa)
#define WSBIT_OPCODE_MASK  (0xf)
#define WSBIT_MASK 0x80

#define Curl_nop_stmt do { } while(0)
#define infof(...)  Curl_nop_stmt

typedef enum {
  CURLE_OK = 0
} CURLcode;

struct websocket {
  bool contfragment;
  unsigned char mask[4];
  unsigned int xori;
};

struct HTTP {
  struct websocket ws;
};

struct SingleRequest {
  union {
    struct HTTP *http;
  } p;
};

struct UserDefined {
  unsigned int upload_buffer_size;
};

struct UrlState {
  char *ulbuf;
};

struct Curl_easy {
  struct SingleRequest req;
  struct UserDefined set;
  struct UrlState state;
};

extern CURLcode Curl_rand(struct Curl_easy *data, unsigned char *rnd, size_t num);
extern void *memcpy(void *dest, const void *src, size_t n);
