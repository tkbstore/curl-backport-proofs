/*
 * CVE-2023-27536 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2023-27536.md）の翻訳単位の前置き。4つの翻訳単位で共通。
 *
 * 出典: input/（auto/build.py の出力）。U1 上流 cb49e67303、U0 上流 b725fe1944、D1・D0 は curl-7_88_1 に Debian の series を当てたもの
 * ビルドの構成: CURL_DISABLE_PROXY・CURL_DISABLE_VERBOSE_STRINGS を定義する。USE_NTLM・USE_UNIX_SOCKETS・USE_NGHTTP2・USE_SSH・
 *   CURLDEBUG・DEBUGBUILD は定義しない。CURL_DISABLE_FTP は定義しない
 * - 構造体は、対象の関数（この構成で残る部分）が触るフィールドだけに減らした（lib/urldata.h・lib/llist.h・lib/conncache.h）
 *     struct Curl_llist_element  ptr、prev、next
 *     struct Curl_llist          head、tail、size
 *     struct Curl_handler        scheme、protocol、flags
 *     struct ConnectBits         close、conn_to_host、conn_to_port、tls_upgraded（BIT は lib/curl_setup_once.h のとおり unsigned int の1ビット）
 *     struct hostname            name
 *     struct ssl_primary_config  関数は番地を渡すだけなので、メンバ1つ
 *     struct ftp_conn            account、alternative_to_user、use_ssl、ccc（D の FTP の照合）
 *     struct connectdata         handler、bits、easyq、localdev、user、passwd、sasl_authzid、oauth_bearer、host、conn_to_host、
 *                                ssl_config、proto.ftpc、connection_id、primary_ip、remote_port、conn_to_port、localportrange、
 *                                localport、ip_version、httpversion、connect_only、gssapi_delegation（修正後だけ。最後に置く）
 *     struct connectbundle       multiuse、conn_list
 *     struct Curl_easy           multi、share、set.ipver、set.pipewait、state.conn_cache、state.httpwant
 *   connectdata の proto は lib/urldata.h では union。メンバを ftpc の1つに減らしたので、同じ配置の struct にした
 * - マクロの展開: lib/curl_setup_once.h（TRUE・FALSE・BIT・Curl_nop_stmt）、lib/curl_log.h（infof、CURL_DISABLE_VERBOSE_STRINGS の版）、
 *   lib/urldata.h（PROTO_FAMILY_*・PROTOPT_*・FIRSTSOCKET・CONN_INUSE・CURLPROTO_WS・CURLPROTO_WSS）、lib/conncache.h（BUNDLE_*・
 *   CONNCACHE_UNLOCK の CURLDEBUG でない版）、lib/strcase.h（strcasecompare）、include/curl/curl.h（CURLPROTO_*・
 *   CURL_IPRESOLVE_WHATEVER・CURL_HTTP_VERSION_*・CURL_LOCK_DATA_CONNECT）
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）。IsMultiplexingPossible・extract_if_dead・
 *   get_protocol_family・ssh_config_matches は lib/url.c の static 関数だが、切り出しの対象でないので extern にした。
 *   strcmp は string.h の宣言。Curl_resolver_asynch は関数として宣言する（同期の resolver では lib/asyn.h のマクロ 0）
 */
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define Curl_nop_stmt do { } while(0)
#define infof(...) Curl_nop_stmt
#define DEBUGF(x) do { } while(0)
#define DEBUGASSERT(x) do { } while(0)
#define CURL_DISABLE_PROXY 1

typedef _Bool bool;
typedef unsigned long size_t;
typedef unsigned int bit;
#define BIT(x) bit x:1
typedef unsigned int curl_prot_t;

#define CURLPROTO_HTTP   (1<<0)
#define CURLPROTO_HTTPS  (1<<1)
#define CURLPROTO_FTP    (1<<2)
#define CURLPROTO_FTPS   (1<<3)
#define CURLPROTO_SCP    (1<<4)
#define CURLPROTO_SFTP   (1<<5)
#define CURLPROTO_WS     (1<<30)
#define CURLPROTO_WSS    ((curl_prot_t)1<<31)
#define PROTO_FAMILY_HTTP (CURLPROTO_HTTP|CURLPROTO_HTTPS|CURLPROTO_WS| \
                           CURLPROTO_WSS)
#define PROTO_FAMILY_FTP  (CURLPROTO_FTP|CURLPROTO_FTPS)
#define PROTO_FAMILY_SSH  (CURLPROTO_SCP|CURLPROTO_SFTP)
#define PROTOPT_SSL (1<<0)
#define PROTOPT_CREDSPERREQUEST (1<<7)
#define FIRSTSOCKET 0
#define CURL_IPRESOLVE_WHATEVER 0
#define CURL_HTTP_VERSION_2_0 3
#define CURL_HTTP_VERSION_3 30
#define CURL_LOCK_DATA_CONNECT 5
#define BUNDLE_NO_MULTIUSE -1
#define BUNDLE_UNKNOWN     0
#define BUNDLE_MULTIPLEX   2
#define CONN_INUSE(c) ((c)->easyq.size)
#define CONNCACHE_UNLOCK(x) if((x)->share)              \
    Curl_share_unlock((x), CURL_LOCK_DATA_CONNECT)
#define strcasecompare(a,b) curl_strequal(a,b)

struct Curl_llist_element {
  void *ptr;
  struct Curl_llist_element *prev;
  struct Curl_llist_element *next;
};

struct Curl_llist {
  struct Curl_llist_element *head;
  struct Curl_llist_element *tail;
  size_t size;
};

struct Curl_handler {
  const char *scheme;
  curl_prot_t protocol;
  unsigned int flags;
};

struct ConnectBits {
  BIT(close);
  BIT(conn_to_host);
  BIT(conn_to_port);
  BIT(tls_upgraded);
};

struct hostname {
  char *name;
};

struct ssl_primary_config {
  char *CApath;
};

struct ftp_conn {
  char *account;
  char *alternative_to_user;
  unsigned char use_ssl;
  unsigned char ccc;
};

struct connectdata_proto {
  struct ftp_conn ftpc;
};

struct connectdata {
  const struct Curl_handler *handler;
  struct ConnectBits bits;
  struct Curl_llist easyq;
  char *localdev;
  char *user;
  char *passwd;
  char *sasl_authzid;
  char *oauth_bearer;
  struct hostname host;
  struct hostname conn_to_host;
  struct ssl_primary_config ssl_config;
  struct connectdata_proto proto;
  long connection_id;
  char primary_ip[46];
  int remote_port;
  int conn_to_port;
  unsigned short localportrange;
  unsigned short localport;
  unsigned char ip_version;
  unsigned char httpversion;
  unsigned char connect_only;
#ifdef DEBBW_AFTER
  unsigned char gssapi_delegation;
#endif
};

struct connectbundle {
  int multiuse;
  struct Curl_llist conn_list;
};

struct conncache;
struct Curl_multi;
struct Curl_share;

struct UserDefined {
  unsigned char ipver;
  BIT(pipewait);
};

struct UrlState {
  struct conncache *conn_cache;
  unsigned char httpwant;
};

struct Curl_easy {
  struct Curl_multi *multi;
  struct Curl_share *share;
  struct UserDefined set;
  struct UrlState state;
};

extern bool IsMultiplexingPossible(const struct Curl_easy *handle,
                                   const struct connectdata *conn);
extern struct connectbundle *
Curl_conncache_find_bundle(struct Curl_easy *data, struct connectdata *conn,
                           struct conncache *connc);
extern bool Curl_multiplex_wanted(const struct Curl_multi *multi);
extern bool extract_if_dead(struct connectdata *conn, struct Curl_easy *data);
extern void Curl_disconnect(struct Curl_easy *data, struct connectdata *conn,
                            bool dead_connection);
extern int Curl_resolver_asynch(void);
extern bool Curl_conn_is_connected(struct connectdata *conn, int sockindex);
extern curl_prot_t get_protocol_family(const struct Curl_handler *h);
extern bool ssh_config_matches(struct connectdata *one,
                               struct connectdata *two);
extern int strcmp(const char *s1, const char *s2);
extern int Curl_timestrcmp(const char *first, const char *second);
extern int curl_strequal(const char *s1, const char *s2);
extern bool Curl_ssl_config_matches(struct ssl_primary_config *data,
                                    struct ssl_primary_config *needle);
extern void Curl_attach_connection(struct Curl_easy *data,
                                   struct connectdata *conn);
extern int Curl_share_unlock(struct Curl_easy *data, int type);
