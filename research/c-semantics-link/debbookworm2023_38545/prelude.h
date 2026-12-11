/*
 * CVE-2023-38545 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2023-38545.md）の翻訳単位の前置き。4つの翻訳単位で共通。
 *
 * 出典: input/（auto/build.py の出力）。U1 上流 fb4415d8ae、U0 上流 09e25b9d94、D1・D0 は curl-7_88_1 に Debian の series を当てたもの
 * ビルドの構成: ENABLE_IPV6・HAVE_GSSAPI・CURLRES_ASYNCH を定義する。CURL_DISABLE_VERBOSE_STRINGS を定義する（infof は何もしない文）。
 *   DEBUGBUILD・CURLDEBUG・USE_WINDOWS_SSPI は定義しない
 * - 構造体は、対象の関数が触るフィールドだけに減らした（lib/urldata.h・lib/cfilters.h・lib/hostip.h・lib/curl_addrinfo.h、lib/socks.c）
 *     struct ConnectBits   httpproxy・ipv6_ip（lib/urldata.h の BIT(x) は `bit x:1`、bit は unsigned int）
 *     struct proxy_info    proxytype（unsigned char）
 *     struct connectdata   socks_proxy・bits・socks5_gssapi_enctype
 *     struct Curl_async    dns・done（BIT）
 *     struct UrlState      buffer・async
 *     struct UserDefined   socks5auth（unsigned char）
 *     struct Curl_easy     state・set
 *     struct Curl_cfilter  conn
 *     struct Curl_dns_entry addr
 *     struct Curl_addrinfo ai_family・ai_addr
 *     struct sockaddr_in   sin_family・sin_port・sin_addr、struct sockaddr_in6 sin6_family・sin6_port・sin6_flowinfo・sin6_addr（glibc の並び）
 *   struct socks_state は lib/socks.c の定義のまま（HAVE_GSSAPI の有無で変わらない）
 * - マクロの展開: lib/curl_setup_once.h（TRUE・FALSE・Curl_nop_stmt）、lib/curl_log.h（infof、CURL_DISABLE_VERBOSE_STRINGS の版）、
 *   include/curl/curl.h（curl-7_88_1。CURLPX_* の並び、CURLPROXY_SOCKS5 5、CURLAUTH_BASIC 1、CURLAUTH_GSSAPI = CURLAUTH_NEGOTIATE 4）、
 *   lib/hostip.h（CURLRESOLV_*）、lib/curl_addrinfo.h（MAX_IPADR_LEN。ENABLE_IPV6 の版の 46）、AF_INET 2・AF_INET6 10（Linux の値）、
 *   lib/curl_printf.h（msnprintf は curl_msnprintf）、lib/socks.c の sxstate（DEBUG_AND_VERBOSE でない版 `socksstate(x,d,y)`）
 * - failf: lib/sendf.h では `#define failf Curl_failf`（可変長引数の関数）。引数の数で Curl_failf2・Curl_failf3・Curl_failf4 に振り分ける
 *   マクロにした（CVE-2023-28319 の件と同じ）。引数4つの Curl_failf4 は型を書かない宣言（2通りの型の並びで呼ばれるため）
 * - msnprintf も可変長引数。D の呼び出しは引数4つ（最後が int）なので、固定の4引数で宣言した（CVE-2023-27533 の件と同じ）
 * - socks_state_send・socks_state_recv・socksstate: lib/socks.c の static 関数。切り出しの対象でないので extern にした
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define Curl_nop_stmt do { } while(0)
#define infof(...) Curl_nop_stmt
#define DEBUGF(x) do { } while(0)
#define DEBUGASSERT(x) do { } while(0)
#define ENABLE_IPV6 1
#define HAVE_GSSAPI 1
#define CURLRES_ASYNCH 1

typedef _Bool bool;
typedef unsigned long size_t;
typedef long ssize_t;
typedef unsigned int bit;

typedef enum {
  CURLE_OK = 0
} CURLcode;

typedef enum {
  CURLPX_OK,
  CURLPX_BAD_ADDRESS_TYPE,
  CURLPX_BAD_VERSION,
  CURLPX_CLOSED,
  CURLPX_GSSAPI,
  CURLPX_GSSAPI_PERMSG,
  CURLPX_GSSAPI_PROTECTION,
  CURLPX_IDENTD,
  CURLPX_IDENTD_DIFFER,
  CURLPX_LONG_HOSTNAME,
  CURLPX_LONG_PASSWD,
  CURLPX_LONG_USER,
  CURLPX_NO_AUTH,
  CURLPX_RECV_ADDRESS,
  CURLPX_RECV_AUTH,
  CURLPX_RECV_CONNECT,
  CURLPX_RECV_REQACK,
  CURLPX_REPLY_ADDRESS_TYPE_NOT_SUPPORTED,
  CURLPX_REPLY_COMMAND_NOT_SUPPORTED,
  CURLPX_REPLY_CONNECTION_REFUSED,
  CURLPX_REPLY_GENERAL_SERVER_FAILURE,
  CURLPX_REPLY_HOST_UNREACHABLE,
  CURLPX_REPLY_NETWORK_UNREACHABLE,
  CURLPX_REPLY_NOT_ALLOWED,
  CURLPX_REPLY_TTL_EXPIRED,
  CURLPX_REPLY_UNASSIGNED,
  CURLPX_REQUEST_FAILED,
  CURLPX_RESOLVE_HOST,
  CURLPX_SEND_AUTH,
  CURLPX_SEND_CONNECT,
  CURLPX_SEND_REQUEST,
  CURLPX_UNKNOWN_FAIL,
  CURLPX_UNKNOWN_MODE,
  CURLPX_USER_REJECTED,
  CURLPX_LAST
} CURLproxycode;

#define CURLPROXY_SOCKS5 5
#define CURLAUTH_BASIC (((unsigned long)1)<<0)
#define CURLAUTH_GSSAPI (((unsigned long)1)<<2)

enum resolve_t {
  CURLRESOLV_TIMEDOUT = -2,
  CURLRESOLV_ERROR    = -1,
  CURLRESOLV_RESOLVED =  0,
  CURLRESOLV_PENDING  =  1
};

#define AF_INET 2
#define AF_INET6 10
#define MAX_IPADR_LEN 46

struct in_addr { unsigned int s_addr; };
struct in6_addr { unsigned char s6_addr[16]; };
struct sockaddr;
struct sockaddr_in {
  unsigned short sin_family;
  unsigned short sin_port;
  struct in_addr sin_addr;
};
struct sockaddr_in6 {
  unsigned short sin6_family;
  unsigned short sin6_port;
  unsigned int sin6_flowinfo;
  struct in6_addr sin6_addr;
};

struct Curl_addrinfo {
  int ai_family;
  struct sockaddr *ai_addr;
};

struct Curl_dns_entry {
  struct Curl_addrinfo *addr;
};

struct ConnectBits {
  bit httpproxy:1;
  bit ipv6_ip:1;
};

struct proxy_info {
  unsigned char proxytype;
};

struct connectdata {
  struct proxy_info socks_proxy;
  struct ConnectBits bits;
  int socks5_gssapi_enctype;
};

struct Curl_async {
  struct Curl_dns_entry *dns;
  bit done:1;
};

struct UrlState {
  char *buffer;
  struct Curl_async async;
};

struct UserDefined {
  unsigned char socks5auth;
};

struct Curl_easy {
  struct UrlState state;
  struct UserDefined set;
};

struct Curl_cfilter {
  struct connectdata *conn;
};

/* lib/socks.c */
enum connect_t {
  CONNECT_INIT,
  CONNECT_SOCKS_INIT, /* 1 */
  CONNECT_SOCKS_SEND, /* 2 waiting to send more first data */
  CONNECT_SOCKS_READ_INIT, /* 3 set up read */
  CONNECT_SOCKS_READ, /* 4 read server response */
  CONNECT_GSSAPI_INIT, /* 5 */
  CONNECT_AUTH_INIT, /* 6 setup outgoing auth buffer */
  CONNECT_AUTH_SEND, /* 7 send auth */
  CONNECT_AUTH_READ, /* 8 read auth response */
  CONNECT_REQ_INIT,  /* 9 init SOCKS "request" */
  CONNECT_RESOLVING, /* 10 */
  CONNECT_RESOLVED,  /* 11 */
  CONNECT_RESOLVE_REMOTE, /* 12 */
  CONNECT_REQ_SEND,  /* 13 */
  CONNECT_REQ_SENDING, /* 14 */
  CONNECT_REQ_READ,  /* 15 */
  CONNECT_REQ_READ_MORE, /* 16 */
  CONNECT_DONE /* 17 connected fine to the remote or the SOCKS proxy */
};

struct socks_state {
  enum connect_t state;
  ssize_t outstanding;  /* send this many bytes more */
  unsigned char *outp; /* send from this pointer */

  const char *hostname;
  int remote_port;
  const char *proxy_user;
  const char *proxy_password;
};

void socksstate(struct socks_state *sx, struct Curl_easy *data, enum connect_t state);
#define sxstate(x,d,y) socksstate(x,d,y)
CURLproxycode socks_state_send(struct Curl_cfilter *cf, struct socks_state *sx, struct Curl_easy *data,
                               CURLproxycode failcode, const char *description);
CURLproxycode socks_state_recv(struct Curl_cfilter *cf, struct socks_state *sx, struct Curl_easy *data,
                               CURLproxycode failcode, const char *description);

size_t strlen(const char *s);
void *memcpy(void *dest, const void *src, size_t n);
int Curl_inet_pton(int af, const char *src, void *dst);
enum resolve_t Curl_resolv(struct Curl_easy *data, const char *hostname, int port, bool allowDOH,
                           struct Curl_dns_entry **dnsentry);
struct Curl_dns_entry *Curl_fetch_addr(struct Curl_easy *data, const char *hostname, int port);
CURLcode Curl_resolv_check(struct Curl_easy *data, struct Curl_dns_entry **dns);
void Curl_resolv_unlock(struct Curl_easy *data, struct Curl_dns_entry *dns);
void Curl_printable_address(const struct Curl_addrinfo *ip, char *buf, size_t bufsize);
CURLcode Curl_SOCKS5_gssapi_negotiate(struct Curl_cfilter *cf, struct Curl_easy *data);

int curl_msnprintf(char *buffer, size_t maxlength, const char *format, int a1);
#define msnprintf curl_msnprintf

void Curl_failf2(struct Curl_easy *data, const char *fmt);
void Curl_failf3(struct Curl_easy *data, const char *fmt, const char *a1);
/* 引数4つの failf は (int, int) と (const char *, int) の2通りがあるので、引数の型を書かない宣言にした（呼び出しの実引数の型で呼ぶ）。
   どちらの呼び出しも場面 S の経路には無い */
void Curl_failf4();
#define FAILF_PICK(_1, _2, _3, _4, NAME, ...) NAME
#define failf(...) FAILF_PICK(__VA_ARGS__, Curl_failf4, Curl_failf3, Curl_failf2, Curl_failf1)(__VA_ARGS__)
