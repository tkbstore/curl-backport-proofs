import Clightdefs
open CC
set_option maxRecDepth 100000

namespace DebBookworm2023_38545_d1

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
  def source_file : String := "debbookworm2023_38545_d1.c"
  def normalized : Bool := true
end Info

def _CONNECT_AUTH_INIT : Ident := identOfString "CONNECT_AUTH_INIT"
def _CONNECT_REQ_INIT : Ident := identOfString "CONNECT_REQ_INIT"
def _CONNECT_REQ_SEND : Ident := identOfString "CONNECT_REQ_SEND"
def _CONNECT_RESOLVED : Ident := identOfString "CONNECT_RESOLVED"
def _CONNECT_RESOLVE_REMOTE : Ident := identOfString "CONNECT_RESOLVE_REMOTE"
def _CONNECT_SOCKS_READ_INIT : Ident := identOfString "CONNECT_SOCKS_READ_INIT"
def _ConnectBits : Ident := identOfString "ConnectBits"
def _Curl_SOCKS5_gssapi_negotiate : Ident := identOfString "Curl_SOCKS5_gssapi_negotiate"
def _Curl_addrinfo : Ident := identOfString "Curl_addrinfo"
def _Curl_async : Ident := identOfString "Curl_async"
def _Curl_cfilter : Ident := identOfString "Curl_cfilter"
def _Curl_dns_entry : Ident := identOfString "Curl_dns_entry"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_failf2 : Ident := identOfString "Curl_failf2"
def _Curl_failf3 : Ident := identOfString "Curl_failf3"
def _Curl_failf4 : Ident := identOfString "Curl_failf4"
def _Curl_fetch_addr : Ident := identOfString "Curl_fetch_addr"
def _Curl_inet_pton : Ident := identOfString "Curl_inet_pton"
def _Curl_printable_address : Ident := identOfString "Curl_printable_address"
def _Curl_resolv : Ident := identOfString "Curl_resolv"
def _Curl_resolv_check : Ident := identOfString "Curl_resolv_check"
def _Curl_resolv_unlock : Ident := identOfString "Curl_resolv_unlock"
def _UrlState : Ident := identOfString "UrlState"
def _UserDefined : Ident := identOfString "UserDefined"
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
def ___stringlit_17 : Ident := identOfString "__stringlit_17"
def ___stringlit_18 : Ident := identOfString "__stringlit_18"
def ___stringlit_19 : Ident := identOfString "__stringlit_19"
def ___stringlit_2 : Ident := identOfString "__stringlit_2"
def ___stringlit_20 : Ident := identOfString "__stringlit_20"
def ___stringlit_21 : Ident := identOfString "__stringlit_21"
def ___stringlit_22 : Ident := identOfString "__stringlit_22"
def ___stringlit_23 : Ident := identOfString "__stringlit_23"
def ___stringlit_3 : Ident := identOfString "__stringlit_3"
def ___stringlit_4 : Ident := identOfString "__stringlit_4"
def ___stringlit_5 : Ident := identOfString "__stringlit_5"
def ___stringlit_6 : Ident := identOfString "__stringlit_6"
def ___stringlit_7 : Ident := identOfString "__stringlit_7"
def ___stringlit_8 : Ident := identOfString "__stringlit_8"
def ___stringlit_9 : Ident := identOfString "__stringlit_9"
def _addr : Ident := identOfString "addr"
def _addrlen : Ident := identOfString "addrlen"
def _ai_addr : Ident := identOfString "ai_addr"
def _ai_family : Ident := identOfString "ai_family"
def _allow_gssapi : Ident := identOfString "allow_gssapi"
def _async : Ident := identOfString "async"
def _auth : Ident := identOfString "auth"
def _bits : Ident := identOfString "bits"
def _buffer : Ident := identOfString "buffer"
def _cf : Ident := identOfString "cf"
def _code : Ident := identOfString "code"
def _conn : Ident := identOfString "conn"
def _connectdata : Ident := identOfString "connectdata"
def _curl_msnprintf : Ident := identOfString "curl_msnprintf"
def _data : Ident := identOfString "data"
def _debbookworm2023_38545_keep : Ident := identOfString "debbookworm2023_38545_keep"
def _dest : Ident := identOfString "dest"
def _destlen : Ident := identOfString "destlen"
def _dns : Ident := identOfString "dns"
def _do_SOCKS5 : Ident := identOfString "do_SOCKS5"
def _done : Ident := identOfString "done"
def _hostname : Ident := identOfString "hostname"
def _hostname_len : Ident := identOfString "hostname_len"
def _hp : Ident := identOfString "hp"
def _httpproxy : Ident := identOfString "httpproxy"
def _i : Ident := identOfString "i"
def _i__1 : Ident := identOfString "i__1"
def _idx : Ident := identOfString "idx"
def _in6_addr : Ident := identOfString "in6_addr"
def _in_addr : Ident := identOfString "in_addr"
def _ip4 : Ident := identOfString "ip4"
def _ip6 : Ident := identOfString "ip6"
def _ipv6_ip : Ident := identOfString "ipv6_ip"
def _len : Ident := identOfString "len"
def _lookup : Ident := identOfString "lookup"
def _main : Ident := identOfString "main"
def _memcpy : Ident := identOfString "memcpy"
def _outp : Ident := identOfString "outp"
def _outstanding : Ident := identOfString "outstanding"
def _presult : Ident := identOfString "presult"
def _proxy_info : Ident := identOfString "proxy_info"
def _proxy_password : Ident := identOfString "proxy_password"
def _proxy_password_len : Ident := identOfString "proxy_password_len"
def _proxy_user : Ident := identOfString "proxy_user"
def _proxy_user_len : Ident := identOfString "proxy_user_len"
def _proxytype : Ident := identOfString "proxytype"
def _rc : Ident := identOfString "rc"
def _rc__1 : Ident := identOfString "rc__1"
def _remote_port : Ident := identOfString "remote_port"
def _result : Ident := identOfString "result"
def _s6_addr : Ident := identOfString "s6_addr"
def _s_addr : Ident := identOfString "s_addr"
def _saddr_in : Ident := identOfString "saddr_in"
def _saddr_in6 : Ident := identOfString "saddr_in6"
def _set : Ident := identOfString "set"
def _sin6_addr : Ident := identOfString "sin6_addr"
def _sin6_family : Ident := identOfString "sin6_family"
def _sin6_flowinfo : Ident := identOfString "sin6_flowinfo"
def _sin6_port : Ident := identOfString "sin6_port"
def _sin_addr : Ident := identOfString "sin_addr"
def _sin_family : Ident := identOfString "sin_family"
def _sin_port : Ident := identOfString "sin_port"
def _sockaddr : Ident := identOfString "sockaddr"
def _sockaddr_in : Ident := identOfString "sockaddr_in"
def _sockaddr_in6 : Ident := identOfString "sockaddr_in6"
def _socks5_gssapi_enctype : Ident := identOfString "socks5_gssapi_enctype"
def _socks5_resolve_local : Ident := identOfString "socks5_resolve_local"
def _socks5auth : Ident := identOfString "socks5auth"
def _socks_proxy : Ident := identOfString "socks_proxy"
def _socks_state : Ident := identOfString "socks_state"
def _socks_state_recv : Ident := identOfString "socks_state_recv"
def _socks_state_send : Ident := identOfString "socks_state_send"
def _socksreq : Ident := identOfString "socksreq"
def _socksstate : Ident := identOfString "socksstate"
def _state : Ident := identOfString "state"
def _strlen : Ident := identOfString "strlen"
def _sx : Ident := identOfString "sx"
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
def _t'12 : Ident := (Positive.ofNat 139)
def _t'13 : Ident := (Positive.ofNat 140)
def _t'14 : Ident := (Positive.ofNat 141)
def _t'15 : Ident := (Positive.ofNat 142)
def _t'16 : Ident := (Positive.ofNat 143)
def _t'17 : Ident := (Positive.ofNat 144)
def _t'18 : Ident := (Positive.ofNat 145)
def _t'19 : Ident := (Positive.ofNat 146)
def _t'2 : Ident := (Positive.ofNat 129)
def _t'20 : Ident := (Positive.ofNat 147)
def _t'21 : Ident := (Positive.ofNat 148)
def _t'22 : Ident := (Positive.ofNat 149)
def _t'23 : Ident := (Positive.ofNat 150)
def _t'24 : Ident := (Positive.ofNat 151)
def _t'25 : Ident := (Positive.ofNat 152)
def _t'26 : Ident := (Positive.ofNat 153)
def _t'27 : Ident := (Positive.ofNat 154)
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

def v___stringlit_5 : GlobVar Ty := {
  gvar_info := (tarray tschar 37),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 119)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_9 : GlobVar Ty := {
  gvar_info := (tarray tschar 4),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_12 : GlobVar Ty := {
  gvar_info := (tarray tschar 48),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 85)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 119)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 106)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 40)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 41)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_22 : GlobVar Ty := {
  gvar_info := (tarray tschar 23),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_14 : GlobVar Ty := {
  gvar_info := (tarray tschar 42),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 69)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_19 : GlobVar Ty := {
  gvar_info := (tarray tschar 44),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 85)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 71)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 65)),
                (InitData.Init_int8 (Integers.Int.repr 80)),
                (InitData.Init_int8 (Integers.Int.repr 73)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_7 : GlobVar Ty := {
  gvar_info := (tarray tschar 47),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 71)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 65)),
                (InitData.Init_int8 (Integers.Int.repr 80)),
                (InitData.Init_int8 (Integers.Int.repr 73)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_21 : GlobVar Ty := {
  gvar_info := (tarray tschar 57),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 85)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_17 : GlobVar Ty := {
  gvar_info := (tarray tschar 41),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 78)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 119)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_1 : GlobVar Ty := {
  gvar_info := (tarray tschar 31),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_4 : GlobVar Ty := {
  gvar_info := (tarray tschar 53),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 119)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 44)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_20 : GlobVar Ty := {
  gvar_info := (tarray tschar 53),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 82)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_8 : GlobVar Ty := {
  gvar_info := (tarray tschar 43),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 70)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 34)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 34)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_11 : GlobVar Ty := {
  gvar_info := (tarray tschar 32),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_13 : GlobVar Ty := {
  gvar_info := (tarray tschar 31),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_6 : GlobVar Ty := {
  gvar_info := (tarray tschar 23),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_10 : GlobVar Ty := {
  gvar_info := (tarray tschar 38),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_16 : GlobVar Ty := {
  gvar_info := (tarray tschar 24),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_18 : GlobVar Ty := {
  gvar_info := (tarray tschar 59),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 71)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 65)),
                (InitData.Init_int8 (Integers.Int.repr 80)),
                (InitData.Init_int8 (Integers.Int.repr 73)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 45)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_2 : GlobVar Ty := {
  gvar_info := (tarray tschar 27),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 107)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_3 : GlobVar Ty := {
  gvar_info := (tarray tschar 45),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 39)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 40)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 41)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_15 : GlobVar Ty := {
  gvar_info := (tarray tschar 41),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 69)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 119)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_23 : GlobVar Ty := {
  gvar_info := (tarray tschar 83),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 67)),
                (InitData.Init_int8 (Integers.Int.repr 75)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v_lookup : GlobVar Ty := {
  gvar_info := (tarray tint 9),
  gvar_init := [(InitData.Init_int32 (Integers.Int.repr 0)),
                (InitData.Init_int32 (Integers.Int.repr 20)),
                (InitData.Init_int32 (Integers.Int.repr 23)),
                (InitData.Init_int32 (Integers.Int.repr 22)),
                (InitData.Init_int32 (Integers.Int.repr 21)),
                (InitData.Init_int32 (Integers.Int.repr 19)),
                (InitData.Init_int32 (Integers.Int.repr 24)),
                (InitData.Init_int32 (Integers.Int.repr 18)),
                (InitData.Init_int32 (Integers.Int.repr 17))],
  gvar_readonly := true,
  gvar_volatile := false
}

def f_do_SOCKS5 : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_cf, (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                (_sx, (tptr (Ty.Tstruct _socks_state noattr))),
                (_data, (tptr (Ty.Tstruct _Curl_easy noattr)))],
  fn_vars := [(_dest, (tarray tschar 256)),
              (_dns, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
              (_ip4, (tarray tuchar 4)), (_ip6, (tarray tschar 16))],
  fn_temps := [(_conn, (tptr (Ty.Tstruct _connectdata noattr))),
               (_socksreq, (tptr tuchar)), (_idx, tint), (_result, tint),
               (_presult, tint), (_socks5_resolve_local, tbool),
               (_hostname_len, tulong), (_len, tlong), (_auth, tuchar),
               (_allow_gssapi, tbool), (_proxy_user_len, tulong),
               (_proxy_password_len, tulong), (_rc, tint),
               (_hp, (tptr (Ty.Tstruct _Curl_addrinfo noattr))),
               (_destlen, tulong), (_i, tint),
               (_saddr_in, (tptr (Ty.Tstruct _sockaddr_in noattr))),
               (_i__1, tint),
               (_saddr_in6, (tptr (Ty.Tstruct _sockaddr_in6 noattr))),
               (_rc__1, tint), (_code, tint), (_addrlen, tint),
               (_t'48, tint), (_t'47, tint), (_t'46, tint), (_t'45, tlong),
               (_t'44, tlong), (_t'43, tint), (_t'42, tlong), (_t'41, tlong),
               (_t'40, tlong), (_t'39, tlong), (_t'38, tint), (_t'37, tlong),
               (_t'36, tlong), (_t'35, tlong), (_t'34, tlong),
               (_t'33, tlong), (_t'32, tlong), (_t'31, tlong),
               (_t'30, tlong), (_t'29, tlong), (_t'28, tlong),
               (_t'27, tulong), (_t'26, tint),
               (_t'25, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'24, tint), (_t'23, tint), (_t'22, tint), (_t'21, tint),
               (_t'20, tlong), (_t'19, tint), (_t'18, tlong), (_t'17, tlong),
               (_t'16, tint), (_t'15, tulong), (_t'14, tulong),
               (_t'13, tint), (_t'12, tint), (_t'11, tint), (_t'10, tint),
               (_t'9, tint), (_t'8, tint), (_t'7, tint), (_t'6, tint),
               (_t'5, tint), (_t'4, tint), (_t'3, tint), (_t'2, tulong),
               (_t'1, tint), (_t'116, (tptr tschar)), (_t'115, tuchar),
               (_t'114, (tptr tschar)), (_t'113, tuchar), (_t'112, tint),
               (_t'111, (tptr tschar)), (_t'110, tlong), (_t'109, tlong),
               (_t'108, tuchar), (_t'107, tuchar), (_t'106, tuchar),
               (_t'105, tuchar), (_t'104, tuchar), (_t'103, tuchar),
               (_t'102, tlong), (_t'101, (tptr tschar)),
               (_t'100, (tptr tschar)), (_t'99, (tptr tschar)),
               (_t'98, (tptr tschar)), (_t'97, (tptr tschar)),
               (_t'96, (tptr tschar)), (_t'95, (tptr tschar)),
               (_t'94, (tptr tschar)), (_t'93, tlong), (_t'92, tuchar),
               (_t'91, tuchar), (_t'90, tuchar), (_t'89, tlong),
               (_t'88, tint), (_t'87, (tptr tschar)), (_t'86, tint),
               (_t'85, (tptr tschar)),
               (_t'84, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'83, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'82, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'81, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'80, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'79, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'78, (tptr tschar)), (_t'77, tint),
               (_t'76, (tptr (Ty.Tstruct _sockaddr noattr))),
               (_t'75, tuchar),
               (_t'74, (tptr (Ty.Tstruct _sockaddr noattr))),
               (_t'73, tuchar), (_t'72, tint), (_t'71, tint),
               (_t'70, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
               (_t'69, (tptr tschar)), (_t'68, (tptr tschar)),
               (_t'67, (tptr tschar)), (_t'66, tint), (_t'65, tint),
               (_t'64, tint), (_t'63, tint), (_t'62, tlong), (_t'61, tint),
               (_t'60, tuchar), (_t'59, (tptr tschar)), (_t'58, tuchar),
               (_t'57, tuchar), (_t'56, tlong), (_t'55, tuchar),
               (_t'54, tuchar), (_t'53, tuchar), (_t'52, tuchar),
               (_t'51, tint), (_t'50, tlong), (_t'49, tint)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _conn
    (Expr.Efield
      (Expr.Ederef
        (Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))
        (Ty.Tstruct _Curl_cfilter noattr)) _conn
      (tptr (Ty.Tstruct _connectdata noattr))))
  (Stmt.Ssequence
    (Stmt.Ssequence
      (Stmt.Sset _t'116
        (Expr.Efield
          (Expr.Efield
            (Expr.Ederef
              (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
              (Ty.Tstruct _Curl_easy noattr)) _state
            (Ty.Tstruct _UrlState noattr)) _buffer (tptr tschar)))
      (Stmt.Sset _socksreq
        (Expr.Ecast (Expr.Etempvar _t'116 (tptr tschar)) (tptr tuchar))))
    (Stmt.Ssequence
      (Stmt.Sassign
        (Expr.Ederef
          (Expr.Ebinop Binop.Oadd (Expr.Evar _dest (tarray tschar 256))
            (Expr.Econst_int (Integers.Int.repr 0) tint) (tptr tschar))
          tschar) (Expr.Econst_int (Integers.Int.repr 117) tint))
      (Stmt.Ssequence
        (Stmt.Sassign
          (Expr.Ederef
            (Expr.Ebinop Binop.Oadd (Expr.Evar _dest (tarray tschar 256))
              (Expr.Econst_int (Integers.Int.repr 1) tint) (tptr tschar))
            tschar) (Expr.Econst_int (Integers.Int.repr 110) tint))
        (Stmt.Ssequence
          (Stmt.Sassign
            (Expr.Ederef
              (Expr.Ebinop Binop.Oadd (Expr.Evar _dest (tarray tschar 256))
                (Expr.Econst_int (Integers.Int.repr 2) tint) (tptr tschar))
              tschar) (Expr.Econst_int (Integers.Int.repr 107) tint))
          (Stmt.Ssequence
            (Stmt.Sassign
              (Expr.Ederef
                (Expr.Ebinop Binop.Oadd (Expr.Evar _dest (tarray tschar 256))
                  (Expr.Econst_int (Integers.Int.repr 3) tint) (tptr tschar))
                tschar) (Expr.Econst_int (Integers.Int.repr 110) tint))
            (Stmt.Ssequence
              (Stmt.Sassign
                (Expr.Ederef
                  (Expr.Ebinop Binop.Oadd
                    (Expr.Evar _dest (tarray tschar 256))
                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                    (tptr tschar)) tschar)
                (Expr.Econst_int (Integers.Int.repr 111) tint))
              (Stmt.Ssequence
                (Stmt.Sassign
                  (Expr.Ederef
                    (Expr.Ebinop Binop.Oadd
                      (Expr.Evar _dest (tarray tschar 256))
                      (Expr.Econst_int (Integers.Int.repr 5) tint)
                      (tptr tschar)) tschar)
                  (Expr.Econst_int (Integers.Int.repr 119) tint))
                (Stmt.Ssequence
                  (Stmt.Sassign
                    (Expr.Ederef
                      (Expr.Ebinop Binop.Oadd
                        (Expr.Evar _dest (tarray tschar 256))
                        (Expr.Econst_int (Integers.Int.repr 6) tint)
                        (tptr tschar)) tschar)
                    (Expr.Econst_int (Integers.Int.repr 110) tint))
                  (Stmt.Ssequence
                    (Stmt.Sassign
                      (Expr.Ederef
                        (Expr.Ebinop Binop.Oadd
                          (Expr.Evar _dest (tarray tschar 256))
                          (Expr.Econst_int (Integers.Int.repr 7) tint)
                          (tptr tschar)) tschar)
                      (Expr.Econst_int (Integers.Int.repr 0) tint))
                    (Stmt.Ssequence
                      (Stmt.Sassign
                        (Expr.Ederef
                          (Expr.Ebinop Binop.Oadd
                            (Expr.Evar _dest (tarray tschar 256))
                            (Expr.Econst_int (Integers.Int.repr 8) tint)
                            (tptr tschar)) tschar)
                        (Expr.Econst_int (Integers.Int.repr 0) tint))
                      (Stmt.Ssequence
                        (Stmt.Sassign
                          (Expr.Ederef
                            (Expr.Ebinop Binop.Oadd
                              (Expr.Evar _dest (tarray tschar 256))
                              (Expr.Econst_int (Integers.Int.repr 9) tint)
                              (tptr tschar)) tschar)
                          (Expr.Econst_int (Integers.Int.repr 0) tint))
                        (Stmt.Ssequence
                          (Stmt.Sassign
                            (Expr.Ederef
                              (Expr.Ebinop Binop.Oadd
                                (Expr.Evar _dest (tarray tschar 256))
                                (Expr.Econst_int (Integers.Int.repr 10) tint)
                                (tptr tschar)) tschar)
                            (Expr.Econst_int (Integers.Int.repr 0) tint))
                          (Stmt.Ssequence
                            (Stmt.Sassign
                              (Expr.Ederef
                                (Expr.Ebinop Binop.Oadd
                                  (Expr.Evar _dest (tarray tschar 256))
                                  (Expr.Econst_int (Integers.Int.repr 11) tint)
                                  (tptr tschar)) tschar)
                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                            (Stmt.Ssequence
                              (Stmt.Sassign
                                (Expr.Ederef
                                  (Expr.Ebinop Binop.Oadd
                                    (Expr.Evar _dest (tarray tschar 256))
                                    (Expr.Econst_int (Integers.Int.repr 12) tint)
                                    (tptr tschar)) tschar)
                                (Expr.Econst_int (Integers.Int.repr 0) tint))
                              (Stmt.Ssequence
                                (Stmt.Sassign
                                  (Expr.Ederef
                                    (Expr.Ebinop Binop.Oadd
                                      (Expr.Evar _dest (tarray tschar 256))
                                      (Expr.Econst_int (Integers.Int.repr 13) tint)
                                      (tptr tschar)) tschar)
                                  (Expr.Econst_int (Integers.Int.repr 0) tint))
                                (Stmt.Ssequence
                                  (Stmt.Sassign
                                    (Expr.Ederef
                                      (Expr.Ebinop Binop.Oadd
                                        (Expr.Evar _dest (tarray tschar 256))
                                        (Expr.Econst_int (Integers.Int.repr 14) tint)
                                        (tptr tschar)) tschar)
                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                  (Stmt.Ssequence
                                    (Stmt.Sassign
                                      (Expr.Ederef
                                        (Expr.Ebinop Binop.Oadd
                                          (Expr.Evar _dest (tarray tschar 256))
                                          (Expr.Econst_int (Integers.Int.repr 15) tint)
                                          (tptr tschar)) tschar)
                                      (Expr.Econst_int (Integers.Int.repr 0) tint))
                                    (Stmt.Ssequence
                                      (Stmt.Sassign
                                        (Expr.Ederef
                                          (Expr.Ebinop Binop.Oadd
                                            (Expr.Evar _dest (tarray tschar 256))
                                            (Expr.Econst_int (Integers.Int.repr 16) tint)
                                            (tptr tschar)) tschar)
                                        (Expr.Econst_int (Integers.Int.repr 0) tint))
                                      (Stmt.Ssequence
                                        (Stmt.Sassign
                                          (Expr.Ederef
                                            (Expr.Ebinop Binop.Oadd
                                              (Expr.Evar _dest (tarray tschar 256))
                                              (Expr.Econst_int (Integers.Int.repr 17) tint)
                                              (tptr tschar)) tschar)
                                          (Expr.Econst_int (Integers.Int.repr 0) tint))
                                        (Stmt.Ssequence
                                          (Stmt.Sassign
                                            (Expr.Ederef
                                              (Expr.Ebinop Binop.Oadd
                                                (Expr.Evar _dest (tarray tschar 256))
                                                (Expr.Econst_int (Integers.Int.repr 18) tint)
                                                (tptr tschar)) tschar)
                                            (Expr.Econst_int (Integers.Int.repr 0) tint))
                                          (Stmt.Ssequence
                                            (Stmt.Sassign
                                              (Expr.Ederef
                                                (Expr.Ebinop Binop.Oadd
                                                  (Expr.Evar _dest (tarray tschar 256))
                                                  (Expr.Econst_int (Integers.Int.repr 19) tint)
                                                  (tptr tschar)) tschar)
                                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                                            (Stmt.Ssequence
                                              (Stmt.Sassign
                                                (Expr.Ederef
                                                  (Expr.Ebinop Binop.Oadd
                                                    (Expr.Evar _dest (tarray tschar 256))
                                                    (Expr.Econst_int (Integers.Int.repr 20) tint)
                                                    (tptr tschar)) tschar)
                                                (Expr.Econst_int (Integers.Int.repr 0) tint))
                                              (Stmt.Ssequence
                                                (Stmt.Sassign
                                                  (Expr.Ederef
                                                    (Expr.Ebinop Binop.Oadd
                                                      (Expr.Evar _dest (tarray tschar 256))
                                                      (Expr.Econst_int (Integers.Int.repr 21) tint)
                                                      (tptr tschar)) tschar)
                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                (Stmt.Ssequence
                                                  (Stmt.Sassign
                                                    (Expr.Ederef
                                                      (Expr.Ebinop Binop.Oadd
                                                        (Expr.Evar _dest (tarray tschar 256))
                                                        (Expr.Econst_int (Integers.Int.repr 22) tint)
                                                        (tptr tschar))
                                                      tschar)
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sassign
                                                      (Expr.Ederef
                                                        (Expr.Ebinop Binop.Oadd
                                                          (Expr.Evar _dest (tarray tschar 256))
                                                          (Expr.Econst_int (Integers.Int.repr 23) tint)
                                                          (tptr tschar))
                                                        tschar)
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sassign
                                                        (Expr.Ederef
                                                          (Expr.Ebinop Binop.Oadd
                                                            (Expr.Evar _dest (tarray tschar 256))
                                                            (Expr.Econst_int (Integers.Int.repr 24) tint)
                                                            (tptr tschar))
                                                          tschar)
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sassign
                                                          (Expr.Ederef
                                                            (Expr.Ebinop Binop.Oadd
                                                              (Expr.Evar _dest (tarray tschar 256))
                                                              (Expr.Econst_int (Integers.Int.repr 25) tint)
                                                              (tptr tschar))
                                                            tschar)
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                        (Stmt.Ssequence
                                                          (Stmt.Sassign
                                                            (Expr.Ederef
                                                              (Expr.Ebinop Binop.Oadd
                                                                (Expr.Evar _dest (tarray tschar 256))
                                                                (Expr.Econst_int (Integers.Int.repr 26) tint)
                                                                (tptr tschar))
                                                              tschar)
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sassign
                                                              (Expr.Ederef
                                                                (Expr.Ebinop Binop.Oadd
                                                                  (Expr.Evar _dest (tarray tschar 256))
                                                                  (Expr.Econst_int (Integers.Int.repr 27) tint)
                                                                  (tptr tschar))
                                                                tschar)
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sassign
                                                                (Expr.Ederef
                                                                  (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 28) tint)
                                                                    (tptr tschar))
                                                                  tschar)
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                              (Stmt.Ssequence
                                                                (Stmt.Sassign
                                                                  (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 29) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 30) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 31) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 33) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 34) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 35) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 36) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 37) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 38) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 39) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 40) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 41) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 42) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 43) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 44) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 45) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 46) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 47) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 48) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 49) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 50) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 51) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 52) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 53) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 54) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 55) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 56) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 57) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 58) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 59) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 60) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 61) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 62) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 63) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 64) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 65) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 66) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 67) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 68) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 69) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 70) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 71) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 72) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 73) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 74) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 75) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 76) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 77) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 78) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 79) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 80) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 81) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 82) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 83) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 84) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 85) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 86) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 87) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 88) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 89) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 90) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 91) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 92) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 93) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 94) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 95) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 96) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 97) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 98) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 99) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 100) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 101) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 102) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 103) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 104) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 105) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 106) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 107) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 108) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 109) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 110) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 111) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 112) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 113) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 114) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 115) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 116) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 117) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 118) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 119) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 120) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 121) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 122) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 123) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 124) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 125) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 126) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 127) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 128) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 129) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 130) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 131) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 132) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 133) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 134) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 135) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 136) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 137) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 138) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 139) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 140) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 141) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 142) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 143) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 144) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 145) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 146) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 147) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 148) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 149) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 150) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 151) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 152) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 153) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 154) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 155) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 156) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 157) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 158) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 159) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 160) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 161) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 162) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 163) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 164) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 165) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 166) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 167) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 168) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 169) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 170) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 171) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 172) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 173) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 174) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 175) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 176) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 177) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 178) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 179) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 180) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 181) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 182) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 183) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 184) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 185) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 186) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 187) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 188) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 189) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 190) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 191) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 192) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 193) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 194) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 195) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 196) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 197) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 198) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 199) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 200) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 201) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 202) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 203) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 204) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 205) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 206) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 207) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 208) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 209) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 210) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 211) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 212) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 213) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 214) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 215) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 216) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 217) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 218) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 219) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 220) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 221) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 222) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 223) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 224) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 225) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 226) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 227) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 228) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 229) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 230) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 231) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 232) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 233) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 234) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 235) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 236) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 237) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 238) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 239) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 240) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 241) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 242) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 243) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 244) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 245) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 246) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 247) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 248) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 249) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 250) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 251) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 252) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 253) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 254) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    (tptr tschar))
                                                                    tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'115
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _socks_proxy
                                                                    (Ty.Tstruct _proxy_info noattr))
                                                                    _proxytype
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'115 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'1
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'1
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sset _socks5_resolve_local
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'1 tint)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'114
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'2)
                                                                    (Expr.Evar _strlen 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'114 (tptr tschar))]))
                                                                    (Stmt.Sset _hostname_len
                                                                    (Expr.Etempvar _t'2 tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'113
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _socks5auth
                                                                    tuchar))
                                                                    (Stmt.Sset _auth
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'113 tuchar)
                                                                    tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _allow_gssapi
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'49
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _state
                                                                    tint))
                                                                    (Stmt.Sswitch (Expr.Etempvar _t'49 tint)
                                                                    (LStmts.LScons (some 1)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'112
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _bits
                                                                    (Ty.Tstruct _ConnectBits noattr))
                                                                    _httpproxy
                                                                    tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'112 tint)
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _socks5_resolve_local tbool)
                                                                    tint)
                                                                    (Stmt.Sset _t'3
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _hostname_len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    tint)
                                                                    tbool))
                                                                    (Stmt.Sset _t'3
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'3 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_23 (tarray tschar 83))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 9) tint))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth tuchar)
                                                                    (Expr.Eunop Unop.Onotint
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tulong)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    tulong)
                                                                    tulong)
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth tuchar)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_user
                                                                    (tptr tschar))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth tuchar)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    (Stmt.Sset _allow_gssapi
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _idx
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'4
                                                                    (Expr.Etempvar _idx tint))
                                                                    (Stmt.Sset _idx
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'4 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'4 tint)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _idx
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _idx tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'5
                                                                    (Expr.Etempvar _idx tint))
                                                                    (Stmt.Sset _idx
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'5 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'5 tint)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _allow_gssapi tbool)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'6
                                                                    (Expr.Etempvar _idx tint))
                                                                    (Stmt.Sset _idx
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'6 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'6 tint)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'111
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'111 (tptr tschar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'7
                                                                    (Expr.Etempvar _idx tint))
                                                                    (Stmt.Sset _idx
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'7 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'7 tint)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _idx tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _socksreq (tptr tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Etempvar _idx tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'8)
                                                                    (Expr.Evar _socks_state_send 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 29) tint),
                                                                    (Expr.Evar ___stringlit_22 (tarray tschar 23))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'8 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'110
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'110 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)])
                                                                    (Stmt.Sgoto _CONNECT_SOCKS_READ_INIT))))))))))))))))))
                                                                    (LStmts.LScons (some 2)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'9)
                                                                    (Expr.Evar _socks_state_send 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 29) tint),
                                                                    (Expr.Evar ___stringlit_22 (tarray tschar 23))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'9 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'109
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'109 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Slabel _CONNECT_SOCKS_READ_INIT
                                                                    Stmt.Sskip)))
                                                                    (LStmts.LScons (some 3)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))))
                                                                    (LStmts.LScons (some 4)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'10)
                                                                    (Expr.Evar _socks_state_recv 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 15) tint),
                                                                    (Expr.Evar ___stringlit_16 (tarray tschar 24))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'10 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'102
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'102 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'103
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'103 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_20 (tarray tschar 53))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 2) tint))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'104
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'104 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)])
                                                                    (Stmt.Sgoto _CONNECT_REQ_INIT))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'105
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'105 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 6) tint)])
                                                                    (Stmt.Sgoto _CONNECT_AUTH_INIT))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _allow_gssapi tbool)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'108
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sset _t'13
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'108 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'13
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'13 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'11)
                                                                    (Expr.Evar _Curl_SOCKS5_gssapi_negotiate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'11 tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_19 (tarray tschar 44))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 4) tint))))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _allow_gssapi tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'107
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'107 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'12 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_18 (tarray tschar 59))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 5) tint))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'106
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'106 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_17 (tarray tschar 41))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 12) tint))))
                                                                    Stmt.Sskip)))))))))))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_21 (tarray tschar 57))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 32) tint))))))
                                                                    (LStmts.LScons (some 5)
                                                                    Stmt.Sbreak
                                                                    (LStmts.LScons none
                                                                    (Stmt.Ssequence
                                                                    Stmt.Sbreak
                                                                    (Stmt.Slabel _CONNECT_AUTH_INIT
                                                                    Stmt.Sskip))
                                                                    (LStmts.LScons (some 6)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'100
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'100 (tptr tschar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'101
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_password
                                                                    (tptr tschar)))
                                                                    (Stmt.Sset _t'16
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'101 (tptr tschar))
                                                                    tbool)))
                                                                    (Stmt.Sset _t'16
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'16 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'99
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'14)
                                                                    (Expr.Evar _strlen 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'99 (tptr tschar))]))
                                                                    (Stmt.Sset _proxy_user_len
                                                                    (Expr.Etempvar _t'14 tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'98
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_password
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'15)
                                                                    (Expr.Evar _strlen 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'98 (tptr tschar))]))
                                                                    (Stmt.Sset _proxy_password_len
                                                                    (Expr.Etempvar _t'15 tulong))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _proxy_user_len
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tulong))
                                                                    (Stmt.Sset _proxy_password_len
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tulong)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'17
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'17 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'17 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'18
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'18 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'18 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _proxy_user_len tulong)
                                                                    tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'97
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'97 (tptr tschar))
                                                                    (Stmt.Sset _t'19
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _proxy_user_len tulong)
                                                                    tbool))
                                                                    (Stmt.Sset _t'19
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'19 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _proxy_user_len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_14 (tarray tschar 42))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 11) tint))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'96
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _memcpy 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    (tptr tvoid)
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _len tlong)
                                                                    (tptr tuchar)),
                                                                    (Expr.Etempvar _t'96 (tptr tschar)),
                                                                    (Expr.Etempvar _proxy_user_len tulong)])))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Etempvar _proxy_user_len tulong)
                                                                    tulong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'20
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'20 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'20 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _proxy_password_len tulong)
                                                                    tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'95
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_password
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'95 (tptr tschar))
                                                                    (Stmt.Sset _t'21
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _proxy_password_len tulong)
                                                                    tbool))
                                                                    (Stmt.Sset _t'21
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'21 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _proxy_password_len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_15 (tarray tschar 41))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 10) tint))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'94
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _proxy_password
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _memcpy 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    (tptr tvoid)
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _len tlong)
                                                                    (tptr tuchar)),
                                                                    (Expr.Etempvar _t'94 (tptr tschar)),
                                                                    (Expr.Etempvar _proxy_password_len tulong)])))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Etempvar _proxy_password_len tulong)
                                                                    tulong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 7) tint)])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))))))))))))))
                                                                    (LStmts.LScons (some 7)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'22)
                                                                    (Expr.Evar _socks_state_send 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 28) tint),
                                                                    (Expr.Evar ___stringlit_13 (tarray tschar 31))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'22 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'93
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'93 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _socksreq (tptr tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 8) tint)])))))
                                                                    (LStmts.LScons (some 8)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'23)
                                                                    (Expr.Evar _socks_state_recv 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 14) tint),
                                                                    (Expr.Evar ___stringlit_11 (tarray tschar 32))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'23 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'89
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'89 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'90
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'90 tuchar)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'91
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'92
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf4 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    { cc_vararg := none, cc_unproto := true, cc_structret := false }))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_12 (tarray tschar 48)),
                                                                    (Expr.Etempvar _t'91 tuchar),
                                                                    (Expr.Etempvar _t'92 tuchar)])))
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 33) tint))))
                                                                    Stmt.Sskip)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)])
                                                                    (Stmt.Slabel _CONNECT_REQ_INIT
                                                                    Stmt.Sskip))))
                                                                    (LStmts.LScons (some 9)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _socks5_resolve_local tbool)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'87
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'88
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Scall (some _t'24)
                                                                    (Expr.Evar _Curl_resolv 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar),
                                                                    tint,
                                                                    tbool,
                                                                    (tptr (tptr (Ty.Tstruct _Curl_dns_entry noattr)))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Etempvar _t'87 (tptr tschar)),
                                                                    (Expr.Etempvar _t'88 tint),
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint),
                                                                    (Expr.Eaddrof
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (tptr (tptr (Ty.Tstruct _Curl_dns_entry noattr))))])))
                                                                    (Stmt.Sset _rc
                                                                    (Expr.Etempvar _t'24 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _rc tint)
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 27) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _rc tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint)])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 11) tint)])
                                                                    (Stmt.Sgoto _CONNECT_RESOLVED)))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Sgoto _CONNECT_RESOLVE_REMOTE))
                                                                    (LStmts.LScons (some 10)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'85
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'86
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Scall (some _t'25)
                                                                    (Expr.Evar _Curl_fetch_addr 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar),
                                                                    tint]
                                                                    (tptr (Ty.Tstruct _Curl_dns_entry noattr))
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Etempvar _t'85 (tptr tschar)),
                                                                    (Expr.Etempvar _t'86 tint)])))
                                                                    (Stmt.Sassign
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (Expr.Etempvar _t'25 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'83
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'83 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'84
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _async
                                                                    (Ty.Tstruct _Curl_async noattr))
                                                                    _dns
                                                                    (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (Expr.Etempvar _t'84 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _async
                                                                    (Ty.Tstruct _Curl_async noattr))
                                                                    _done
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'81
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'81 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'26)
                                                                    (Expr.Evar _Curl_resolv_check 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr (tptr (Ty.Tstruct _Curl_dns_entry noattr)))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Eaddrof
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (tptr (tptr (Ty.Tstruct _Curl_dns_entry noattr))))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'26 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'82
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'82 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 27) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    Stmt.Sskip)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Slabel _CONNECT_RESOLVED
                                                                    Stmt.Sskip))))
                                                                    (LStmts.LScons (some 11)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _hp
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'79
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'79 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'80
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Sset _hp
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'80 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))
                                                                    (Ty.Tstruct _Curl_dns_entry noattr))
                                                                    _addr
                                                                    (tptr (Ty.Tstruct _Curl_addrinfo noattr)))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _hp (tptr (Ty.Tstruct _Curl_addrinfo noattr)))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'78
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf3 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_8 (tarray tschar 43)),
                                                                    (Expr.Etempvar _t'78 (tptr tschar))]))
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 27) tint))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_printable_address 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_addrinfo noattr)),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _hp (tptr (Ty.Tstruct _Curl_addrinfo noattr))),
                                                                    (Expr.Evar _dest (tarray tschar 256)),
                                                                    (Expr.Esizeof (tarray tschar 256) tulong)])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'27)
                                                                    (Expr.Evar _strlen 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Evar _dest (tarray tschar 256))])
                                                                    (Stmt.Sset _destlen
                                                                    (Expr.Etempvar _t'27 tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'77
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _curl_msnprintf 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    tulong,
                                                                    (tptr tschar),
                                                                    tint]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _dest (tarray tschar 256))
                                                                    (Expr.Etempvar _destlen tulong)
                                                                    (tptr tschar)),
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Esizeof (tarray tschar 256) tulong)
                                                                    (Expr.Etempvar _destlen tulong)
                                                                    tulong),
                                                                    (Expr.Evar ___stringlit_9 (tarray tschar 4)),
                                                                    (Expr.Etempvar _t'77 tint)]))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'28
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'28 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'28 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'29
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'29 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'29 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'30 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'30 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'71
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _hp (tptr (Ty.Tstruct _Curl_addrinfo noattr)))
                                                                    (Ty.Tstruct _Curl_addrinfo noattr))
                                                                    _ai_family
                                                                    tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'71 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'31
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'31 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'31 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'76
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _hp (tptr (Ty.Tstruct _Curl_addrinfo noattr)))
                                                                    (Ty.Tstruct _Curl_addrinfo noattr))
                                                                    _ai_addr
                                                                    (tptr (Ty.Tstruct _sockaddr noattr))))
                                                                    (Stmt.Sset _saddr_in
                                                                    (Expr.Ecast
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'76 (tptr (Ty.Tstruct _sockaddr noattr)))
                                                                    (tptr tvoid))
                                                                    (tptr (Ty.Tstruct _sockaddr_in noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _i
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _i tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tint)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'32
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'32 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'75
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Ecast
                                                                    (Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _saddr_in (tptr (Ty.Tstruct _sockaddr_in noattr)))
                                                                    (Ty.Tstruct _sockaddr_in noattr))
                                                                    _sin_addr
                                                                    (Ty.Tstruct _in_addr noattr))
                                                                    _s_addr
                                                                    tuint)
                                                                    (tptr tuint))
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _i tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'32 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Etempvar _t'75 tuchar)))))
                                                                    (Stmt.Sset _i
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _i tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))))
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'72
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _hp (tptr (Ty.Tstruct _Curl_addrinfo noattr)))
                                                                    (Ty.Tstruct _Curl_addrinfo noattr))
                                                                    _ai_family
                                                                    tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'72 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'33
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'33 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'33 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'74
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _hp (tptr (Ty.Tstruct _Curl_addrinfo noattr)))
                                                                    (Ty.Tstruct _Curl_addrinfo noattr))
                                                                    _ai_addr
                                                                    (tptr (Ty.Tstruct _sockaddr noattr))))
                                                                    (Stmt.Sset _saddr_in6
                                                                    (Expr.Ecast
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'74 (tptr (Ty.Tstruct _sockaddr noattr)))
                                                                    (tptr tvoid))
                                                                    (tptr (Ty.Tstruct _sockaddr_in6 noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _i__1
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _i__1 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 16) tint)
                                                                    tint)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'34 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'73
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Ecast
                                                                    (Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _saddr_in6 (tptr (Ty.Tstruct _sockaddr_in6 noattr)))
                                                                    (Ty.Tstruct _sockaddr_in6 noattr))
                                                                    _sin6_addr
                                                                    (Ty.Tstruct _in6_addr noattr))
                                                                    _s6_addr
                                                                    (tarray tuchar 16))
                                                                    (tptr (tarray tuchar 16)))
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _i__1 tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'34 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Etempvar _t'73 tuchar)))))
                                                                    (Stmt.Sset _i__1
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _i__1 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))))
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _hp
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf3 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_10 (tarray tschar 38)),
                                                                    (Expr.Evar _dest (tarray tschar 256))]))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'70
                                                                    (Expr.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_resolv_unlock 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_dns_entry noattr))]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Etempvar _t'70 (tptr (Ty.Tstruct _Curl_dns_entry noattr)))]))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sgoto _CONNECT_REQ_SEND)
                                                                    (Stmt.Slabel _CONNECT_RESOLVE_REMOTE
                                                                    Stmt.Sskip))))))))))))))
                                                                    (LStmts.LScons (some 12)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'35
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'35 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'35 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'36 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'36 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'37
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'37 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'37 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _socks5_resolve_local tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'66
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _bits
                                                                    (Ty.Tstruct _ConnectBits noattr))
                                                                    _ipv6_ip
                                                                    tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'66 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'69
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'38)
                                                                    (Expr.Evar _Curl_inet_pton 
                                                                    (Ty.Tfunction
                                                                    [tint,
                                                                    (tptr tschar),
                                                                    (tptr tvoid)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Econst_int (Integers.Int.repr 10) tint),
                                                                    (Expr.Etempvar _t'69 (tptr tschar)),
                                                                    (Expr.Evar _ip6 (tarray tschar 16))]))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Etempvar _t'38 tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'39
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'39 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'39 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _memcpy 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    (tptr tvoid)
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _len tlong)
                                                                    (tptr tuchar)),
                                                                    (Expr.Evar _ip6 (tarray tschar 16)),
                                                                    (Expr.Esizeof (tarray tschar 16) tulong)])
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Esizeof (tarray tschar 16) tulong)
                                                                    tulong)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'68
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'43)
                                                                    (Expr.Evar _Curl_inet_pton 
                                                                    (Ty.Tfunction
                                                                    [tint,
                                                                    (tptr tschar),
                                                                    (tptr tvoid)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Econst_int (Integers.Int.repr 2) tint),
                                                                    (Expr.Etempvar _t'68 (tptr tschar)),
                                                                    (Expr.Evar _ip4 (tarray tuchar 4))]))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Etempvar _t'43 tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'40
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'40 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'40 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _memcpy 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    (tptr tvoid)
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _len tlong)
                                                                    (tptr tuchar)),
                                                                    (Expr.Evar _ip4 (tarray tuchar 4)),
                                                                    (Expr.Esizeof (tarray tuchar 4) tulong)])
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Esizeof (tarray tuchar 4) tulong)
                                                                    tulong))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'41
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'41 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'41 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'42
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'42 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'42 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _hostname_len tulong)
                                                                    tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'67
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _memcpy 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    (tptr tvoid)
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _len tlong)
                                                                    (tptr tuchar)),
                                                                    (Expr.Etempvar _t'67 (tptr tschar)),
                                                                    (Expr.Etempvar _hostname_len tulong)]))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Etempvar _hostname_len tulong)
                                                                    tulong)))))))))
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Slabel _CONNECT_REQ_SEND
                                                                    Stmt.Sskip))))))
                                                                    (LStmts.LScons (some 13)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'44
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'44 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'65
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'44 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Ebinop Binop.Oshr
                                                                    (Expr.Etempvar _t'65 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 8) tint)
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    tint)
                                                                    tuchar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'45
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'45 tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'64
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Etempvar _t'45 tlong)
                                                                    (tptr tuchar))
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _t'64 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 255) tint)
                                                                    tint)
                                                                    tuchar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'63
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _socks5_gssapi_enctype
                                                                    tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'63 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_7 (tarray tschar 47))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 6) tint))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _socksreq (tptr tuchar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Etempvar _len tlong))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 14) tint)]))))))
                                                                    (LStmts.LScons (some 14)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'46)
                                                                    (Expr.Evar _socks_state_send 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 30) tint),
                                                                    (Expr.Evar ___stringlit_6 (tarray tschar 23))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'46 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'62
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'62 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'61
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _socks5_gssapi_enctype
                                                                    tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'61 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_7 (tarray tschar 47))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 6) tint))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Etempvar _socksreq (tptr tuchar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 15) tint)]))))))
                                                                    (LStmts.LScons (some 15)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'47)
                                                                    (Expr.Evar _socks_state_recv 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 16) tint),
                                                                    (Expr.Evar ___stringlit_2 (tarray tschar 27))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'47 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'56
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'56 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'57
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'57 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_4 (tarray tschar 53))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 2) tint))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'58
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'58 tuchar)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _rc__1
                                                                    (Expr.Econst_int (Integers.Int.repr 25) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _code
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'59
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _hostname
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'60
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf4 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    { cc_vararg := none, cc_unproto := true, cc_structret := false }))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_3 (tarray tschar 45)),
                                                                    (Expr.Etempvar _t'59 (tptr tschar)),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'60 tuchar)
                                                                    tuchar)])))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _code tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    (Stmt.Sset _rc__1
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Evar _lookup (tarray tint 9))
                                                                    (Expr.Etempvar _code tint)
                                                                    (tptr tint))
                                                                    tint))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _rc__1 tint)))))))
                                                                    Stmt.Sskip)))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'52
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'52 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'55
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sset _addrlen
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'55 tuchar)
                                                                    tint)))
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)
                                                                    (Expr.Etempvar _addrlen tint)
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'53
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'53 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tint)
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 16) tint)
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'54
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    (tptr tuchar))
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'54 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    (Stmt.Sset _len
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_failf2 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Evar ___stringlit_5 (tarray tschar 37))])
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 1) tint))))))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'51
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _socks5_gssapi_enctype
                                                                    tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'51 tint)
                                                                    tint)
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong)
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _len tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                                    tlong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outp
                                                                    (tptr tuchar))
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _socksreq (tptr tuchar))
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                                    (tptr tuchar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 16) tint)])))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 17) tint)])
                                                                    Stmt.Sbreak))
                                                                    Stmt.Sskip)))))
                                                                    (LStmts.LScons (some 16)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'48)
                                                                    (Expr.Evar _socks_state_recv 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 13) tint),
                                                                    (Expr.Evar ___stringlit_1 (tarray tschar 31))])
                                                                    (Stmt.Sset _presult
                                                                    (Expr.Etempvar _t'48 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Etempvar _presult tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _presult tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'50
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr)))
                                                                    (Ty.Tstruct _socks_state noattr))
                                                                    _outstanding
                                                                    tlong))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'50 tlong)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _socksstate 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _socks_state noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _sx (tptr (Ty.Tstruct _socks_state noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 17) tint)])))
                                                                    LStmts.LSnil)))))))))))))))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
}

def v_debbookworm2023_38545_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _do_SOCKS5 (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _in_addr SU.Struct
   [(Member.Member_plain _s_addr tuint)]
   noattr),
 (CompositeDef.Composite _in6_addr SU.Struct
   [(Member.Member_plain _s6_addr (tarray tuchar 16))]
   noattr),
 (CompositeDef.Composite _sockaddr_in SU.Struct
   [(Member.Member_plain _sin_family tushort),
    (Member.Member_plain _sin_port tushort),
    (Member.Member_plain _sin_addr (Ty.Tstruct _in_addr noattr))]
   noattr),
 (CompositeDef.Composite _sockaddr_in6 SU.Struct
   [(Member.Member_plain _sin6_family tushort),
    (Member.Member_plain _sin6_port tushort),
    (Member.Member_plain _sin6_flowinfo tuint),
    (Member.Member_plain _sin6_addr (Ty.Tstruct _in6_addr noattr))]
   noattr),
 (CompositeDef.Composite _Curl_addrinfo SU.Struct
   [(Member.Member_plain _ai_family tint),
    (Member.Member_plain _ai_addr (tptr (Ty.Tstruct _sockaddr noattr)))]
   noattr),
 (CompositeDef.Composite _Curl_dns_entry SU.Struct
   [(Member.Member_plain _addr (tptr (Ty.Tstruct _Curl_addrinfo noattr)))]
   noattr),
 (CompositeDef.Composite _ConnectBits SU.Struct
   [(Member.Member_bitfield _httpproxy IntSize.I32 Signedness.Unsigned noattr
      1 false),
    (Member.Member_bitfield _ipv6_ip IntSize.I32 Signedness.Unsigned noattr 1
      false)]
   noattr),
 (CompositeDef.Composite _proxy_info SU.Struct
   [(Member.Member_plain _proxytype tuchar)]
   noattr),
 (CompositeDef.Composite _connectdata SU.Struct
   [(Member.Member_plain _socks_proxy (Ty.Tstruct _proxy_info noattr)),
    (Member.Member_plain _bits (Ty.Tstruct _ConnectBits noattr)),
    (Member.Member_plain _socks5_gssapi_enctype tint)]
   noattr),
 (CompositeDef.Composite _Curl_async SU.Struct
   [(Member.Member_plain _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
    (Member.Member_bitfield _done IntSize.I32 Signedness.Unsigned noattr 1
      false)]
   noattr),
 (CompositeDef.Composite _UrlState SU.Struct
   [(Member.Member_plain _buffer (tptr tschar)),
    (Member.Member_plain _async (Ty.Tstruct _Curl_async noattr))]
   noattr),
 (CompositeDef.Composite _UserDefined SU.Struct
   [(Member.Member_plain _socks5auth tuchar)]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _state (Ty.Tstruct _UrlState noattr)),
    (Member.Member_plain _set (Ty.Tstruct _UserDefined noattr))]
   noattr),
 (CompositeDef.Composite _Curl_cfilter SU.Struct
   [(Member.Member_plain _conn (tptr (Ty.Tstruct _connectdata noattr)))]
   noattr),
 (CompositeDef.Composite _socks_state SU.Struct
   [(Member.Member_plain _state tint),
    (Member.Member_plain _outstanding tlong),
    (Member.Member_plain _outp (tptr tuchar)),
    (Member.Member_plain _hostname (tptr tschar)),
    (Member.Member_plain _remote_port tint),
    (Member.Member_plain _proxy_user (tptr tschar)),
    (Member.Member_plain _proxy_password (tptr tschar))]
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
 (___stringlit_5, GlobDef.Gvar v___stringlit_5),
 (___stringlit_9, GlobDef.Gvar v___stringlit_9),
 (___stringlit_12, GlobDef.Gvar v___stringlit_12),
 (___stringlit_22, GlobDef.Gvar v___stringlit_22),
 (___stringlit_14, GlobDef.Gvar v___stringlit_14),
 (___stringlit_19, GlobDef.Gvar v___stringlit_19),
 (___stringlit_7, GlobDef.Gvar v___stringlit_7),
 (___stringlit_21, GlobDef.Gvar v___stringlit_21),
 (___stringlit_17, GlobDef.Gvar v___stringlit_17),
 (___stringlit_1, GlobDef.Gvar v___stringlit_1),
 (___stringlit_4, GlobDef.Gvar v___stringlit_4),
 (___stringlit_20, GlobDef.Gvar v___stringlit_20),
 (___stringlit_8, GlobDef.Gvar v___stringlit_8),
 (___stringlit_11, GlobDef.Gvar v___stringlit_11),
 (___stringlit_13, GlobDef.Gvar v___stringlit_13),
 (___stringlit_6, GlobDef.Gvar v___stringlit_6),
 (___stringlit_10, GlobDef.Gvar v___stringlit_10),
 (___stringlit_16, GlobDef.Gvar v___stringlit_16),
 (___stringlit_18, GlobDef.Gvar v___stringlit_18),
 (___stringlit_2, GlobDef.Gvar v___stringlit_2),
 (___stringlit_3, GlobDef.Gvar v___stringlit_3),
 (___stringlit_15, GlobDef.Gvar v___stringlit_15),
 (___stringlit_23, GlobDef.Gvar v___stringlit_23),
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
 (_socksstate,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "socksstate"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _socks_state noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr)), tint] tvoid cc_default)),
 (_socks_state_send,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "socks_state_send"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xint, XType.Xptr] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
      (tptr (Ty.Tstruct _socks_state noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr)), tint, (tptr tschar)] tint
     cc_default)),
 (_socks_state_recv,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "socks_state_recv"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xint, XType.Xptr] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
      (tptr (Ty.Tstruct _socks_state noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr)), tint, (tptr tschar)] tint
     cc_default)),
 (_strlen,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strlen"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tschar)] tulong
     cc_default)),
 (_memcpy,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "memcpy"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), (tptr tvoid), tulong] (tptr tvoid) cc_default)),
 (_Curl_inet_pton,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_inet_pton"
                                   (mksignature
                                     [XType.Xint, XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [tint, (tptr tschar), (tptr tvoid)] tint cc_default)),
 (_Curl_resolv,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_resolv"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xint,
                                      XType.Xbool, XType.Xptr] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar), tint, tbool,
      (tptr (tptr (Ty.Tstruct _Curl_dns_entry noattr)))] tint cc_default)),
 (_Curl_fetch_addr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_fetch_addr"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar), tint]
     (tptr (Ty.Tstruct _Curl_dns_entry noattr)) cc_default)),
 (_Curl_resolv_check,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_resolv_check"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (tptr (Ty.Tstruct _Curl_dns_entry noattr)))] tint cc_default)),
 (_Curl_resolv_unlock,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_resolv_unlock"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _Curl_dns_entry noattr))] tvoid cc_default)),
 (_Curl_printable_address,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_printable_address"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_addrinfo noattr)), (tptr tschar), tulong] tvoid
     cc_default)),
 (_Curl_SOCKS5_gssapi_negotiate,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_SOCKS5_gssapi_negotiate"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr))] tint cc_default)),
 (_curl_msnprintf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_msnprintf"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xptr,
                                      XType.Xint] XType.Xint cc_default))
     [(tptr tschar), tulong, (tptr tschar), tint] tint cc_default)),
 (_Curl_failf2,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_failf2"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar)] tvoid
     cc_default)),
 (_Curl_failf3,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_failf3"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar), (tptr tschar)]
     tvoid cc_default)),
 (_Curl_failf4,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_failf4"
                                   (mksignature [] XType.Xvoid
                                     { cc_vararg := none, cc_unproto := true, cc_structret := false }))
     [] tvoid
     { cc_vararg := none, cc_unproto := true, cc_structret := false })),
 (_lookup, GlobDef.Gvar v_lookup),
 (_do_SOCKS5, GlobDef.Gfun (FunDef.Internal f_do_SOCKS5)),
 (_debbookworm2023_38545_keep, GlobDef.Gvar v_debbookworm2023_38545_keep)]

def public_idents : List Ident :=
[_debbookworm2023_38545_keep, _Curl_failf4, _Curl_failf3, _Curl_failf2,
 _curl_msnprintf, _Curl_SOCKS5_gssapi_negotiate, _Curl_printable_address,
 _Curl_resolv_unlock, _Curl_resolv_check, _Curl_fetch_addr, _Curl_resolv,
 _Curl_inet_pton, _memcpy, _strlen, _socks_state_recv, _socks_state_send,
 _socksstate, ___builtin_debug, ___builtin_fmin, ___builtin_fmax,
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

end DebBookworm2023_38545_d1

