import Clightdefs
open CC

namespace DebBookworm2023_46218_d1

namespace Info
  def version : String := "3.17"
  def build_number : String := ""
  def build_tag : String := ""
  def build_branch : String := ""
  def arch : String := "aarch64"
  def model : String := "default"
  def abi : String := "apple"
  def bitsize : Nat := 64
  def big_endian : Bool := false
  def source_file : String := "debbookworm2023_46218_d1.c"
  def normalized : Bool := true
end Info

def _Cookie : Ident := identOfString "Cookie"
def _CookieInfo : Ident := identOfString "CookieInfo"
def _Curl_cookie_add : Ident := identOfString "Curl_cookie_add"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_getdate_capped : Ident := identOfString "Curl_getdate_capped"
def _Curl_host_is_ipnum : Ident := identOfString "Curl_host_is_ipnum"
def _Curl_psl_release : Ident := identOfString "Curl_psl_release"
def _Curl_psl_use : Ident := identOfString "Curl_psl_use"
def _Curl_strntolower : Ident := identOfString "Curl_strntolower"
def _SingleRequest : Ident := identOfString "SingleRequest"
def ___builtin_annot : Ident := identOfString "__builtin_annot"
def ___builtin_annot_intval : Ident := identOfString "__builtin_annot_intval"
def ___builtin_bswap : Ident := identOfString "__builtin_bswap"
def ___builtin_bswap16 : Ident := identOfString "__builtin_bswap16"
def ___builtin_bswap32 : Ident := identOfString "__builtin_bswap32"
def ___builtin_bswap64 : Ident := identOfString "__builtin_bswap64"
def ___builtin_cls : Ident := identOfString "__builtin_cls"
def ___builtin_clsl : Ident := identOfString "__builtin_clsl"
def ___builtin_clsll : Ident := identOfString "__builtin_clsll"
def ___builtin_clz : Ident := identOfString "__builtin_clz"
def ___builtin_clzl : Ident := identOfString "__builtin_clzl"
def ___builtin_clzll : Ident := identOfString "__builtin_clzll"
def ___builtin_ctz : Ident := identOfString "__builtin_ctz"
def ___builtin_ctzl : Ident := identOfString "__builtin_ctzl"
def ___builtin_ctzll : Ident := identOfString "__builtin_ctzll"
def ___builtin_debug : Ident := identOfString "__builtin_debug"
def ___builtin_expect : Ident := identOfString "__builtin_expect"
def ___builtin_fabs : Ident := identOfString "__builtin_fabs"
def ___builtin_fabsf : Ident := identOfString "__builtin_fabsf"
def ___builtin_fmadd : Ident := identOfString "__builtin_fmadd"
def ___builtin_fmax : Ident := identOfString "__builtin_fmax"
def ___builtin_fmin : Ident := identOfString "__builtin_fmin"
def ___builtin_fmsub : Ident := identOfString "__builtin_fmsub"
def ___builtin_fnmadd : Ident := identOfString "__builtin_fnmadd"
def ___builtin_fnmsub : Ident := identOfString "__builtin_fnmsub"
def ___builtin_fsqrt : Ident := identOfString "__builtin_fsqrt"
def ___builtin_membar : Ident := identOfString "__builtin_membar"
def ___builtin_memcpy_aligned : Ident := identOfString "__builtin_memcpy_aligned"
def ___builtin_sel : Ident := identOfString "__builtin_sel"
def ___builtin_sqrt : Ident := identOfString "__builtin_sqrt"
def ___builtin_unreachable : Ident := identOfString "__builtin_unreachable"
def ___builtin_va_arg : Ident := identOfString "__builtin_va_arg"
def ___builtin_va_copy : Ident := identOfString "__builtin_va_copy"
def ___builtin_va_end : Ident := identOfString "__builtin_va_end"
def ___builtin_va_start : Ident := identOfString "__builtin_va_start"
def ___compcert_i64_dtos : Ident := identOfString "__compcert_i64_dtos"
def ___compcert_i64_dtou : Ident := identOfString "__compcert_i64_dtou"
def ___compcert_i64_sar : Ident := identOfString "__compcert_i64_sar"
def ___compcert_i64_sdiv : Ident := identOfString "__compcert_i64_sdiv"
def ___compcert_i64_shl : Ident := identOfString "__compcert_i64_shl"
def ___compcert_i64_shr : Ident := identOfString "__compcert_i64_shr"
def ___compcert_i64_smod : Ident := identOfString "__compcert_i64_smod"
def ___compcert_i64_smulh : Ident := identOfString "__compcert_i64_smulh"
def ___compcert_i64_stod : Ident := identOfString "__compcert_i64_stod"
def ___compcert_i64_stof : Ident := identOfString "__compcert_i64_stof"
def ___compcert_i64_udiv : Ident := identOfString "__compcert_i64_udiv"
def ___compcert_i64_umod : Ident := identOfString "__compcert_i64_umod"
def ___compcert_i64_umulh : Ident := identOfString "__compcert_i64_umulh"
def ___compcert_i64_utod : Ident := identOfString "__compcert_i64_utod"
def ___compcert_i64_utof : Ident := identOfString "__compcert_i64_utof"
def ___compcert_va_composite : Ident := identOfString "__compcert_va_composite"
def ___compcert_va_float64 : Ident := identOfString "__compcert_va_float64"
def ___compcert_va_int32 : Ident := identOfString "__compcert_va_int32"
def ___compcert_va_int64 : Ident := identOfString "__compcert_va_int64"
def ___stringlit_1 : Ident := identOfString "__stringlit_1"
def ___stringlit_10 : Ident := identOfString "__stringlit_10"
def ___stringlit_11 : Ident := identOfString "__stringlit_11"
def ___stringlit_12 : Ident := identOfString "__stringlit_12"
def ___stringlit_13 : Ident := identOfString "__stringlit_13"
def ___stringlit_14 : Ident := identOfString "__stringlit_14"
def ___stringlit_15 : Ident := identOfString "__stringlit_15"
def ___stringlit_16 : Ident := identOfString "__stringlit_16"
def ___stringlit_2 : Ident := identOfString "__stringlit_2"
def ___stringlit_3 : Ident := identOfString "__stringlit_3"
def ___stringlit_4 : Ident := identOfString "__stringlit_4"
def ___stringlit_5 : Ident := identOfString "__stringlit_5"
def ___stringlit_6 : Ident := identOfString "__stringlit_6"
def ___stringlit_7 : Ident := identOfString "__stringlit_7"
def ___stringlit_8 : Ident := identOfString "__stringlit_8"
def ___stringlit_9 : Ident := identOfString "__stringlit_9"
def _acceptable : Ident := identOfString "acceptable"
def _bad_domain : Ident := identOfString "bad_domain"
def _badcookie : Ident := identOfString "badcookie"
def _c : Ident := identOfString "c"
def _calloc : Ident := identOfString "calloc"
def _clen : Ident := identOfString "clen"
def _clist : Ident := identOfString "clist"
def _cllen : Ident := identOfString "cllen"
def _co : Ident := identOfString "co"
def _cookiehash : Ident := identOfString "cookiehash"
def _cookies : Ident := identOfString "cookies"
def _creationtime : Ident := identOfString "creationtime"
def _curl_strequal : Ident := identOfString "curl_strequal"
def _curl_strnequal : Ident := identOfString "curl_strnequal"
def _curlx_strtoofft : Ident := identOfString "curlx_strtoofft"
def _data : Ident := identOfString "data"
def _dlen : Ident := identOfString "dlen"
def _domain : Ident := identOfString "domain"
def _done : Ident := identOfString "done"
def _endofn : Ident := identOfString "endofn"
def _endslash : Ident := identOfString "endslash"
def _expires : Ident := identOfString "expires"
def _expirestr : Ident := identOfString "expirestr"
def _fields : Ident := identOfString "fields"
def _firstptr : Ident := identOfString "firstptr"
def _free : Ident := identOfString "free"
def _freecookie : Ident := identOfString "freecookie"
def _httpheader : Ident := identOfString "httpheader"
def _httponly : Ident := identOfString "httponly"
def _invalid_octets : Ident := identOfString "invalid_octets"
def _is_ip : Ident := identOfString "is_ip"
def _lastc : Ident := identOfString "lastc"
def _lastct : Ident := identOfString "lastct"
def _lcase : Ident := identOfString "lcase"
def _lcookie : Ident := identOfString "lcookie"
def _len : Ident := identOfString "len"
def _linelength : Ident := identOfString "linelength"
def _lineptr : Ident := identOfString "lineptr"
def _livecookie : Ident := identOfString "livecookie"
def _main : Ident := identOfString "main"
def _malloc : Ident := identOfString "malloc"
def _matching_domains : Ident := identOfString "matching_domains"
def _maxage : Ident := identOfString "maxage"
def _memcpy : Ident := identOfString "memcpy"
def _memrchr : Ident := identOfString "memrchr"
def _myhash : Ident := identOfString "myhash"
def _name : Ident := identOfString "name"
def _newsession : Ident := identOfString "newsession"
def _next : Ident := identOfString "next"
def _next_expiration : Ident := identOfString "next_expiration"
def _nlen : Ident := identOfString "nlen"
def _noexpire : Ident := identOfString "noexpire"
def _now : Ident := identOfString "now"
def _numcookies : Ident := identOfString "numcookies"
def _offt : Ident := identOfString "offt"
def _path : Ident := identOfString "path"
def _pathlen : Ident := identOfString "pathlen"
def _prefix : Ident := identOfString "prefix"
def _psl : Ident := identOfString "psl"
def _psl_ctx_st : Ident := identOfString "psl_ctx_st"
def _psl_is_cookie_domain_acceptable : Ident := identOfString "psl_is_cookie_domain_acceptable"
def _ptr : Ident := identOfString "ptr"
def _ptr__1 : Ident := identOfString "ptr__1"
def _queryp : Ident := identOfString "queryp"
def _remove_expired : Ident := identOfString "remove_expired"
def _replace_clist : Ident := identOfString "replace_clist"
def _replace_co : Ident := identOfString "replace_co"
def _replace_old : Ident := identOfString "replace_old"
def _req : Ident := identOfString "req"
def _running : Ident := identOfString "running"
def _sanitize_cookie_path : Ident := identOfString "sanitize_cookie_path"
def _secure : Ident := identOfString "secure"
def _semiptr : Ident := identOfString "semiptr"
def _sep : Ident := identOfString "sep"
def _sep__1 : Ident := identOfString "sep__1"
def _setcookies : Ident := identOfString "setcookies"
def _spath : Ident := identOfString "spath"
def _sscanf : Ident := identOfString "sscanf"
def _strchr : Ident := identOfString "strchr"
def _strcmp : Ident := identOfString "strcmp"
def _strdup : Ident := identOfString "strdup"
def _strlen : Ident := identOfString "strlen"
def _strncmp : Ident := identOfString "strncmp"
def _strrchr : Ident := identOfString "strrchr"
def _strstore : Ident := identOfString "strstore"
def _strtok_r : Ident := identOfString "strtok_r"
def _tailmatch : Ident := identOfString "tailmatch"
def _time : Ident := identOfString "time"
def _tok_buf : Ident := identOfString "tok_buf"
def _value : Ident := identOfString "value"
def _what : Ident := identOfString "what"
def _whatptr : Ident := identOfString "whatptr"
def _t'1 : Ident := (Positive.ofNat 128)
def _t'10 : Ident := (Positive.ofNat 137)
def _t'100 : Ident := (Positive.ofNat 227)
def _t'101 : Ident := (Positive.ofNat 228)
def _t'102 : Ident := (Positive.ofNat 229)
def _t'103 : Ident := (Positive.ofNat 230)
def _t'104 : Ident := (Positive.ofNat 231)
def _t'105 : Ident := (Positive.ofNat 232)
def _t'106 : Ident := (Positive.ofNat 233)
def _t'107 : Ident := (Positive.ofNat 234)
def _t'108 : Ident := (Positive.ofNat 235)
def _t'109 : Ident := (Positive.ofNat 236)
def _t'11 : Ident := (Positive.ofNat 138)
def _t'110 : Ident := (Positive.ofNat 237)
def _t'111 : Ident := (Positive.ofNat 238)
def _t'112 : Ident := (Positive.ofNat 239)
def _t'113 : Ident := (Positive.ofNat 240)
def _t'114 : Ident := (Positive.ofNat 241)
def _t'115 : Ident := (Positive.ofNat 242)
def _t'116 : Ident := (Positive.ofNat 243)
def _t'117 : Ident := (Positive.ofNat 244)
def _t'118 : Ident := (Positive.ofNat 245)
def _t'119 : Ident := (Positive.ofNat 246)
def _t'12 : Ident := (Positive.ofNat 139)
def _t'120 : Ident := (Positive.ofNat 247)
def _t'121 : Ident := (Positive.ofNat 248)
def _t'122 : Ident := (Positive.ofNat 249)
def _t'123 : Ident := (Positive.ofNat 250)
def _t'124 : Ident := (Positive.ofNat 251)
def _t'125 : Ident := (Positive.ofNat 252)
def _t'126 : Ident := (Positive.ofNat 253)
def _t'127 : Ident := (Positive.ofNat 254)
def _t'128 : Ident := (Positive.ofNat 255)
def _t'129 : Ident := (Positive.ofNat 256)
def _t'13 : Ident := (Positive.ofNat 140)
def _t'130 : Ident := (Positive.ofNat 257)
def _t'131 : Ident := (Positive.ofNat 258)
def _t'132 : Ident := (Positive.ofNat 259)
def _t'133 : Ident := (Positive.ofNat 260)
def _t'134 : Ident := (Positive.ofNat 261)
def _t'135 : Ident := (Positive.ofNat 262)
def _t'136 : Ident := (Positive.ofNat 263)
def _t'137 : Ident := (Positive.ofNat 264)
def _t'138 : Ident := (Positive.ofNat 265)
def _t'139 : Ident := (Positive.ofNat 266)
def _t'14 : Ident := (Positive.ofNat 141)
def _t'140 : Ident := (Positive.ofNat 267)
def _t'141 : Ident := (Positive.ofNat 268)
def _t'142 : Ident := (Positive.ofNat 269)
def _t'143 : Ident := (Positive.ofNat 270)
def _t'144 : Ident := (Positive.ofNat 271)
def _t'145 : Ident := (Positive.ofNat 272)
def _t'146 : Ident := (Positive.ofNat 273)
def _t'147 : Ident := (Positive.ofNat 274)
def _t'148 : Ident := (Positive.ofNat 275)
def _t'149 : Ident := (Positive.ofNat 276)
def _t'15 : Ident := (Positive.ofNat 142)
def _t'150 : Ident := (Positive.ofNat 277)
def _t'151 : Ident := (Positive.ofNat 278)
def _t'152 : Ident := (Positive.ofNat 279)
def _t'153 : Ident := (Positive.ofNat 280)
def _t'154 : Ident := (Positive.ofNat 281)
def _t'155 : Ident := (Positive.ofNat 282)
def _t'156 : Ident := (Positive.ofNat 283)
def _t'157 : Ident := (Positive.ofNat 284)
def _t'158 : Ident := (Positive.ofNat 285)
def _t'159 : Ident := (Positive.ofNat 286)
def _t'16 : Ident := (Positive.ofNat 143)
def _t'160 : Ident := (Positive.ofNat 287)
def _t'161 : Ident := (Positive.ofNat 288)
def _t'162 : Ident := (Positive.ofNat 289)
def _t'163 : Ident := (Positive.ofNat 290)
def _t'164 : Ident := (Positive.ofNat 291)
def _t'165 : Ident := (Positive.ofNat 292)
def _t'166 : Ident := (Positive.ofNat 293)
def _t'167 : Ident := (Positive.ofNat 294)
def _t'168 : Ident := (Positive.ofNat 295)
def _t'169 : Ident := (Positive.ofNat 296)
def _t'17 : Ident := (Positive.ofNat 144)
def _t'170 : Ident := (Positive.ofNat 297)
def _t'171 : Ident := (Positive.ofNat 298)
def _t'172 : Ident := (Positive.ofNat 299)
def _t'173 : Ident := (Positive.ofNat 300)
def _t'174 : Ident := (Positive.ofNat 301)
def _t'175 : Ident := (Positive.ofNat 302)
def _t'176 : Ident := (Positive.ofNat 303)
def _t'177 : Ident := (Positive.ofNat 304)
def _t'178 : Ident := (Positive.ofNat 305)
def _t'179 : Ident := (Positive.ofNat 306)
def _t'18 : Ident := (Positive.ofNat 145)
def _t'180 : Ident := (Positive.ofNat 307)
def _t'181 : Ident := (Positive.ofNat 308)
def _t'182 : Ident := (Positive.ofNat 309)
def _t'183 : Ident := (Positive.ofNat 310)
def _t'184 : Ident := (Positive.ofNat 311)
def _t'185 : Ident := (Positive.ofNat 312)
def _t'186 : Ident := (Positive.ofNat 313)
def _t'187 : Ident := (Positive.ofNat 314)
def _t'188 : Ident := (Positive.ofNat 315)
def _t'189 : Ident := (Positive.ofNat 316)
def _t'19 : Ident := (Positive.ofNat 146)
def _t'190 : Ident := (Positive.ofNat 317)
def _t'191 : Ident := (Positive.ofNat 318)
def _t'192 : Ident := (Positive.ofNat 319)
def _t'193 : Ident := (Positive.ofNat 320)
def _t'194 : Ident := (Positive.ofNat 321)
def _t'195 : Ident := (Positive.ofNat 322)
def _t'196 : Ident := (Positive.ofNat 323)
def _t'197 : Ident := (Positive.ofNat 324)
def _t'198 : Ident := (Positive.ofNat 325)
def _t'199 : Ident := (Positive.ofNat 326)
def _t'2 : Ident := (Positive.ofNat 129)
def _t'20 : Ident := (Positive.ofNat 147)
def _t'200 : Ident := (Positive.ofNat 327)
def _t'201 : Ident := (Positive.ofNat 328)
def _t'202 : Ident := (Positive.ofNat 329)
def _t'203 : Ident := (Positive.ofNat 330)
def _t'204 : Ident := (Positive.ofNat 331)
def _t'205 : Ident := (Positive.ofNat 332)
def _t'206 : Ident := (Positive.ofNat 333)
def _t'207 : Ident := (Positive.ofNat 334)
def _t'208 : Ident := (Positive.ofNat 335)
def _t'209 : Ident := (Positive.ofNat 336)
def _t'21 : Ident := (Positive.ofNat 148)
def _t'210 : Ident := (Positive.ofNat 337)
def _t'211 : Ident := (Positive.ofNat 338)
def _t'212 : Ident := (Positive.ofNat 339)
def _t'213 : Ident := (Positive.ofNat 340)
def _t'214 : Ident := (Positive.ofNat 341)
def _t'215 : Ident := (Positive.ofNat 342)
def _t'216 : Ident := (Positive.ofNat 343)
def _t'217 : Ident := (Positive.ofNat 344)
def _t'218 : Ident := (Positive.ofNat 345)
def _t'219 : Ident := (Positive.ofNat 346)
def _t'22 : Ident := (Positive.ofNat 149)
def _t'220 : Ident := (Positive.ofNat 347)
def _t'221 : Ident := (Positive.ofNat 348)
def _t'222 : Ident := (Positive.ofNat 349)
def _t'223 : Ident := (Positive.ofNat 350)
def _t'224 : Ident := (Positive.ofNat 351)
def _t'225 : Ident := (Positive.ofNat 352)
def _t'226 : Ident := (Positive.ofNat 353)
def _t'227 : Ident := (Positive.ofNat 354)
def _t'228 : Ident := (Positive.ofNat 355)
def _t'229 : Ident := (Positive.ofNat 356)
def _t'23 : Ident := (Positive.ofNat 150)
def _t'230 : Ident := (Positive.ofNat 357)
def _t'231 : Ident := (Positive.ofNat 358)
def _t'232 : Ident := (Positive.ofNat 359)
def _t'233 : Ident := (Positive.ofNat 360)
def _t'234 : Ident := (Positive.ofNat 361)
def _t'235 : Ident := (Positive.ofNat 362)
def _t'236 : Ident := (Positive.ofNat 363)
def _t'237 : Ident := (Positive.ofNat 364)
def _t'238 : Ident := (Positive.ofNat 365)
def _t'239 : Ident := (Positive.ofNat 366)
def _t'24 : Ident := (Positive.ofNat 151)
def _t'240 : Ident := (Positive.ofNat 367)
def _t'241 : Ident := (Positive.ofNat 368)
def _t'242 : Ident := (Positive.ofNat 369)
def _t'243 : Ident := (Positive.ofNat 370)
def _t'244 : Ident := (Positive.ofNat 371)
def _t'245 : Ident := (Positive.ofNat 372)
def _t'246 : Ident := (Positive.ofNat 373)
def _t'247 : Ident := (Positive.ofNat 374)
def _t'248 : Ident := (Positive.ofNat 375)
def _t'249 : Ident := (Positive.ofNat 376)
def _t'25 : Ident := (Positive.ofNat 152)
def _t'250 : Ident := (Positive.ofNat 377)
def _t'251 : Ident := (Positive.ofNat 378)
def _t'252 : Ident := (Positive.ofNat 379)
def _t'253 : Ident := (Positive.ofNat 380)
def _t'254 : Ident := (Positive.ofNat 381)
def _t'255 : Ident := (Positive.ofNat 382)
def _t'256 : Ident := (Positive.ofNat 383)
def _t'257 : Ident := (Positive.ofNat 384)
def _t'258 : Ident := (Positive.ofNat 385)
def _t'259 : Ident := (Positive.ofNat 386)
def _t'26 : Ident := (Positive.ofNat 153)
def _t'260 : Ident := (Positive.ofNat 387)
def _t'261 : Ident := (Positive.ofNat 388)
def _t'262 : Ident := (Positive.ofNat 389)
def _t'263 : Ident := (Positive.ofNat 390)
def _t'264 : Ident := (Positive.ofNat 391)
def _t'265 : Ident := (Positive.ofNat 392)
def _t'266 : Ident := (Positive.ofNat 393)
def _t'267 : Ident := (Positive.ofNat 394)
def _t'268 : Ident := (Positive.ofNat 395)
def _t'269 : Ident := (Positive.ofNat 396)
def _t'27 : Ident := (Positive.ofNat 154)
def _t'270 : Ident := (Positive.ofNat 397)
def _t'28 : Ident := (Positive.ofNat 155)
def _t'29 : Ident := (Positive.ofNat 156)
def _t'3 : Ident := (Positive.ofNat 130)
def _t'30 : Ident := (Positive.ofNat 157)
def _t'31 : Ident := (Positive.ofNat 158)
def _t'32 : Ident := (Positive.ofNat 159)
def _t'33 : Ident := (Positive.ofNat 160)
def _t'34 : Ident := (Positive.ofNat 161)
def _t'35 : Ident := (Positive.ofNat 162)
def _t'36 : Ident := (Positive.ofNat 163)
def _t'37 : Ident := (Positive.ofNat 164)
def _t'38 : Ident := (Positive.ofNat 165)
def _t'39 : Ident := (Positive.ofNat 166)
def _t'4 : Ident := (Positive.ofNat 131)
def _t'40 : Ident := (Positive.ofNat 167)
def _t'41 : Ident := (Positive.ofNat 168)
def _t'42 : Ident := (Positive.ofNat 169)
def _t'43 : Ident := (Positive.ofNat 170)
def _t'44 : Ident := (Positive.ofNat 171)
def _t'45 : Ident := (Positive.ofNat 172)
def _t'46 : Ident := (Positive.ofNat 173)
def _t'47 : Ident := (Positive.ofNat 174)
def _t'48 : Ident := (Positive.ofNat 175)
def _t'49 : Ident := (Positive.ofNat 176)
def _t'5 : Ident := (Positive.ofNat 132)
def _t'50 : Ident := (Positive.ofNat 177)
def _t'51 : Ident := (Positive.ofNat 178)
def _t'52 : Ident := (Positive.ofNat 179)
def _t'53 : Ident := (Positive.ofNat 180)
def _t'54 : Ident := (Positive.ofNat 181)
def _t'55 : Ident := (Positive.ofNat 182)
def _t'56 : Ident := (Positive.ofNat 183)
def _t'57 : Ident := (Positive.ofNat 184)
def _t'58 : Ident := (Positive.ofNat 185)
def _t'59 : Ident := (Positive.ofNat 186)
def _t'6 : Ident := (Positive.ofNat 133)
def _t'60 : Ident := (Positive.ofNat 187)
def _t'61 : Ident := (Positive.ofNat 188)
def _t'62 : Ident := (Positive.ofNat 189)
def _t'63 : Ident := (Positive.ofNat 190)
def _t'64 : Ident := (Positive.ofNat 191)
def _t'65 : Ident := (Positive.ofNat 192)
def _t'66 : Ident := (Positive.ofNat 193)
def _t'67 : Ident := (Positive.ofNat 194)
def _t'68 : Ident := (Positive.ofNat 195)
def _t'69 : Ident := (Positive.ofNat 196)
def _t'7 : Ident := (Positive.ofNat 134)
def _t'70 : Ident := (Positive.ofNat 197)
def _t'71 : Ident := (Positive.ofNat 198)
def _t'72 : Ident := (Positive.ofNat 199)
def _t'73 : Ident := (Positive.ofNat 200)
def _t'74 : Ident := (Positive.ofNat 201)
def _t'75 : Ident := (Positive.ofNat 202)
def _t'76 : Ident := (Positive.ofNat 203)
def _t'77 : Ident := (Positive.ofNat 204)
def _t'78 : Ident := (Positive.ofNat 205)
def _t'79 : Ident := (Positive.ofNat 206)
def _t'8 : Ident := (Positive.ofNat 135)
def _t'80 : Ident := (Positive.ofNat 207)
def _t'81 : Ident := (Positive.ofNat 208)
def _t'82 : Ident := (Positive.ofNat 209)
def _t'83 : Ident := (Positive.ofNat 210)
def _t'84 : Ident := (Positive.ofNat 211)
def _t'85 : Ident := (Positive.ofNat 212)
def _t'86 : Ident := (Positive.ofNat 213)
def _t'87 : Ident := (Positive.ofNat 214)
def _t'88 : Ident := (Positive.ofNat 215)
def _t'89 : Ident := (Positive.ofNat 216)
def _t'9 : Ident := (Positive.ofNat 136)
def _t'90 : Ident := (Positive.ofNat 217)
def _t'91 : Ident := (Positive.ofNat 218)
def _t'92 : Ident := (Positive.ofNat 219)
def _t'93 : Ident := (Positive.ofNat 220)
def _t'94 : Ident := (Positive.ofNat 221)
def _t'95 : Ident := (Positive.ofNat 222)
def _t'96 : Ident := (Positive.ofNat 223)
def _t'97 : Ident := (Positive.ofNat 224)
def _t'98 : Ident := (Positive.ofNat 225)
def _t'99 : Ident := (Positive.ofNat 226)

def v___stringlit_15 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_16 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_10 : GlobVar Ty := {
  gvar_info := (tarray tschar 7),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_2 : GlobVar Ty := {
  gvar_info := (tarray tschar 2),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 9)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_9 : GlobVar Ty := {
  gvar_info := (tarray tschar 27),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 52)),
                (InitData.Init_int8 (Integers.Int.repr 48)),
                (InitData.Init_int8 (Integers.Int.repr 57)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 91)),
                (InitData.Init_int8 (Integers.Int.repr 94)),
                (InitData.Init_int8 (Integers.Int.repr 59)),
                (InitData.Init_int8 (Integers.Int.repr 9)),
                (InitData.Init_int8 (Integers.Int.repr 13)),
                (InitData.Init_int8 (Integers.Int.repr 10)),
                (InitData.Init_int8 (Integers.Int.repr 61)),
                (InitData.Init_int8 (Integers.Int.repr 93)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 61)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 52)),
                (InitData.Init_int8 (Integers.Int.repr 48)),
                (InitData.Init_int8 (Integers.Int.repr 57)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 91)),
                (InitData.Init_int8 (Integers.Int.repr 94)),
                (InitData.Init_int8 (Integers.Int.repr 59)),
                (InitData.Init_int8 (Integers.Int.repr 13)),
                (InitData.Init_int8 (Integers.Int.repr 10)),
                (InitData.Init_int8 (Integers.Int.repr 93)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_4 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 95)),
                (InitData.Init_int8 (Integers.Int.repr 95)),
                (InitData.Init_int8 (Integers.Int.repr 72)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_13 : GlobVar Ty := {
  gvar_info := (tarray tschar 7),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_7 : GlobVar Ty := {
  gvar_info := (tarray tschar 2),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 47)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_1 : GlobVar Ty := {
  gvar_info := (tarray tschar 11),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 35)),
                (InitData.Init_int8 (Integers.Int.repr 72)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 95)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_6 : GlobVar Ty := {
  gvar_info := (tarray tschar 6),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 70)),
                (InitData.Init_int8 (Integers.Int.repr 65)),
                (InitData.Init_int8 (Integers.Int.repr 76)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 69)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_5 : GlobVar Ty := {
  gvar_info := (tarray tschar 5),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 84)),
                (InitData.Init_int8 (Integers.Int.repr 82)),
                (InitData.Init_int8 (Integers.Int.repr 85)),
                (InitData.Init_int8 (Integers.Int.repr 69)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_3 : GlobVar Ty := {
  gvar_info := (tarray tschar 10),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 95)),
                (InitData.Init_int8 (Integers.Int.repr 95)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_14 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_11 : GlobVar Ty := {
  gvar_info := (tarray tschar 9),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_12 : GlobVar Ty := {
  gvar_info := (tarray tschar 5),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_8 : GlobVar Ty := {
  gvar_info := (tarray tschar 1),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def f_Curl_cookie_add : Function := {
  fn_return := (tptr (Ty.Tstruct _Cookie noattr)),
  fn_callconv := cc_default,
  fn_params := [(_data, (tptr (Ty.Tstruct _Curl_easy noattr))),
                (_c, (tptr (Ty.Tstruct _CookieInfo noattr))),
                (_httpheader, tbool), (_noexpire, tbool),
                (_lineptr, (tptr tschar)), (_domain, (tptr tschar)),
                (_path, (tptr tschar)), (_secure, tbool)],
  fn_vars := [(_name, (tarray tschar 4096)), (_what, (tarray tschar 4096)),
              (_tok_buf, (tptr tschar)), (_lcase, (tarray tschar 256)),
              (_lcookie, (tarray tschar 256))],
  fn_temps := [(_clist, (tptr (Ty.Tstruct _Cookie noattr))),
               (_co, (tptr (Ty.Tstruct _Cookie noattr))),
               (_lastc, (tptr (Ty.Tstruct _Cookie noattr))),
               (_replace_co, (tptr (Ty.Tstruct _Cookie noattr))),
               (_replace_clist, (tptr (Ty.Tstruct _Cookie noattr))),
               (_now, tlong), (_replace_old, tbool), (_badcookie, tbool),
               (_myhash, tulong), (_ptr, (tptr tschar)),
               (_semiptr, (tptr tschar)), (_linelength, tulong),
               (_whatptr, (tptr tschar)), (_done, tbool), (_sep, tbool),
               (_len, tulong), (_nlen, tulong), (_endofn, (tptr tschar)),
               (_is_ip, tbool), (_offt, tint), (_queryp, (tptr tschar)),
               (_endslash, (tptr tschar)), (_pathlen, tulong),
               (_ptr__1, (tptr tschar)), (_firstptr, (tptr tschar)),
               (_fields, tint), (_acceptable, tbool), (_dlen, tulong),
               (_clen, tulong),
               (_psl, (tptr (Ty.Tstruct _psl_ctx_st noattr))),
               (_matching_domains, tbool), (_cllen, tulong),
               (_sep__1, (tptr tschar)), (_t'128, tint), (_t'127, tint),
               (_t'126, tint), (_t'125, tint), (_t'124, tint),
               (_t'123, tint), (_t'122, tint), (_t'121, tint),
               (_t'120, tint), (_t'119, tint), (_t'118, tint),
               (_t'117, tint), (_t'116, tint), (_t'115, tint),
               (_t'114, tint), (_t'113, tint), (_t'112, tint),
               (_t'111, tint), (_t'110, tint), (_t'109, tulong),
               (_t'108, (tptr tschar)), (_t'107, tint), (_t'106, tint),
               (_t'105, tint), (_t'104, tulong), (_t'103, tbool),
               (_t'102, tint), (_t'101, tint), (_t'100, tint),
               (_t'99, tbool), (_t'98, tint),
               (_t'97, (tptr (Ty.Tstruct _psl_ctx_st noattr))),
               (_t'96, tulong), (_t'95, tulong), (_t'94, tint),
               (_t'93, tint), (_t'92, tint), (_t'91, tint), (_t'90, tint),
               (_t'89, tint), (_t'88, tint), (_t'87, tint),
               (_t'86, (tptr tschar)), (_t'85, (tptr tschar)), (_t'84, tint),
               (_t'83, tint), (_t'82, (tptr tschar)), (_t'81, tint),
               (_t'80, tint), (_t'79, tint), (_t'78, (tptr tschar)),
               (_t'77, (tptr tschar)), (_t'76, tint), (_t'75, tint),
               (_t'74, tint), (_t'73, (tptr tschar)), (_t'72, (tptr tschar)),
               (_t'71, tint), (_t'70, tint), (_t'69, (tptr tschar)),
               (_t'68, (tptr tschar)), (_t'67, tint), (_t'66, (tptr tschar)),
               (_t'65, (tptr tschar)), (_t'64, (tptr tschar)), (_t'63, tint),
               (_t'62, tint), (_t'61, tint), (_t'60, tint),
               (_t'59, (tptr tschar)), (_t'58, (tptr tvoid)),
               (_t'57, (tptr tvoid)), (_t'56, (tptr tschar)),
               (_t'55, (tptr tschar)), (_t'54, tint), (_t'53, (tptr tschar)),
               (_t'52, tlong), (_t'51, tint), (_t'50, (tptr tschar)),
               (_t'49, tint), (_t'48, (tptr tschar)), (_t'47, (tptr tschar)),
               (_t'46, tint), (_t'45, tint), (_t'44, tint), (_t'43, tint),
               (_t'42, tint), (_t'41, tint), (_t'40, tint), (_t'39, tint),
               (_t'38, tint), (_t'37, tbool), (_t'36, tint), (_t'35, tint),
               (_t'34, tint), (_t'33, tbool), (_t'32, (tptr tschar)),
               (_t'31, (tptr tschar)), (_t'30, tint), (_t'29, tint),
               (_t'28, tint), (_t'27, tint), (_t'26, tint), (_t'25, tint),
               (_t'24, tint), (_t'23, (tptr tschar)), (_t'22, (tptr tschar)),
               (_t'21, tint), (_t'20, tint), (_t'19, tint), (_t'18, tint),
               (_t'17, (tptr tschar)), (_t'16, tint), (_t'15, tint),
               (_t'14, tint), (_t'13, tint), (_t'12, tint), (_t'11, tint),
               (_t'10, tint), (_t'9, tint), (_t'8, tulong), (_t'7, tulong),
               (_t'6, tschar), (_t'5, tint), (_t'4, (tptr tschar)),
               (_t'3, tulong), (_t'2, (tptr tvoid)), (_t'1, tlong),
               (_t'270, tuchar), (_t'269, tschar), (_t'268, tschar),
               (_t'267, tschar), (_t'266, tschar), (_t'265, tschar),
               (_t'264, tschar), (_t'263, tschar), (_t'262, tschar),
               (_t'261, tschar), (_t'260, tschar), (_t'259, tschar),
               (_t'258, tschar), (_t'257, tschar), (_t'256, tschar),
               (_t'255, tschar), (_t'254, tschar), (_t'253, tuchar),
               (_t'252, tuchar), (_t'251, (tptr tschar)),
               (_t'250, (tptr tschar)), (_t'249, tbool),
               (_t'248, (tptr tschar)), (_t'247, (tptr tschar)),
               (_t'246, (tptr tschar)), (_t'245, (tptr tschar)),
               (_t'244, (tptr tschar)), (_t'243, tschar), (_t'242, tschar),
               (_t'241, (tptr tschar)), (_t'240, (tptr tschar)),
               (_t'239, (tptr tschar)), (_t'238, tschar), (_t'237, tschar),
               (_t'236, tschar), (_t'235, tschar), (_t'234, tschar),
               (_t'233, (tptr tschar)), (_t'232, (tptr tschar)),
               (_t'231, tschar), (_t'230, (tptr tschar)), (_t'229, tlong),
               (_t'228, tlong), (_t'227, tlong), (_t'226, (tptr tschar)),
               (_t'225, tlong), (_t'224, tlong), (_t'223, (tptr tschar)),
               (_t'222, (tptr tschar)), (_t'221, (tptr tschar)),
               (_t'220, (tptr tschar)), (_t'219, (tptr tschar)),
               (_t'218, (tptr tschar)), (_t'217, (tptr tschar)),
               (_t'216, (tptr tschar)), (_t'215, (tptr tschar)),
               (_t'214, (tptr tschar)), (_t'213, (tptr tschar)),
               (_t'212, tuchar), (_t'211, tschar), (_t'210, tschar),
               (_t'209, (tptr tschar)), (_t'208, (tptr tschar)),
               (_t'207, (tptr tschar)), (_t'206, (tptr tschar)),
               (_t'205, (tptr tschar)), (_t'204, (tptr tschar)),
               (_t'203, tbool), (_t'202, (tptr tschar)), (_t'201, tuchar),
               (_t'200, (tptr tschar)), (_t'199, tuchar),
               (_t'198, (tptr tschar)), (_t'197, (tptr tschar)),
               (_t'196, (tptr tschar)), (_t'195, tbool), (_t'194, tuchar),
               (_t'193, (tptr tschar)), (_t'192, tbool),
               (_t'191, (tptr tschar)), (_t'190, tbool), (_t'189, tuchar),
               (_t'188, tbool), (_t'187, tbool), (_t'186, tlong),
               (_t'185, tbool), (_t'184, tint), (_t'183, (tptr tschar)),
               (_t'182, (tptr tschar)), (_t'181, (tptr tschar)),
               (_t'180, (tptr tschar)), (_t'179, (tptr tschar)),
               (_t'178, (tptr tschar)), (_t'177, (tptr tschar)),
               (_t'176, (tptr tschar)), (_t'175, (tptr tschar)),
               (_t'174, (tptr tschar)), (_t'173, (tptr tschar)),
               (_t'172, (tptr tschar)), (_t'171, (tptr tschar)),
               (_t'170, (tptr tschar)), (_t'169, (tptr tschar)),
               (_t'168, tbool), (_t'167, tbool), (_t'166, (tptr tschar)),
               (_t'165, (tptr tschar)), (_t'164, (tptr tschar)),
               (_t'163, (tptr tschar)), (_t'162, (tptr tschar)),
               (_t'161, (tptr tschar)), (_t'160, (tptr tschar)),
               (_t'159, (tptr tschar)), (_t'158, (tptr tschar)),
               (_t'157, (tptr tschar)), (_t'156, (tptr tschar)),
               (_t'155, tbool), (_t'154, tbool), (_t'153, (tptr tschar)),
               (_t'152, (tptr tschar)), (_t'151, (tptr tschar)),
               (_t'150, (tptr tschar)), (_t'149, (tptr tschar)),
               (_t'148, (tptr tschar)), (_t'147, (tptr tschar)),
               (_t'146, (tptr tschar)), (_t'145, tbool), (_t'144, tbool),
               (_t'143, (tptr (Ty.Tstruct _Cookie noattr))), (_t'142, tint),
               (_t'141, (tptr tschar)), (_t'140, (tptr tschar)),
               (_t'139, (tptr tschar)), (_t'138, (tptr tschar)),
               (_t'137, (tptr tschar)), (_t'136, (tptr tschar)),
               (_t'135, (tptr tschar)), (_t'134, tbool), (_t'133, tlong),
               (_t'132, tlong), (_t'131, tlong), (_t'130, tlong),
               (_t'129, tlong)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _lastc
    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
  (Stmt.Ssequence
    (Stmt.Sset _replace_co
      (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
    (Stmt.Ssequence
      (Stmt.Sset _replace_clist
        (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
          (tptr tvoid)))
      (Stmt.Ssequence
        (Stmt.Ssequence
          (Stmt.Scall (some _t'1)
            (Expr.Evar _time (Ty.Tfunction [(tptr tlong)] tlong cc_default))
            [(Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
               (tptr tvoid))])
          (Stmt.Sset _now (Expr.Etempvar _t'1 tlong)))
        (Stmt.Ssequence
          (Stmt.Sset _replace_old
            (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) tbool))
          (Stmt.Ssequence
            (Stmt.Sset _badcookie
              (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) tbool))
            (Stmt.Ssequence
              (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
              (Stmt.Ssequence
                (Stmt.Ssequence
                  (Stmt.Sset _t'270
                    (Expr.Efield
                      (Expr.Efield
                        (Expr.Ederef
                          (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                          (Ty.Tstruct _Curl_easy noattr)) _req
                        (Ty.Tstruct _SingleRequest noattr)) _setcookies
                      tuchar))
                  (Stmt.Sifthenelse (Expr.Ebinop Binop.Oge
                                      (Expr.Etempvar _t'270 tuchar)
                                      (Expr.Econst_int (Integers.Int.repr 50) tint)
                                      tint)
                    (Stmt.Sreturn (some (Expr.Ecast
                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                          (tptr tvoid))))
                    Stmt.Sskip))
                (Stmt.Ssequence
                  (Stmt.Ssequence
                    (Stmt.Scall (some _t'2)
                      (Expr.Evar _calloc (Ty.Tfunction [tulong, tulong]
                                           (tptr tvoid) cc_default))
                      [(Expr.Econst_int (Integers.Int.repr 1) tint),
                       (Expr.Esizeof (Ty.Tstruct _Cookie noattr) tulong)])
                    (Stmt.Sset _co (Expr.Etempvar _t'2 (tptr tvoid))))
                  (Stmt.Ssequence
                    (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                        tint)
                      (Stmt.Sreturn (some (Expr.Ecast
                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                            (tptr tvoid))))
                      Stmt.Sskip)
                    (Stmt.Ssequence
                      (Stmt.Sifthenelse (Expr.Etempvar _httpheader tbool)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'3)
                              (Expr.Evar _strlen (Ty.Tfunction
                                                   [(tptr tschar)] tulong
                                                   cc_default))
                              [(Expr.Etempvar _lineptr (tptr tschar))])
                            (Stmt.Sset _linelength
                              (Expr.Etempvar _t'3 tulong)))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                                (Expr.Etempvar _linelength tulong)
                                                (Expr.Econst_int (Integers.Int.repr 5000) tint)
                                                tint)
                              (Stmt.Ssequence
                                (Stmt.Scall none
                                  (Expr.Evar _free (Ty.Tfunction
                                                     [(tptr tvoid)] tvoid
                                                     cc_default))
                                  [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                (Stmt.Sreturn (some (Expr.Ecast
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                      (tptr tvoid)))))
                              Stmt.Sskip)
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Scall (some _t'4)
                                  (Expr.Evar _strchr (Ty.Tfunction
                                                       [(tptr tschar), tint]
                                                       (tptr tschar)
                                                       cc_default))
                                  [(Expr.Etempvar _lineptr (tptr tschar)),
                                   (Expr.Econst_int (Integers.Int.repr 59) tint)])
                                (Stmt.Sset _semiptr
                                  (Expr.Etempvar _t'4 (tptr tschar))))
                              (Stmt.Ssequence
                                (Stmt.Sloop
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Sset _t'267
                                          (Expr.Ederef
                                            (Expr.Etempvar _lineptr (tptr tschar))
                                            tschar))
                                        (Stmt.Sifthenelse (Expr.Etempvar _t'267 tschar)
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'268
                                              (Expr.Ederef
                                                (Expr.Etempvar _lineptr (tptr tschar))
                                                tschar))
                                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                                (Expr.Etempvar _t'268 tschar)
                                                                (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                tint)
                                              (Stmt.Sset _t'5
                                                (Expr.Ecast
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  tbool))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'269
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _lineptr (tptr tschar))
                                                      tschar))
                                                  (Stmt.Sset _t'5
                                                    (Expr.Ecast
                                                      (Expr.Ebinop Binop.Oeq
                                                        (Expr.Etempvar _t'269 tschar)
                                                        (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                        tint) tbool)))
                                                (Stmt.Sset _t'5
                                                  (Expr.Ecast
                                                    (Expr.Etempvar _t'5 tint)
                                                    tbool)))))
                                          (Stmt.Sset _t'5
                                            (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                      (Stmt.Sifthenelse (Expr.Etempvar _t'5 tint)
                                        Stmt.Sskip
                                        Stmt.Sbreak))
                                    (Stmt.Sset _lineptr
                                      (Expr.Ebinop Binop.Oadd
                                        (Expr.Etempvar _lineptr (tptr tschar))
                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                        (tptr tschar))))
                                  Stmt.Sskip)
                                (Stmt.Ssequence
                                  (Stmt.Sset _ptr
                                    (Expr.Etempvar _lineptr (tptr tschar)))
                                  (Stmt.Ssequence
                                    (Stmt.Sloop
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'6
                                              (Expr.Ecast
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                tschar))
                                            (Stmt.Sassign
                                              (Expr.Ederef
                                                (Expr.Ebinop Binop.Oadd
                                                  (Expr.Evar _what (tarray tschar 4096))
                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                  (tptr tschar)) tschar)
                                              (Expr.Etempvar _t'6 tschar)))
                                          (Stmt.Sassign
                                            (Expr.Ederef
                                              (Expr.Ebinop Binop.Oadd
                                                (Expr.Evar _name (tarray tschar 4096))
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                (tptr tschar)) tschar)
                                            (Expr.Etempvar _t'6 tschar)))
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Scall (some _t'44)
                                              (Expr.Evar _sscanf (Ty.Tfunction
                                                                   [(tptr tschar),
                                                                    (tptr tschar),
                                                                    (tptr tschar),
                                                                    (tptr tschar)]
                                                                   tint
                                                                   cc_default))
                                              [(Expr.Etempvar _ptr (tptr tschar)),
                                               (Expr.Evar ___stringlit_9 (tarray tschar 27)),
                                               (Expr.Evar _name (tarray tschar 4096)),
                                               (Expr.Evar _what (tarray tschar 4096))])
                                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Ole
                                                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                (Expr.Etempvar _t'44 tint)
                                                                tint)
                                              (Stmt.Ssequence
                                                (Stmt.Sset _done
                                                  (Expr.Ecast
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                    tbool))
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Scall (some _t'7)
                                                      (Expr.Evar _strlen 
                                                      (Ty.Tfunction
                                                        [(tptr tschar)]
                                                        tulong cc_default))
                                                      [(Expr.Evar _what (tarray tschar 4096))])
                                                    (Stmt.Sset _len
                                                      (Expr.Etempvar _t'7 tulong)))
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Scall (some _t'8)
                                                        (Expr.Evar _strlen 
                                                        (Ty.Tfunction
                                                          [(tptr tschar)]
                                                          tulong cc_default))
                                                        [(Expr.Evar _name (tarray tschar 4096))])
                                                      (Stmt.Sset _nlen
                                                        (Expr.Etempvar _t'8 tulong)))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _endofn
                                                        (Expr.Ebinop Binop.Oadd
                                                          (Expr.Etempvar _ptr (tptr tschar))
                                                          (Expr.Etempvar _nlen tulong)
                                                          (tptr tschar)))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Sifthenelse 
                                                              (Expr.Ebinop Binop.Oge
                                                                (Expr.Etempvar _nlen tulong)
                                                                (Expr.Ebinop Binop.Osub
                                                                  (Expr.Econst_int (Integers.Int.repr 4096) tint)
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tint) tint)
                                                              (Stmt.Sset _t'9
                                                                (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                              (Stmt.Sset _t'9
                                                                (Expr.Ecast
                                                                  (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _len tulong)
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Econst_int (Integers.Int.repr 4096) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                  tbool)))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'9 tint)
                                                              (Stmt.Sset _t'10
                                                                (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                              (Stmt.Sset _t'10
                                                                (Expr.Ecast
                                                                  (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _nlen tulong)
                                                                    (Expr.Etempvar _len tulong)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 4096) tint)
                                                                    tint)
                                                                  tbool))))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _t'10 tint)
                                                            (Stmt.Ssequence
                                                              (Stmt.Scall none
                                                                (Expr.Evar _freecookie 
                                                                (Ty.Tfunction
                                                                  [(tptr (Ty.Tstruct _Cookie noattr))]
                                                                  tvoid
                                                                  cc_default))
                                                                [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                              (Stmt.Ssequence
                                                                (Stmt.Sloop
                                                                  Stmt.Sskip
                                                                  Stmt.Sbreak)
                                                                (Stmt.Sreturn (some 
                                                                  (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))))
                                                            Stmt.Sskip))
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'266
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _endofn (tptr tschar))
                                                                  tschar))
                                                              (Stmt.Sifthenelse 
                                                                (Expr.Ebinop Binop.Oeq
                                                                  (Expr.Etempvar _t'266 tschar)
                                                                  (Expr.Econst_int (Integers.Int.repr 61) tint)
                                                                  tint)
                                                                (Stmt.Sset _t'11
                                                                  (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                (Stmt.Sset _t'11
                                                                  (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                            (Stmt.Sset _sep
                                                              (Expr.Ecast
                                                                (Expr.Etempvar _t'11 tint)
                                                                tbool)))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sifthenelse (Expr.Etempvar _nlen tulong)
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _endofn
                                                                  (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'264
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'264 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'265
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'265 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    tbool)))))
                                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'14 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'261
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'261 tschar)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'262
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'262 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'263
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'263 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'12 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'12 tint)
                                                                    (Stmt.Sset _t'13
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _nlen tulong)
                                                                    tbool))
                                                                    (Stmt.Sset _t'13
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'13 tint)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _endofn
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _endofn (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _nlen
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _nlen tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _name (tarray tschar 4096))
                                                                    (Expr.Etempvar _nlen tulong)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip)))
                                                              Stmt.Sskip)
                                                            (Stmt.Ssequence
                                                              (Stmt.Sloop
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _len tulong)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'259
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _what (tarray tschar 4096))
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'259 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'15
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'260
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _what (tarray tschar 4096))
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'15
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'260 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'15
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'15 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sset _t'15
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'15 tint)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _what (tarray tschar 4096))
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong))))
                                                                Stmt.Sskip)
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _whatptr
                                                                  (Expr.Evar _what (tarray tschar 4096)))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'256
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'256 tschar)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'257
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'257 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'16
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'258
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'16
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'258 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'16
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'16 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sset _t'16
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'16 tint)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))
                                                                    (Stmt.Sset _whatptr
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar))))
                                                                    Stmt.Sskip)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'17)
                                                                    (Expr.Evar _strchr 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    tint]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _whatptr (tptr tschar)),
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'17 (tptr tschar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _freecookie 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Cookie noattr))]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Sreturn (some 
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _nlen tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'255
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _name (tarray tschar 4096))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'20
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'255 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 95) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'20
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'20 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'254
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _name (tarray tschar 4096))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'21
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'254 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 95) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'21
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'21 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'19)
                                                                    (Expr.Evar _curl_strnequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_3 (tarray tschar 10)),
                                                                    (Expr.Evar _name (tarray tschar 4096)),
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'19 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'253
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _t'253 tuchar)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'18)
                                                                    (Expr.Evar _curl_strnequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_4 (tarray tschar 8)),
                                                                    (Expr.Evar _name (tarray tschar 4096)),
                                                                    (Expr.Econst_int (Integers.Int.repr 7) tint)])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'18 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'252
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _t'252 tuchar)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)))
                                                                    Stmt.Sskip))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'248
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'248 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _sep tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'22)
                                                                    (Expr.Evar _strdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'22 (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'23)
                                                                    (Expr.Evar _strdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _whatptr (tptr tschar))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _value
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'23 (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _done
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'250
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'250 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _t'24
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'251
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _value
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _t'24
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'251 (tptr tschar))
                                                                    tint)
                                                                    tbool)))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'24 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'25)
                                                                    (Expr.Evar _invalid_octets 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _whatptr (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'25 tint)
                                                                    (Stmt.Sset _t'26
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'27)
                                                                    (Expr.Evar _invalid_octets 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sset _t'26
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'27 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'26 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak))
                                                                    Stmt.Sskip)))))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _len tulong)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _done
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'30)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_10 (tarray tschar 7)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'30 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _secure tbool)
                                                                    (Stmt.Sset _t'28
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'249
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                                    (Ty.Tstruct _CookieInfo noattr))
                                                                    _running
                                                                    tbool))
                                                                    (Stmt.Sset _t'28
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'249 tbool)
                                                                    tint)
                                                                    tbool))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'28 tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _secure
                                                                    tbool)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'29)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_11 (tarray tschar 9)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'29 tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _httponly
                                                                    tbool)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _sep tbool)
                                                                    (Stmt.Sset _done
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))
                                                                    Stmt.Sskip))))))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _done tbool)
                                                                    Stmt.Sskip
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'43)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_12 (tarray tschar 5)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'43 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _strstore 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar))
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Etempvar _whatptr (tptr tschar))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'247
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'247 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'246
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _free 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'246 (tptr tschar))]))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'245
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'31)
                                                                    (Expr.Evar _sanitize_cookie_path 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'245 (tptr tschar))]))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'31 (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'244
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'244 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'41)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_13 (tarray tschar 7)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'41 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'243
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'42
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'243 tschar)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'42
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'42 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'242
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Econst_int (Integers.Int.repr 46) tint)
                                                                    (Expr.Etempvar _t'242 tschar)
                                                                    tint)
                                                                    (Stmt.Sset _whatptr
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _domain (tptr tschar))
                                                                    (Stmt.Sset _t'32
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _domain (tptr tschar))
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _t'32
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _whatptr (tptr tschar))
                                                                    (tptr tschar))))
                                                                    (Stmt.Scall (some _t'33)
                                                                    (Expr.Evar _Curl_host_is_ipnum 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tbool
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'32 (tptr tschar))]))
                                                                    (Stmt.Sset _is_ip
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'33 tbool)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _domain (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _is_ip tbool)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'35)
                                                                    (Expr.Evar _strcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _whatptr (tptr tschar)),
                                                                    (Expr.Etempvar _domain (tptr tschar))])
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'35 tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'34 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'34 tint)
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _is_ip tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'37)
                                                                    (Expr.Evar _tailmatch 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tbool
                                                                    cc_default))
                                                                    [(Expr.Etempvar _whatptr (tptr tschar)),
                                                                    (Expr.Etempvar _domain (tptr tschar))])
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'37 tbool)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'36 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool)))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'36 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _strstore 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar))
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Etempvar _whatptr (tptr tschar))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'241
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'241 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _is_ip tbool)
                                                                    tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _tailmatch
                                                                    tbool)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'40)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_14 (tarray tschar 8)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'40 tint)
                                                                    Stmt.Sskip
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'39)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_15 (tarray tschar 8)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'39 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _strstore 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _maxage
                                                                    (tptr tschar))
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Etempvar _whatptr (tptr tschar))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'240
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _maxage
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'240 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'38)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_16 (tarray tschar 8)),
                                                                    (Expr.Evar _name (tarray tschar 4096))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'38 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _strstore 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _expirestr
                                                                    (tptr tschar))
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Etempvar _whatptr (tptr tschar))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'239
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _expirestr
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'239 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)))
                                                                    Stmt.Sskip))))))))))))))))))))))))
                                              Stmt.Sskip))
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                  (Expr.Etempvar _semiptr (tptr tschar))
                                                                  tint)
                                                (Stmt.Sset _t'45
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'238
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _semiptr (tptr tschar))
                                                      tschar))
                                                  (Stmt.Sset _t'45
                                                    (Expr.Ecast
                                                      (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _t'238 tschar)
                                                        tint) tbool))))
                                              (Stmt.Sifthenelse (Expr.Etempvar _t'45 tint)
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _semiptr
                                                    (Expr.Ecast
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                      (tptr tvoid)))
                                                  Stmt.Scontinue)
                                                Stmt.Sskip))
                                            (Stmt.Ssequence
                                              (Stmt.Sset _ptr
                                                (Expr.Ebinop Binop.Oadd
                                                  (Expr.Etempvar _semiptr (tptr tschar))
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  (tptr tschar)))
                                              (Stmt.Ssequence
                                                (Stmt.Sloop
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'235
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _ptr (tptr tschar))
                                                            tschar))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'235 tschar)
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'236
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _ptr (tptr tschar))
                                                                tschar))
                                                            (Stmt.Sifthenelse 
                                                              (Expr.Ebinop Binop.Oeq
                                                                (Expr.Etempvar _t'236 tschar)
                                                                (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                tint)
                                                              (Stmt.Sset _t'46
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tbool))
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'237
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _ptr (tptr tschar))
                                                                    tschar))
                                                                  (Stmt.Sset _t'46
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'237 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    tbool)))
                                                                (Stmt.Sset _t'46
                                                                  (Expr.Ecast
                                                                    (Expr.Etempvar _t'46 tint)
                                                                    tbool)))))
                                                          (Stmt.Sset _t'46
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                      (Stmt.Sifthenelse (Expr.Etempvar _t'46 tint)
                                                        Stmt.Sskip
                                                        Stmt.Sbreak))
                                                    (Stmt.Sset _ptr
                                                      (Expr.Ebinop Binop.Oadd
                                                        (Expr.Etempvar _ptr (tptr tschar))
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                        (tptr tschar))))
                                                  Stmt.Sskip)
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Scall (some _t'47)
                                                      (Expr.Evar _strchr 
                                                      (Ty.Tfunction
                                                        [(tptr tschar), tint]
                                                        (tptr tschar)
                                                        cc_default))
                                                      [(Expr.Etempvar _ptr (tptr tschar)),
                                                       (Expr.Econst_int (Integers.Int.repr 59) tint)])
                                                    (Stmt.Sset _semiptr
                                                      (Expr.Etempvar _t'47 (tptr tschar))))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _semiptr (tptr tschar))
                                                        tint)
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'234
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _ptr (tptr tschar))
                                                            tschar))
                                                        (Stmt.Sset _t'49
                                                          (Expr.Ecast
                                                            (Expr.Etempvar _t'234 tschar)
                                                            tbool)))
                                                      (Stmt.Sset _t'49
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'49 tint)
                                                      (Stmt.Ssequence
                                                        (Stmt.Scall (some _t'48)
                                                          (Expr.Evar _strchr 
                                                          (Ty.Tfunction
                                                            [(tptr tschar),
                                                             tint]
                                                            (tptr tschar)
                                                            cc_default))
                                                          [(Expr.Etempvar _ptr (tptr tschar)),
                                                           (Expr.Econst_int (Integers.Int.repr 0) tint)])
                                                        (Stmt.Sset _semiptr
                                                          (Expr.Etempvar _t'48 (tptr tschar))))
                                                      Stmt.Sskip))))))))
                                      (Stmt.Sifthenelse (Expr.Etempvar _semiptr (tptr tschar))
                                        Stmt.Sskip
                                        Stmt.Sbreak))
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Sset _t'222
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                              (Ty.Tstruct _Cookie noattr))
                                            _maxage (tptr tschar)))
                                        (Stmt.Sifthenelse (Expr.Etempvar _t'222 (tptr tschar))
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'230
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _maxage (tptr tschar)))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'231
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _t'230 (tptr tschar))
                                                        tschar))
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Ebinop Binop.Oeq
                                                        (Expr.Etempvar _t'231 tschar)
                                                        (Expr.Econst_int (Integers.Int.repr 34) tint)
                                                        tint)
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'233
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _maxage
                                                            (tptr tschar)))
                                                        (Stmt.Sset _t'50
                                                          (Expr.Ecast
                                                            (Expr.Ebinop Binop.Oadd
                                                              (Expr.Etempvar _t'233 (tptr tschar))
                                                              (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                              (tptr tschar))
                                                            (tptr tschar))))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'232
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _maxage
                                                            (tptr tschar)))
                                                        (Stmt.Sset _t'50
                                                          (Expr.Ecast
                                                            (Expr.Ebinop Binop.Oadd
                                                              (Expr.Etempvar _t'232 (tptr tschar))
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              (tptr tschar))
                                                            (tptr tschar)))))))
                                                (Stmt.Scall (some _t'51)
                                                  (Expr.Evar _curlx_strtoofft 
                                                  (Ty.Tfunction
                                                    [(tptr tschar),
                                                     (tptr (tptr tschar)),
                                                     tint, (tptr tlong)] tint
                                                    cc_default))
                                                  [(Expr.Etempvar _t'50 (tptr tschar)),
                                                   (Expr.Ecast
                                                     (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                     (tptr tvoid)),
                                                   (Expr.Econst_int (Integers.Int.repr 10) tint),
                                                   (Expr.Eaddrof
                                                     (Expr.Efield
                                                       (Expr.Ederef
                                                         (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                         (Ty.Tstruct _Cookie noattr))
                                                       _expires tlong)
                                                     (tptr tlong))]))
                                              (Stmt.Sset _offt
                                                (Expr.Etempvar _t'51 tint)))
                                            (Stmt.Sswitch (Expr.Etempvar _offt tint)
                                              (LStmts.LScons (some 1)
                                                (Stmt.Ssequence
                                                  (Stmt.Sassign
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _expires tlong)
                                                    (Expr.Econst_long (Integers.Int64.repr 9223372036854775807) tlong))
                                                  Stmt.Sbreak)
                                                (LStmts.LScons (some 2)
                                                  (Stmt.Ssequence
                                                    (Stmt.Sassign
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                          (Ty.Tstruct _Cookie noattr))
                                                        _expires tlong)
                                                      (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                    Stmt.Sbreak)
                                                  (LStmts.LScons (some 0)
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'227
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _expires tlong))
                                                        (Stmt.Sifthenelse 
                                                          (Expr.Eunop Unop.Onotbool
                                                            (Expr.Etempvar _t'227 tlong)
                                                            tint)
                                                          (Stmt.Sassign
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _expires tlong)
                                                            (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'228
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                  (Ty.Tstruct _Cookie noattr))
                                                                _expires
                                                                tlong))
                                                            (Stmt.Sifthenelse 
                                                              (Expr.Ebinop Binop.Olt
                                                                (Expr.Ebinop Binop.Osub
                                                                  (Expr.Econst_long (Integers.Int64.repr 9223372036854775807) tlong)
                                                                  (Expr.Etempvar _now tlong)
                                                                  tlong)
                                                                (Expr.Etempvar _t'228 tlong)
                                                                tint)
                                                              (Stmt.Sassign
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _expires
                                                                  tlong)
                                                                (Expr.Econst_long (Integers.Int64.repr 9223372036854775807) tlong))
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'229
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _expires
                                                                    tlong))
                                                                (Stmt.Sassign
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _expires
                                                                    tlong)
                                                                  (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'229 tlong)
                                                                    (Expr.Etempvar _now tlong)
                                                                    tlong)))))))
                                                      Stmt.Sbreak)
                                                    LStmts.LSnil)))))
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'223
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                  (Ty.Tstruct _Cookie noattr))
                                                _expirestr (tptr tschar)))
                                            (Stmt.Sifthenelse (Expr.Etempvar _t'223 (tptr tschar))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'226
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                          (Ty.Tstruct _Cookie noattr))
                                                        _expirestr
                                                        (tptr tschar)))
                                                    (Stmt.Scall (some _t'52)
                                                      (Expr.Evar _Curl_getdate_capped 
                                                      (Ty.Tfunction
                                                        [(tptr tschar)] tlong
                                                        cc_default))
                                                      [(Expr.Etempvar _t'226 (tptr tschar))]))
                                                  (Stmt.Sassign
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _expires tlong)
                                                    (Expr.Etempvar _t'52 tlong)))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'224
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _expires tlong))
                                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'224 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                    (Stmt.Sassign
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                          (Ty.Tstruct _Cookie noattr))
                                                        _expires tlong)
                                                      (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'225
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                            (Ty.Tstruct _Cookie noattr))
                                                          _expires tlong))
                                                      (Stmt.Sifthenelse 
                                                        (Expr.Ebinop Binop.Olt
                                                          (Expr.Etempvar _t'225 tlong)
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                          tint)
                                                        (Stmt.Sassign
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _expires tlong)
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                        Stmt.Sskip)))))
                                              Stmt.Sskip))))
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _badcookie tbool)
                                                              tint)
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'221
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                    (Ty.Tstruct _Cookie noattr))
                                                  _domain (tptr tschar)))
                                              (Stmt.Sset _t'54
                                                (Expr.Ecast
                                                  (Expr.Eunop Unop.Onotbool
                                                    (Expr.Etempvar _t'221 (tptr tschar))
                                                    tint) tbool)))
                                            (Stmt.Sset _t'54
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'54 tint)
                                            (Stmt.Sifthenelse (Expr.Etempvar _domain (tptr tschar))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'53)
                                                    (Expr.Evar _strdup 
                                                    (Ty.Tfunction
                                                      [(tptr tschar)]
                                                      (tptr tschar)
                                                      cc_default))
                                                    [(Expr.Etempvar _domain (tptr tschar))])
                                                  (Stmt.Sassign
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _domain (tptr tschar))
                                                    (Expr.Etempvar _t'53 (tptr tschar))))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'220
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _domain (tptr tschar)))
                                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'220 (tptr tschar))
                                                                    tint)
                                                    (Stmt.Sset _badcookie
                                                      (Expr.Ecast
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                        tbool))
                                                    Stmt.Sskip)))
                                              Stmt.Sskip)
                                            Stmt.Sskip))
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                  (Expr.Etempvar _badcookie tbool)
                                                                  tint)
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'219
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _path (tptr tschar)))
                                                  (Stmt.Sset _t'60
                                                    (Expr.Ecast
                                                      (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _t'219 (tptr tschar))
                                                        tint) tbool)))
                                                (Stmt.Sset _t'60
                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                              (Stmt.Sifthenelse (Expr.Etempvar _t'60 tint)
                                                (Stmt.Sset _t'61
                                                  (Expr.Ecast
                                                    (Expr.Etempvar _path (tptr tschar))
                                                    tbool))
                                                (Stmt.Sset _t'61
                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                            (Stmt.Sifthenelse (Expr.Etempvar _t'61 tint)
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'55)
                                                    (Expr.Evar _strchr 
                                                    (Ty.Tfunction
                                                      [(tptr tschar), tint]
                                                      (tptr tschar)
                                                      cc_default))
                                                    [(Expr.Etempvar _path (tptr tschar)),
                                                     (Expr.Econst_int (Integers.Int.repr 63) tint)])
                                                  (Stmt.Sset _queryp
                                                    (Expr.Etempvar _t'55 (tptr tschar))))
                                                (Stmt.Ssequence
                                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _queryp (tptr tschar))
                                                                    tint)
                                                    (Stmt.Ssequence
                                                      (Stmt.Scall (some _t'56)
                                                        (Expr.Evar _strrchr 
                                                        (Ty.Tfunction
                                                          [(tptr tschar),
                                                           tint]
                                                          (tptr tschar)
                                                          cc_default))
                                                        [(Expr.Etempvar _path (tptr tschar)),
                                                         (Expr.Econst_int (Integers.Int.repr 47) tint)])
                                                      (Stmt.Sset _endslash
                                                        (Expr.Etempvar _t'56 (tptr tschar))))
                                                    (Stmt.Ssequence
                                                      (Stmt.Scall (some _t'57)
                                                        (Expr.Evar _memrchr 
                                                        (Ty.Tfunction
                                                          [(tptr tvoid),
                                                           tint, tulong]
                                                          (tptr tvoid)
                                                          cc_default))
                                                        [(Expr.Etempvar _path (tptr tschar)),
                                                         (Expr.Econst_int (Integers.Int.repr 47) tint),
                                                         (Expr.Ebinop Binop.Osub
                                                           (Expr.Etempvar _queryp (tptr tschar))
                                                           (Expr.Etempvar _path (tptr tschar))
                                                           tlong)])
                                                      (Stmt.Sset _endslash
                                                        (Expr.Etempvar _t'57 (tptr tvoid)))))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _endslash (tptr tschar))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _pathlen
                                                        (Expr.Ebinop Binop.Oadd
                                                          (Expr.Ebinop Binop.Osub
                                                            (Expr.Etempvar _endslash (tptr tschar))
                                                            (Expr.Etempvar _path (tptr tschar))
                                                            tlong)
                                                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                          tlong))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall (some _t'58)
                                                            (Expr.Evar _malloc 
                                                            (Ty.Tfunction
                                                              [tulong]
                                                              (tptr tvoid)
                                                              cc_default))
                                                            [(Expr.Ebinop Binop.Oadd
                                                               (Expr.Etempvar _pathlen tulong)
                                                               (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                               tulong)])
                                                          (Stmt.Sassign
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _path
                                                              (tptr tschar))
                                                            (Expr.Etempvar _t'58 (tptr tvoid))))
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'214
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _path
                                                              (tptr tschar)))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _t'214 (tptr tschar))
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'218
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                (Stmt.Scall none
                                                                  (Expr.Evar _memcpy 
                                                                  (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    (tptr tvoid)
                                                                    cc_default))
                                                                  [(Expr.Etempvar _t'218 (tptr tschar)),
                                                                   (Expr.Etempvar _path (tptr tschar)),
                                                                   (Expr.Etempvar _pathlen tulong)]))
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'217
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                  (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'217 (tptr tschar))
                                                                    (Expr.Etempvar _pathlen tulong)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'216
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'59)
                                                                    (Expr.Evar _sanitize_cookie_path 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'216 (tptr tschar))]))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'59 (tptr tschar))))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'215
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'215 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sskip)))))
                                                            (Stmt.Sset _badcookie
                                                              (Expr.Ecast
                                                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                tbool))))))
                                                    Stmt.Sskip)))
                                              Stmt.Sskip))
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sifthenelse (Expr.Etempvar _badcookie tbool)
                                                (Stmt.Sset _t'62
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'213
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _name (tptr tschar)))
                                                  (Stmt.Sset _t'62
                                                    (Expr.Ecast
                                                      (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _t'213 (tptr tschar))
                                                        tint) tbool))))
                                              (Stmt.Sifthenelse (Expr.Etempvar _t'62 tint)
                                                (Stmt.Ssequence
                                                  (Stmt.Scall none
                                                    (Expr.Evar _freecookie 
                                                    (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _Cookie noattr))]
                                                      tvoid cc_default))
                                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                  (Stmt.Sreturn (some 
                                                    (Expr.Ecast
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                      (tptr tvoid)))))
                                                Stmt.Sskip))
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'212
                                                (Expr.Efield
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                      (Ty.Tstruct _Curl_easy noattr))
                                                    _req
                                                    (Ty.Tstruct _SingleRequest noattr))
                                                  _setcookies tuchar))
                                              (Stmt.Sassign
                                                (Expr.Efield
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                      (Ty.Tstruct _Curl_easy noattr))
                                                    _req
                                                    (Ty.Tstruct _SingleRequest noattr))
                                                  _setcookies tuchar)
                                                (Expr.Ebinop Binop.Oadd
                                                  (Expr.Etempvar _t'212 tuchar)
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  tint)))))))))))))
                        (Stmt.Ssequence
                          (Stmt.Sassign (Expr.Evar _tok_buf (tptr tschar))
                            (Expr.Ecast
                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                              (tptr tvoid)))
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Scall (some _t'63)
                                (Expr.Evar _strncmp (Ty.Tfunction
                                                      [(tptr tschar),
                                                       (tptr tschar), tulong]
                                                      tint cc_default))
                                [(Expr.Etempvar _lineptr (tptr tschar)),
                                 (Expr.Evar ___stringlit_1 (tarray tschar 11)),
                                 (Expr.Econst_int (Integers.Int.repr 10) tint)])
                              (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                  (Expr.Etempvar _t'63 tint)
                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                  tint)
                                (Stmt.Ssequence
                                  (Stmt.Sset _lineptr
                                    (Expr.Ebinop Binop.Oadd
                                      (Expr.Etempvar _lineptr (tptr tschar))
                                      (Expr.Econst_int (Integers.Int.repr 10) tint)
                                      (tptr tschar)))
                                  (Stmt.Sassign
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                        (Ty.Tstruct _Cookie noattr))
                                      _httponly tbool)
                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                Stmt.Sskip))
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Sset _t'211
                                  (Expr.Ederef
                                    (Expr.Ebinop Binop.Oadd
                                      (Expr.Etempvar _lineptr (tptr tschar))
                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                      (tptr tschar)) tschar))
                                (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                    (Expr.Etempvar _t'211 tschar)
                                                    (Expr.Econst_int (Integers.Int.repr 35) tint)
                                                    tint)
                                  (Stmt.Ssequence
                                    (Stmt.Scall none
                                      (Expr.Evar _free (Ty.Tfunction
                                                         [(tptr tvoid)] tvoid
                                                         cc_default))
                                      [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                    (Stmt.Sreturn (some (Expr.Ecast
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                          (tptr tvoid)))))
                                  Stmt.Sskip))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Scall (some _t'64)
                                    (Expr.Evar _strchr (Ty.Tfunction
                                                         [(tptr tschar),
                                                          tint] (tptr tschar)
                                                         cc_default))
                                    [(Expr.Etempvar _lineptr (tptr tschar)),
                                     (Expr.Econst_int (Integers.Int.repr 13) tint)])
                                  (Stmt.Sset _ptr__1
                                    (Expr.Etempvar _t'64 (tptr tschar))))
                                (Stmt.Ssequence
                                  (Stmt.Sifthenelse (Expr.Etempvar _ptr__1 (tptr tschar))
                                    (Stmt.Sassign
                                      (Expr.Ederef
                                        (Expr.Etempvar _ptr__1 (tptr tschar))
                                        tschar)
                                      (Expr.Econst_int (Integers.Int.repr 0) tint))
                                    Stmt.Sskip)
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Scall (some _t'65)
                                        (Expr.Evar _strchr (Ty.Tfunction
                                                             [(tptr tschar),
                                                              tint]
                                                             (tptr tschar)
                                                             cc_default))
                                        [(Expr.Etempvar _lineptr (tptr tschar)),
                                         (Expr.Econst_int (Integers.Int.repr 10) tint)])
                                      (Stmt.Sset _ptr__1
                                        (Expr.Etempvar _t'65 (tptr tschar))))
                                    (Stmt.Ssequence
                                      (Stmt.Sifthenelse (Expr.Etempvar _ptr__1 (tptr tschar))
                                        (Stmt.Sassign
                                          (Expr.Ederef
                                            (Expr.Etempvar _ptr__1 (tptr tschar))
                                            tschar)
                                          (Expr.Econst_int (Integers.Int.repr 0) tint))
                                        Stmt.Sskip)
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Scall (some _t'66)
                                            (Expr.Evar _strtok_r (Ty.Tfunction
                                                                   [(tptr tschar),
                                                                    (tptr tschar),
                                                                    (tptr (tptr tschar))]
                                                                   (tptr tschar)
                                                                   cc_default))
                                            [(Expr.Etempvar _lineptr (tptr tschar)),
                                             (Expr.Evar ___stringlit_2 (tarray tschar 2)),
                                             (Expr.Eaddrof
                                               (Expr.Evar _tok_buf (tptr tschar))
                                               (tptr (tptr tschar)))])
                                          (Stmt.Sset _firstptr
                                            (Expr.Etempvar _t'66 (tptr tschar))))
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sset _ptr__1
                                                (Expr.Etempvar _firstptr (tptr tschar)))
                                              (Stmt.Sset _fields
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                            (Stmt.Sloop
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sifthenelse (Expr.Etempvar _ptr__1 (tptr tschar))
                                                    (Stmt.Sset _t'67
                                                      (Expr.Ecast
                                                        (Expr.Eunop Unop.Onotbool
                                                          (Expr.Etempvar _badcookie tbool)
                                                          tint) tbool))
                                                    (Stmt.Sset _t'67
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'67 tint)
                                                    Stmt.Sskip
                                                    Stmt.Sbreak))
                                                (Stmt.Sswitch (Expr.Etempvar _fields tint)
                                                  (LStmts.LScons (some 0)
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'210
                                                          (Expr.Ederef
                                                            (Expr.Ebinop Binop.Oadd
                                                              (Expr.Etempvar _ptr__1 (tptr tschar))
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              (tptr tschar))
                                                            tschar))
                                                        (Stmt.Sifthenelse 
                                                          (Expr.Ebinop Binop.Oeq
                                                            (Expr.Etempvar _t'210 tschar)
                                                            (Expr.Econst_int (Integers.Int.repr 46) tint)
                                                            tint)
                                                          (Stmt.Sset _ptr__1
                                                            (Expr.Ebinop Binop.Oadd
                                                              (Expr.Etempvar _ptr__1 (tptr tschar))
                                                              (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                              (tptr tschar)))
                                                          Stmt.Sskip))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall (some _t'69)
                                                            (Expr.Evar _strdup 
                                                            (Ty.Tfunction
                                                              [(tptr tschar)]
                                                              (tptr tschar)
                                                              cc_default))
                                                            [(Expr.Etempvar _ptr__1 (tptr tschar))])
                                                          (Stmt.Sassign
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _domain
                                                              (tptr tschar))
                                                            (Expr.Etempvar _t'69 (tptr tschar))))
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'209
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                  (Ty.Tstruct _Cookie noattr))
                                                                _domain
                                                                (tptr tschar)))
                                                            (Stmt.Sifthenelse 
                                                              (Expr.Eunop Unop.Onotbool
                                                                (Expr.Etempvar _t'209 (tptr tschar))
                                                                tint)
                                                              (Stmt.Sset _badcookie
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tbool))
                                                              Stmt.Sskip))
                                                          Stmt.Sbreak)))
                                                    (LStmts.LScons (some 1)
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Scall (some _t'70)
                                                              (Expr.Evar _curl_strequal 
                                                              (Ty.Tfunction
                                                                [(tptr tschar),
                                                                 (tptr tschar)]
                                                                tint
                                                                cc_default))
                                                              [(Expr.Etempvar _ptr__1 (tptr tschar)),
                                                               (Expr.Evar ___stringlit_5 (tarray tschar 5))])
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'70 tint)
                                                              (Stmt.Sset _t'71
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tint))
                                                              (Stmt.Sset _t'71
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                  tint))))
                                                          (Stmt.Sassign
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _tailmatch
                                                              tbool)
                                                            (Expr.Etempvar _t'71 tint)))
                                                        Stmt.Sbreak)
                                                      (LStmts.LScons (some 2)
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Scall (some _t'74)
                                                                (Expr.Evar _strcmp 
                                                                (Ty.Tfunction
                                                                  [(tptr tschar),
                                                                   (tptr tschar)]
                                                                  tint
                                                                  cc_default))
                                                                [(Expr.Evar ___stringlit_5 (tarray tschar 5)),
                                                                 (Expr.Etempvar _ptr__1 (tptr tschar))])
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'74 tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'76)
                                                                    (Expr.Evar _strcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_6 (tarray tschar 6)),
                                                                    (Expr.Etempvar _ptr__1 (tptr tschar))])
                                                                  (Stmt.Sset _t'75
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'76 tint)
                                                                    tbool)))
                                                                (Stmt.Sset _t'75
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'75 tint)
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'72)
                                                                    (Expr.Evar _strdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _ptr__1 (tptr tschar))])
                                                                  (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'72 (tptr tschar))))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'206
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'206 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'208
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'73)
                                                                    (Expr.Evar _sanitize_cookie_path 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'208 (tptr tschar))]))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'73 (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'207
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'207 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sskip)))))
                                                                  Stmt.Sbreak))
                                                              Stmt.Sskip))
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Scall (some _t'77)
                                                                (Expr.Evar _strdup 
                                                                (Ty.Tfunction
                                                                  [(tptr tschar)]
                                                                  (tptr tschar)
                                                                  cc_default))
                                                                [(Expr.Evar ___stringlit_7 (tarray tschar 2))])
                                                              (Stmt.Sassign
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _path
                                                                  (tptr tschar))
                                                                (Expr.Etempvar _t'77 (tptr tschar))))
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'205
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                (Stmt.Sifthenelse 
                                                                  (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'205 (tptr tschar))
                                                                    tint)
                                                                  (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                  Stmt.Sskip))
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'78)
                                                                    (Expr.Evar _strdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_7 (tarray tschar 2))])
                                                                  (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'78 (tptr tschar))))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'204
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'204 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sskip))
                                                                  (Stmt.Sset _fields
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _fields tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)))))))
                                                        (LStmts.LScons (some 3)
                                                          (Stmt.Ssequence
                                                            (Stmt.Sassign
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                  (Ty.Tstruct _Cookie noattr))
                                                                _secure
                                                                tbool)
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Scall (some _t'80)
                                                                  (Expr.Evar _curl_strequal 
                                                                  (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                  [(Expr.Etempvar _ptr__1 (tptr tschar)),
                                                                   (Expr.Evar ___stringlit_5 (tarray tschar 5))])
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'80 tint)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _secure tbool)
                                                                    (Stmt.Sset _t'79
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'203
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                                    (Ty.Tstruct _CookieInfo noattr))
                                                                    _running
                                                                    tbool))
                                                                    (Stmt.Sset _t'79
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'203 tbool)
                                                                    tbool))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'79 tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _secure
                                                                    tbool)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))))
                                                                  Stmt.Sskip))
                                                              Stmt.Sbreak))
                                                          (LStmts.LScons (some 4)
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Scall (some _t'81)
                                                                  (Expr.Evar _curlx_strtoofft 
                                                                  (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr (tptr tschar)),
                                                                    tint,
                                                                    (tptr tlong)]
                                                                    tint
                                                                    cc_default))
                                                                  [(Expr.Etempvar _ptr__1 (tptr tschar)),
                                                                   (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)),
                                                                   (Expr.Econst_int (Integers.Int.repr 10) tint),
                                                                   (Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _expires
                                                                    tlong)
                                                                    (tptr tlong))])
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'81 tint)
                                                                  (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                  Stmt.Sskip))
                                                              Stmt.Sbreak)
                                                            (LStmts.LScons (some 5)
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'82)
                                                                    (Expr.Evar _strdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _ptr__1 (tptr tschar))])
                                                                  (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'82 (tptr tschar))))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'198
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'198 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'202
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'84)
                                                                    (Expr.Evar _curl_strnequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_3 (tarray tschar 10)),
                                                                    (Expr.Etempvar _t'202 (tptr tschar)),
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)]))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'84 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'201
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _t'201 tuchar)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'200
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'83)
                                                                    (Expr.Evar _curl_strnequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_4 (tarray tschar 8)),
                                                                    (Expr.Etempvar _t'200 (tptr tschar)),
                                                                    (Expr.Econst_int (Integers.Int.repr 7) tint)]))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'83 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'199
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _prefix
                                                                    tuchar)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _t'199 tuchar)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)))
                                                                    Stmt.Sskip))))))
                                                                  Stmt.Sbreak))
                                                              (LStmts.LScons (some 6)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'85)
                                                                    (Expr.Evar _strdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _ptr__1 (tptr tschar))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _value
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'85 (tptr tschar))))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'197
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _value
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'197 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Sset _badcookie
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                LStmts.LSnil)))))))))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'68)
                                                    (Expr.Evar _strtok_r 
                                                    (Ty.Tfunction
                                                      [(tptr tschar),
                                                       (tptr tschar),
                                                       (tptr (tptr tschar))]
                                                      (tptr tschar)
                                                      cc_default))
                                                    [(Expr.Ecast
                                                       (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                       (tptr tvoid)),
                                                     (Expr.Evar ___stringlit_2 (tarray tschar 2)),
                                                     (Expr.Eaddrof
                                                       (Expr.Evar _tok_buf (tptr tschar))
                                                       (tptr (tptr tschar)))])
                                                  (Stmt.Sset _ptr__1
                                                    (Expr.Etempvar _t'68 (tptr tschar))))
                                                (Stmt.Sset _fields
                                                  (Expr.Ebinop Binop.Oadd
                                                    (Expr.Etempvar _fields tint)
                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                    tint)))))
                                          (Stmt.Ssequence
                                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                                (Expr.Econst_int (Integers.Int.repr 6) tint)
                                                                (Expr.Etempvar _fields tint)
                                                                tint)
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'86)
                                                    (Expr.Evar _strdup 
                                                    (Ty.Tfunction
                                                      [(tptr tschar)]
                                                      (tptr tschar)
                                                      cc_default))
                                                    [(Expr.Evar ___stringlit_8 (tarray tschar 1))])
                                                  (Stmt.Sassign
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _value (tptr tschar))
                                                    (Expr.Etempvar _t'86 (tptr tschar))))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'196
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _value (tptr tschar)))
                                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'196 (tptr tschar))
                                                                    tint)
                                                    (Stmt.Sset _badcookie
                                                      (Expr.Ecast
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                        tbool))
                                                    (Stmt.Sset _fields
                                                      (Expr.Ebinop Binop.Oadd
                                                        (Expr.Etempvar _fields tint)
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                        tint)))))
                                              Stmt.Sskip)
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _badcookie tbool)
                                                                    tint)
                                                  (Stmt.Sset _t'87
                                                    (Expr.Ecast
                                                      (Expr.Ebinop Binop.One
                                                        (Expr.Econst_int (Integers.Int.repr 7) tint)
                                                        (Expr.Etempvar _fields tint)
                                                        tint) tbool))
                                                  (Stmt.Sset _t'87
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                (Stmt.Sifthenelse (Expr.Etempvar _t'87 tint)
                                                  (Stmt.Sset _badcookie
                                                    (Expr.Ecast
                                                      (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                      tbool))
                                                  Stmt.Sskip))
                                              (Stmt.Sifthenelse (Expr.Etempvar _badcookie tbool)
                                                (Stmt.Ssequence
                                                  (Stmt.Scall none
                                                    (Expr.Evar _freecookie 
                                                    (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _Cookie noattr))]
                                                      tvoid cc_default))
                                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                  (Stmt.Sreturn (some 
                                                    (Expr.Ecast
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                      (tptr tvoid)))))
                                                Stmt.Sskip)))))))))))))
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Sset _t'194
                            (Expr.Efield
                              (Expr.Ederef
                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                (Ty.Tstruct _Cookie noattr)) _prefix tuchar))
                          (Stmt.Sifthenelse (Expr.Ebinop Binop.Oand
                                              (Expr.Etempvar _t'194 tuchar)
                                              (Expr.Ebinop Binop.Oshl
                                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                tint) tint)
                            (Stmt.Ssequence
                              (Stmt.Sset _t'195
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                    (Ty.Tstruct _Cookie noattr)) _secure
                                  tbool))
                              (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                  (Expr.Etempvar _t'195 tbool)
                                                  tint)
                                (Stmt.Ssequence
                                  (Stmt.Scall none
                                    (Expr.Evar _freecookie (Ty.Tfunction
                                                             [(tptr (Ty.Tstruct _Cookie noattr))]
                                                             tvoid
                                                             cc_default))
                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                  (Stmt.Sreturn (some (Expr.Ecast
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                        (tptr tvoid)))))
                                Stmt.Sskip))
                            Stmt.Sskip))
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Sset _t'189
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                  (Ty.Tstruct _Cookie noattr)) _prefix
                                tuchar))
                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Oand
                                                (Expr.Etempvar _t'189 tuchar)
                                                (Expr.Ebinop Binop.Oshl
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  tint) tint)
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'192
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                            (Ty.Tstruct _Cookie noattr))
                                          _secure tbool))
                                      (Stmt.Sifthenelse (Expr.Etempvar _t'192 tbool)
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'193
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                (Ty.Tstruct _Cookie noattr))
                                              _path (tptr tschar)))
                                          (Stmt.Sset _t'88
                                            (Expr.Ecast
                                              (Expr.Etempvar _t'193 (tptr tschar))
                                              tbool)))
                                        (Stmt.Sset _t'88
                                          (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                    (Stmt.Sifthenelse (Expr.Etempvar _t'88 tint)
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'191
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                (Ty.Tstruct _Cookie noattr))
                                              _path (tptr tschar)))
                                          (Stmt.Scall (some _t'90)
                                            (Expr.Evar _strcmp (Ty.Tfunction
                                                                 [(tptr tschar),
                                                                  (tptr tschar)]
                                                                 tint
                                                                 cc_default))
                                            [(Expr.Etempvar _t'191 (tptr tschar)),
                                             (Expr.Evar ___stringlit_7 (tarray tschar 2))]))
                                        (Stmt.Sset _t'89
                                          (Expr.Ecast
                                            (Expr.Ebinop Binop.Oeq
                                              (Expr.Etempvar _t'90 tint)
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                              tint) tbool)))
                                      (Stmt.Sset _t'89
                                        (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                  (Stmt.Sifthenelse (Expr.Etempvar _t'89 tint)
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'190
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                            (Ty.Tstruct _Cookie noattr))
                                          _tailmatch tbool))
                                      (Stmt.Sset _t'91
                                        (Expr.Ecast
                                          (Expr.Eunop Unop.Onotbool
                                            (Expr.Etempvar _t'190 tbool)
                                            tint) tbool)))
                                    (Stmt.Sset _t'91
                                      (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                (Stmt.Sifthenelse (Expr.Etempvar _t'91 tint)
                                  Stmt.Sskip
                                  (Stmt.Ssequence
                                    (Stmt.Scall none
                                      (Expr.Evar _freecookie (Ty.Tfunction
                                                               [(tptr (Ty.Tstruct _Cookie noattr))]
                                                               tvoid
                                                               cc_default))
                                      [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                    (Stmt.Sreturn (some (Expr.Ecast
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                          (tptr tvoid)))))))
                              Stmt.Sskip))
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Sset _t'187
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                        (Ty.Tstruct _CookieInfo noattr))
                                      _running tbool))
                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                      (Expr.Etempvar _t'187 tbool)
                                                      tint)
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'188
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                            (Ty.Tstruct _CookieInfo noattr))
                                          _newsession tbool))
                                      (Stmt.Sset _t'92
                                        (Expr.Ecast
                                          (Expr.Etempvar _t'188 tbool) tbool)))
                                    (Stmt.Sset _t'92
                                      (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                (Stmt.Sifthenelse (Expr.Etempvar _t'92 tint)
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'186
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                          (Ty.Tstruct _Cookie noattr))
                                        _expires tlong))
                                    (Stmt.Sset _t'93
                                      (Expr.Ecast
                                        (Expr.Eunop Unop.Onotbool
                                          (Expr.Etempvar _t'186 tlong) tint)
                                        tbool)))
                                  (Stmt.Sset _t'93
                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                              (Stmt.Sifthenelse (Expr.Etempvar _t'93 tint)
                                (Stmt.Ssequence
                                  (Stmt.Scall none
                                    (Expr.Evar _freecookie (Ty.Tfunction
                                                             [(tptr (Ty.Tstruct _Cookie noattr))]
                                                             tvoid
                                                             cc_default))
                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                  (Stmt.Sreturn (some (Expr.Ecast
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                        (tptr tvoid)))))
                                Stmt.Sskip))
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Sset _t'185
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                      (Ty.Tstruct _CookieInfo noattr))
                                    _running tbool))
                                (Stmt.Sassign
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                      (Ty.Tstruct _Cookie noattr))
                                    _livecookie tbool)
                                  (Expr.Etempvar _t'185 tbool)))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'184
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                            (Ty.Tstruct _CookieInfo noattr))
                                          _lastct tint))
                                      (Stmt.Sset _t'94
                                        (Expr.Ecast
                                          (Expr.Ebinop Binop.Oadd
                                            (Expr.Etempvar _t'184 tint)
                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                            tint) tint)))
                                    (Stmt.Sassign
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                          (Ty.Tstruct _CookieInfo noattr))
                                        _lastct tint)
                                      (Expr.Etempvar _t'94 tint)))
                                  (Stmt.Sassign
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                        (Ty.Tstruct _Cookie noattr))
                                      _creationtime tint)
                                    (Expr.Etempvar _t'94 tint)))
                                (Stmt.Ssequence
                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                      (Expr.Etempvar _noexpire tbool)
                                                      tint)
                                    (Stmt.Scall none
                                      (Expr.Evar _remove_expired (Ty.Tfunction
                                                                   [(tptr (Ty.Tstruct _CookieInfo noattr))]
                                                                   tvoid
                                                                   cc_default))
                                      [(Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))])
                                    Stmt.Sskip)
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Sifthenelse (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Etempvar _domain (tptr tschar))
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'183
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                    (Ty.Tstruct _Cookie noattr))
                                                  _domain (tptr tschar)))
                                              (Stmt.Sset _t'102
                                                (Expr.Ecast
                                                  (Expr.Etempvar _t'183 (tptr tschar))
                                                  tbool)))
                                            (Stmt.Sset _t'102
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'102 tint)
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'182
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _domain (tptr tschar)))
                                                  (Stmt.Scall (some _t'103)
                                                    (Expr.Evar _Curl_host_is_ipnum 
                                                    (Ty.Tfunction
                                                      [(tptr tschar)] tbool
                                                      cc_default))
                                                    [(Expr.Etempvar _t'182 (tptr tschar))]))
                                                (Stmt.Sset _t'101
                                                  (Expr.Ecast
                                                    (Expr.Eunop Unop.Onotbool
                                                      (Expr.Etempvar _t'103 tbool)
                                                      tint) tbool)))
                                              (Stmt.Sset _t'101
                                                (Expr.Ecast
                                                  (Expr.Etempvar _t'101 tint)
                                                  tbool)))
                                            (Stmt.Sset _t'101
                                              (Expr.Ecast
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                tbool))))
                                        (Stmt.Sset _t'101
                                          (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                      (Stmt.Sifthenelse (Expr.Etempvar _t'101 tint)
                                        (Stmt.Ssequence
                                          (Stmt.Sset _acceptable
                                            (Expr.Ecast
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                              tbool))
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Scall (some _t'95)
                                                (Expr.Evar _strlen (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                                [(Expr.Etempvar _domain (tptr tschar))])
                                              (Stmt.Sset _dlen
                                                (Expr.Etempvar _t'95 tulong)))
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'181
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _domain (tptr tschar)))
                                                  (Stmt.Scall (some _t'96)
                                                    (Expr.Evar _strlen 
                                                    (Ty.Tfunction
                                                      [(tptr tschar)] tulong
                                                      cc_default))
                                                    [(Expr.Etempvar _t'181 (tptr tschar))]))
                                                (Stmt.Sset _clen
                                                  (Expr.Etempvar _t'96 tulong)))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _dlen tulong)
                                                                    (Expr.Esizeof (tarray tschar 256) tulong)
                                                                    tint)
                                                    (Stmt.Sset _t'100
                                                      (Expr.Ecast
                                                        (Expr.Ebinop Binop.Olt
                                                          (Expr.Etempvar _clen tulong)
                                                          (Expr.Esizeof (tarray tschar 256) tulong)
                                                          tint) tbool))
                                                    (Stmt.Sset _t'100
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'100 tint)
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Scall (some _t'97)
                                                          (Expr.Evar _Curl_psl_use 
                                                          (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                                            (tptr (Ty.Tstruct _psl_ctx_st noattr))
                                                            cc_default))
                                                          [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                                                        (Stmt.Sset _psl
                                                          (Expr.Etempvar _t'97 (tptr (Ty.Tstruct _psl_ctx_st noattr)))))
                                                      (Stmt.Sifthenelse (Expr.Etempvar _psl (tptr (Ty.Tstruct _psl_ctx_st noattr)))
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall none
                                                            (Expr.Evar _Curl_strntolower 
                                                            (Ty.Tfunction
                                                              [(tptr tschar),
                                                               (tptr tschar),
                                                               tulong] tvoid
                                                              cc_default))
                                                            [(Expr.Evar _lcase (tarray tschar 256)),
                                                             (Expr.Etempvar _domain (tptr tschar)),
                                                             (Expr.Ebinop Binop.Oadd
                                                               (Expr.Etempvar _dlen tulong)
                                                               (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                               tulong)])
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'180
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Scall none
                                                                (Expr.Evar _Curl_strntolower 
                                                                (Ty.Tfunction
                                                                  [(tptr tschar),
                                                                   (tptr tschar),
                                                                   tulong]
                                                                  tvoid
                                                                  cc_default))
                                                                [(Expr.Evar _lcookie (tarray tschar 256)),
                                                                 (Expr.Etempvar _t'180 (tptr tschar)),
                                                                 (Expr.Ebinop Binop.Oadd
                                                                   (Expr.Etempvar _clen tulong)
                                                                   (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                   tulong)]))
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Scall (some _t'98)
                                                                  (Expr.Evar _psl_is_cookie_domain_acceptable 
                                                                  (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _psl_ctx_st noattr)),
                                                                    (tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                  [(Expr.Etempvar _psl (tptr (Ty.Tstruct _psl_ctx_st noattr))),
                                                                   (Expr.Evar _lcase (tarray tschar 256)),
                                                                   (Expr.Evar _lcookie (tarray tschar 256))])
                                                                (Stmt.Sset _acceptable
                                                                  (Expr.Ecast
                                                                    (Expr.Etempvar _t'98 tint)
                                                                    tbool)))
                                                              (Stmt.Scall none
                                                                (Expr.Evar _Curl_psl_release 
                                                                (Ty.Tfunction
                                                                  [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                                                  tvoid
                                                                  cc_default))
                                                                [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))]))))
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall (some _t'99)
                                                            (Expr.Evar _bad_domain 
                                                            (Ty.Tfunction
                                                              [(tptr tschar)]
                                                              tbool
                                                              cc_default))
                                                            [(Expr.Etempvar _domain (tptr tschar))])
                                                          (Stmt.Sset _acceptable
                                                            (Expr.Ecast
                                                              (Expr.Eunop Unop.Onotbool
                                                                (Expr.Etempvar _t'99 tbool)
                                                                tint) tbool)))))
                                                    Stmt.Sskip))
                                                (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _acceptable tbool)
                                                                    tint)
                                                  (Stmt.Ssequence
                                                    (Stmt.Sloop
                                                      Stmt.Sskip
                                                      Stmt.Sbreak)
                                                    (Stmt.Ssequence
                                                      (Stmt.Scall none
                                                        (Expr.Evar _freecookie 
                                                        (Ty.Tfunction
                                                          [(tptr (Ty.Tstruct _Cookie noattr))]
                                                          tvoid cc_default))
                                                        [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                      (Stmt.Sreturn (some 
                                                        (Expr.Ecast
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                          (tptr tvoid))))))
                                                  Stmt.Sskip)))))
                                        Stmt.Sskip))
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'179
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                (Ty.Tstruct _Cookie noattr))
                                              _domain (tptr tschar)))
                                          (Stmt.Scall (some _t'104)
                                            (Expr.Evar _cookiehash (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                            [(Expr.Etempvar _t'179 (tptr tschar))]))
                                        (Stmt.Sset _myhash
                                          (Expr.Etempvar _t'104 tulong)))
                                      (Stmt.Ssequence
                                        (Stmt.Sset _clist
                                          (Expr.Ederef
                                            (Expr.Ebinop Binop.Oadd
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                  (Ty.Tstruct _CookieInfo noattr))
                                                _cookies
                                                (tarray (tptr (Ty.Tstruct _Cookie noattr)) 63))
                                              (Expr.Etempvar _myhash tulong)
                                              (tptr (tptr (Ty.Tstruct _Cookie noattr))))
                                            (tptr (Ty.Tstruct _Cookie noattr))))
                                        (Stmt.Ssequence
                                          (swhile
                                            (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'177
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _name (tptr tschar)))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'178
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                          (Ty.Tstruct _Cookie noattr))
                                                        _name (tptr tschar)))
                                                    (Stmt.Scall (some _t'116)
                                                      (Expr.Evar _curl_strequal 
                                                      (Ty.Tfunction
                                                        [(tptr tschar),
                                                         (tptr tschar)] tint
                                                        cc_default))
                                                      [(Expr.Etempvar _t'177 (tptr tschar)),
                                                       (Expr.Etempvar _t'178 (tptr tschar))])))
                                                (Stmt.Sifthenelse (Expr.Etempvar _t'116 tint)
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _matching_domains
                                                      (Expr.Ecast
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                        tbool))
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'175
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _domain
                                                              (tptr tschar)))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _t'175 (tptr tschar))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'176
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Sset _t'107
                                                                (Expr.Ecast
                                                                  (Expr.Etempvar _t'176 (tptr tschar))
                                                                  tbool)))
                                                            (Stmt.Sset _t'107
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'107 tint)
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'173
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'174
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar)))
                                                                (Stmt.Scall (some _t'105)
                                                                  (Expr.Evar _curl_strequal 
                                                                  (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                  [(Expr.Etempvar _t'173 (tptr tschar)),
                                                                   (Expr.Etempvar _t'174 (tptr tschar))])))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'105 tint)
                                                              (Stmt.Sset _matching_domains
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tbool))
                                                              Stmt.Sskip))
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'171
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Sifthenelse 
                                                                (Expr.Eunop Unop.Onotbool
                                                                  (Expr.Etempvar _t'171 (tptr tschar))
                                                                  tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'172
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar)))
                                                                  (Stmt.Sset _t'106
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'172 (tptr tschar))
                                                                    tint)
                                                                    tbool)))
                                                                (Stmt.Sset _t'106
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'106 tint)
                                                              (Stmt.Sset _matching_domains
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tbool))
                                                              Stmt.Sskip))))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sifthenelse (Expr.Etempvar _matching_domains tbool)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'170
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _t'111
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'170 (tptr tschar))
                                                                    tbool)))
                                                                  (Stmt.Sset _t'111
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'111 tint)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'169
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _t'112
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'169 (tptr tschar))
                                                                    tbool)))
                                                                  (Stmt.Sset _t'112
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'112 tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'168
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _secure
                                                                    tbool))
                                                                  (Stmt.Sset _t'113
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'168 tbool)
                                                                    tbool)))
                                                                (Stmt.Sset _t'113
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'113 tint)
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'167
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _secure
                                                                    tbool))
                                                                (Stmt.Sset _t'114
                                                                  (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'167 tbool)
                                                                    tint)
                                                                    tbool)))
                                                              (Stmt.Sset _t'114
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _t'114 tint)
                                                            (Stmt.Sset _t'115
                                                              (Expr.Ecast
                                                                (Expr.Eunop Unop.Onotbool
                                                                  (Expr.Etempvar _secure tbool)
                                                                  tint)
                                                                tbool))
                                                            (Stmt.Sset _t'115
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'115 tint)
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'166
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                (Stmt.Scall (some _t'108)
                                                                  (Expr.Evar _strchr 
                                                                  (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    tint]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                  [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'166 (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)),
                                                                   (Expr.Econst_int (Integers.Int.repr 47) tint)]))
                                                              (Stmt.Sset _sep__1
                                                                (Expr.Etempvar _t'108 (tptr tschar))))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sifthenelse (Expr.Etempvar _sep__1 (tptr tschar))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'165
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                  (Stmt.Sset _cllen
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _sep__1 (tptr tschar))
                                                                    (Expr.Etempvar _t'165 (tptr tschar))
                                                                    tlong)))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'164
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'109)
                                                                    (Expr.Evar _strlen 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'164 (tptr tschar))]))
                                                                  (Stmt.Sset _cllen
                                                                    (Expr.Etempvar _t'109 tulong))))
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'162
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'163
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'110)
                                                                    (Expr.Evar _curl_strnequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'162 (tptr tschar)),
                                                                    (Expr.Etempvar _t'163 (tptr tschar)),
                                                                    (Expr.Etempvar _cllen tulong)])))
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'110 tint)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _freecookie 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Cookie noattr))]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                                    (Stmt.Sreturn (some 
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))))
                                                                  Stmt.Sskip))))
                                                          Stmt.Sskip))))
                                                  Stmt.Sskip))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _replace_co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    tint)
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'160
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _name
                                                            (tptr tschar)))
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'161
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _name
                                                              (tptr tschar)))
                                                          (Stmt.Scall (some _t'127)
                                                            (Expr.Evar _curl_strequal 
                                                            (Ty.Tfunction
                                                              [(tptr tschar),
                                                               (tptr tschar)]
                                                              tint
                                                              cc_default))
                                                            [(Expr.Etempvar _t'160 (tptr tschar)),
                                                             (Expr.Etempvar _t'161 (tptr tschar))])))
                                                      (Stmt.Sset _t'126
                                                        (Expr.Ecast
                                                          (Expr.Etempvar _t'127 tint)
                                                          tbool)))
                                                    (Stmt.Sset _t'126
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'126 tint)
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'158
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _domain
                                                              (tptr tschar)))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _t'158 (tptr tschar))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'159
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Sset _t'120
                                                                (Expr.Ecast
                                                                  (Expr.Etempvar _t'159 (tptr tschar))
                                                                  tbool)))
                                                            (Stmt.Sset _t'120
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'120 tint)
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'156
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar)))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'157
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar)))
                                                                  (Stmt.Scall (some _t'117)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'156 (tptr tschar)),
                                                                    (Expr.Etempvar _t'157 (tptr tschar))])))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'117 tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'154
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _tailmatch
                                                                    tbool))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'155
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _tailmatch
                                                                    tbool))
                                                                    (Stmt.Sset _t'118
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'154 tbool)
                                                                    (Expr.Etempvar _t'155 tbool)
                                                                    tint)
                                                                    tbool))))
                                                                (Stmt.Sset _t'118
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'118 tint)
                                                              (Stmt.Sset _replace_old
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tbool))
                                                              Stmt.Sskip))
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'152
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Sifthenelse 
                                                                (Expr.Eunop Unop.Onotbool
                                                                  (Expr.Etempvar _t'152 (tptr tschar))
                                                                  tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'153
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _domain
                                                                    (tptr tschar)))
                                                                  (Stmt.Sset _t'119
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'153 (tptr tschar))
                                                                    tint)
                                                                    tbool)))
                                                                (Stmt.Sset _t'119
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'119 tint)
                                                              (Stmt.Sset _replace_old
                                                                (Expr.Ecast
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  tbool))
                                                              Stmt.Sskip))))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sifthenelse (Expr.Etempvar _replace_old tbool)
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'150
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _spath
                                                                  (tptr tschar)))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'150 (tptr tschar))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'151
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                  (Stmt.Sset _t'123
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'151 (tptr tschar))
                                                                    tbool)))
                                                                (Stmt.Sset _t'123
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'123 tint)
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'148
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'149
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'121)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'148 (tptr tschar)),
                                                                    (Expr.Etempvar _t'149 (tptr tschar))])))
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'121 tint)
                                                                  (Stmt.Sset _replace_old
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                  (Stmt.Sset _replace_old
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))))
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'146
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'146 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'147
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _t'122
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'147 (tptr tschar))
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'122
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'122 tint)
                                                                  (Stmt.Sset _replace_old
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                  (Stmt.Sset _replace_old
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))))))
                                                          Stmt.Sskip)
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sifthenelse (Expr.Etempvar _replace_old tbool)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'145
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _livecookie
                                                                    tbool))
                                                                  (Stmt.Sset _t'124
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'145 tbool)
                                                                    tint)
                                                                    tbool)))
                                                                (Stmt.Sset _t'124
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'124 tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'144
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _livecookie
                                                                    tbool))
                                                                  (Stmt.Sset _t'125
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'144 tbool)
                                                                    tbool)))
                                                                (Stmt.Sset _t'125
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'125 tint)
                                                              (Stmt.Ssequence
                                                                (Stmt.Scall none
                                                                  (Expr.Evar _freecookie 
                                                                  (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Cookie noattr))]
                                                                    tvoid
                                                                    cc_default))
                                                                  [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                                (Stmt.Sreturn (some 
                                                                  (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))))
                                                              Stmt.Sskip))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _replace_old tbool)
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _replace_co
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr))))
                                                              (Stmt.Sset _replace_clist
                                                                (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))))
                                                            Stmt.Sskip))))
                                                    Stmt.Sskip))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _lastc
                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr))))
                                                  (Stmt.Sset _clist
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Ty.Tstruct _Cookie noattr))
                                                      _next
                                                      (tptr (Ty.Tstruct _Cookie noattr))))))))
                                          (Stmt.Ssequence
                                            (Stmt.Sifthenelse (Expr.Etempvar _replace_co (tptr (Ty.Tstruct _Cookie noattr)))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _co
                                                  (Expr.Etempvar _replace_co (tptr (Ty.Tstruct _Cookie noattr))))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _clist
                                                    (Expr.Etempvar _replace_clist (tptr (Ty.Tstruct _Cookie noattr))))
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'143
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                            (Ty.Tstruct _Cookie noattr))
                                                          _next
                                                          (tptr (Ty.Tstruct _Cookie noattr))))
                                                      (Stmt.Sassign
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                            (Ty.Tstruct _Cookie noattr))
                                                          _next
                                                          (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Expr.Etempvar _t'143 (tptr (Ty.Tstruct _Cookie noattr)))))
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'142
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _creationtime
                                                            tint))
                                                        (Stmt.Sassign
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _creationtime
                                                            tint)
                                                          (Expr.Etempvar _t'142 tint)))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'141
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _name
                                                              (tptr tschar)))
                                                          (Stmt.Scall none
                                                            (Expr.Evar _free 
                                                            (Ty.Tfunction
                                                              [(tptr tvoid)]
                                                              tvoid
                                                              cc_default))
                                                            [(Expr.Etempvar _t'141 (tptr tschar))]))
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'140
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                  (Ty.Tstruct _Cookie noattr))
                                                                _value
                                                                (tptr tschar)))
                                                            (Stmt.Scall none
                                                              (Expr.Evar _free 
                                                              (Ty.Tfunction
                                                                [(tptr tvoid)]
                                                                tvoid
                                                                cc_default))
                                                              [(Expr.Etempvar _t'140 (tptr tschar))]))
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'139
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                  _domain
                                                                  (tptr tschar)))
                                                              (Stmt.Scall none
                                                                (Expr.Evar _free 
                                                                (Ty.Tfunction
                                                                  [(tptr tvoid)]
                                                                  tvoid
                                                                  cc_default))
                                                                [(Expr.Etempvar _t'139 (tptr tschar))]))
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'138
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _path
                                                                    (tptr tschar)))
                                                                (Stmt.Scall none
                                                                  (Expr.Evar _free 
                                                                  (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                  [(Expr.Etempvar _t'138 (tptr tschar))]))
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'137
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _spath
                                                                    (tptr tschar)))
                                                                  (Stmt.Scall none
                                                                    (Expr.Evar _free 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'137 (tptr tschar))]))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'136
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _expirestr
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _free 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'136 (tptr tschar))]))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'135
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    _maxage
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _free 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'135 (tptr tschar))]))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr))
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                    (Ty.Tstruct _Cookie noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _free 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))])
                                                                    (Stmt.Sset _co
                                                                    (Expr.Etempvar _clist (tptr (Ty.Tstruct _Cookie noattr)))))))))))))))))
                                              Stmt.Sskip)
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'134
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                      (Ty.Tstruct _CookieInfo noattr))
                                                    _running tbool))
                                                (Stmt.Sifthenelse (Expr.Etempvar _t'134 tbool)
                                                  (Stmt.Sloop
                                                    Stmt.Sskip
                                                    Stmt.Sbreak)
                                                  Stmt.Sskip))
                                              (Stmt.Ssequence
                                                (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _replace_old tbool)
                                                                    tint)
                                                  (Stmt.Ssequence
                                                    (Stmt.Sifthenelse (Expr.Etempvar _lastc (tptr (Ty.Tstruct _Cookie noattr)))
                                                      (Stmt.Sassign
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _lastc (tptr (Ty.Tstruct _Cookie noattr)))
                                                            (Ty.Tstruct _Cookie noattr))
                                                          _next
                                                          (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr))))
                                                      (Stmt.Sassign
                                                        (Expr.Ederef
                                                          (Expr.Ebinop Binop.Oadd
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                                (Ty.Tstruct _CookieInfo noattr))
                                                              _cookies
                                                              (tarray (tptr (Ty.Tstruct _Cookie noattr)) 63))
                                                            (Expr.Etempvar _myhash tulong)
                                                            (tptr (tptr (Ty.Tstruct _Cookie noattr))))
                                                          (tptr (Ty.Tstruct _Cookie noattr)))
                                                        (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'133
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                            (Ty.Tstruct _CookieInfo noattr))
                                                          _numcookies tlong))
                                                      (Stmt.Sassign
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                            (Ty.Tstruct _CookieInfo noattr))
                                                          _numcookies tlong)
                                                        (Expr.Ebinop Binop.Oadd
                                                          (Expr.Etempvar _t'133 tlong)
                                                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                          tlong))))
                                                  Stmt.Sskip)
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'130
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                            (Ty.Tstruct _Cookie noattr))
                                                          _expires tlong))
                                                      (Stmt.Sifthenelse (Expr.Etempvar _t'130 tlong)
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'131
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                                (Ty.Tstruct _Cookie noattr))
                                                              _expires tlong))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'132
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                                  (Ty.Tstruct _CookieInfo noattr))
                                                                _next_expiration
                                                                tlong))
                                                            (Stmt.Sset _t'128
                                                              (Expr.Ecast
                                                                (Expr.Ebinop Binop.Olt
                                                                  (Expr.Etempvar _t'131 tlong)
                                                                  (Expr.Etempvar _t'132 tlong)
                                                                  tint)
                                                                tbool))))
                                                        (Stmt.Sset _t'128
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'128 tint)
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'129
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr)))
                                                              (Ty.Tstruct _Cookie noattr))
                                                            _expires tlong))
                                                        (Stmt.Sassign
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _c (tptr (Ty.Tstruct _CookieInfo noattr)))
                                                              (Ty.Tstruct _CookieInfo noattr))
                                                            _next_expiration
                                                            tlong)
                                                          (Expr.Etempvar _t'129 tlong)))
                                                      Stmt.Sskip))
                                                  (Stmt.Sreturn (some (Expr.Etempvar _co (tptr (Ty.Tstruct _Cookie noattr))))))))))))))))))))))))))))))
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _Cookie SU.Struct
   [(Member.Member_plain _next (tptr (Ty.Tstruct _Cookie noattr))),
    (Member.Member_plain _name (tptr tschar)),
    (Member.Member_plain _value (tptr tschar)),
    (Member.Member_plain _path (tptr tschar)),
    (Member.Member_plain _spath (tptr tschar)),
    (Member.Member_plain _domain (tptr tschar)),
    (Member.Member_plain _expires tlong),
    (Member.Member_plain _expirestr (tptr tschar)),
    (Member.Member_plain _maxage (tptr tschar)),
    (Member.Member_plain _creationtime tint),
    (Member.Member_plain _prefix tuchar),
    (Member.Member_plain _tailmatch tbool),
    (Member.Member_plain _secure tbool),
    (Member.Member_plain _livecookie tbool),
    (Member.Member_plain _httponly tbool)]
   noattr),
 (CompositeDef.Composite _CookieInfo SU.Struct
   [(Member.Member_plain _cookies
      (tarray (tptr (Ty.Tstruct _Cookie noattr)) 63)),
    (Member.Member_plain _next_expiration tlong),
    (Member.Member_plain _numcookies tlong),
    (Member.Member_plain _lastct tint), (Member.Member_plain _running tbool),
    (Member.Member_plain _newsession tbool)]
   noattr),
 (CompositeDef.Composite _SingleRequest SU.Struct
   [(Member.Member_plain _setcookies tuchar)]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _req (Ty.Tstruct _SingleRequest noattr))]
   noattr)]

def global_definitions : List (Ident × GlobDef FunDef Ty) :=
[(___compcert_va_int32,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_int32"
                                   (mksignature [XType.Xptr] XType.Xint
                                     cc_default)) [(tptr tvoid)] tuint
     cc_default)),
 (___compcert_va_int64,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_int64"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tvoid)] tulong
     cc_default)),
 (___compcert_va_float64,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_float64"
                                   (mksignature [XType.Xptr] XType.Xfloat
                                     cc_default)) [(tptr tvoid)] tdouble
     cc_default)),
 (___compcert_va_composite,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_composite"
                                   (mksignature [XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), tulong] (tptr tvoid) cc_default)),
 (___compcert_i64_dtos,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_dtos"
                                   (mksignature [XType.Xfloat] XType.Xlong
                                     cc_default)) [tdouble] tlong
     cc_default)),
 (___compcert_i64_dtou,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_dtou"
                                   (mksignature [XType.Xfloat] XType.Xlong
                                     cc_default)) [tdouble] tulong
     cc_default)),
 (___compcert_i64_stod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_stod"
                                   (mksignature [XType.Xlong] XType.Xfloat
                                     cc_default)) [tlong] tdouble
     cc_default)),
 (___compcert_i64_utod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_utod"
                                   (mksignature [XType.Xlong] XType.Xfloat
                                     cc_default)) [tulong] tdouble
     cc_default)),
 (___compcert_i64_stof,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_stof"
                                   (mksignature [XType.Xlong] XType.Xsingle
                                     cc_default)) [tlong] tfloat cc_default)),
 (___compcert_i64_utof,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_utof"
                                   (mksignature [XType.Xlong] XType.Xsingle
                                     cc_default)) [tulong] tfloat
     cc_default)),
 (___compcert_i64_sdiv,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_sdiv"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___compcert_i64_udiv,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_udiv"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default))
     [tulong, tulong] tulong cc_default)),
 (___compcert_i64_smod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_smod"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___compcert_i64_umod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_umod"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default))
     [tulong, tulong] tulong cc_default)),
 (___compcert_i64_shl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_shl"
                                   (mksignature [XType.Xlong, XType.Xint]
                                     XType.Xlong cc_default)) [tlong, tint]
     tlong cc_default)),
 (___compcert_i64_shr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_shr"
                                   (mksignature [XType.Xlong, XType.Xint]
                                     XType.Xlong cc_default)) [tulong, tint]
     tulong cc_default)),
 (___compcert_i64_sar,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_sar"
                                   (mksignature [XType.Xlong, XType.Xint]
                                     XType.Xlong cc_default)) [tlong, tint]
     tlong cc_default)),
 (___compcert_i64_smulh,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_smulh"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___compcert_i64_umulh,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_umulh"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default))
     [tulong, tulong] tulong cc_default)),
 (___stringlit_15, GlobDef.Gvar v___stringlit_15),
 (___stringlit_16, GlobDef.Gvar v___stringlit_16),
 (___stringlit_10, GlobDef.Gvar v___stringlit_10),
 (___stringlit_2, GlobDef.Gvar v___stringlit_2),
 (___stringlit_9, GlobDef.Gvar v___stringlit_9),
 (___stringlit_4, GlobDef.Gvar v___stringlit_4),
 (___stringlit_13, GlobDef.Gvar v___stringlit_13),
 (___stringlit_7, GlobDef.Gvar v___stringlit_7),
 (___stringlit_1, GlobDef.Gvar v___stringlit_1),
 (___stringlit_6, GlobDef.Gvar v___stringlit_6),
 (___stringlit_5, GlobDef.Gvar v___stringlit_5),
 (___stringlit_3, GlobDef.Gvar v___stringlit_3),
 (___stringlit_14, GlobDef.Gvar v___stringlit_14),
 (___stringlit_11, GlobDef.Gvar v___stringlit_11),
 (___stringlit_12, GlobDef.Gvar v___stringlit_12),
 (___stringlit_8, GlobDef.Gvar v___stringlit_8),
 (___builtin_bswap64,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap64"
                                   (mksignature [XType.Xlong] XType.Xlong
                                     cc_default)) [tulong] tulong
     cc_default)),
 (___builtin_bswap,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tuint cc_default)),
 (___builtin_bswap32,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap32"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tuint cc_default)),
 (___builtin_bswap16,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap16"
                                   (mksignature [XType.Xint16unsigned]
                                     XType.Xint16unsigned cc_default))
     [tushort] tushort cc_default)),
 (___builtin_clz,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clz"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tint cc_default)),
 (___builtin_clzl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clzl"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_clzll,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clzll"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_ctz,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_ctz"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tint cc_default)),
 (___builtin_ctzl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_ctzl"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_ctzll,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_ctzll"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_fabs,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fabs"
                                   (mksignature [XType.Xfloat] XType.Xfloat
                                     cc_default)) [tdouble] tdouble
     cc_default)),
 (___builtin_fabsf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fabsf"
                                   (mksignature [XType.Xsingle] XType.Xsingle
                                     cc_default)) [tfloat] tfloat
     cc_default)),
 (___builtin_fsqrt,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fsqrt"
                                   (mksignature [XType.Xfloat] XType.Xfloat
                                     cc_default)) [tdouble] tdouble
     cc_default)),
 (___builtin_sqrt,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_sqrt"
                                   (mksignature [XType.Xfloat] XType.Xfloat
                                     cc_default)) [tdouble] tdouble
     cc_default)),
 (___builtin_memcpy_aligned,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_memcpy_aligned"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong,
                                      XType.Xlong] XType.Xvoid cc_default))
     [(tptr tvoid), (tptr tvoid), tulong, tulong] tvoid cc_default)),
 (___builtin_sel,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_sel"
                                   (mksignature [XType.Xbool] XType.Xvoid
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [tbool] tvoid
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (___builtin_annot,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_annot"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [(tptr tschar)] tvoid
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (___builtin_annot_intval,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_annot_intval"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xint cc_default))
     [(tptr tschar), tint] tint cc_default)),
 (___builtin_membar,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_membar"
                                   (mksignature [] XType.Xvoid cc_default))
     [] tvoid cc_default)),
 (___builtin_va_start,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_start"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (___builtin_va_arg,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_arg"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr tvoid), tuint] tvoid cc_default)),
 (___builtin_va_copy,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_copy"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr tvoid), (tptr tvoid)] tvoid cc_default)),
 (___builtin_va_end,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_end"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (___builtin_unreachable,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_unreachable"
                                   (mksignature [] XType.Xvoid cc_default))
     [] tvoid cc_default)),
 (___builtin_expect,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_expect"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___builtin_cls,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_cls"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tint] tint cc_default)),
 (___builtin_clsl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clsl"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tlong] tint cc_default)),
 (___builtin_clsll,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clsll"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tlong] tint cc_default)),
 (___builtin_fmadd,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmadd"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fmsub,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmsub"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fnmadd,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fnmadd"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fnmsub,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fnmsub"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fmax,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmax"
                                   (mksignature [XType.Xfloat, XType.Xfloat]
                                     XType.Xfloat cc_default))
     [tdouble, tdouble] tdouble cc_default)),
 (___builtin_fmin,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmin"
                                   (mksignature [XType.Xfloat, XType.Xfloat]
                                     XType.Xfloat cc_default))
     [tdouble, tdouble] tdouble cc_default)),
 (___builtin_debug,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "__builtin_debug"
                                   (mksignature [XType.Xint] XType.Xvoid
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [tint] tvoid
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (_time,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "time"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tlong)] tlong
     cc_default)),
 (_calloc,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "calloc"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xptr cc_default)) [tulong, tulong]
     (tptr tvoid) cc_default)),
 (_malloc,
   GlobDef.Gfun (FunDef.External ExtFun.EF_malloc [tulong] (tptr tvoid)
     cc_default)),
 (_free,
   GlobDef.Gfun (FunDef.External ExtFun.EF_free [(tptr tvoid)] tvoid
     cc_default)),
 (_strlen,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strlen"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tschar)] tulong
     cc_default)),
 (_memrchr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "memrchr"
                                   (mksignature
                                     [XType.Xptr, XType.Xint, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), tint, tulong] (tptr tvoid) cc_default)),
 (_memcpy,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "memcpy"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), (tptr tvoid), tulong] (tptr tvoid) cc_default)),
 (_strchr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strchr"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr tschar), tint] (tptr tschar) cc_default)),
 (_strrchr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strrchr"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr tschar), tint] (tptr tschar) cc_default)),
 (_strdup,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strdup"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default)) [(tptr tschar)]
     (tptr tschar) cc_default)),
 (_strcmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strcmp"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_strncmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strncmp"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar), tulong] tint cc_default)),
 (_strtok_r,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strtok_r"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr]
                                     XType.Xptr cc_default))
     [(tptr tschar), (tptr tschar), (tptr (tptr tschar))] (tptr tschar)
     cc_default)),
 (_sscanf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "sscanf"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xptr] XType.Xint cc_default))
     [(tptr tschar), (tptr tschar), (tptr tschar), (tptr tschar)] tint
     cc_default)),
 (_curl_strequal,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_strequal"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_curl_strnequal,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_strnequal"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar), tulong] tint cc_default)),
 (_curlx_strtoofft,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curlx_strtoofft"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xint,
                                      XType.Xptr] XType.Xint cc_default))
     [(tptr tschar), (tptr (tptr tschar)), tint, (tptr tlong)] tint
     cc_default)),
 (_Curl_getdate_capped,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_getdate_capped"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tschar)] tlong
     cc_default)),
 (_Curl_host_is_ipnum,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_host_is_ipnum"
                                   (mksignature [XType.Xptr] XType.Xbool
                                     cc_default)) [(tptr tschar)] tbool
     cc_default)),
 (_Curl_psl_use,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_psl_use"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))]
     (tptr (Ty.Tstruct _psl_ctx_st noattr)) cc_default)),
 (_Curl_psl_release,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_psl_release"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))] tvoid cc_default)),
 (_Curl_strntolower,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_strntolower"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xvoid cc_default))
     [(tptr tschar), (tptr tschar), tulong] tvoid cc_default)),
 (_psl_is_cookie_domain_acceptable,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "psl_is_cookie_domain_acceptable"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _psl_ctx_st noattr)), (tptr tschar), (tptr tschar)]
     tint cc_default)),
 (_freecookie,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "freecookie"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _Cookie noattr))] tvoid cc_default)),
 (_cookiehash,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "cookiehash"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tschar)] tulong
     cc_default)),
 (_sanitize_cookie_path,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "sanitize_cookie_path"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default)) [(tptr tschar)]
     (tptr tschar) cc_default)),
 (_remove_expired,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "remove_expired"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _CookieInfo noattr))] tvoid cc_default)),
 (_invalid_octets,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "invalid_octets"
                                   (mksignature [XType.Xptr] XType.Xint
                                     cc_default)) [(tptr tschar)] tint
     cc_default)),
 (_strstore,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strstore"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (tptr tschar)), (tptr tschar)] tvoid cc_default)),
 (_tailmatch,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "tailmatch"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xbool cc_default))
     [(tptr tschar), (tptr tschar)] tbool cc_default)),
 (_bad_domain,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "bad_domain"
                                   (mksignature [XType.Xptr] XType.Xbool
                                     cc_default)) [(tptr tschar)] tbool
     cc_default)),
 (_Curl_cookie_add, GlobDef.Gfun (FunDef.Internal f_Curl_cookie_add))]

def public_idents : List Ident :=
[_Curl_cookie_add, _bad_domain, _tailmatch, _strstore, _invalid_octets,
 _remove_expired, _sanitize_cookie_path, _cookiehash, _freecookie,
 _psl_is_cookie_domain_acceptable, _Curl_strntolower, _Curl_psl_release,
 _Curl_psl_use, _Curl_host_is_ipnum, _Curl_getdate_capped, _curlx_strtoofft,
 _curl_strnequal, _curl_strequal, _sscanf, _strtok_r, _strncmp, _strcmp,
 _strdup, _strrchr, _strchr, _memcpy, _memrchr, _strlen, _free, _malloc,
 _calloc, _time, ___builtin_debug, ___builtin_fmin, ___builtin_fmax,
 ___builtin_fnmsub, ___builtin_fnmadd, ___builtin_fmsub, ___builtin_fmadd,
 ___builtin_clsll, ___builtin_clsl, ___builtin_cls, ___builtin_expect,
 ___builtin_unreachable, ___builtin_va_end, ___builtin_va_copy,
 ___builtin_va_arg, ___builtin_va_start, ___builtin_membar,
 ___builtin_annot_intval, ___builtin_annot, ___builtin_sel,
 ___builtin_memcpy_aligned, ___builtin_sqrt, ___builtin_fsqrt,
 ___builtin_fabsf, ___builtin_fabs, ___builtin_ctzll, ___builtin_ctzl,
 ___builtin_ctz, ___builtin_clzll, ___builtin_clzl, ___builtin_clz,
 ___builtin_bswap16, ___builtin_bswap32, ___builtin_bswap,
 ___builtin_bswap64, ___compcert_i64_umulh, ___compcert_i64_smulh,
 ___compcert_i64_sar, ___compcert_i64_shr, ___compcert_i64_shl,
 ___compcert_i64_umod, ___compcert_i64_smod, ___compcert_i64_udiv,
 ___compcert_i64_sdiv, ___compcert_i64_utof, ___compcert_i64_stof,
 ___compcert_i64_utod, ___compcert_i64_stod, ___compcert_i64_dtou,
 ___compcert_i64_dtos, ___compcert_va_composite, ___compcert_va_float64,
 ___compcert_va_int64, ___compcert_va_int32]

def prog : Program :=
  mkprogram composites global_definitions public_idents _main

end DebBookworm2023_46218_d1

