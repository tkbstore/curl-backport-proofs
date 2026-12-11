/*
 * CVE-2023-28319 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2023-28319.md）の翻訳単位の前置き。4つの翻訳単位で共通。
 *
 * 出典: input/（auto/build.py の出力）。U1 上流 8e21b1a05f、U0 上流 5d36bdf490、D1・D0 は curl-7_88_1 に Debian の series を当てたもの
 * ビルドの構成: LIBSSH2_HOSTKEY_HASH_SHA256 を定義する（libssh2 1.9.0 以降。bookworm の libssh2 1.10.0 も定義する）、
 *   CURL_DISABLE_VERBOSE_STRINGS を定義する（infof は何もしない文）。DEBUGBUILD・CURLDEBUG は定義しない
 * - 構造体は、対象の関数が触るフィールドだけに減らした（lib/urldata.h・lib/vssh/ssh.h）
 *     struct ssh_conn      ssh_session、actualcode
 *     struct connectdata   proto.sshc（lib/urldata.h では union。メンバを sshc の1つに減らしたので、同じ配置の struct にした）
 *     struct UserDefined   str[]、ssh_hostkeyfunc、ssh_hostkeyfunc_userp
 *     struct Curl_easy     conn、set
 *   enum dupstring は、関数が使う2つの添字だけにした（STRING_SSH_HOST_PUBLIC_KEY_MD5 0、STRING_SSH_HOST_PUBLIC_KEY_SHA256 1）
 * - マクロの展開: lib/curl_setup_once.h（Curl_nop_stmt・true・false）、lib/curl_log.h（infof、CURL_DISABLE_VERBOSE_STRINGS の版）、
 *   lib/curl_memory.h（free は Curl_cfree。curl では大域の関数ポインタだが、関数として宣言する。CVE-2026-3805 の件と同じ）、
 *   lib/curl_printf.h（msnprintf は curl_msnprintf）、lib/strcase.h（strcasecompare は Curl_strcasecompare）、
 *   include/curl/curl.h（CURLE_*・CURLKHMATCH_OK）、libssh2.h（LIBSSH2_HOSTKEY_HASH_*）
 * - failf: lib/sendf.h では `#define failf Curl_failf`（可変長引数の関数）。Clight の呼び出しの規則は宣言の型の並びと
 *   引数の数が合わないと進めない（CVE-2023-27533 の件と同じ道具の限界）。この関数の failf の呼び出しは引数2つと4つなので、
 *   引数の数で Curl_failf2・Curl_failf4 に振り分けるマクロにした（固定の引数の関数として宣言する）
 * - msnprintf も可変長引数。呼び出しはどれも引数4つなので、固定の4引数で宣言した（CVE-2023-27533 の件と同じ）
 * - state: lib/vssh/libssh2.c の static 関数（DEBUGBUILD でない版）。切り出しの対象でないので extern にした。
 *   SSH_SESSION_FREE の値 58 は lib/vssh/ssh.h の enum の並び（SSH_STOP 0 から数えた位置。state の names[] と同じ並び）
 * - convert_ssh2_keytype・ssh_knownhost: lib/vssh/libssh2.c の static 関数。extern にした
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
#define NULL ((void *)0)
#define TRUE 1
#define true 1
#define false 0
#define FALSE 0
#define Curl_nop_stmt do { } while(0)
#define infof(...) Curl_nop_stmt
#define DEBUGF(x) do { } while(0)
#define DEBUGASSERT(x) do { } while(0)
#define LIBSSH2_HOSTKEY_HASH_SHA256 3
#define LIBSSH2_HOSTKEY_HASH_MD5 1

typedef _Bool bool;
typedef unsigned long size_t;

typedef enum {
  CURLE_OK = 0,
  CURLE_PEER_FAILED_VERIFICATION = 60
} CURLcode;

#define CURLKHMATCH_OK 0

typedef int sshstate;
#define SSH_SESSION_FREE 58

typedef struct _LIBSSH2_SESSION LIBSSH2_SESSION;

enum dupstring {
  STRING_SSH_HOST_PUBLIC_KEY_MD5,
  STRING_SSH_HOST_PUBLIC_KEY_SHA256,
  STRING_LAST
};

typedef int (*curl_sshhostkeycallback) (void *clientp, int keytype, const char *key, size_t keylen);

struct ssh_conn {
  LIBSSH2_SESSION *ssh_session;
  CURLcode actualcode;
};

struct connectdata {
  struct {
    struct ssh_conn sshc;
  } proto;
};

struct UserDefined {
  char *str[STRING_LAST];
  curl_sshhostkeycallback ssh_hostkeyfunc;
  void *ssh_hostkeyfunc_userp;
};

struct Curl_easy {
  struct connectdata *conn;
  struct UserDefined set;
};

const char *libssh2_hostkey_hash(LIBSSH2_SESSION *session, int hash_type);
const char *libssh2_session_hostkey(LIBSSH2_SESSION *session, size_t *len, int *type);
CURLcode Curl_base64_encode(const char *inputbuff, size_t insize, char **outptr, size_t *outlen);
int strncmp(const char *s1, const char *s2, size_t n);
void Curl_cfree(void *ptr);
#define free(ptr) Curl_cfree(ptr)

void Curl_failf2(struct Curl_easy *data, const char *fmt);
void Curl_failf4(struct Curl_easy *data, const char *fmt, const char *a1, const char *a2);
#define FAILF_PICK(_1, _2, _3, _4, NAME, ...) NAME
#define failf(...) FAILF_PICK(__VA_ARGS__, Curl_failf4, Curl_failf3, Curl_failf2, Curl_failf1)(__VA_ARGS__)

int curl_msnprintf(char *buffer, size_t maxlength, const char *format, int a1);
#define msnprintf curl_msnprintf
int Curl_strcasecompare(const char *first, const char *second);
#define strcasecompare(a,b) Curl_strcasecompare(a,b)

void state(struct Curl_easy *data, sshstate nowstate);
int convert_ssh2_keytype(int sshkeytype);
CURLcode ssh_knownhost(struct Curl_easy *data);
void Curl_set_in_callback(struct Curl_easy *data, bool value);
