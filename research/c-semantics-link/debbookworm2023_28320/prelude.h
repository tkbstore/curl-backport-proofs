/*
 * CVE-2023-28320 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2023-28320.md）の翻訳単位の前置き。4つの翻訳単位で共通。
 *
 * 出典: input/（auto/build.py の出力）。U1 上流 13718030ad、U0 上流 91b53efa4b、D1・D0 は curl-7_88_1 に Debian の series を当てたもの
 * ビルドの構成: CURLRES_SYNCH・HAVE_ALARM・SIGALRM・HAVE_SIGSETJMP・HAVE_SIGACTION・SA_RESTART・GLOBAL_INIT_IS_THREADSAFE を定義する
 *   （USE_ALARM_TIMEOUT が4つとも定義される構成）。DEBUGBUILD・CURLDEBUG は定義しない
 * - USE_ALARM_TIMEOUT: lib/hostip.c の冒頭の #if を、この構成で評価した結果を直接定義した（4つとも定義される）
 * - 構造体は、対象の関数が触るフィールドだけに減らした（lib/urldata.h・lib/timeval.h）
 *     struct UserDefined   no_signal（lib/urldata.h では BIT(no_signal)。ビットフィールドのまま置いた）
 *     struct connectdata   created
 *     struct Curl_easy     conn、set
 *     struct curltime      tv_sec、tv_usec（lib/timeval.h のまま）
 *   struct sigaction は sa_handler・sa_flags だけにした（glibc の struct sigaction の欄のうち関数が触るもの）。
 *   sigjmp_buf は glibc と同じく struct __jmp_buf_tag の要素1つの配列。struct の中身は 8 バイトの欄1つに減らした（関数は中身を触らない）
 * - 大域変数 curl_jmpenv・curl_jmpenv_lock: lib/hostip.c の関数の外の定義（U0・D0 は curl_jmpenv だけ、U1・D1 は両方）を写した
 * - curl_simple_lock（lib/easy_lock.h）: C11 の atomic_int の版。int にした。curl_simple_lock_lock・curl_simple_lock_unlock は
 *   lib/easy_lock.h の static inline 関数（atomic_exchange の待ちのループと atomic_store）。input/ に easy_lock.h は無く、
 *   原子操作は Clight に無いので extern にした（仕様は Lean で仮定する）
 * - sigsetjmp・siglongjmp: glibc では sigsetjmp は __sigsetjmp のマクロ。extern の関数 __sigsetjmp・siglongjmp にした。
 *   sigsetjmp が2回戻ることは、Lean の仕様で戻り値を任意にして表す
 * - マクロの展開: TRUE・FALSE、CURLRESOLV_*（lib/hostip.h の enum resolve_t）、LONG_MAX、SIGALRM 14・SA_RESTART 0x10000000（glibc の値）、
 *   infof（CURL_DISABLE_VERBOSE_STRINGS の版。何もしない文）
 * - failf: 可変長引数の Curl_failf。引数の数で Curl_failf2・Curl_failf3 に振り分けるマクロにした（CVE-2023-28319 の件と同じ）
 * - **struct の値渡し**: Curl_now() は struct curltime を値で返し、Curl_timediff は値で受け取る。clightgen は -fstruct-passing なしでは
 *   受け付けないので、`Curl_now()` を `(*Curl_now_p())`、`Curl_timediff(a,b)` を `Curl_timediff_p(&(a),&(b))` に展開するマクロにした
 *   （どちらもこの件の場面では通らない枝。prev_alarm が 0 でないときだけ）
 * - **volatile を外した**（`#define volatile`）: 関数の局所変数 keep_copysig・timeout・prev_alarm は、siglongjmp で戻ったときの値を
 *   保つために volatile にしてある。clightgen は volatile の読み書きを EF_vload・EF_vstore の組み込みにするが、CCLib には
 *   その文の規則が無い。CompCert の意味論では、大域の volatile 変数でないブロックへの volatile の読み書きは普通の読み書きと同じで、
 *   この件では sigsetjmp を「戻り値を返す関数」として扱い siglongjmp による戻りを実行しないので、外しても実行は変わらない
 *   （外すと3つは一時変数になる）
 * - 呼ばれる側の関数は extern の宣言（仕様は Lean 側で定理の仮定として与える）
 */
#define volatile
#define NULL ((void *)0)
#define TRUE 1
#define FALSE 0
#define Curl_nop_stmt do { } while(0)
#define infof(...) Curl_nop_stmt
#define LONG_MAX 0x7fffffffffffffffL
#define SIGALRM 14
#define SA_RESTART 0x10000000
#define USE_ALARM_TIMEOUT 1
#define HAVE_SIGACTION 1

typedef _Bool bool;
typedef long timediff_t;
typedef long time_t;
typedef unsigned int curl_bit;
#define BIT(x) curl_bit x:1

enum resolve_t {
  CURLRESOLV_TIMEDOUT = -2,
  CURLRESOLV_ERROR    = -1,
  CURLRESOLV_RESOLVED =  0,
  CURLRESOLV_PENDING  =  1
};

struct curltime {
  time_t tv_sec;
  int tv_usec;
};

struct UserDefined {
  BIT(no_signal);
};

struct connectdata {
  struct curltime created;
};

struct Curl_easy {
  struct connectdata *conn;
  struct UserDefined set;
};

struct Curl_dns_entry;

typedef void (*__sighandler_t)(int);
struct sigaction {
  __sighandler_t sa_handler;
  int sa_flags;
};

struct __jmp_buf_tag { long __jb; };
typedef struct __jmp_buf_tag sigjmp_buf[1];

sigjmp_buf curl_jmpenv;
#ifdef DEBBW_AFTER
typedef int curl_simple_lock;
curl_simple_lock curl_jmpenv_lock;
void curl_simple_lock_lock(curl_simple_lock *lock);
void curl_simple_lock_unlock(curl_simple_lock *lock);
#endif

int __sigsetjmp(struct __jmp_buf_tag *env, int savemask);
#define sigsetjmp(env, savemask) __sigsetjmp(env, savemask)
void siglongjmp(struct __jmp_buf_tag *env, int val);
int sigaction(int sig, const struct sigaction *act, struct sigaction *oact);
unsigned int alarm(unsigned int seconds);
unsigned int curlx_sltoui(long slnum);

enum resolve_t Curl_resolv(struct Curl_easy *data, const char *hostname, int port,
                           bool allowDOH, struct Curl_dns_entry **dnsentry);

void Curl_failf2(struct Curl_easy *data, const char *fmt);
void Curl_failf3(struct Curl_easy *data, const char *fmt, long a1);
#define FAILF_PICK(_1, _2, _3, NAME, ...) NAME
#define failf(...) FAILF_PICK(__VA_ARGS__, Curl_failf3, Curl_failf2, Curl_failf1)(__VA_ARGS__)

struct curltime *Curl_now_p(void);
timediff_t Curl_timediff_p(struct curltime *newer, struct curltime *older);
#define Curl_now() (*Curl_now_p())
#define Curl_timediff(a, b) Curl_timediff_p(&(a), &(b))
