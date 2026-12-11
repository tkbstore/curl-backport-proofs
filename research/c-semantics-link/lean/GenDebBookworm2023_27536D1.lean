import Clightdefs
open CC

namespace DebBookworm2023_27536_d1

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
  def source_file : String := "debbookworm2023_27536_d1.c"
  def normalized : Bool := true
end Info

def _CApath : Ident := identOfString "CApath"
def _ConnectBits : Ident := identOfString "ConnectBits"
def _ConnectionExists : Ident := identOfString "ConnectionExists"
def _Curl_attach_connection : Ident := identOfString "Curl_attach_connection"
def _Curl_conn_is_connected : Ident := identOfString "Curl_conn_is_connected"
def _Curl_conncache_find_bundle : Ident := identOfString "Curl_conncache_find_bundle"
def _Curl_disconnect : Ident := identOfString "Curl_disconnect"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_handler : Ident := identOfString "Curl_handler"
def _Curl_llist : Ident := identOfString "Curl_llist"
def _Curl_llist_element : Ident := identOfString "Curl_llist_element"
def _Curl_multi : Ident := identOfString "Curl_multi"
def _Curl_multiplex_wanted : Ident := identOfString "Curl_multiplex_wanted"
def _Curl_resolver_asynch : Ident := identOfString "Curl_resolver_asynch"
def _Curl_share : Ident := identOfString "Curl_share"
def _Curl_share_unlock : Ident := identOfString "Curl_share_unlock"
def _Curl_ssl_config_matches : Ident := identOfString "Curl_ssl_config_matches"
def _Curl_timestrcmp : Ident := identOfString "Curl_timestrcmp"
def _IsMultiplexingPossible : Ident := identOfString "IsMultiplexingPossible"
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
def _account : Ident := identOfString "account"
def _alternative_to_user : Ident := identOfString "alternative_to_user"
def _bits : Ident := identOfString "bits"
def _bundle : Ident := identOfString "bundle"
def _canmultiplex : Ident := identOfString "canmultiplex"
def _ccc : Ident := identOfString "ccc"
def _check : Ident := identOfString "check"
def _chosen : Ident := identOfString "chosen"
def _close : Ident := identOfString "close"
def _conn_cache : Ident := identOfString "conn_cache"
def _conn_list : Ident := identOfString "conn_list"
def _conn_to_host : Ident := identOfString "conn_to_host"
def _conn_to_port : Ident := identOfString "conn_to_port"
def _conncache : Ident := identOfString "conncache"
def _connect_only : Ident := identOfString "connect_only"
def _connectbundle : Ident := identOfString "connectbundle"
def _connectdata : Ident := identOfString "connectdata"
def _connectdata_proto : Ident := identOfString "connectdata_proto"
def _connection_id : Ident := identOfString "connection_id"
def _curl_strequal : Ident := identOfString "curl_strequal"
def _curr : Ident := identOfString "curr"
def _data : Ident := identOfString "data"
def _debbookworm2023_27536_keep : Ident := identOfString "debbookworm2023_27536_keep"
def _e : Ident := identOfString "e"
def _easyq : Ident := identOfString "easyq"
def _entry : Ident := identOfString "entry"
def _extract_if_dead : Ident := identOfString "extract_if_dead"
def _flags : Ident := identOfString "flags"
def _force_reuse : Ident := identOfString "force_reuse"
def _foundPendingCandidate : Ident := identOfString "foundPendingCandidate"
def _ftp_conn : Ident := identOfString "ftp_conn"
def _ftpc : Ident := identOfString "ftpc"
def _get_protocol_family : Ident := identOfString "get_protocol_family"
def _gssapi_delegation : Ident := identOfString "gssapi_delegation"
def _handler : Ident := identOfString "handler"
def _head : Ident := identOfString "head"
def _host : Ident := identOfString "host"
def _hostname : Ident := identOfString "hostname"
def _httpversion : Ident := identOfString "httpversion"
def _httpwant : Ident := identOfString "httpwant"
def _ip_version : Ident := identOfString "ip_version"
def _ipver : Ident := identOfString "ipver"
def _localdev : Ident := identOfString "localdev"
def _localport : Ident := identOfString "localport"
def _localportrange : Ident := identOfString "localportrange"
def _main : Ident := identOfString "main"
def _match : Ident := identOfString "match"
def _multi : Ident := identOfString "multi"
def _multiplexed : Ident := identOfString "multiplexed"
def _multiuse : Ident := identOfString "multiuse"
def _name : Ident := identOfString "name"
def _needle : Ident := identOfString "needle"
def _next : Ident := identOfString "next"
def _oauth_bearer : Ident := identOfString "oauth_bearer"
def _passwd : Ident := identOfString "passwd"
def _pipewait : Ident := identOfString "pipewait"
def _prev : Ident := identOfString "prev"
def _primary_ip : Ident := identOfString "primary_ip"
def _proto : Ident := identOfString "proto"
def _protocol : Ident := identOfString "protocol"
def _ptr : Ident := identOfString "ptr"
def _remote_port : Ident := identOfString "remote_port"
def _sasl_authzid : Ident := identOfString "sasl_authzid"
def _scheme : Ident := identOfString "scheme"
def _set : Ident := identOfString "set"
def _share : Ident := identOfString "share"
def _size : Ident := identOfString "size"
def _ssl_config : Ident := identOfString "ssl_config"
def _ssl_primary_config : Ident := identOfString "ssl_primary_config"
def _state : Ident := identOfString "state"
def _strcmp : Ident := identOfString "strcmp"
def _tail : Ident := identOfString "tail"
def _tls_upgraded : Ident := identOfString "tls_upgraded"
def _use_ssl : Ident := identOfString "use_ssl"
def _user : Ident := identOfString "user"
def _usethis : Ident := identOfString "usethis"
def _waitpipe : Ident := identOfString "waitpipe"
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

def f_ConnectionExists : Function := {
  fn_return := tbool,
  fn_callconv := cc_default,
  fn_params := [(_data, (tptr (Ty.Tstruct _Curl_easy noattr))),
                (_needle, (tptr (Ty.Tstruct _connectdata noattr))),
                (_usethis, (tptr (tptr (Ty.Tstruct _connectdata noattr)))),
                (_force_reuse, (tptr tbool)), (_waitpipe, (tptr tbool))],
  fn_vars := [],
  fn_temps := [(_check, (tptr (Ty.Tstruct _connectdata noattr))),
               (_chosen, (tptr (Ty.Tstruct _connectdata noattr))),
               (_foundPendingCandidate, tbool), (_canmultiplex, tbool),
               (_bundle, (tptr (Ty.Tstruct _connectbundle noattr))),
               (_curr, (tptr (Ty.Tstruct _Curl_llist_element noattr))),
               (_match, tbool), (_multiplexed, tulong),
               (_e, (tptr (Ty.Tstruct _Curl_llist_element noattr))),
               (_entry, (tptr (Ty.Tstruct _Curl_easy noattr))),
               (_t'42, tint), (_t'41, tint), (_t'40, tint), (_t'39, tint),
               (_t'38, tint), (_t'37, tint), (_t'36, tint), (_t'35, tuint),
               (_t'34, tint), (_t'33, tint), (_t'32, tbool), (_t'31, tint),
               (_t'30, tint), (_t'29, tuint), (_t'28, tint), (_t'27, tint),
               (_t'26, tint), (_t'25, tint), (_t'24, tint), (_t'23, tint),
               (_t'22, tint), (_t'21, tint), (_t'20, tint), (_t'19, tint),
               (_t'18, tint), (_t'17, tint), (_t'16, tint), (_t'15, tint),
               (_t'14, tint), (_t'13, tint), (_t'12, tint), (_t'11, tint),
               (_t'10, tuint), (_t'9, tbool), (_t'8, tint), (_t'7, tint),
               (_t'6, tbool), (_t'5, tint), (_t'4, tbool), (_t'3, tint),
               (_t'2, (tptr (Ty.Tstruct _connectbundle noattr))),
               (_t'1, tbool),
               (_t'134, (tptr (Ty.Tstruct _conncache noattr))),
               (_t'133, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'132, tint), (_t'131, tint),
               (_t'130, (tptr (Ty.Tstruct _Curl_multi noattr))),
               (_t'129, tint), (_t'128, tint), (_t'127, tint),
               (_t'126, tuchar), (_t'125, tuchar), (_t'124, tuchar),
               (_t'123, tuchar), (_t'122, tint), (_t'121, tschar),
               (_t'120, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'119, tint), (_t'118, tuint),
               (_t'117, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'116, tuint),
               (_t'115, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'114, tuint),
               (_t'113, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'112, tint), (_t'111, tint), (_t'110, tint),
               (_t'109, tint), (_t'108, tulong),
               (_t'107, (tptr (Ty.Tstruct _Curl_multi noattr))),
               (_t'106, (tptr (Ty.Tstruct _Curl_multi noattr))),
               (_t'105, tulong), (_t'104, tushort), (_t'103, (tptr tschar)),
               (_t'102, tushort), (_t'101, tushort), (_t'100, tushort),
               (_t'99, tushort), (_t'98, (tptr tschar)),
               (_t'97, (tptr tschar)), (_t'96, (tptr tschar)),
               (_t'95, (tptr tschar)), (_t'94, (tptr tschar)),
               (_t'93, (tptr tschar)), (_t'92, (tptr tschar)),
               (_t'91, (tptr tschar)), (_t'90, (tptr tschar)),
               (_t'89, (tptr tschar)), (_t'88, (tptr tschar)),
               (_t'87, (tptr tschar)), (_t'86, tuint),
               (_t'85, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'84, tuchar), (_t'83, tuchar), (_t'82, tuchar),
               (_t'81, tuchar), (_t'80, tuchar), (_t'79, tuchar),
               (_t'78, tuint),
               (_t'77, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'76, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'75, (tptr tschar)), (_t'74, (tptr tschar)),
               (_t'73, (tptr tschar)), (_t'72, (tptr tschar)),
               (_t'71, tuchar), (_t'70, tuchar), (_t'69, tuchar),
               (_t'68, tuchar), (_t'67, (tptr tschar)),
               (_t'66, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'65, (tptr tschar)),
               (_t'64, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'63, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'62, tint), (_t'61, tuint),
               (_t'60, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'59, (tptr tschar)), (_t'58, (tptr tschar)), (_t'57, tint),
               (_t'56, tint), (_t'55, tint), (_t'54, tint),
               (_t'53, (tptr tschar)), (_t'52, (tptr tschar)), (_t'51, tint),
               (_t'50, tint), (_t'49, tuint),
               (_t'48, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'47, tuint),
               (_t'46, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'45, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'44, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'43, tint)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _chosen
    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
      (tptr (Ty.Tstruct _connectdata noattr))))
  (Stmt.Ssequence
    (Stmt.Sset _foundPendingCandidate
      (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) tbool))
    (Stmt.Ssequence
      (Stmt.Ssequence
        (Stmt.Scall (some _t'1)
          (Expr.Evar _IsMultiplexingPossible (Ty.Tfunction
                                               [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                (tptr (Ty.Tstruct _connectdata noattr))]
                                               tbool cc_default))
          [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
           (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))])
        (Stmt.Sset _canmultiplex
          (Expr.Ecast (Expr.Etempvar _t'1 tbool) tbool)))
      (Stmt.Ssequence
        (Stmt.Sassign
          (Expr.Ederef (Expr.Etempvar _force_reuse (tptr tbool)) tbool)
          (Expr.Econst_int (Integers.Int.repr 0) tint))
        (Stmt.Ssequence
          (Stmt.Sassign
            (Expr.Ederef (Expr.Etempvar _waitpipe (tptr tbool)) tbool)
            (Expr.Econst_int (Integers.Int.repr 0) tint))
          (Stmt.Ssequence
            (Stmt.Ssequence
              (Stmt.Ssequence
                (Stmt.Sset _t'134
                  (Expr.Efield
                    (Expr.Efield
                      (Expr.Ederef
                        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                        (Ty.Tstruct _Curl_easy noattr)) _state
                      (Ty.Tstruct _UrlState noattr)) _conn_cache
                    (tptr (Ty.Tstruct _conncache noattr))))
                (Stmt.Scall (some _t'2)
                  (Expr.Evar _Curl_conncache_find_bundle (Ty.Tfunction
                                                           [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                            (tptr (Ty.Tstruct _connectdata noattr)),
                                                            (tptr (Ty.Tstruct _conncache noattr))]
                                                           (tptr (Ty.Tstruct _connectbundle noattr))
                                                           cc_default))
                  [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                   (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr))),
                   (Expr.Etempvar _t'134 (tptr (Ty.Tstruct _conncache noattr)))]))
              (Stmt.Sset _bundle
                (Expr.Etempvar _t'2 (tptr (Ty.Tstruct _connectbundle noattr)))))
            (Stmt.Ssequence
              (Stmt.Sifthenelse (Expr.Etempvar _bundle (tptr (Ty.Tstruct _connectbundle noattr)))
                (Stmt.Ssequence
                  (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                  (Stmt.Ssequence
                    (Stmt.Sifthenelse (Expr.Etempvar _canmultiplex tbool)
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Sset _t'131
                            (Expr.Efield
                              (Expr.Ederef
                                (Expr.Etempvar _bundle (tptr (Ty.Tstruct _connectbundle noattr)))
                                (Ty.Tstruct _connectbundle noattr)) _multiuse
                              tint))
                          (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                              (Expr.Etempvar _t'131 tint)
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                              tint)
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Sset _t'132
                                  (Expr.Efield
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                        (Ty.Tstruct _Curl_easy noattr)) _set
                                      (Ty.Tstruct _UserDefined noattr))
                                    _pipewait tint))
                                (Stmt.Sifthenelse (Expr.Etempvar _t'132 tint)
                                  (Stmt.Ssequence
                                    (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                                    (Stmt.Ssequence
                                      (Stmt.Sassign
                                        (Expr.Ederef
                                          (Expr.Etempvar _waitpipe (tptr tbool))
                                          tbool)
                                        (Expr.Econst_int (Integers.Int.repr 1) tint))
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'133
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                (Ty.Tstruct _Curl_easy noattr))
                                              _share
                                              (tptr (Ty.Tstruct _Curl_share noattr))))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'133 (tptr (Ty.Tstruct _Curl_share noattr)))
                                            (Stmt.Scall none
                                              (Expr.Evar _Curl_share_unlock 
                                              (Ty.Tfunction
                                                [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                 tint] tint cc_default))
                                              [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                               (Expr.Econst_int (Integers.Int.repr 5) tint)])
                                            Stmt.Sskip))
                                        (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))))
                                  Stmt.Sskip))
                              (Stmt.Ssequence
                                (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                                (Stmt.Sset _canmultiplex
                                  (Expr.Ecast
                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                    tbool))))
                            Stmt.Sskip))
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Sset _t'129
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _bundle (tptr (Ty.Tstruct _connectbundle noattr)))
                                    (Ty.Tstruct _connectbundle noattr))
                                  _multiuse tint))
                              (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                  (Expr.Etempvar _t'129 tint)
                                                  (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                  tint)
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'130
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                          (Ty.Tstruct _Curl_easy noattr))
                                        _multi
                                        (tptr (Ty.Tstruct _Curl_multi noattr))))
                                    (Stmt.Scall (some _t'4)
                                      (Expr.Evar _Curl_multiplex_wanted 
                                      (Ty.Tfunction
                                        [(tptr (Ty.Tstruct _Curl_multi noattr))]
                                        tbool cc_default))
                                      [(Expr.Etempvar _t'130 (tptr (Ty.Tstruct _Curl_multi noattr)))]))
                                  (Stmt.Sset _t'3
                                    (Expr.Ecast
                                      (Expr.Eunop Unop.Onotbool
                                        (Expr.Etempvar _t'4 tbool) tint)
                                      tbool)))
                                (Stmt.Sset _t'3
                                  (Expr.Econst_int (Integers.Int.repr 0) tint))))
                            (Stmt.Sifthenelse (Expr.Etempvar _t'3 tint)
                              (Stmt.Ssequence
                                (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                                (Stmt.Sset _canmultiplex
                                  (Expr.Ecast
                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                    tbool)))
                              Stmt.Sskip))
                          (Stmt.Ssequence
                            (Stmt.Sset _t'128
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _bundle (tptr (Ty.Tstruct _connectbundle noattr)))
                                  (Ty.Tstruct _connectbundle noattr))
                                _multiuse tint))
                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                (Expr.Etempvar _t'128 tint)
                                                (Expr.Eunop Unop.Oneg
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  tint) tint)
                              (Stmt.Ssequence
                                (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                                (Stmt.Sset _canmultiplex
                                  (Expr.Ecast
                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                    tbool)))
                              Stmt.Sskip))))
                      Stmt.Sskip)
                    (Stmt.Ssequence
                      (Stmt.Sset _curr
                        (Expr.Efield
                          (Expr.Efield
                            (Expr.Ederef
                              (Expr.Etempvar _bundle (tptr (Ty.Tstruct _connectbundle noattr)))
                              (Ty.Tstruct _connectbundle noattr)) _conn_list
                            (Ty.Tstruct _Curl_llist noattr)) _head
                          (tptr (Ty.Tstruct _Curl_llist_element noattr))))
                      (swhile
                        (Expr.Etempvar _curr (tptr (Ty.Tstruct _Curl_llist_element noattr)))
                        (Stmt.Ssequence
                          (Stmt.Sset _match
                            (Expr.Ecast
                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                              tbool))
                          (Stmt.Ssequence
                            (Stmt.Sset _multiplexed
                              (Expr.Ecast
                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                tulong))
                            (Stmt.Ssequence
                              (Stmt.Sset _check
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _curr (tptr (Ty.Tstruct _Curl_llist_element noattr)))
                                    (Ty.Tstruct _Curl_llist_element noattr))
                                  _ptr (tptr tvoid)))
                              (Stmt.Ssequence
                                (Stmt.Sset _curr
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _curr (tptr (Ty.Tstruct _Curl_llist_element noattr)))
                                      (Ty.Tstruct _Curl_llist_element noattr))
                                    _next
                                    (tptr (Ty.Tstruct _Curl_llist_element noattr))))
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'126
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                            (Ty.Tstruct _connectdata noattr))
                                          _connect_only tuchar))
                                      (Stmt.Sifthenelse (Expr.Etempvar _t'126 tuchar)
                                        (Stmt.Sset _t'5
                                          (Expr.Econst_int (Integers.Int.repr 1) tint))
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'127
                                            (Expr.Efield
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                  (Ty.Tstruct _connectdata noattr))
                                                _bits
                                                (Ty.Tstruct _ConnectBits noattr))
                                              _close tint))
                                          (Stmt.Sset _t'5
                                            (Expr.Ecast
                                              (Expr.Etempvar _t'127 tint)
                                              tbool)))))
                                    (Stmt.Sifthenelse (Expr.Etempvar _t'5 tint)
                                      Stmt.Scontinue
                                      Stmt.Sskip))
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Scall (some _t'6)
                                        (Expr.Evar _extract_if_dead (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _connectdata noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr))]
                                                                    tbool
                                                                    cc_default))
                                        [(Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr))),
                                         (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                                      (Stmt.Sifthenelse (Expr.Etempvar _t'6 tbool)
                                        (Stmt.Ssequence
                                          (Stmt.Scall none
                                            (Expr.Evar _Curl_disconnect 
                                            (Ty.Tfunction
                                              [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                               (tptr (Ty.Tstruct _connectdata noattr)),
                                               tbool] tvoid cc_default))
                                            [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                             (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr))),
                                             (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                          Stmt.Scontinue)
                                        Stmt.Sskip))
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'123
                                            (Expr.Efield
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                  (Ty.Tstruct _Curl_easy noattr))
                                                _set
                                                (Ty.Tstruct _UserDefined noattr))
                                              _ipver tuchar))
                                          (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                              (Expr.Etempvar _t'123 tuchar)
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              tint)
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'124
                                                (Expr.Efield
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                      (Ty.Tstruct _Curl_easy noattr))
                                                    _set
                                                    (Ty.Tstruct _UserDefined noattr))
                                                  _ipver tuchar))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'125
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                      (Ty.Tstruct _connectdata noattr))
                                                    _ip_version tuchar))
                                                (Stmt.Sset _t'7
                                                  (Expr.Ecast
                                                    (Expr.Ebinop Binop.One
                                                      (Expr.Etempvar _t'124 tuchar)
                                                      (Expr.Etempvar _t'125 tuchar)
                                                      tint) tbool))))
                                            (Stmt.Sset _t'7
                                              (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                        (Stmt.Sifthenelse (Expr.Etempvar _t'7 tint)
                                          Stmt.Scontinue
                                          Stmt.Sskip))
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'122
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _bundle (tptr (Ty.Tstruct _connectbundle noattr)))
                                                (Ty.Tstruct _connectbundle noattr))
                                              _multiuse tint))
                                          (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                              (Expr.Etempvar _t'122 tint)
                                                              (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                              tint)
                                            (Stmt.Sset _multiplexed
                                              (Expr.Efield
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                    (Ty.Tstruct _connectdata noattr))
                                                  _easyq
                                                  (Ty.Tstruct _Curl_llist noattr))
                                                _size tulong))
                                            Stmt.Sskip))
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _canmultiplex tbool)
                                                              tint)
                                            (Stmt.Ssequence
                                              (Stmt.Sifthenelse (Expr.Etempvar _multiplexed tulong)
                                                Stmt.Scontinue
                                                Stmt.Sskip)
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'8)
                                                    (Expr.Evar _Curl_resolver_asynch 
                                                    (Ty.Tfunction [] tint
                                                      cc_default)) [])
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'8 tint)
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'121
                                                        (Expr.Ederef
                                                          (Expr.Ebinop Binop.Oadd
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                (Ty.Tstruct _connectdata noattr))
                                                              _primary_ip
                                                              (tarray tschar 46))
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                            (tptr tschar))
                                                          tschar))
                                                      (Stmt.Sifthenelse 
                                                        (Expr.Eunop Unop.Onotbool
                                                          (Expr.Etempvar _t'121 tschar)
                                                          tint)
                                                        (Stmt.Ssequence
                                                          (Stmt.Sloop
                                                            Stmt.Sskip
                                                            Stmt.Sbreak)
                                                          Stmt.Scontinue)
                                                        Stmt.Sskip))
                                                    Stmt.Sskip))
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'9)
                                                    (Expr.Evar _Curl_conn_is_connected 
                                                    (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _connectdata noattr)),
                                                       tint] tbool
                                                      cc_default))
                                                    [(Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr))),
                                                     (Expr.Econst_int (Integers.Int.repr 0) tint)])
                                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'9 tbool)
                                                                    tint)
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _foundPendingCandidate
                                                        (Expr.Ecast
                                                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                          tbool))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sloop
                                                          Stmt.Sskip
                                                          Stmt.Sbreak)
                                                        Stmt.Scontinue))
                                                    Stmt.Sskip))))
                                            Stmt.Sskip)
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'113
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                    (Ty.Tstruct _connectdata noattr))
                                                  _handler
                                                  (tptr (Ty.Tstruct _Curl_handler noattr))))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'114
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _t'113 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                      (Ty.Tstruct _Curl_handler noattr))
                                                    _flags tuint))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'115
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                        (Ty.Tstruct _connectdata noattr))
                                                      _handler
                                                      (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'116
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _t'115 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                          (Ty.Tstruct _Curl_handler noattr))
                                                        _flags tuint))
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Ebinop Binop.One
                                                        (Expr.Ebinop Binop.Oand
                                                          (Expr.Etempvar _t'114 tuint)
                                                          (Expr.Ebinop Binop.Oshl
                                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                            tint) tuint)
                                                        (Expr.Ebinop Binop.Oand
                                                          (Expr.Etempvar _t'116 tuint)
                                                          (Expr.Ebinop Binop.Oshl
                                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                            tint) tuint)
                                                        tint)
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'120
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                  (Ty.Tstruct _connectdata noattr))
                                                                _handler
                                                                (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                            (Stmt.Scall (some _t'10)
                                                              (Expr.Evar _get_protocol_family 
                                                              (Ty.Tfunction
                                                                [(tptr (Ty.Tstruct _Curl_handler noattr))]
                                                                tuint
                                                                cc_default))
                                                              [(Expr.Etempvar _t'120 (tptr (Ty.Tstruct _Curl_handler noattr)))]))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'117
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                  (Ty.Tstruct _connectdata noattr))
                                                                _handler
                                                                (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'118
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _t'117 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                  _protocol
                                                                  tuint))
                                                              (Stmt.Sifthenelse 
                                                                (Expr.Ebinop Binop.One
                                                                  (Expr.Etempvar _t'10 tuint)
                                                                  (Expr.Etempvar _t'118 tuint)
                                                                  tint)
                                                                (Stmt.Sset _t'11
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'119
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _bits
                                                                    (Ty.Tstruct _ConnectBits noattr))
                                                                    _tls_upgraded
                                                                    tint))
                                                                  (Stmt.Sset _t'11
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'119 tint)
                                                                    tint)
                                                                    tbool)))))))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'11 tint)
                                                          Stmt.Scontinue
                                                          Stmt.Sskip))
                                                      Stmt.Sskip)))))
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'111
                                                  (Expr.Efield
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                        (Ty.Tstruct _connectdata noattr))
                                                      _bits
                                                      (Ty.Tstruct _ConnectBits noattr))
                                                    _conn_to_host tint))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'112
                                                    (Expr.Efield
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                          (Ty.Tstruct _connectdata noattr))
                                                        _bits
                                                        (Ty.Tstruct _ConnectBits noattr))
                                                      _conn_to_host tint))
                                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'111 tint)
                                                                    (Expr.Etempvar _t'112 tint)
                                                                    tint)
                                                    Stmt.Scontinue
                                                    Stmt.Sskip)))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'109
                                                    (Expr.Efield
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                          (Ty.Tstruct _connectdata noattr))
                                                        _bits
                                                        (Ty.Tstruct _ConnectBits noattr))
                                                      _conn_to_port tint))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'110
                                                      (Expr.Efield
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                            (Ty.Tstruct _connectdata noattr))
                                                          _bits
                                                          (Ty.Tstruct _ConnectBits noattr))
                                                        _conn_to_port tint))
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Ebinop Binop.One
                                                        (Expr.Etempvar _t'109 tint)
                                                        (Expr.Etempvar _t'110 tint)
                                                        tint)
                                                      Stmt.Scontinue
                                                      Stmt.Sskip)))
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _canmultiplex tbool)
                                                        tint)
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'108
                                                          (Expr.Efield
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                (Ty.Tstruct _connectdata noattr))
                                                              _easyq
                                                              (Ty.Tstruct _Curl_llist noattr))
                                                            _size tulong))
                                                        (Stmt.Sset _t'12
                                                          (Expr.Ecast
                                                            (Expr.Etempvar _t'108 tulong)
                                                            tbool)))
                                                      (Stmt.Sset _t'12
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'12 tint)
                                                      Stmt.Scontinue
                                                      Stmt.Sskip))
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'105
                                                        (Expr.Efield
                                                          (Expr.Efield
                                                            (Expr.Ederef
                                                              (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                              (Ty.Tstruct _connectdata noattr))
                                                            _easyq
                                                            (Ty.Tstruct _Curl_llist noattr))
                                                          _size tulong))
                                                      (Stmt.Sifthenelse (Expr.Etempvar _t'105 tulong)
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _e
                                                            (Expr.Efield
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                  (Ty.Tstruct _connectdata noattr))
                                                                _easyq
                                                                (Ty.Tstruct _Curl_llist noattr))
                                                              _head
                                                              (tptr (Ty.Tstruct _Curl_llist_element noattr))))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _entry
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _e (tptr (Ty.Tstruct _Curl_llist_element noattr)))
                                                                  (Ty.Tstruct _Curl_llist_element noattr))
                                                                _ptr
                                                                (tptr tvoid)))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'106
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _entry (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                  _multi
                                                                  (tptr (Ty.Tstruct _Curl_multi noattr))))
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'107
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _multi
                                                                    (tptr (Ty.Tstruct _Curl_multi noattr))))
                                                                (Stmt.Sifthenelse 
                                                                  (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'106 (tptr (Ty.Tstruct _Curl_multi noattr)))
                                                                    (Expr.Etempvar _t'107 (tptr (Ty.Tstruct _Curl_multi noattr)))
                                                                    tint)
                                                                  Stmt.Scontinue
                                                                  Stmt.Sskip)))))
                                                        Stmt.Sskip))
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'103
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                (Ty.Tstruct _connectdata noattr))
                                                              _localdev
                                                              (tptr tschar)))
                                                          (Stmt.Sifthenelse (Expr.Etempvar _t'103 (tptr tschar))
                                                            (Stmt.Sset _t'16
                                                              (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'104
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                  _localport
                                                                  tushort))
                                                              (Stmt.Sset _t'16
                                                                (Expr.Ecast
                                                                  (Expr.Etempvar _t'104 tushort)
                                                                  tbool)))))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'16 tint)
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'99
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localport
                                                                    tushort))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'100
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localport
                                                                    tushort))
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'99 tushort)
                                                                    (Expr.Etempvar _t'100 tushort)
                                                                    tint)
                                                                    (Stmt.Sset _t'13
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'101
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localportrange
                                                                    tushort))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'102
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localportrange
                                                                    tushort))
                                                                    (Stmt.Sset _t'13
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'101 tushort)
                                                                    (Expr.Etempvar _t'102 tushort)
                                                                    tint)
                                                                    tbool)))))))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'13 tint)
                                                                (Stmt.Sset _t'14
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'95
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localdev
                                                                    (tptr tschar)))
                                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'95 (tptr tschar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'96
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localdev
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'96 (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'14 tint)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'97
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localdev
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'98
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _localdev
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'15)
                                                                    (Expr.Evar _strcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'97 (tptr tschar)),
                                                                    (Expr.Etempvar _t'98 (tptr tschar))])))
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'15 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'14 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'14 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sset _t'14
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))))))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'14 tint)
                                                              Stmt.Scontinue
                                                              Stmt.Sskip))
                                                          Stmt.Sskip))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'85
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                (Ty.Tstruct _connectdata noattr))
                                                              _handler
                                                              (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'86
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _t'85 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                  (Ty.Tstruct _Curl_handler noattr))
                                                                _flags tuint))
                                                            (Stmt.Sifthenelse 
                                                              (Expr.Eunop Unop.Onotbool
                                                                (Expr.Ebinop Binop.Oand
                                                                  (Expr.Etempvar _t'86 tuint)
                                                                  (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 7) tint)
                                                                    tint)
                                                                  tuint)
                                                                tint)
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'93
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _user
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'94
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _user
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'17)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'93 (tptr tschar)),
                                                                    (Expr.Etempvar _t'94 (tptr tschar))])))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'17 tint)
                                                                    (Stmt.Sset _t'18
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'91
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _passwd
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'92
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _passwd
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'19)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'91 (tptr tschar)),
                                                                    (Expr.Etempvar _t'92 (tptr tschar))])))
                                                                    (Stmt.Sset _t'18
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'19 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'18 tint)
                                                                    (Stmt.Sset _t'20
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'89
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _sasl_authzid
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'90
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _sasl_authzid
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'21)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'89 (tptr tschar)),
                                                                    (Expr.Etempvar _t'90 (tptr tschar))])))
                                                                    (Stmt.Sset _t'20
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'21 tint)
                                                                    tbool)))))
                                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'20 tint)
                                                                    (Stmt.Sset _t'22
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'87
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _oauth_bearer
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'88
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _oauth_bearer
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'23)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'87 (tptr tschar)),
                                                                    (Expr.Etempvar _t'88 (tptr tschar))])))
                                                                    (Stmt.Sset _t'22
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'23 tint)
                                                                    tbool)))))
                                                                (Stmt.Sifthenelse (Expr.Etempvar _t'22 tint)
                                                                  Stmt.Scontinue
                                                                  Stmt.Sskip))
                                                              Stmt.Sskip)))
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'83
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                  (Ty.Tstruct _connectdata noattr))
                                                                _gssapi_delegation
                                                                tuchar))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'84
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                  _gssapi_delegation
                                                                  tuchar))
                                                              (Stmt.Sifthenelse 
                                                                (Expr.Ebinop Binop.One
                                                                  (Expr.Etempvar _t'83 tuchar)
                                                                  (Expr.Etempvar _t'84 tuchar)
                                                                  tint)
                                                                Stmt.Scontinue
                                                                Stmt.Sskip)))
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'77
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'78
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'77 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                    _protocol
                                                                    tuint))
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _t'78 tuint)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 30) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tuint)
                                                                    (Expr.Econst_int (Integers.Int.repr 31) tint)
                                                                    tuint)
                                                                    tuint)
                                                                    tuint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'81
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _httpversion
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _t'81 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 20) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'82
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _httpwant
                                                                    tuchar))
                                                                    (Stmt.Sset _t'31
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _t'82 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'31
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'31 tint)
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'79
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _httpversion
                                                                    tuchar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _t'79 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 30) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'80
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _httpwant
                                                                    tuchar))
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _t'80 tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 30) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'30 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'30 tint)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'30 tint)
                                                                    tbool)))))))
                                                                    (Stmt.Sset _t'30
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'30 tint)
                                                                Stmt.Scontinue
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'76
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                    (Stmt.Scall (some _t'29)
                                                                    (Expr.Evar _get_protocol_family 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_handler noattr))]
                                                                    tuint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'76 (tptr (Ty.Tstruct _Curl_handler noattr)))]))
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _t'29 tuint)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tint)
                                                                    tint)
                                                                    tuint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'74
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _account
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'75
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _account
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'24)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'74 (tptr tschar)),
                                                                    (Expr.Etempvar _t'75 (tptr tschar))])))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'24 tint)
                                                                    (Stmt.Sset _t'25
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'72
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _alternative_to_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'73
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _alternative_to_user
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'26)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'72 (tptr tschar)),
                                                                    (Expr.Etempvar _t'73 (tptr tschar))])))
                                                                    (Stmt.Sset _t'25
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'26 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'25 tint)
                                                                    (Stmt.Sset _t'27
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'70
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _use_ssl
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'71
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _use_ssl
                                                                    tuchar))
                                                                    (Stmt.Sset _t'27
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'70 tuchar)
                                                                    (Expr.Etempvar _t'71 tuchar)
                                                                    tint)
                                                                    tbool))))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'27 tint)
                                                                    (Stmt.Sset _t'28
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'68
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _ccc
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'69
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _proto
                                                                    (Ty.Tstruct _connectdata_proto noattr))
                                                                    _ftpc
                                                                    (Ty.Tstruct _ftp_conn noattr))
                                                                    _ccc
                                                                    tuchar))
                                                                    (Stmt.Sset _t'28
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'68 tuchar)
                                                                    (Expr.Etempvar _t'69 tuchar)
                                                                    tint)
                                                                    tbool))))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'28 tint)
                                                                    Stmt.Scontinue
                                                                    Stmt.Sskip))
                                                                    Stmt.Sskip))))
                                                            (Stmt.Ssequence
                                                              (Stmt.Ssequence
                                                                (Stmt.Sset _t'46
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _t'47
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'46 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                    _flags
                                                                    tuint))
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _t'47 tuint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    tuint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'64
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'65
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'64 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                    _scheme
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'66
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'67
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'66 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                    _scheme
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'33)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'65 (tptr tschar)),
                                                                    (Expr.Etempvar _t'67 (tptr tschar))])))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'33 tint)
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'63
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                    (Stmt.Scall (some _t'35)
                                                                    (Expr.Evar _get_protocol_family 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_handler noattr))]
                                                                    tuint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'63 (tptr (Ty.Tstruct _Curl_handler noattr)))]))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'60
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'61
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'60 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                    _protocol
                                                                    tuint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'35 tuint)
                                                                    (Expr.Etempvar _t'61 tuint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'62
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _bits
                                                                    (Ty.Tstruct _ConnectBits noattr))
                                                                    _tls_upgraded
                                                                    tint))
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'62 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'34 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))))))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'34 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'57
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _bits
                                                                    (Ty.Tstruct _ConnectBits noattr))
                                                                    _conn_to_host
                                                                    tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'57 tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'58
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _conn_to_host
                                                                    (Ty.Tstruct _hostname noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'59
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _conn_to_host
                                                                    (Ty.Tstruct _hostname noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'37)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'58 (tptr tschar)),
                                                                    (Expr.Etempvar _t'59 (tptr tschar))])))
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'37 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'36 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'36 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'54
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _bits
                                                                    (Ty.Tstruct _ConnectBits noattr))
                                                                    _conn_to_port
                                                                    tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'54 tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'38
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'55
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _conn_to_port
                                                                    tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'56
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _conn_to_port
                                                                    tint))
                                                                    (Stmt.Sset _t'38
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'55 tint)
                                                                    (Expr.Etempvar _t'56 tint)
                                                                    tint)
                                                                    tbool))))
                                                                    (Stmt.Sset _t'38
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'38 tint)
                                                                    tbool)))))
                                                                    (Stmt.Sset _t'38
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'38 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'52
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _host
                                                                    (Ty.Tstruct _hostname noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'53
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _host
                                                                    (Ty.Tstruct _hostname noattr))
                                                                    _name
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall (some _t'40)
                                                                    (Expr.Evar _curl_strequal 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'52 (tptr tschar)),
                                                                    (Expr.Etempvar _t'53 (tptr tschar))])))
                                                                    (Stmt.Sset _t'39
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'40 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'39
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'39 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'50
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'51
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _remote_port
                                                                    tint))
                                                                    (Stmt.Sset _t'41
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'50 tint)
                                                                    (Expr.Etempvar _t'51 tint)
                                                                    tint)
                                                                    tbool))))
                                                                    (Stmt.Sset _t'41
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'41 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'48
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _handler
                                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'49
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'48 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                                    (Ty.Tstruct _Curl_handler noattr))
                                                                    _flags
                                                                    tuint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _t'49 tuint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    tuint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'32)
                                                                    (Expr.Evar _Curl_ssl_config_matches 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _ssl_primary_config noattr)),
                                                                    (tptr (Ty.Tstruct _ssl_primary_config noattr))]
                                                                    tbool
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _needle (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _ssl_config
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    (tptr (Ty.Tstruct _ssl_primary_config noattr))),
                                                                    (Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _ssl_config
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    (tptr (Ty.Tstruct _ssl_primary_config noattr)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'32 tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    Stmt.Scontinue)
                                                                    Stmt.Sskip))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Sset _match
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Sset _match
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool)))))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _match tbool)
                                                                (Stmt.Sifthenelse (Expr.Etempvar _canmultiplex tbool)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _multiplexed tulong)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _chosen
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _chosen
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sbreak)))
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _chosen
                                                                    (Expr.Etempvar _check (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    Stmt.Sbreak))
                                                                Stmt.Sskip))))))))))))))))))))))))
                Stmt.Sskip)
              (Stmt.Ssequence
                (Stmt.Sifthenelse (Expr.Etempvar _chosen (tptr (Ty.Tstruct _connectdata noattr)))
                  (Stmt.Ssequence
                    (Stmt.Scall none
                      (Expr.Evar _Curl_attach_connection (Ty.Tfunction
                                                           [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                            (tptr (Ty.Tstruct _connectdata noattr))]
                                                           tvoid cc_default))
                      [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                       (Expr.Etempvar _chosen (tptr (Ty.Tstruct _connectdata noattr)))])
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Sset _t'45
                          (Expr.Efield
                            (Expr.Ederef
                              (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                              (Ty.Tstruct _Curl_easy noattr)) _share
                            (tptr (Ty.Tstruct _Curl_share noattr))))
                        (Stmt.Sifthenelse (Expr.Etempvar _t'45 (tptr (Ty.Tstruct _Curl_share noattr)))
                          (Stmt.Scall none
                            (Expr.Evar _Curl_share_unlock (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                             tint] tint
                                                            cc_default))
                            [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                             (Expr.Econst_int (Integers.Int.repr 5) tint)])
                          Stmt.Sskip))
                      (Stmt.Ssequence
                        (Stmt.Sassign
                          (Expr.Ederef
                            (Expr.Etempvar _usethis (tptr (tptr (Ty.Tstruct _connectdata noattr))))
                            (tptr (Ty.Tstruct _connectdata noattr)))
                          (Expr.Etempvar _chosen (tptr (Ty.Tstruct _connectdata noattr))))
                        (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 1) tint))))))
                  Stmt.Sskip)
                (Stmt.Ssequence
                  (Stmt.Ssequence
                    (Stmt.Sset _t'44
                      (Expr.Efield
                        (Expr.Ederef
                          (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                          (Ty.Tstruct _Curl_easy noattr)) _share
                        (tptr (Ty.Tstruct _Curl_share noattr))))
                    (Stmt.Sifthenelse (Expr.Etempvar _t'44 (tptr (Ty.Tstruct _Curl_share noattr)))
                      (Stmt.Scall none
                        (Expr.Evar _Curl_share_unlock (Ty.Tfunction
                                                        [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                         tint] tint
                                                        cc_default))
                        [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                         (Expr.Econst_int (Integers.Int.repr 5) tint)])
                      Stmt.Sskip))
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Sifthenelse (Expr.Etempvar _foundPendingCandidate tbool)
                        (Stmt.Ssequence
                          (Stmt.Sset _t'43
                            (Expr.Efield
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                  (Ty.Tstruct _Curl_easy noattr)) _set
                                (Ty.Tstruct _UserDefined noattr)) _pipewait
                              tint))
                          (Stmt.Sset _t'42
                            (Expr.Ecast (Expr.Etempvar _t'43 tint) tbool)))
                        (Stmt.Sset _t'42
                          (Expr.Econst_int (Integers.Int.repr 0) tint)))
                      (Stmt.Sifthenelse (Expr.Etempvar _t'42 tint)
                        (Stmt.Ssequence
                          (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                          (Stmt.Sassign
                            (Expr.Ederef
                              (Expr.Etempvar _waitpipe (tptr tbool)) tbool)
                            (Expr.Econst_int (Integers.Int.repr 1) tint)))
                        Stmt.Sskip))
                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))))))))))))
}

def v_debbookworm2023_27536_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _ConnectionExists (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _Curl_llist_element SU.Struct
   [(Member.Member_plain _ptr (tptr tvoid)),
    (Member.Member_plain _prev
      (tptr (Ty.Tstruct _Curl_llist_element noattr))),
    (Member.Member_plain _next
      (tptr (Ty.Tstruct _Curl_llist_element noattr)))]
   noattr),
 (CompositeDef.Composite _Curl_llist SU.Struct
   [(Member.Member_plain _head
      (tptr (Ty.Tstruct _Curl_llist_element noattr))),
    (Member.Member_plain _tail
      (tptr (Ty.Tstruct _Curl_llist_element noattr))),
    (Member.Member_plain _size tulong)]
   noattr),
 (CompositeDef.Composite _Curl_handler SU.Struct
   [(Member.Member_plain _scheme (tptr tschar)),
    (Member.Member_plain _protocol tuint),
    (Member.Member_plain _flags tuint)]
   noattr),
 (CompositeDef.Composite _ConnectBits SU.Struct
   [(Member.Member_bitfield _close IntSize.I32 Signedness.Unsigned noattr 1
      false),
    (Member.Member_bitfield _conn_to_host IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _conn_to_port IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _tls_upgraded IntSize.I32 Signedness.Unsigned
      noattr 1 false)]
   noattr),
 (CompositeDef.Composite _hostname SU.Struct
   [(Member.Member_plain _name (tptr tschar))]
   noattr),
 (CompositeDef.Composite _ssl_primary_config SU.Struct
   [(Member.Member_plain _CApath (tptr tschar))]
   noattr),
 (CompositeDef.Composite _ftp_conn SU.Struct
   [(Member.Member_plain _account (tptr tschar)),
    (Member.Member_plain _alternative_to_user (tptr tschar)),
    (Member.Member_plain _use_ssl tuchar), (Member.Member_plain _ccc tuchar)]
   noattr),
 (CompositeDef.Composite _connectdata_proto SU.Struct
   [(Member.Member_plain _ftpc (Ty.Tstruct _ftp_conn noattr))]
   noattr),
 (CompositeDef.Composite _connectdata SU.Struct
   [(Member.Member_plain _handler (tptr (Ty.Tstruct _Curl_handler noattr))),
    (Member.Member_plain _bits (Ty.Tstruct _ConnectBits noattr)),
    (Member.Member_plain _easyq (Ty.Tstruct _Curl_llist noattr)),
    (Member.Member_plain _localdev (tptr tschar)),
    (Member.Member_plain _user (tptr tschar)),
    (Member.Member_plain _passwd (tptr tschar)),
    (Member.Member_plain _sasl_authzid (tptr tschar)),
    (Member.Member_plain _oauth_bearer (tptr tschar)),
    (Member.Member_plain _host (Ty.Tstruct _hostname noattr)),
    (Member.Member_plain _conn_to_host (Ty.Tstruct _hostname noattr)),
    (Member.Member_plain _ssl_config (Ty.Tstruct _ssl_primary_config noattr)),
    (Member.Member_plain _proto (Ty.Tstruct _connectdata_proto noattr)),
    (Member.Member_plain _connection_id tlong),
    (Member.Member_plain _primary_ip (tarray tschar 46)),
    (Member.Member_plain _remote_port tint),
    (Member.Member_plain _conn_to_port tint),
    (Member.Member_plain _localportrange tushort),
    (Member.Member_plain _localport tushort),
    (Member.Member_plain _ip_version tuchar),
    (Member.Member_plain _httpversion tuchar),
    (Member.Member_plain _connect_only tuchar),
    (Member.Member_plain _gssapi_delegation tuchar)]
   noattr),
 (CompositeDef.Composite _connectbundle SU.Struct
   [(Member.Member_plain _multiuse tint),
    (Member.Member_plain _conn_list (Ty.Tstruct _Curl_llist noattr))]
   noattr),
 (CompositeDef.Composite _UserDefined SU.Struct
   [(Member.Member_plain _ipver tuchar),
    (Member.Member_bitfield _pipewait IntSize.I32 Signedness.Unsigned noattr
      1 false)]
   noattr),
 (CompositeDef.Composite _UrlState SU.Struct
   [(Member.Member_plain _conn_cache (tptr (Ty.Tstruct _conncache noattr))),
    (Member.Member_plain _httpwant tuchar)]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _multi (tptr (Ty.Tstruct _Curl_multi noattr))),
    (Member.Member_plain _share (tptr (Ty.Tstruct _Curl_share noattr))),
    (Member.Member_plain _set (Ty.Tstruct _UserDefined noattr)),
    (Member.Member_plain _state (Ty.Tstruct _UrlState noattr))]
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
 (_IsMultiplexingPossible,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "IsMultiplexingPossible"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xbool cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _connectdata noattr))] tbool cc_default)),
 (_Curl_conncache_find_bundle,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_conncache_find_bundle"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr]
                                     XType.Xptr cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _connectdata noattr)),
      (tptr (Ty.Tstruct _conncache noattr))]
     (tptr (Ty.Tstruct _connectbundle noattr)) cc_default)),
 (_Curl_multiplex_wanted,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_multiplex_wanted"
                                   (mksignature [XType.Xptr] XType.Xbool
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_multi noattr))] tbool cc_default)),
 (_extract_if_dead,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "extract_if_dead"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xbool cc_default))
     [(tptr (Ty.Tstruct _connectdata noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr))] tbool cc_default)),
 (_Curl_disconnect,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_disconnect"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xbool]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _connectdata noattr)), tbool] tvoid cc_default)),
 (_Curl_resolver_asynch,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_resolver_asynch"
                                   (mksignature [] XType.Xint cc_default)) []
     tint cc_default)),
 (_Curl_conn_is_connected,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_conn_is_connected"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xbool cc_default))
     [(tptr (Ty.Tstruct _connectdata noattr)), tint] tbool cc_default)),
 (_get_protocol_family,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "get_protocol_family"
                                   (mksignature [XType.Xptr] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_handler noattr))] tuint cc_default)),
 (_strcmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strcmp"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_Curl_timestrcmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_timestrcmp"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_curl_strequal,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_strequal"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_Curl_ssl_config_matches,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_ssl_config_matches"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xbool cc_default))
     [(tptr (Ty.Tstruct _ssl_primary_config noattr)),
      (tptr (Ty.Tstruct _ssl_primary_config noattr))] tbool cc_default)),
 (_Curl_attach_connection,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_attach_connection"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _connectdata noattr))] tvoid cc_default)),
 (_Curl_share_unlock,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_share_unlock"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tint] tint cc_default)),
 (_ConnectionExists, GlobDef.Gfun (FunDef.Internal f_ConnectionExists)),
 (_debbookworm2023_27536_keep, GlobDef.Gvar v_debbookworm2023_27536_keep)]

def public_idents : List Ident :=
[_debbookworm2023_27536_keep, _Curl_share_unlock, _Curl_attach_connection,
 _Curl_ssl_config_matches, _curl_strequal, _Curl_timestrcmp, _strcmp,
 _get_protocol_family, _Curl_conn_is_connected, _Curl_resolver_asynch,
 _Curl_disconnect, _extract_if_dead, _Curl_multiplex_wanted,
 _Curl_conncache_find_bundle, _IsMultiplexingPossible, ___builtin_debug,
 ___builtin_fmin, ___builtin_fmax, ___builtin_fnmsub, ___builtin_fnmadd,
 ___builtin_fmsub, ___builtin_fmadd, ___builtin_clsll, ___builtin_clsl,
 ___builtin_cls, ___builtin_expect, ___builtin_unreachable,
 ___builtin_va_end, ___builtin_va_copy, ___builtin_va_arg,
 ___builtin_va_start, ___builtin_membar, ___builtin_annot_intval,
 ___builtin_annot, ___builtin_sel, ___builtin_memcpy_aligned,
 ___builtin_sqrt, ___builtin_fsqrt, ___builtin_fabsf, ___builtin_fabs,
 ___builtin_ctzll, ___builtin_ctzl, ___builtin_ctz, ___builtin_clzll,
 ___builtin_clzl, ___builtin_clz, ___builtin_bswap16, ___builtin_bswap32,
 ___builtin_bswap, ___builtin_bswap64, ___compcert_i64_umulh,
 ___compcert_i64_smulh, ___compcert_i64_sar, ___compcert_i64_shr,
 ___compcert_i64_shl, ___compcert_i64_umod, ___compcert_i64_smod,
 ___compcert_i64_udiv, ___compcert_i64_sdiv, ___compcert_i64_utof,
 ___compcert_i64_stof, ___compcert_i64_utod, ___compcert_i64_stod,
 ___compcert_i64_dtou, ___compcert_i64_dtos, ___compcert_va_composite,
 ___compcert_va_float64, ___compcert_va_int64, ___compcert_va_int32]

def prog : Program :=
  mkprogram composites global_definitions public_idents _main

end DebBookworm2023_27536_d1

