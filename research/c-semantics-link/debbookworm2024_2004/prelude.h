/*
 * CVE-2024-2004（research/backport-proof-debian/cases/bookworm/CVE-2024-2004.md）の4つの翻訳単位に共通の前置き。
 * C1 の PROTOCOL §4 で許した「関数の外側の変更」だけを置く。関数の本体（input/functions/ の切り出し）は extract.py がそのまま写す。
 *
 * 出典: curl tag curl-7_88_1（D の版）と f0eacd9447（U0。U1 は同じヘッダ）の lib/urldata.h・include/curl/curl.h
 * 構成: 下の CURL_DISABLE_* を定義し、USE_*・HAVE_*・ENABLE_* は定義しない（cases/…/CVE-2024-2004.md「構成」）
 * - 構造体は、構成で残った Curl_vsetopt の case が触るフィールドだけに減らした（並びは lib/urldata.h の宣言順を保つ）。
 *   版で型が違うのは UserDefined.maxconnects だけ（D: size_t、U: unsigned int）
 * - コールバックの型（curl_*_callback）は、引数を持たない関数ポインタにした（関数ポインタの値を代入するだけで呼ばない）
 * - enum dupstring・enum dupblob は lib/urldata.h から、CURLoption は include/curl/curl.h から extract.py が作った（enum_*.h・opt_*.h）
 * - protocol2num 以外の static 関数（setstropt_userpwd）は extern にした
 * - infof は可変長引数の関数として宣言した（lib/curl_log.h の形のマクロは使わない。この経路では呼ばれない）
 */
#define CURL_DISABLE_ALTSVC 1
#define CURL_DISABLE_COOKIES 1
#define CURL_DISABLE_DOH 1
#define CURL_DISABLE_FTP 1
#define CURL_DISABLE_HSTS 1
#define CURL_DISABLE_HTTP 1
#define CURL_DISABLE_MIME 1
#define CURL_DISABLE_MQTT 1
#define CURL_DISABLE_NETRC 1
#define CURL_DISABLE_PROXY 1
#define CURL_DISABLE_RTSP 1
#define CURL_DISABLE_SHUFFLE_DNS 1
#define CURL_DISABLE_SMTP 1
#define CURL_DISABLE_TELNET 1
#define CURL_DISABLE_TFTP 1
#define CURL_DISABLE_BINDLOCAL 1
#define CURL_DISABLE_FORM_API 1
#define CURL_DISABLE_AWS 1
#define SIZEOF_LONG 8

#include <stdarg.h>

typedef unsigned long size_t;
typedef long curl_off_t;
typedef long time_t;
typedef unsigned int curl_prot_t;
typedef _Bool bool;
typedef struct __sFILE FILE;
extern FILE *stderr;
extern FILE *stdin;
size_t fwrite(const void *ptr, size_t size, size_t nitems, FILE *stream);
size_t fread(void *ptr, size_t size, size_t nitems, FILE *stream);
#define TRUE 1
#define FALSE 0
#define NULL ((void *)0)
#define INT_MAX 2147483647
#define UINT_MAX 4294967295U

typedef unsigned int curl_bit;
#define BIT(x) curl_bit x:1

typedef enum {
  CURLE_OK = 0,
  CURLE_UNSUPPORTED_PROTOCOL = 1,
  CURLE_NOT_BUILT_IN = 4,
  CURLE_BAD_FUNCTION_ARGUMENT = 43,
  CURLE_UNKNOWN_OPTION = 48
} CURLcode;

#ifdef DEB_U
#include "opt_u.h"
#include "enum_u.h"
#else
#include "opt_d.h"
#include "enum_d.h"
#endif

typedef void (*curl_closesocket_callback)(void);
typedef void (*curl_debug_callback)(void);
typedef void (*curl_opensocket_callback)(void);
typedef void (*curl_prereq_callback)(void);
typedef void (*curl_progress_callback)(void);
typedef void (*curl_read_callback)(void);
typedef void (*curl_sockopt_callback)(void);
typedef void (*curl_write_callback)(void);
typedef void (*curl_xferinfo_callback)(void);
typedef void (*curl_ioctl_callback)(void);
typedef void (*curl_resolver_start_callback)(void);
typedef void (*curl_seek_callback)(void);
typedef int curl_TimeCond;
typedef void CURL;
typedef void CURLSH;

struct curl_slist { char *data; struct curl_slist *next; };
struct curl_blob { void *data; size_t len; unsigned int flags; };
typedef struct Curl_URL CURLU;

struct ssl_primary_config {
  BIT(verifypeer);
  BIT(verifyhost);
  BIT(verifystatus);
  BIT(sessionid);
};
struct ssl_config_data {
  struct ssl_primary_config primary;
  BIT(falsestart);
};
struct ssl_general_config {
  int ca_cache_timeout;
};

struct UserDefined {
  FILE *err;
  void *debugdata;
  char *errorbuffer;
  void *out;
  void *in_set;
  void *writeheader;
  unsigned short use_port;
  unsigned long httpauth;
  long maxage_conn;
  long maxlifetime_conn;
  curl_off_t filesize;
  long low_speed_limit;
  long low_speed_time;
  curl_off_t max_send_speed;
  curl_off_t max_recv_speed;
  curl_off_t set_resume_from;
  curl_write_callback fwrite_func;
  curl_write_callback fwrite_header;
  curl_read_callback fread_func_set;
  curl_progress_callback fprogress;
  curl_xferinfo_callback fxferinfo;
  curl_debug_callback fdebug;
  curl_ioctl_callback ioctl_func;
  curl_sockopt_callback fsockopt;
  void *sockopt_client;
  curl_opensocket_callback fopensocket;
  void *opensocket_client;
  curl_closesocket_callback fclosesocket;
  void *closesocket_client;
  curl_prereq_callback fprereq;
  void *prereq_userp;
  void *seek_client;
  curl_seek_callback seek_func;
  void *progress_client;
  void *ioctl_client;
  unsigned int timeout;
  unsigned int connecttimeout;
  unsigned int happy_eyeballs_timeout;
  unsigned int server_response_timeout;
  long upkeep_interval_ms;
  time_t timevalue;
  unsigned char timecondition;
  unsigned char method;
  curl_off_t max_filesize;
  unsigned char ipver;
#ifdef DEB_U
  unsigned int maxconnects;
#else
  size_t maxconnects;
#endif
  struct ssl_config_data ssl;
  struct ssl_general_config general_ssl;
  int dns_cache_timeout;
  unsigned int buffer_size;
  unsigned int upload_buffer_size;
  void *private_data;
  struct curl_slist *connect_to;
  struct curl_slist *resolve;
  unsigned short localport;
  unsigned short localportrange;
  int tcp_keepidle;
  int tcp_keepintvl;
  char *str[STRING_LAST];
  struct curl_blob *blobs[BLOB_LAST];
  curl_prot_t allowed_protocols;
  curl_prot_t redir_protocols;
  curl_resolver_start_callback resolver_start;
  void *resolver_start_client;
  unsigned char gssapi_delegation;
  unsigned char connect_only;
  CURLU *uh;
  BIT(is_fread_set);
  BIT(remote_append);
  BIT(list_only);
  BIT(prefer_ascii);
  BIT(http_fail_on_error);
  BIT(http_keep_sending_on_error);
  BIT(include_header);
  BIT(hide_progress);
  BIT(verbose);
  BIT(crlf);
  BIT(opt_no_body);
  BIT(no_signal);
  BIT(tcp_nodelay);
  BIT(ignorecl);
  BIT(reuse_forbid);
  BIT(reuse_fresh);
  BIT(get_filetime);
  BIT(tcp_keepalive);
  BIT(tcp_fastopen);
  BIT(ssl_enable_alpn);
  BIT(path_as_is);
  BIT(pipewait);
  BIT(suppress_connect_headers);
  BIT(sasl_ir);
  BIT(http_te_skip);
  BIT(http_ce_skip);
  BIT(disallow_username_in_url);
  BIT(quick_exit);
};

struct auth { BIT(iestyle); };
struct UrlState {
  char *buffer;
  char *ulbuf;
  struct auth authhost;
  struct curl_slist *resolve;
  char *url;
  BIT(url_alloc);
};
struct Curl_hash { int dummy; };
struct Curl_dns { struct Curl_hash *hostcache; int hostcachetype; };
struct Progress { int flags; BIT(callback); };
struct ConnSsl { BIT(verifypeer); BIT(verifyhost); BIT(verifystatus); };
struct connectdata { struct ConnSsl ssl_config; };
struct Curl_share {
  unsigned int specifier;
  unsigned int dirty;
  struct Curl_hash hostcache;
};
struct Curl_easy {
  struct Curl_dns dns;
  struct connectdata *conn;
  struct Curl_share *share;
  struct UserDefined set;
  struct UrlState state;
  struct Progress progress;
};

#define HCACHE_NONE 0
#define HCACHE_SHARED 2
#define PGRS_HIDE (1<<4)
#define CURL_LOCK_DATA_SHARE 1
#define CURL_LOCK_DATA_DNS 3
#define CURL_LOCK_ACCESS_SINGLE 2
#define CURLPROTO_ALL (~0)
#define SSLSUPP_TLS13_CIPHERSUITES (1<<5)
#define CURLAUTH_NONE ((unsigned long)0)
#define CURLAUTH_BASIC (((unsigned long)1)<<0)
#define CURLAUTH_DIGEST (((unsigned long)1)<<1)
#define CURLAUTH_NEGOTIATE (((unsigned long)1)<<2)
#define CURLAUTH_NTLM (((unsigned long)1)<<3)
#define CURLAUTH_DIGEST_IE (((unsigned long)1)<<4)
#define CURLAUTH_NTLM_WB (((unsigned long)1)<<5)
#define CURLAUTH_BEARER (((unsigned long)1)<<6)
#define CURLAUTH_AWS_SIGV4 (((unsigned long)1)<<7)
#define CURLAUTH_ONLY (((unsigned long)1)<<31)
#define CURLGSSAPI_DELEGATION_POLICY_FLAG (1<<0)
#define CURLGSSAPI_DELEGATION_FLAG (1<<1)
#define CURL_IPRESOLVE_WHATEVER 0
#define CURL_IPRESOLVE_V4 1
#define CURL_IPRESOLVE_V6 2
#define CURL_TIMECOND_NONE 0
#define CURL_TIMECOND_LAST 4
#define HTTPREQ_GET 0
#define HTTPREQ_PUT 3
#define HTTPREQ_CUSTOM 6
#define HTTPREQ_HEAD 5
#define READBUFFER_SIZE 16384
#define READBUFFER_MAX (512*1024)
#define READBUFFER_MIN 1024
#define UPLOADBUFFER_DEFAULT 65536
#define UPLOADBUFFER_MAX (2*1024*1024)
#define UPLOADBUFFER_MIN 16384
#define CURL_DEFAULT_PROXY_PORT 1080
#define CURLEASY_MAGIC_NUMBER 0xc0dedbadU
#define GOOD_EASY_HANDLE(x) ((x) != NULL)
#define GOOD_SHARE_HANDLE(x) ((x) != NULL)
#define CURL_LIST_ONLY_PROTOCOL 1

void Curl_cfree(void *p);
#define free(p) Curl_cfree(p)
#define Curl_safefree(ptr) do { free((ptr)); (ptr) = NULL;} while(0)

struct Curl_handler { const char *scheme; curl_prot_t protocol; };
#ifdef DEB_U
const struct Curl_handler *Curl_getn_scheme_handler(const char *scheme, size_t len);
#else
const struct Curl_handler *Curl_builtin_scheme(const char *scheme, size_t len);
#endif
int curl_strequal(const char *s1, const char *s2);
char *strchr(const char *s, int c);
size_t strlen(const char *s);
CURLcode Curl_setstropt(char **charp, const char *s);
CURLcode Curl_setblobopt(struct curl_blob **blobp, const struct curl_blob *blob);
CURLcode setstropt_userpwd(char *option, char **userp, char **passwdp);
bool Curl_ssl_supports(struct Curl_easy *data, int option);
bool Curl_ssl_cert_status_request(void);
bool Curl_ssl_false_start(struct Curl_easy *data);
CURLcode Curl_ssl_set_engine(struct Curl_easy *data, const char *engine);
CURLcode Curl_ssl_set_engine_default(struct Curl_easy *data);
void Curl_ssl_conn_config_update(struct Curl_easy *data, bool for_proxy);
void Curl_share_lock(struct Curl_easy *data, int type, int access);
void Curl_share_unlock(struct Curl_easy *data, int type);
CURLcode Curl_data_priority_add_child(struct Curl_easy *parent, struct Curl_easy *child, bool exclusive);
unsigned short curlx_sltous(long slnum);
void infof(struct Curl_easy *data, const char *fmt, ...);
