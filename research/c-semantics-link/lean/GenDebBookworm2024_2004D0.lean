import Clightdefs
open CC

namespace DebBookworm2024_2004_d0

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
  def source_file : String := "debbookworm2024_2004_d0.c"
  def normalized : Bool := true
end Info

def _ConnSsl : Ident := identOfString "ConnSsl"
def _Curl_URL : Ident := identOfString "Curl_URL"
def _Curl_builtin_scheme : Ident := identOfString "Curl_builtin_scheme"
def _Curl_cfree : Ident := identOfString "Curl_cfree"
def _Curl_data_priority_add_child : Ident := identOfString "Curl_data_priority_add_child"
def _Curl_dns : Ident := identOfString "Curl_dns"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_handler : Ident := identOfString "Curl_handler"
def _Curl_hash : Ident := identOfString "Curl_hash"
def _Curl_setblobopt : Ident := identOfString "Curl_setblobopt"
def _Curl_setstropt : Ident := identOfString "Curl_setstropt"
def _Curl_share : Ident := identOfString "Curl_share"
def _Curl_share_lock : Ident := identOfString "Curl_share_lock"
def _Curl_share_unlock : Ident := identOfString "Curl_share_unlock"
def _Curl_ssl_cert_status_request : Ident := identOfString "Curl_ssl_cert_status_request"
def _Curl_ssl_false_start : Ident := identOfString "Curl_ssl_false_start"
def _Curl_ssl_set_engine : Ident := identOfString "Curl_ssl_set_engine"
def _Curl_ssl_set_engine_default : Ident := identOfString "Curl_ssl_set_engine_default"
def _Curl_ssl_supports : Ident := identOfString "Curl_ssl_supports"
def _Curl_vsetopt : Ident := identOfString "Curl_vsetopt"
def _Progress : Ident := identOfString "Progress"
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
def ___sFILE : Ident := identOfString "__sFILE"
def ___stringlit_1 : Ident := identOfString "__stringlit_1"
def _allowed_protocols : Ident := identOfString "allowed_protocols"
def _arg : Ident := identOfString "arg"
def _argptr : Ident := identOfString "argptr"
def _auth : Ident := identOfString "auth"
def _auth__1 : Ident := identOfString "auth__1"
def _authbits : Ident := identOfString "authbits"
def _authhost : Ident := identOfString "authhost"
def _bigsize : Ident := identOfString "bigsize"
def _bitcheck : Ident := identOfString "bitcheck"
def _blobs : Ident := identOfString "blobs"
def _buffer : Ident := identOfString "buffer"
def _buffer_size : Ident := identOfString "buffer_size"
def _ca_cache_timeout : Ident := identOfString "ca_cache_timeout"
def _callback : Ident := identOfString "callback"
def _closesocket_client : Ident := identOfString "closesocket_client"
def _conn : Ident := identOfString "conn"
def _connect_only : Ident := identOfString "connect_only"
def _connect_to : Ident := identOfString "connect_to"
def _connectdata : Ident := identOfString "connectdata"
def _connecttimeout : Ident := identOfString "connecttimeout"
def _crlf : Ident := identOfString "crlf"
def _curl_blob : Ident := identOfString "curl_blob"
def _curl_slist : Ident := identOfString "curl_slist"
def _curl_strequal : Ident := identOfString "curl_strequal"
def _curlx_sltous : Ident := identOfString "curlx_sltous"
def _data : Ident := identOfString "data"
def _deb_keep : Ident := identOfString "deb_keep"
def _debugdata : Ident := identOfString "debugdata"
def _dep : Ident := identOfString "dep"
def _dirty : Ident := identOfString "dirty"
def _disallow_username_in_url : Ident := identOfString "disallow_username_in_url"
def _dns : Ident := identOfString "dns"
def _dns_cache_timeout : Ident := identOfString "dns_cache_timeout"
def _dummy : Ident := identOfString "dummy"
def _err : Ident := identOfString "err"
def _errorbuffer : Ident := identOfString "errorbuffer"
def _falsestart : Ident := identOfString "falsestart"
def _fclosesocket : Ident := identOfString "fclosesocket"
def _fdebug : Ident := identOfString "fdebug"
def _filesize : Ident := identOfString "filesize"
def _flags : Ident := identOfString "flags"
def _fopensocket : Ident := identOfString "fopensocket"
def _fprereq : Ident := identOfString "fprereq"
def _fprogress : Ident := identOfString "fprogress"
def _fread : Ident := identOfString "fread"
def _fread_func_set : Ident := identOfString "fread_func_set"
def _fsockopt : Ident := identOfString "fsockopt"
def _fwrite : Ident := identOfString "fwrite"
def _fwrite_func : Ident := identOfString "fwrite_func"
def _fwrite_header : Ident := identOfString "fwrite_header"
def _fxferinfo : Ident := identOfString "fxferinfo"
def _general_ssl : Ident := identOfString "general_ssl"
def _get_filetime : Ident := identOfString "get_filetime"
def _gssapi_delegation : Ident := identOfString "gssapi_delegation"
def _h : Ident := identOfString "h"
def _happy_eyeballs_timeout : Ident := identOfString "happy_eyeballs_timeout"
def _hide_progress : Ident := identOfString "hide_progress"
def _hostcache : Ident := identOfString "hostcache"
def _hostcachetype : Ident := identOfString "hostcachetype"
def _http_ce_skip : Ident := identOfString "http_ce_skip"
def _http_fail_on_error : Ident := identOfString "http_fail_on_error"
def _http_keep_sending_on_error : Ident := identOfString "http_keep_sending_on_error"
def _http_te_skip : Ident := identOfString "http_te_skip"
def _httpauth : Ident := identOfString "httpauth"
def _iestyle : Ident := identOfString "iestyle"
def _ignorecl : Ident := identOfString "ignorecl"
def _in_set : Ident := identOfString "in_set"
def _include_header : Ident := identOfString "include_header"
def _ioctl_client : Ident := identOfString "ioctl_client"
def _ioctl_func : Ident := identOfString "ioctl_func"
def _ipver : Ident := identOfString "ipver"
def _is_fread_set : Ident := identOfString "is_fread_set"
def _len : Ident := identOfString "len"
def _list_only : Ident := identOfString "list_only"
def _localport : Ident := identOfString "localport"
def _localportrange : Ident := identOfString "localportrange"
def _low_speed_limit : Ident := identOfString "low_speed_limit"
def _low_speed_time : Ident := identOfString "low_speed_time"
def _main : Ident := identOfString "main"
def _max_filesize : Ident := identOfString "max_filesize"
def _max_recv_speed : Ident := identOfString "max_recv_speed"
def _max_send_speed : Ident := identOfString "max_send_speed"
def _maxage_conn : Ident := identOfString "maxage_conn"
def _maxconnects : Ident := identOfString "maxconnects"
def _maxlifetime_conn : Ident := identOfString "maxlifetime_conn"
def _method : Ident := identOfString "method"
def _next : Ident := identOfString "next"
def _no_signal : Ident := identOfString "no_signal"
def _opensocket_client : Ident := identOfString "opensocket_client"
def _opt_no_body : Ident := identOfString "opt_no_body"
def _option : Ident := identOfString "option"
def _out : Ident := identOfString "out"
def _param : Ident := identOfString "param"
def _path_as_is : Ident := identOfString "path_as_is"
def _pipewait : Ident := identOfString "pipewait"
def _prefer_ascii : Ident := identOfString "prefer_ascii"
def _prereq_userp : Ident := identOfString "prereq_userp"
def _primary : Ident := identOfString "primary"
def _private_data : Ident := identOfString "private_data"
def _progress : Ident := identOfString "progress"
def _progress_client : Ident := identOfString "progress_client"
def _prot : Ident := identOfString "prot"
def _prot__1 : Ident := identOfString "prot__1"
def _protocol : Ident := identOfString "protocol"
def _protocol2num : Ident := identOfString "protocol2num"
def _quick_exit : Ident := identOfString "quick_exit"
def _redir_protocols : Ident := identOfString "redir_protocols"
def _remote_append : Ident := identOfString "remote_append"
def _resolve : Ident := identOfString "resolve"
def _resolver_start : Ident := identOfString "resolver_start"
def _resolver_start_client : Ident := identOfString "resolver_start_client"
def _result : Ident := identOfString "result"
def _reuse_forbid : Ident := identOfString "reuse_forbid"
def _reuse_fresh : Ident := identOfString "reuse_fresh"
def _sasl_ir : Ident := identOfString "sasl_ir"
def _scheme : Ident := identOfString "scheme"
def _seek_client : Ident := identOfString "seek_client"
def _seek_func : Ident := identOfString "seek_func"
def _server_response_timeout : Ident := identOfString "server_response_timeout"
def _sessionid : Ident := identOfString "sessionid"
def _set : Ident := identOfString "set"
def _set_resume_from : Ident := identOfString "set_resume_from"
def _setstropt_userpwd : Ident := identOfString "setstropt_userpwd"
def _share : Ident := identOfString "share"
def _sockopt_client : Ident := identOfString "sockopt_client"
def _specifier : Ident := identOfString "specifier"
def _ssl : Ident := identOfString "ssl"
def _ssl_config : Ident := identOfString "ssl_config"
def _ssl_config_data : Ident := identOfString "ssl_config_data"
def _ssl_enable_alpn : Ident := identOfString "ssl_enable_alpn"
def _ssl_general_config : Ident := identOfString "ssl_general_config"
def _ssl_primary_config : Ident := identOfString "ssl_primary_config"
def _state : Ident := identOfString "state"
def _stderr : Ident := identOfString "stderr"
def _str : Ident := identOfString "str"
def _strchr : Ident := identOfString "strchr"
def _strlen : Ident := identOfString "strlen"
def _suppress_connect_headers : Ident := identOfString "suppress_connect_headers"
def _tcp_fastopen : Ident := identOfString "tcp_fastopen"
def _tcp_keepalive : Ident := identOfString "tcp_keepalive"
def _tcp_keepidle : Ident := identOfString "tcp_keepidle"
def _tcp_keepintvl : Ident := identOfString "tcp_keepintvl"
def _tcp_nodelay : Ident := identOfString "tcp_nodelay"
def _timecondition : Ident := identOfString "timecondition"
def _timeout : Ident := identOfString "timeout"
def _timevalue : Ident := identOfString "timevalue"
def _tlen : Ident := identOfString "tlen"
def _token : Ident := identOfString "token"
def _uarg : Ident := identOfString "uarg"
def _uh : Ident := identOfString "uh"
def _ulbuf : Ident := identOfString "ulbuf"
def _upkeep_interval_ms : Ident := identOfString "upkeep_interval_ms"
def _upload_buffer_size : Ident := identOfString "upload_buffer_size"
def _url : Ident := identOfString "url"
def _url_alloc : Ident := identOfString "url_alloc"
def _use_port : Ident := identOfString "use_port"
def _val : Ident := identOfString "val"
def _verbose : Ident := identOfString "verbose"
def _verifyhost : Ident := identOfString "verifyhost"
def _verifypeer : Ident := identOfString "verifypeer"
def _verifystatus : Ident := identOfString "verifystatus"
def _writeheader : Ident := identOfString "writeheader"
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

def v___stringlit_1 : GlobVar Ty := {
  gvar_info := (tarray tschar 4),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v_stderr : GlobVar Ty := {
  gvar_info := (tptr (Ty.Tstruct ___sFILE noattr)),
  gvar_init := [],
  gvar_readonly := false,
  gvar_volatile := false
}

def f_protocol2num : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_str, (tptr tschar)), (_val, (tptr tuint))],
  fn_vars := [],
  fn_temps := [(_token, (tptr tschar)), (_tlen, tulong),
               (_h, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'7, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'6, tulong), (_t'5, tulong), (_t'4, (tptr tschar)),
               (_t'3, (tptr tschar)), (_t'2, tint), (_t'1, tint),
               (_t'10, tuint), (_t'9, tuint), (_t'8, tuint)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                      (Expr.Etempvar _str (tptr tschar)) tint)
    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
    Stmt.Sskip)
  (Stmt.Ssequence
    (Stmt.Ssequence
      (Stmt.Scall (some _t'1)
        (Expr.Evar _curl_strequal (Ty.Tfunction
                                    [(tptr tschar), (tptr tschar)] tint
                                    cc_default))
        [(Expr.Etempvar _str (tptr tschar)),
         (Expr.Evar ___stringlit_1 (tarray tschar 4))])
      (Stmt.Sifthenelse (Expr.Etempvar _t'1 tint)
        (Stmt.Ssequence
          (Stmt.Sassign (Expr.Ederef (Expr.Etempvar _val (tptr tuint)) tuint)
            (Expr.Eunop Unop.Onotint
              (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) tuint)
              tuint))
          (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))
        Stmt.Sskip))
    (Stmt.Ssequence
      (Stmt.Sassign (Expr.Ederef (Expr.Etempvar _val (tptr tuint)) tuint)
        (Expr.Econst_int (Integers.Int.repr 0) tint))
      (Stmt.Ssequence
        (Stmt.Sloop
          (Stmt.Ssequence
            (Stmt.Sset _token (Expr.Etempvar _str (tptr tschar)))
            (Stmt.Ssequence
              (Stmt.Ssequence
                (Stmt.Scall (some _t'4)
                  (Expr.Evar _strchr (Ty.Tfunction [(tptr tschar), tint]
                                       (tptr tschar) cc_default))
                  [(Expr.Etempvar _str (tptr tschar)),
                   (Expr.Econst_int (Integers.Int.repr 44) tint)])
                (Stmt.Sset _str (Expr.Etempvar _t'4 (tptr tschar))))
              (Stmt.Ssequence
                (Stmt.Ssequence
                  (Stmt.Sifthenelse (Expr.Etempvar _str (tptr tschar))
                    (Stmt.Sset _t'5
                      (Expr.Ecast
                        (Expr.Ecast
                          (Expr.Ebinop Binop.Osub
                            (Expr.Etempvar _str (tptr tschar))
                            (Expr.Etempvar _token (tptr tschar)) tlong)
                          tulong) tulong))
                    (Stmt.Ssequence
                      (Stmt.Scall (some _t'6)
                        (Expr.Evar _strlen (Ty.Tfunction [(tptr tschar)]
                                             tulong cc_default))
                        [(Expr.Etempvar _token (tptr tschar))])
                      (Stmt.Sset _t'5
                        (Expr.Ecast (Expr.Etempvar _t'6 tulong) tulong))))
                  (Stmt.Sset _tlen (Expr.Etempvar _t'5 tulong)))
                (Stmt.Sifthenelse (Expr.Etempvar _tlen tulong)
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Scall (some _t'7)
                        (Expr.Evar _Curl_builtin_scheme (Ty.Tfunction
                                                          [(tptr tschar),
                                                           tulong]
                                                          (tptr (Ty.Tstruct _Curl_handler noattr))
                                                          cc_default))
                        [(Expr.Etempvar _token (tptr tschar)),
                         (Expr.Etempvar _tlen tulong)])
                      (Stmt.Sset _h
                        (Expr.Etempvar _t'7 (tptr (Ty.Tstruct _Curl_handler noattr)))))
                    (Stmt.Ssequence
                      (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                          (Expr.Etempvar _h (tptr (Ty.Tstruct _Curl_handler noattr)))
                                          tint)
                        (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 1) tint)))
                        Stmt.Sskip)
                      (Stmt.Ssequence
                        (Stmt.Sset _t'9
                          (Expr.Ederef (Expr.Etempvar _val (tptr tuint))
                            tuint))
                        (Stmt.Ssequence
                          (Stmt.Sset _t'10
                            (Expr.Efield
                              (Expr.Ederef
                                (Expr.Etempvar _h (tptr (Ty.Tstruct _Curl_handler noattr)))
                                (Ty.Tstruct _Curl_handler noattr)) _protocol
                              tuint))
                          (Stmt.Sassign
                            (Expr.Ederef (Expr.Etempvar _val (tptr tuint))
                              tuint)
                            (Expr.Ebinop Binop.Oor (Expr.Etempvar _t'9 tuint)
                              (Expr.Etempvar _t'10 tuint) tuint))))))
                  Stmt.Sskip))))
          (Stmt.Ssequence
            (Stmt.Sifthenelse (Expr.Etempvar _str (tptr tschar))
              (Stmt.Ssequence
                (Stmt.Ssequence
                  (Stmt.Sset _t'3 (Expr.Etempvar _str (tptr tschar)))
                  (Stmt.Sset _str
                    (Expr.Ebinop Binop.Oadd
                      (Expr.Etempvar _t'3 (tptr tschar))
                      (Expr.Econst_int (Integers.Int.repr 1) tint)
                      (tptr tschar))))
                (Stmt.Sset _t'2
                  (Expr.Ecast (Expr.Etempvar _t'3 (tptr tschar)) tbool)))
              (Stmt.Sset _t'2 (Expr.Econst_int (Integers.Int.repr 0) tint)))
            (Stmt.Sifthenelse (Expr.Etempvar _t'2 tint)
              Stmt.Sskip
              Stmt.Sbreak)))
        (Stmt.Ssequence
          (Stmt.Ssequence
            (Stmt.Sset _t'8
              (Expr.Ederef (Expr.Etempvar _val (tptr tuint)) tuint))
            (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                (Expr.Etempvar _t'8 tuint) tint)
              (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
              Stmt.Sskip))
          (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))))))
}

def f_Curl_vsetopt : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_data, (tptr (Ty.Tstruct _Curl_easy noattr))),
                (_option, tint), (_param, (tptr tvoid))],
  fn_vars := [(_param, (tptr tvoid)), (_prot, tuint), (_prot__1, tuint)],
  fn_temps := [(_argptr, (tptr tschar)), (_result, tint), (_arg, tlong),
               (_uarg, tulong), (_bigsize, tlong), (_bitcheck, tint),
               (_authbits, tbool), (_auth__1, tulong),
               (_set, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_dep, (tptr (Ty.Tstruct _Curl_easy noattr))),
               (_t'212, tlong), (_t'211, tulong), (_t'210, tulong),
               (_t'209, tulong), (_t'208, tulong), (_t'207, tulong),
               (_t'206, tulong), (_t'205, tint), (_t'204, tulong),
               (_t'203, tulong), (_t'202, tint), (_t'201, tulong),
               (_t'200, tulong), (_t'199, tint), (_t'198, tint),
               (_t'197, tulong), (_t'196, tint), (_t'195, tulong),
               (_t'194, tint), (_t'193, tulong), (_t'192, tint),
               (_t'191, tulong), (_t'190, tulong), (_t'189, tulong),
               (_t'188, tint), (_t'187, tulong), (_t'186, tint),
               (_t'185, tulong), (_t'184, tint), (_t'183, tulong),
               (_t'182, tint), (_t'181, tulong), (_t'180, tint),
               (_t'179, tulong), (_t'178, tint), (_t'177, tulong),
               (_t'176, tulong), (_t'175, tulong), (_t'174, tint),
               (_t'173, tulong), (_t'172, tint), (_t'171, tulong),
               (_t'170, tint), (_t'169, tulong), (_t'168, tulong),
               (_t'167, tulong), (_t'166, tulong), (_t'165, tulong),
               (_t'164, tulong), (_t'163, tulong), (_t'162, tulong),
               (_t'161, tulong), (_t'160, tulong), (_t'159, tint),
               (_t'158, tulong), (_t'157, tint), (_t'156, tulong),
               (_t'155, tulong), (_t'154, tint), (_t'153, tulong),
               (_t'152, tulong), (_t'151, tulong), (_t'150, tulong),
               (_t'149, tint), (_t'148, tulong), (_t'147, tulong),
               (_t'146, tulong), (_t'145, tint), (_t'144, tulong),
               (_t'143, tint), (_t'142, tulong), (_t'141, tint),
               (_t'140, tulong), (_t'139, tint), (_t'138, tulong),
               (_t'137, tint), (_t'136, tulong), (_t'135, tbool),
               (_t'134, tint), (_t'133, tulong), (_t'132, tbool),
               (_t'131, tint), (_t'130, tulong), (_t'129, tint),
               (_t'128, tulong), (_t'127, tulong), (_t'126, tushort),
               (_t'125, tint), (_t'124, tulong), (_t'123, tushort),
               (_t'122, tint), (_t'121, tulong), (_t'120, tint),
               (_t'119, tulong), (_t'118, tint), (_t'117, tulong),
               (_t'116, tint), (_t'115, tint), (_t'114, tint),
               (_t'113, tint), (_t'112, tulong), (_t'111, tint),
               (_t'110, tulong), (_t'109, tint), (_t'108, tulong),
               (_t'107, tint), (_t'106, tulong), (_t'105, tint),
               (_t'104, tulong), (_t'103, tint), (_t'102, tulong),
               (_t'101, tint), (_t'100, tulong), (_t'99, tint),
               (_t'98, tulong), (_t'97, tulong), (_t'96, tulong),
               (_t'95, tulong), (_t'94, tulong), (_t'93, tulong),
               (_t'92, tulong), (_t'91, tulong), (_t'90, tulong),
               (_t'89, tulong), (_t'88, tulong), (_t'87, tulong),
               (_t'86, tulong), (_t'85, tint), (_t'84, tulong),
               (_t'83, tulong), (_t'82, tulong), (_t'81, tulong),
               (_t'80, tulong), (_t'79, tint), (_t'78, tulong),
               (_t'77, tint), (_t'76, tulong), (_t'75, tint),
               (_t'74, tulong), (_t'73, tint), (_t'72, tulong),
               (_t'71, tint), (_t'70, tulong), (_t'69, tulong),
               (_t'68, tint), (_t'67, tulong), (_t'66, tulong),
               (_t'65, tint), (_t'64, tulong), (_t'63, tint),
               (_t'62, tulong), (_t'61, tint), (_t'60, tulong),
               (_t'59, tulong), (_t'58, tulong), (_t'57, tulong),
               (_t'56, tulong), (_t'55, tulong), (_t'54, tulong),
               (_t'53, tulong), (_t'52, tulong), (_t'51, tint),
               (_t'50, tulong), (_t'49, tint), (_t'48, tulong),
               (_t'47, tulong), (_t'46, tulong), (_t'45, tulong),
               (_t'44, tint), (_t'43, tulong), (_t'42, tint),
               (_t'41, tulong), (_t'40, tint), (_t'39, tint),
               (_t'38, tulong), (_t'37, tulong), (_t'36, tulong),
               (_t'35, tint), (_t'34, tulong), (_t'33, tint),
               (_t'32, tulong), (_t'31, tint), (_t'30, tulong),
               (_t'29, tint), (_t'28, tulong), (_t'27, tint),
               (_t'26, tulong), (_t'25, tulong), (_t'24, tint),
               (_t'23, tulong), (_t'22, tint), (_t'21, tulong),
               (_t'20, tint), (_t'19, tulong), (_t'18, tint),
               (_t'17, tulong), (_t'16, tint), (_t'15, tulong),
               (_t'14, tint), (_t'13, tulong), (_t'12, tint),
               (_t'11, tulong), (_t'10, tint), (_t'9, tulong),
               (_t'8, tulong), (_t'7, tbool), (_t'6, tint), (_t'5, tulong),
               (_t'4, tint), (_t'3, tulong), (_t'2, tulong), (_t'1, tulong),
               (_t'251, tint), (_t'250, tint), (_t'249, tint),
               (_t'248, (tptr tschar)), (_t'247, tint),
               (_t'246, (tptr tschar)),
               (_t'245, (tptr (Ty.Tstruct _curl_slist noattr))),
               (_t'244, (tptr (Ty.Tfunction [] tvoid cc_default))),
               (_t'243, (tptr (Ty.Tfunction [] tvoid cc_default))),
               (_t'242, (tptr (Ty.Tstruct ___sFILE noattr))),
               (_t'241, (tptr (Ty.Tstruct ___sFILE noattr))),
               (_t'240, (tptr (Ty.Tfunction [] tvoid cc_default))),
               (_t'239, (tptr (Ty.Tfunction [] tvoid cc_default))),
               (_t'238, tschar), (_t'237, tint),
               (_t'236, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'235, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'234, tint),
               (_t'233, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'232, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'231, tint),
               (_t'230, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'229, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'228, (tptr tschar)), (_t'227, (tptr tschar)),
               (_t'226, tint), (_t'225, tuint),
               (_t'224, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'223, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'222, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'221, tuint),
               (_t'220, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'219, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'218, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'217, tuint),
               (_t'216, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'215, (tptr (Ty.Tstruct _Curl_share noattr))),
               (_t'214, tuint), (_t'213, tuint)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sassign (Expr.Evar _param (tptr tvoid))
    (Expr.Etempvar _param (tptr tvoid)))
  (Stmt.Ssequence
    (Stmt.Sset _result (Expr.Econst_int (Integers.Int.repr 0) tint))
    (Stmt.Ssequence
      (Stmt.Sswitch (Expr.Etempvar _option tint)
        (LStmts.LScons (some 92)
          (Stmt.Ssequence
            (Stmt.Ssequence
              (Stmt.Scall (some _t'1)
                (Expr.Evar ___compcert_va_int64 (Ty.Tfunction [(tptr tvoid)]
                                                  tulong cc_default))
                [(Expr.Eaddrof (Expr.Evar _param (tptr tvoid))
                   (tptr (tptr tvoid)))])
              (Stmt.Sset _arg (Expr.Ecast (Expr.Etempvar _t'1 tulong) tlong)))
            (Stmt.Ssequence
              (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                  (Expr.Etempvar _arg tlong)
                                  (Expr.Eunop Unop.Oneg
                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                    tint) tint)
                (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                    (Expr.Etempvar _arg tlong)
                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                    tint)
                  (Stmt.Sset _arg
                    (Expr.Ecast
                      (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                      tlong))
                  Stmt.Sskip))
              (Stmt.Ssequence
                (Stmt.Sassign
                  (Expr.Efield
                    (Expr.Efield
                      (Expr.Ederef
                        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                        (Ty.Tstruct _Curl_easy noattr)) _set
                      (Ty.Tstruct _UserDefined noattr)) _dns_cache_timeout
                    tint) (Expr.Ecast (Expr.Etempvar _arg tlong) tint))
                Stmt.Sbreak)))
          (LStmts.LScons (some 321)
            (Stmt.Ssequence
              (Stmt.Ssequence
                (Stmt.Scall (some _t'2)
                  (Expr.Evar ___compcert_va_int64 (Ty.Tfunction
                                                    [(tptr tvoid)] tulong
                                                    cc_default))
                  [(Expr.Eaddrof (Expr.Evar _param (tptr tvoid))
                     (tptr (tptr tvoid)))])
                (Stmt.Sset _arg
                  (Expr.Ecast (Expr.Etempvar _t'2 tulong) tlong)))
              (Stmt.Ssequence
                (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                    (Expr.Etempvar _arg tlong)
                                    (Expr.Eunop Unop.Oneg
                                      (Expr.Econst_int (Integers.Int.repr 1) tint)
                                      tint) tint)
                  (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                  (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                      (Expr.Etempvar _arg tlong)
                                      (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                      tint)
                    (Stmt.Sset _arg
                      (Expr.Ecast
                        (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                        tlong))
                    Stmt.Sskip))
                (Stmt.Ssequence
                  (Stmt.Sassign
                    (Expr.Efield
                      (Expr.Efield
                        (Expr.Efield
                          (Expr.Ederef
                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                            (Ty.Tstruct _Curl_easy noattr)) _set
                          (Ty.Tstruct _UserDefined noattr)) _general_ssl
                        (Ty.Tstruct _ssl_general_config noattr))
                      _ca_cache_timeout tint)
                    (Expr.Ecast (Expr.Etempvar _arg tlong) tint))
                  Stmt.Sbreak)))
            (LStmts.LScons (some 91)
              Stmt.Sbreak
              (LStmts.LScons (some 10083)
                (Stmt.Ssequence
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Scall (some _t'3)
                        (Expr.Evar ___compcert_va_int64 (Ty.Tfunction
                                                          [(tptr tvoid)]
                                                          tulong cc_default))
                        [(Expr.Eaddrof (Expr.Evar _param (tptr tvoid))
                           (tptr (tptr tvoid)))])
                      (Stmt.Scall (some _t'4)
                        (Expr.Evar _Curl_setstropt (Ty.Tfunction
                                                     [(tptr (tptr tschar)),
                                                      (tptr tschar)] tint
                                                     cc_default))
                        [(Expr.Ebinop Binop.Oadd
                           (Expr.Efield
                             (Expr.Efield
                               (Expr.Ederef
                                 (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                 (Ty.Tstruct _Curl_easy noattr)) _set
                               (Ty.Tstruct _UserDefined noattr)) _str
                             (tarray (tptr tschar) 79))
                           (Expr.Econst_int (Integers.Int.repr 32) tint)
                           (tptr (tptr tschar))),
                         (Expr.Ecast (Expr.Etempvar _t'3 tulong)
                           (tptr tschar))]))
                    (Stmt.Sset _result (Expr.Etempvar _t'4 tint)))
                  Stmt.Sbreak)
                (LStmts.LScons (some 10276)
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Scall (some _t'7)
                        (Expr.Evar _Curl_ssl_supports (Ty.Tfunction
                                                        [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                         tint] tbool
                                                        cc_default))
                        [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                         (Expr.Ebinop Binop.Oshl
                           (Expr.Econst_int (Integers.Int.repr 1) tint)
                           (Expr.Econst_int (Integers.Int.repr 5) tint) tint)])
                      (Stmt.Sifthenelse (Expr.Etempvar _t'7 tbool)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'5)
                              (Expr.Evar ___compcert_va_int64 (Ty.Tfunction
                                                                [(tptr tvoid)]
                                                                tulong
                                                                cc_default))
                              [(Expr.Eaddrof (Expr.Evar _param (tptr tvoid))
                                 (tptr (tptr tvoid)))])
                            (Stmt.Scall (some _t'6)
                              (Expr.Evar _Curl_setstropt (Ty.Tfunction
                                                           [(tptr (tptr tschar)),
                                                            (tptr tschar)]
                                                           tint cc_default))
                              [(Expr.Ebinop Binop.Oadd
                                 (Expr.Efield
                                   (Expr.Efield
                                     (Expr.Ederef
                                       (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                       (Ty.Tstruct _Curl_easy noattr)) _set
                                     (Ty.Tstruct _UserDefined noattr)) _str
                                   (tarray (tptr tschar) 79))
                                 (Expr.Econst_int (Integers.Int.repr 34) tint)
                                 (tptr (tptr tschar))),
                               (Expr.Ecast (Expr.Etempvar _t'5 tulong)
                                 (tptr tschar))]))
                          (Stmt.Sset _result (Expr.Etempvar _t'6 tint)))
                        (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 4) tint)))))
                    Stmt.Sbreak)
                  (LStmts.LScons (some 10076)
                    Stmt.Sbreak
                    (LStmts.LScons (some 10077)
                      Stmt.Sbreak
                      (LStmts.LScons (some 71)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'8)
                              (Expr.Evar ___compcert_va_int64 (Ty.Tfunction
                                                                [(tptr tvoid)]
                                                                tulong
                                                                cc_default))
                              [(Expr.Eaddrof (Expr.Evar _param (tptr tvoid))
                                 (tptr (tptr tvoid)))])
                            (Stmt.Sset _arg
                              (Expr.Ecast (Expr.Etempvar _t'8 tulong) tlong)))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                                (Expr.Etempvar _arg tlong)
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                tint)
                              (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                              Stmt.Sskip)
                            (Stmt.Ssequence
                              (Stmt.Sassign
                                (Expr.Efield
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                      (Ty.Tstruct _Curl_easy noattr)) _set
                                    (Ty.Tstruct _UserDefined noattr))
                                  _maxconnects tulong)
                                (Expr.Etempvar _arg tlong))
                              Stmt.Sbreak)))
                        (LStmts.LScons (some 75)
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Scall (some _t'9)
                                  (Expr.Evar ___compcert_va_int64 (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                  [(Expr.Eaddrof
                                     (Expr.Evar _param (tptr tvoid))
                                     (tptr (tptr tvoid)))])
                                (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                    (Expr.Ecast
                                                      (Expr.Etempvar _t'9 tulong)
                                                      tlong) tint)
                                  (Stmt.Sset _t'10
                                    (Expr.Ecast
                                      (Expr.Econst_int (Integers.Int.repr 1) tint)
                                      tint))
                                  (Stmt.Sset _t'10
                                    (Expr.Ecast
                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                      tint))))
                              (Stmt.Sassign
                                (Expr.Efield
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                      (Ty.Tstruct _Curl_easy noattr)) _set
                                    (Ty.Tstruct _UserDefined noattr))
                                  _reuse_forbid tint)
                                (Expr.Etempvar _t'10 tint)))
                            Stmt.Sbreak)
                          (LStmts.LScons (some 74)
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Scall (some _t'11)
                                    (Expr.Evar ___compcert_va_int64 (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                    [(Expr.Eaddrof
                                       (Expr.Evar _param (tptr tvoid))
                                       (tptr (tptr tvoid)))])
                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                      (Expr.Ecast
                                                        (Expr.Etempvar _t'11 tulong)
                                                        tlong) tint)
                                    (Stmt.Sset _t'12
                                      (Expr.Ecast
                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                        tint))
                                    (Stmt.Sset _t'12
                                      (Expr.Ecast
                                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                                        tint))))
                                (Stmt.Sassign
                                  (Expr.Efield
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                        (Ty.Tstruct _Curl_easy noattr)) _set
                                      (Ty.Tstruct _UserDefined noattr))
                                    _reuse_fresh tint)
                                  (Expr.Etempvar _t'12 tint)))
                              Stmt.Sbreak)
                            (LStmts.LScons (some 41)
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Scall (some _t'13)
                                      (Expr.Evar ___compcert_va_int64 
                                      (Ty.Tfunction [(tptr tvoid)] tulong
                                        cc_default))
                                      [(Expr.Eaddrof
                                         (Expr.Evar _param (tptr tvoid))
                                         (tptr (tptr tvoid)))])
                                    (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                        (Expr.Ecast
                                                          (Expr.Etempvar _t'13 tulong)
                                                          tlong) tint)
                                      (Stmt.Sset _t'14
                                        (Expr.Ecast
                                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                                          tint))
                                      (Stmt.Sset _t'14
                                        (Expr.Ecast
                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                          tint))))
                                  (Stmt.Sassign
                                    (Expr.Efield
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                          (Ty.Tstruct _Curl_easy noattr))
                                        _set
                                        (Ty.Tstruct _UserDefined noattr))
                                      _verbose tint)
                                    (Expr.Etempvar _t'14 tint)))
                                Stmt.Sbreak)
                              (LStmts.LScons (some 42)
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Scall (some _t'15)
                                        (Expr.Evar ___compcert_va_int64 
                                        (Ty.Tfunction [(tptr tvoid)] tulong
                                          cc_default))
                                        [(Expr.Eaddrof
                                           (Expr.Evar _param (tptr tvoid))
                                           (tptr (tptr tvoid)))])
                                      (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                          (Expr.Ecast
                                                            (Expr.Etempvar _t'15 tulong)
                                                            tlong) tint)
                                        (Stmt.Sset _t'16
                                          (Expr.Ecast
                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                            tint))
                                        (Stmt.Sset _t'16
                                          (Expr.Ecast
                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                            tint))))
                                    (Stmt.Sassign
                                      (Expr.Efield
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                            (Ty.Tstruct _Curl_easy noattr))
                                          _set
                                          (Ty.Tstruct _UserDefined noattr))
                                        _include_header tint)
                                      (Expr.Etempvar _t'16 tint)))
                                  Stmt.Sbreak)
                                (LStmts.LScons (some 43)
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Scall (some _t'17)
                                          (Expr.Evar ___compcert_va_int64 
                                          (Ty.Tfunction [(tptr tvoid)] tulong
                                            cc_default))
                                          [(Expr.Eaddrof
                                             (Expr.Evar _param (tptr tvoid))
                                             (tptr (tptr tvoid)))])
                                        (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                            (Expr.Ecast
                                                              (Expr.Etempvar _t'17 tulong)
                                                              tlong) tint)
                                          (Stmt.Sset _t'18
                                            (Expr.Ecast
                                              (Expr.Econst_int (Integers.Int.repr 1) tint)
                                              tint))
                                          (Stmt.Sset _t'18
                                            (Expr.Ecast
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                              tint))))
                                      (Stmt.Sassign
                                        (Expr.Efield
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                              (Ty.Tstruct _Curl_easy noattr))
                                            _set
                                            (Ty.Tstruct _UserDefined noattr))
                                          _hide_progress tint)
                                        (Expr.Etempvar _t'18 tint)))
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Sset _t'249
                                          (Expr.Efield
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                (Ty.Tstruct _Curl_easy noattr))
                                              _set
                                              (Ty.Tstruct _UserDefined noattr))
                                            _hide_progress tint))
                                        (Stmt.Sifthenelse (Expr.Etempvar _t'249 tint)
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'251
                                              (Expr.Efield
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                    (Ty.Tstruct _Curl_easy noattr))
                                                  _progress
                                                  (Ty.Tstruct _Progress noattr))
                                                _flags tint))
                                            (Stmt.Sassign
                                              (Expr.Efield
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                    (Ty.Tstruct _Curl_easy noattr))
                                                  _progress
                                                  (Ty.Tstruct _Progress noattr))
                                                _flags tint)
                                              (Expr.Ebinop Binop.Oor
                                                (Expr.Etempvar _t'251 tint)
                                                (Expr.Ebinop Binop.Oshl
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                  tint) tint)))
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'250
                                              (Expr.Efield
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                    (Ty.Tstruct _Curl_easy noattr))
                                                  _progress
                                                  (Ty.Tstruct _Progress noattr))
                                                _flags tint))
                                            (Stmt.Sassign
                                              (Expr.Efield
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                    (Ty.Tstruct _Curl_easy noattr))
                                                  _progress
                                                  (Ty.Tstruct _Progress noattr))
                                                _flags tint)
                                              (Expr.Ebinop Binop.Oand
                                                (Expr.Etempvar _t'250 tint)
                                                (Expr.Eunop Unop.Onotint
                                                  (Expr.Ebinop Binop.Oshl
                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                    tint) tint) tint)))))
                                      Stmt.Sbreak))
                                  (LStmts.LScons (some 44)
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Scall (some _t'19)
                                            (Expr.Evar ___compcert_va_int64 
                                            (Ty.Tfunction [(tptr tvoid)]
                                              tulong cc_default))
                                            [(Expr.Eaddrof
                                               (Expr.Evar _param (tptr tvoid))
                                               (tptr (tptr tvoid)))])
                                          (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              (Expr.Ecast
                                                                (Expr.Etempvar _t'19 tulong)
                                                                tlong) tint)
                                            (Stmt.Sset _t'20
                                              (Expr.Ecast
                                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                tint))
                                            (Stmt.Sset _t'20
                                              (Expr.Ecast
                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                tint))))
                                        (Stmt.Sassign
                                          (Expr.Efield
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                (Ty.Tstruct _Curl_easy noattr))
                                              _set
                                              (Ty.Tstruct _UserDefined noattr))
                                            _opt_no_body tint)
                                          (Expr.Etempvar _t'20 tint)))
                                      Stmt.Sbreak)
                                    (LStmts.LScons (some 45)
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Scall (some _t'21)
                                              (Expr.Evar ___compcert_va_int64 
                                              (Ty.Tfunction [(tptr tvoid)]
                                                tulong cc_default))
                                              [(Expr.Eaddrof
                                                 (Expr.Evar _param (tptr tvoid))
                                                 (tptr (tptr tvoid)))])
                                            (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                (Expr.Ecast
                                                                  (Expr.Etempvar _t'21 tulong)
                                                                  tlong)
                                                                tint)
                                              (Stmt.Sset _t'22
                                                (Expr.Ecast
                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                  tint))
                                              (Stmt.Sset _t'22
                                                (Expr.Ecast
                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                  tint))))
                                          (Stmt.Sassign
                                            (Expr.Efield
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                  (Ty.Tstruct _Curl_easy noattr))
                                                _set
                                                (Ty.Tstruct _UserDefined noattr))
                                              _http_fail_on_error tint)
                                            (Expr.Etempvar _t'22 tint)))
                                        Stmt.Sbreak)
                                      (LStmts.LScons (some 245)
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Scall (some _t'23)
                                                (Expr.Evar ___compcert_va_int64 
                                                (Ty.Tfunction [(tptr tvoid)]
                                                  tulong cc_default))
                                                [(Expr.Eaddrof
                                                   (Expr.Evar _param (tptr tvoid))
                                                   (tptr (tptr tvoid)))])
                                              (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                  (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                  (Expr.Ecast
                                                                    (Expr.Etempvar _t'23 tulong)
                                                                    tlong)
                                                                  tint)
                                                (Stmt.Sset _t'24
                                                  (Expr.Ecast
                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                    tint))
                                                (Stmt.Sset _t'24
                                                  (Expr.Ecast
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                    tint))))
                                            (Stmt.Sassign
                                              (Expr.Efield
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                    (Ty.Tstruct _Curl_easy noattr))
                                                  _set
                                                  (Ty.Tstruct _UserDefined noattr))
                                                _http_keep_sending_on_error
                                                tint)
                                              (Expr.Etempvar _t'24 tint)))
                                          Stmt.Sbreak)
                                        (LStmts.LScons (some 46)
                                          Stmt.Sskip
                                          (LStmts.LScons (some 54)
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Scall (some _t'25)
                                                  (Expr.Evar ___compcert_va_int64 
                                                  (Ty.Tfunction
                                                    [(tptr tvoid)] tulong
                                                    cc_default))
                                                  [(Expr.Eaddrof
                                                     (Expr.Evar _param (tptr tvoid))
                                                     (tptr (tptr tvoid)))])
                                                (Stmt.Sset _arg
                                                  (Expr.Ecast
                                                    (Expr.Etempvar _t'25 tulong)
                                                    tlong)))
                                              (Stmt.Ssequence
                                                (Stmt.Sifthenelse (Expr.Etempvar _arg tlong)
                                                  (Stmt.Ssequence
                                                    (Stmt.Sassign
                                                      (Expr.Efield
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                            (Ty.Tstruct _Curl_easy noattr))
                                                          _set
                                                          (Ty.Tstruct _UserDefined noattr))
                                                        _method tuchar)
                                                      (Expr.Econst_int (Integers.Int.repr 3) tint))
                                                    (Stmt.Sassign
                                                      (Expr.Efield
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                            (Ty.Tstruct _Curl_easy noattr))
                                                          _set
                                                          (Ty.Tstruct _UserDefined noattr))
                                                        _opt_no_body tint)
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                  (Stmt.Sassign
                                                    (Expr.Efield
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                          (Ty.Tstruct _Curl_easy noattr))
                                                        _set
                                                        (Ty.Tstruct _UserDefined noattr))
                                                      _method tuchar)
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                Stmt.Sbreak))
                                            (LStmts.LScons (some 10266)
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Scall (some _t'26)
                                                      (Expr.Evar ___compcert_va_int64 
                                                      (Ty.Tfunction
                                                        [(tptr tvoid)] tulong
                                                        cc_default))
                                                      [(Expr.Eaddrof
                                                         (Expr.Evar _param (tptr tvoid))
                                                         (tptr (tptr tvoid)))])
                                                    (Stmt.Scall (some _t'27)
                                                      (Expr.Evar _Curl_setstropt 
                                                      (Ty.Tfunction
                                                        [(tptr (tptr tschar)),
                                                         (tptr tschar)] tint
                                                        cc_default))
                                                      [(Expr.Ebinop Binop.Oadd
                                                         (Expr.Efield
                                                           (Expr.Efield
                                                             (Expr.Ederef
                                                               (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                               (Ty.Tstruct _Curl_easy noattr))
                                                             _set
                                                             (Ty.Tstruct _UserDefined noattr))
                                                           _str
                                                           (tarray (tptr tschar) 79))
                                                         (Expr.Econst_int (Integers.Int.repr 66) tint)
                                                         (tptr (tptr tschar))),
                                                       (Expr.Ecast
                                                         (Expr.Etempvar _t'26 tulong)
                                                         (tptr tschar))]))
                                                  (Stmt.Sset _result
                                                    (Expr.Etempvar _t'27 tint)))
                                                Stmt.Sbreak)
                                              (LStmts.LScons (some 69)
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Scall (some _t'28)
                                                        (Expr.Evar ___compcert_va_int64 
                                                        (Ty.Tfunction
                                                          [(tptr tvoid)]
                                                          tulong cc_default))
                                                        [(Expr.Eaddrof
                                                           (Expr.Evar _param (tptr tvoid))
                                                           (tptr (tptr tvoid)))])
                                                      (Stmt.Sifthenelse 
                                                        (Expr.Ebinop Binop.One
                                                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                          (Expr.Ecast
                                                            (Expr.Etempvar _t'28 tulong)
                                                            tlong) tint)
                                                        (Stmt.Sset _t'29
                                                          (Expr.Ecast
                                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                            tint))
                                                        (Stmt.Sset _t'29
                                                          (Expr.Ecast
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                            tint))))
                                                    (Stmt.Sassign
                                                      (Expr.Efield
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                            (Ty.Tstruct _Curl_easy noattr))
                                                          _set
                                                          (Ty.Tstruct _UserDefined noattr))
                                                        _get_filetime tint)
                                                      (Expr.Etempvar _t'29 tint)))
                                                  Stmt.Sbreak)
                                                (LStmts.LScons (some 112)
                                                  (Stmt.Ssequence
                                                    (Stmt.Ssequence
                                                      (Stmt.Scall (some _t'30)
                                                        (Expr.Evar ___compcert_va_int64 
                                                        (Ty.Tfunction
                                                          [(tptr tvoid)]
                                                          tulong cc_default))
                                                        [(Expr.Eaddrof
                                                           (Expr.Evar _param (tptr tvoid))
                                                           (tptr (tptr tvoid)))])
                                                      (Stmt.Sset _arg
                                                        (Expr.Ecast
                                                          (Expr.Etempvar _t'30 tulong)
                                                          tlong)))
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Sifthenelse 
                                                          (Expr.Ebinop Binop.Oge
                                                            (Expr.Etempvar _arg tlong)
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                            tint)
                                                          (Stmt.Sset _t'31
                                                            (Expr.Ecast
                                                              (Expr.Ebinop Binop.Ole
                                                                (Expr.Etempvar _arg tlong)
                                                                (Expr.Ebinop Binop.Odiv
                                                                  (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                  (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                                  tint) tint)
                                                              tbool))
                                                          (Stmt.Sset _t'31
                                                            (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                        (Stmt.Sifthenelse (Expr.Etempvar _t'31 tint)
                                                          (Stmt.Sassign
                                                            (Expr.Efield
                                                              (Expr.Efield
                                                                (Expr.Ederef
                                                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                  (Ty.Tstruct _Curl_easy noattr))
                                                                _set
                                                                (Ty.Tstruct _UserDefined noattr))
                                                              _server_response_timeout
                                                              tuint)
                                                            (Expr.Ebinop Binop.Omul
                                                              (Expr.Ecast
                                                                (Expr.Etempvar _arg tlong)
                                                                tuint)
                                                              (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                              tuint))
                                                          (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))))
                                                      Stmt.Sbreak))
                                                  (LStmts.LScons (some 53)
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall (some _t'32)
                                                            (Expr.Evar ___compcert_va_int64 
                                                            (Ty.Tfunction
                                                              [(tptr tvoid)]
                                                              tulong
                                                              cc_default))
                                                            [(Expr.Eaddrof
                                                               (Expr.Evar _param (tptr tvoid))
                                                               (tptr (tptr tvoid)))])
                                                          (Stmt.Sifthenelse 
                                                            (Expr.Ebinop Binop.One
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              (Expr.Ecast
                                                                (Expr.Etempvar _t'32 tulong)
                                                                tlong) tint)
                                                            (Stmt.Sset _t'33
                                                              (Expr.Ecast
                                                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                tint))
                                                            (Stmt.Sset _t'33
                                                              (Expr.Ecast
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                tint))))
                                                        (Stmt.Sassign
                                                          (Expr.Efield
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                (Ty.Tstruct _Curl_easy noattr))
                                                              _set
                                                              (Ty.Tstruct _UserDefined noattr))
                                                            _prefer_ascii
                                                            tint)
                                                          (Expr.Etempvar _t'33 tint)))
                                                      Stmt.Sbreak)
                                                    (LStmts.LScons (some 33)
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall (some _t'34)
                                                            (Expr.Evar ___compcert_va_int64 
                                                            (Ty.Tfunction
                                                              [(tptr tvoid)]
                                                              tulong
                                                              cc_default))
                                                            [(Expr.Eaddrof
                                                               (Expr.Evar _param (tptr tvoid))
                                                               (tptr (tptr tvoid)))])
                                                          (Stmt.Sset _arg
                                                            (Expr.Ecast
                                                              (Expr.Etempvar _t'34 tulong)
                                                              tlong)))
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Sifthenelse 
                                                              (Expr.Ebinop Binop.Olt
                                                                (Expr.Etempvar _arg tlong)
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                tint)
                                                              (Stmt.Sset _t'35
                                                                (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                              (Stmt.Sset _t'35
                                                                (Expr.Ecast
                                                                  (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tint)
                                                                  tbool)))
                                                            (Stmt.Sifthenelse (Expr.Etempvar _t'35 tint)
                                                              (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                              Stmt.Sskip))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sassign
                                                              (Expr.Efield
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                  _set
                                                                  (Ty.Tstruct _UserDefined noattr))
                                                                _timecondition
                                                                tuchar)
                                                              (Expr.Ecast
                                                                (Expr.Ecast
                                                                  (Expr.Etempvar _arg tlong)
                                                                  tint)
                                                                tuchar))
                                                            Stmt.Sbreak)))
                                                      (LStmts.LScons (some 34)
                                                        (Stmt.Ssequence
                                                          (Stmt.Ssequence
                                                            (Stmt.Scall (some _t'36)
                                                              (Expr.Evar ___compcert_va_int64 
                                                              (Ty.Tfunction
                                                                [(tptr tvoid)]
                                                                tulong
                                                                cc_default))
                                                              [(Expr.Eaddrof
                                                                 (Expr.Evar _param (tptr tvoid))
                                                                 (tptr (tptr tvoid)))])
                                                            (Stmt.Sassign
                                                              (Expr.Efield
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                  _set
                                                                  (Ty.Tstruct _UserDefined noattr))
                                                                _timevalue
                                                                tlong)
                                                              (Expr.Ecast
                                                                (Expr.Ecast
                                                                  (Expr.Etempvar _t'36 tulong)
                                                                  tlong)
                                                                tlong)))
                                                          Stmt.Sbreak)
                                                        (LStmts.LScons (some 30270)
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Scall (some _t'37)
                                                                (Expr.Evar ___compcert_va_int64 
                                                                (Ty.Tfunction
                                                                  [(tptr tvoid)]
                                                                  tulong
                                                                  cc_default))
                                                                [(Expr.Eaddrof
                                                                   (Expr.Evar _param (tptr tvoid))
                                                                   (tptr (tptr tvoid)))])
                                                              (Stmt.Sassign
                                                                (Expr.Efield
                                                                  (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                  _timevalue
                                                                  tlong)
                                                                (Expr.Ecast
                                                                  (Expr.Ecast
                                                                    (Expr.Etempvar _t'37 tulong)
                                                                    tlong)
                                                                  tlong)))
                                                            Stmt.Sbreak)
                                                          (LStmts.LScons (some 32)
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _result
                                                                (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                              Stmt.Sbreak)
                                                            (LStmts.LScons (some 107)
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'38)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                  (Stmt.Sset _auth__1
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'38 tulong)
                                                                    tulong)))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tulong)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _httpauth
                                                                    tulong)
                                                                    (Expr.Etempvar _auth__1 tulong))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    (Stmt.Sset _t'39
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'39
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _authhost
                                                                    (Ty.Tstruct _auth noattr))
                                                                    _iestyle
                                                                    tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'39 tint)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _auth__1
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    tulong))
                                                                    (Stmt.Sset _auth__1
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Eunop Unop.Onotint
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    tulong)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _auth__1
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Eunop Unop.Onotint
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    tulong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _auth__1
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Eunop Unop.Onotint
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 5) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    tulong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _auth__1
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Eunop Unop.Onotint
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tulong)
                                                                    tulong)
                                                                    tulong))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _bitcheck
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _authbits
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (swhile
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _bitcheck tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 31) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'40
                                                                    (Expr.Etempvar _bitcheck tint))
                                                                    (Stmt.Sset _bitcheck
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'40 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _auth__1 tulong)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_long (Integers.Int64.repr 1) tulong)
                                                                    (Expr.Etempvar _t'40 tint)
                                                                    tulong)
                                                                    tulong)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _authbits
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _authbits tbool)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 4) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _httpauth
                                                                    tulong)
                                                                    (Expr.Etempvar _auth__1 tulong))
                                                                    Stmt.Sbreak))))))))))))
                                                              (LStmts.LScons (some 10036)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'41)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'42)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 6) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'41 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'42 tint)))
                                                                  Stmt.Sbreak)
                                                                (LStmts.LScons (some 10236)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'43)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'44)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 57) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'43 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'44 tint)))
                                                                    Stmt.Sbreak)
                                                                  (LStmts.LScons (some 10029)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'45)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _writeheader
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'45 tulong)
                                                                    (tptr tvoid))
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10010)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'46)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _errorbuffer
                                                                    (tptr tschar))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'46 tulong)
                                                                    (tptr tschar))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10001)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'47)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _out
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'47 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 48)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'48)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'48 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'49
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'49
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _list_only
                                                                    tint)
                                                                    (Expr.Etempvar _t'49 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 50)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'50)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'50 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'51
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'51
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _remote_append
                                                                    tint)
                                                                    (Expr.Etempvar _t'51 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10009)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'52)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _in_set
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'52 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 14)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'53)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'53 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _filesize
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 30115)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'54)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _bigsize
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'54 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _bigsize tlong)
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _filesize
                                                                    tlong)
                                                                    (Expr.Etempvar _bigsize tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 19)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'55)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'55 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _low_speed_limit
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 30145)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'56)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _bigsize
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'56 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _bigsize tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _max_send_speed
                                                                    tlong)
                                                                    (Expr.Etempvar _bigsize tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 30146)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'57)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _bigsize
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'57 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _bigsize tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _max_recv_speed
                                                                    tlong)
                                                                    (Expr.Etempvar _bigsize tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 20)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'58)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'58 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _low_speed_time
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 10282)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'59)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _uh
                                                                    (tptr (Ty.Tstruct _Curl_URL noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'59 tulong)
                                                                    (tptr (Ty.Tstruct _Curl_URL noattr)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10002)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'247
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _url_alloc
                                                                    tint))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'247 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'248
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _url
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'248 (tptr tschar))]))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _url
                                                                    (tptr tschar))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _url_alloc
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'60)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'61)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 25) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'60 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'61 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'246
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 25) tint)
                                                                    (tptr (tptr tschar)))
                                                                    (tptr tschar)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _url
                                                                    (tptr tschar))
                                                                    (Expr.Etempvar _t'246 (tptr tschar))))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 3)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'62)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'62 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'63
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'63
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 65535) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'63 tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _use_port
                                                                    tushort)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tushort))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 13)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'64)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'64 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'65
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ole
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Ebinop Binop.Odiv
                                                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                                    tint)
                                                                    tint)
                                                                    tbool))
                                                                    (Stmt.Sset _t'65
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'65 tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _timeout
                                                                    tuint)
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tuint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                                    tuint))
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 155)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'66)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'66 tulong)
                                                                    tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tuint)
                                                                    tint)
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tuint)
                                                                    tulong))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _timeout
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    tuint))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 78)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'67)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'67 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'68
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ole
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Ebinop Binop.Odiv
                                                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                                    tint)
                                                                    tint)
                                                                    tbool))
                                                                    (Stmt.Sset _t'68
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'68 tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _connecttimeout
                                                                    tuint)
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tuint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                                    tuint))
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 156)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'69)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'69 tulong)
                                                                    tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tuint)
                                                                    tint)
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tuint)
                                                                    tulong))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _connecttimeout
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    tuint))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 10005)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'70)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'71)
                                                                    (Expr.Evar _setstropt_userpwd 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr (tptr tschar)),
                                                                    (tptr (tptr tschar))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ecast
                                                                    (Expr.Etempvar _t'70 tulong)
                                                                    (tptr tschar)),
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 42) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 43) tint)
                                                                    (tptr (tptr tschar)))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'71 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10173)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'72)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'73)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 42) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'72 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'73 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10174)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'74)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'75)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 43) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'74 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'75 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10224)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'76)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'77)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 44) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'76 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'77 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10220)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'78)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'79)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 64) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'78 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'79 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10203)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'80)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _resolve
                                                                    (tptr (Ty.Tstruct _curl_slist noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'80 tulong)
                                                                    (tptr (Ty.Tstruct _curl_slist noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'245
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _resolve
                                                                    (tptr (Ty.Tstruct _curl_slist noattr))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _resolve
                                                                    (tptr (Ty.Tstruct _curl_slist noattr)))
                                                                    (Expr.Etempvar _t'245 (tptr (Ty.Tstruct _curl_slist noattr)))))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 20056)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'81)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fprogress
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'81 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'244
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fprogress
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'244 (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _progress
                                                                    (Ty.Tstruct _Progress noattr))
                                                                    _callback
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _progress
                                                                    (Ty.Tstruct _Progress noattr))
                                                                    _callback
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 20219)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'82)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fxferinfo
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'82 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'243
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fxferinfo
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'243 (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _progress
                                                                    (Ty.Tstruct _Progress noattr))
                                                                    _callback
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _progress
                                                                    (Ty.Tstruct _Progress noattr))
                                                                    _callback
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 10057)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'83)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _progress_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'83 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10007)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'84)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'85)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 23) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'84 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'85 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 21)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'86)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'86 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _set_resume_from
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 30116)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'87)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _bigsize
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'87 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _bigsize tlong)
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _set_resume_from
                                                                    tlong)
                                                                    (Expr.Etempvar _bigsize tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 20094)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'88)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fdebug
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'88 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10095)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'89)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _debugdata
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'89 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10037)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'90)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _err
                                                                    (tptr (Ty.Tstruct ___sFILE noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'90 tulong)
                                                                    (tptr (Ty.Tstruct ___sFILE noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'241
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _err
                                                                    (tptr (Ty.Tstruct ___sFILE noattr))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'241 (tptr (Ty.Tstruct ___sFILE noattr)))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'242
                                                                    (Expr.Evar _stderr (tptr (Ty.Tstruct ___sFILE noattr))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _err
                                                                    (tptr (Ty.Tstruct ___sFILE noattr)))
                                                                    (Expr.Etempvar _t'242 (tptr (Ty.Tstruct ___sFILE noattr)))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 20079)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'91)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fwrite_header
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'91 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 20011)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'92)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fwrite_func
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'92 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'240
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fwrite_func
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'240 (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fwrite_func
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Evar _fwrite 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    tulong,
                                                                    tulong,
                                                                    (tptr (Ty.Tstruct ___sFILE noattr))]
                                                                    tulong
                                                                    cc_default))
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 20012)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'93)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fread_func_set
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'93 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'239
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fread_func_set
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'239 (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _is_fread_set
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fread_func_set
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Evar _fread 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    tulong,
                                                                    tulong,
                                                                    (tptr (Ty.Tstruct ___sFILE noattr))]
                                                                    tulong
                                                                    cc_default))
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _is_fread_set
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 20167)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'94)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _seek_func
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'94 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10168)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'95)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _seek_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'95 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 20130)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'96)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ioctl_func
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'96 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10131)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'97)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ioctl_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'97 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10025)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'98)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'99)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'98 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'99 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 40291)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'100)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'101)
                                                                    (Expr.Evar _Curl_setblobopt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr (Ty.Tstruct _curl_blob noattr))),
                                                                    (tptr (Ty.Tstruct _curl_blob noattr))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _blobs
                                                                    (tarray (tptr (Ty.Tstruct _curl_blob noattr)) 8))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr (tptr (Ty.Tstruct _curl_blob noattr)))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'100 tulong)
                                                                    (tptr (Ty.Tstruct _curl_blob noattr)))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'101 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10086)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'102)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'103)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'102 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'103 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10087)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'104)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'105)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 13) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'104 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'105 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 40292)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'106)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'107)
                                                                    (Expr.Evar _Curl_setblobopt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr (Ty.Tstruct _curl_blob noattr))),
                                                                    (tptr (Ty.Tstruct _curl_blob noattr))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _blobs
                                                                    (tarray (tptr (Ty.Tstruct _curl_blob noattr)) 8))
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    (tptr (tptr (Ty.Tstruct _curl_blob noattr)))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'106 tulong)
                                                                    (tptr (Ty.Tstruct _curl_blob noattr)))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'107 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10088)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'108)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'109)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 17) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'108 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'109 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10026)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'110)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'111)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 15) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'110 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'111 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10089)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'112)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _argptr
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'112 tulong)
                                                                    (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _argptr (tptr tschar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'238
                                                                    (Expr.Ederef
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _argptr (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'115
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'238 tschar)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'115
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'115 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'113)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 41) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Etempvar _argptr (tptr tschar))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'113 tint)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _result tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'114)
                                                                    (Expr.Evar _Curl_ssl_set_engine 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Etempvar _argptr (tptr tschar))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'114 tint)))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 90)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 41) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'116)
                                                                    (Expr.Evar _Curl_ssl_set_engine_default 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'116 tint)))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 27)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'117)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'117 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'118
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'118
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _crlf
                                                                    tint)
                                                                    (Expr.Etempvar _t'118 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10062)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'119)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'120)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 8) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'119 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'120 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 139)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'121)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'121 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'122
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'122
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 65535) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'122 tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'123)
                                                                    (Expr.Evar _curlx_sltous 
                                                                    (Ty.Tfunction
                                                                    [tlong]
                                                                    tushort
                                                                    cc_default))
                                                                    [(Expr.Etempvar _arg tlong)])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _localport
                                                                    tushort)
                                                                    (Expr.Etempvar _t'123 tushort)))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 140)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'124)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'124 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'125
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'125
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 65535) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'125 tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'126)
                                                                    (Expr.Evar _curlx_sltous 
                                                                    (Ty.Tfunction
                                                                    [tlong]
                                                                    tushort
                                                                    cc_default))
                                                                    [(Expr.Etempvar _arg tlong)])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _localportrange
                                                                    tushort)
                                                                    (Expr.Etempvar _t'126 tushort)))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 210)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'127)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'127 tulong)
                                                                    tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _gssapi_delegation
                                                                    tuchar)
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    tuchar)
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
                                                                    tint))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 64)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'128)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'128 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'129
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'129
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _verifypeer
                                                                    tint)
                                                                    (Expr.Etempvar _t'129 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'235
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _conn
                                                                    (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'235 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'236
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _conn
                                                                    (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'237
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _verifypeer
                                                                    tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'236 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _ssl_config
                                                                    (Ty.Tstruct _ConnSsl noattr))
                                                                    _verifypeer
                                                                    tint)
                                                                    (Expr.Etempvar _t'237 tint))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 81)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'130)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'130 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tlong)
                                                                    (Stmt.Sset _t'131
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'131
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _verifyhost
                                                                    tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'131 tint)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'232
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _conn
                                                                    (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'232 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'233
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _conn
                                                                    (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'234
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _verifyhost
                                                                    tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'233 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _ssl_config
                                                                    (Ty.Tstruct _ConnSsl noattr))
                                                                    _verifyhost
                                                                    tint)
                                                                    (Expr.Etempvar _t'234 tint))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 232)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'132)
                                                                    (Expr.Evar _Curl_ssl_cert_status_request 
                                                                    (Ty.Tfunction
                                                                    [] tbool
                                                                    cc_default))
                                                                    [])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'132 tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'133)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'133 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'134
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'134
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _verifystatus
                                                                    tint)
                                                                    (Expr.Etempvar _t'134 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'229
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _conn
                                                                    (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'229 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'230
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _conn
                                                                    (tptr (Ty.Tstruct _connectdata noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'231
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _verifystatus
                                                                    tint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'230 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                    _ssl_config
                                                                    (Ty.Tstruct _ConnSsl noattr))
                                                                    _verifystatus
                                                                    tint)
                                                                    (Expr.Etempvar _t'231 tint))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 20108)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10109)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 233)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'135)
                                                                    (Expr.Evar _Curl_ssl_false_start 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                                                    tbool
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'135 tbool)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'136)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'136 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'137
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'137
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _falsestart
                                                                    tint)
                                                                    (Expr.Etempvar _t'137 tint)))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 172)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10230)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10065)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'138)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'139)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 28) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'138 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'139 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 40309)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 4) tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10097)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10169)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'140)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'141)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 37) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'140 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'141 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10170)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'142)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'143)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 39) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'142 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'143 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 40295)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'144)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'145)
                                                                    (Expr.Evar _Curl_setblobopt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr (Ty.Tstruct _curl_blob noattr))),
                                                                    (tptr (Ty.Tstruct _curl_blob noattr))]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _blobs
                                                                    (tarray (tptr (Ty.Tstruct _curl_blob noattr)) 8))
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint)
                                                                    (tptr (tptr (Ty.Tstruct _curl_blob noattr)))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'144 tulong)
                                                                    (tptr (Ty.Tstruct _curl_blob noattr)))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'145 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 98)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'228
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _buffer
                                                                    (tptr tschar)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'228 (tptr tschar))
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'146)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'146 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Econst_int (Integers.Int.repr 512) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Econst_int (Integers.Int.repr 512) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    tlong))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 16384) tint)
                                                                    tlong))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tlong))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _buffer_size
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tuint))
                                                                    Stmt.Sbreak))))
                                                                    (LStmts.LScons (some 280)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'147)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'147 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Ebinop Binop.Omul
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1024) tint)
                                                                    tint)
                                                                    tlong))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 16384) tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 16384) tint)
                                                                    tlong))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _upload_buffer_size
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tuint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'227
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _ulbuf
                                                                    (tptr tschar)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _t'227 (tptr tschar))]))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _state
                                                                    (Ty.Tstruct _UrlState noattr))
                                                                    _ulbuf
                                                                    (tptr tschar))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sbreak))))
                                                                    (LStmts.LScons (some 99)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'148)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'148 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'149
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'149
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _no_signal
                                                                    tint)
                                                                    (Expr.Etempvar _t'149 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10100)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'150)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _set
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'150 tulong)
                                                                    (tptr (Ty.Tstruct _Curl_share noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'222
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'222 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_share_lock 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint),
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'226
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _dns
                                                                    (Ty.Tstruct _Curl_dns noattr))
                                                                    _hostcachetype
                                                                    tint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'226 tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _dns
                                                                    (Ty.Tstruct _Curl_dns noattr))
                                                                    _hostcache
                                                                    (tptr (Ty.Tstruct _Curl_hash noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _dns
                                                                    (Ty.Tstruct _Curl_dns noattr))
                                                                    _hostcachetype
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'223
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'224
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'225
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'224 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Ty.Tstruct _Curl_share noattr))
                                                                    _dirty
                                                                    tuint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'223 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Ty.Tstruct _Curl_share noattr))
                                                                    _dirty
                                                                    tuint)
                                                                    (Expr.Ebinop Binop.Osub
                                                                    (Expr.Etempvar _t'225 tuint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tuint)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_share_unlock 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid)))))))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _set (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))
                                                                    tint)
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Expr.Etempvar _set (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'215
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'215 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_share_lock 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint,
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint),
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'219
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'220
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'221
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'220 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Ty.Tstruct _Curl_share noattr))
                                                                    _dirty
                                                                    tuint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'219 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Ty.Tstruct _Curl_share noattr))
                                                                    _dirty
                                                                    tuint)
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _t'221 tuint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tuint)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'216
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'217
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'216 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Ty.Tstruct _Curl_share noattr))
                                                                    _specifier
                                                                    tuint))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _t'217 tuint)
                                                                    (Expr.Ebinop Binop.Oshl
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                    tint)
                                                                    tuint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'218
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _share
                                                                    (tptr (Ty.Tstruct _Curl_share noattr))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _dns
                                                                    (Ty.Tstruct _Curl_dns noattr))
                                                                    _hostcache
                                                                    (tptr (Ty.Tstruct _Curl_hash noattr)))
                                                                    (Expr.Eaddrof
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _t'218 (tptr (Ty.Tstruct _Curl_share noattr)))
                                                                    (Ty.Tstruct _Curl_share noattr))
                                                                    _hostcache
                                                                    (Ty.Tstruct _Curl_hash noattr))
                                                                    (tptr (Ty.Tstruct _Curl_hash noattr)))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _dns
                                                                    (Ty.Tstruct _Curl_dns noattr))
                                                                    _hostcachetype
                                                                    tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)))
                                                                    Stmt.Sskip)))
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_share_unlock 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)]))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))))
                                                                    (LStmts.LScons (some 10103)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'151)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _private_data
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'151 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 114)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'152)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'152 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _max_filesize
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 113)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'153)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'153 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'154
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'154
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'154 tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ipver
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tuchar))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 30117)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'155)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _bigsize
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'155 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _bigsize tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _max_filesize
                                                                    tlong)
                                                                    (Expr.Etempvar _bigsize tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 121)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'156)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'156 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'157
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'157
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _tcp_nodelay
                                                                    tint)
                                                                    (Expr.Etempvar _t'157 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 136)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'158)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'158 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'159
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'159
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ignorecl
                                                                    tint)
                                                                    (Expr.Etempvar _t'159 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 141)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'160)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'160 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _connect_only
                                                                    tuchar)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tuchar))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 20148)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'161)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fsockopt
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'161 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10149)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'162)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _sockopt_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'162 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 20163)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'163)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fopensocket
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'163 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10164)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'164)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _opensocket_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'164 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 20208)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'165)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fclosesocket
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'165 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 20272)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'166)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _resolver_start
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'166 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10273)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'167)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _resolver_start_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'167 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10209)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'168)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _closesocket_client
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'168 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 150)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'169)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'169 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'170
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'170
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl
                                                                    (Ty.Tstruct _ssl_config_data noattr))
                                                                    _primary
                                                                    (Ty.Tstruct _ssl_primary_config noattr))
                                                                    _sessionid
                                                                    tint)
                                                                    (Expr.Etempvar _t'170 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 157)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'171)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'171 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'172
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'172
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _http_te_skip
                                                                    tint)
                                                                    (Expr.Etempvar _t'172 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 158)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'173)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'173 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'174
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'174
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _http_ce_skip
                                                                    tint)
                                                                    (Expr.Etempvar _t'174 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 181)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'175)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _allowed_protocols
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'175 tulong)
                                                                    tlong)
                                                                    tuint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 182)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'176)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _redir_protocols
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'176 tulong)
                                                                    tlong)
                                                                    tuint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10318)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'177)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _argptr
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'177 tulong)
                                                                    (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'178)
                                                                    (Expr.Evar _protocol2num 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tuint)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _argptr (tptr tschar)),
                                                                    (Expr.Eaddrof
                                                                    (Expr.Evar _prot tuint)
                                                                    (tptr tuint))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'178 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _result tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'214
                                                                    (Expr.Evar _prot tuint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _allowed_protocols
                                                                    tuint)
                                                                    (Expr.Etempvar _t'214 tuint)))
                                                                    Stmt.Sbreak))))
                                                                    (LStmts.LScons (some 10319)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'179)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _argptr
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'179 tulong)
                                                                    (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'180)
                                                                    (Expr.Evar _protocol2num 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tuint)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _argptr (tptr tschar)),
                                                                    (Expr.Eaddrof
                                                                    (Expr.Evar _prot__1 tuint)
                                                                    (tptr tuint))])
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'180 tint)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _result tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'213
                                                                    (Expr.Evar _prot__1 tuint))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _redir_protocols
                                                                    tuint)
                                                                    (Expr.Etempvar _t'213 tuint)))
                                                                    Stmt.Sbreak))))
                                                                    (LStmts.LScons (some 10238)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'181)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'182)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 7) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'181 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'182 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10289)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'183)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Scall (some _t'184)
                                                                    (Expr.Evar _Curl_setstropt 
                                                                    (Ty.Tfunction
                                                                    [(tptr (tptr tschar)),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Ebinop Binop.Oadd
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _str
                                                                    (tarray (tptr tschar) 79))
                                                                    (Expr.Econst_int (Integers.Int.repr 70) tint)
                                                                    (tptr (tptr tschar))),
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'183 tulong)
                                                                    (tptr tschar))]))
                                                                    (Stmt.Sset _result
                                                                    (Expr.Etempvar _t'184 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 218)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'185)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'185 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'186
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'186
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _sasl_ir
                                                                    tint)
                                                                    (Expr.Etempvar _t'186 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 213)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'187)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'187 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'188
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'188
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _tcp_keepalive
                                                                    tint)
                                                                    (Expr.Etempvar _t'188 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 214)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'189)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'189 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                    tlong))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _tcp_keepidle
                                                                    tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tint))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 215)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'190)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'190 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                    tint)
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 2147483647) tint)
                                                                    tlong))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _tcp_keepintvl
                                                                    tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _arg tlong)
                                                                    tint))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 244)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 4) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 225)
                                                                    Stmt.Sbreak
                                                                    (LStmts.LScons (some 226)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'191)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'191 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'192
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'192
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _ssl_enable_alpn
                                                                    tint)
                                                                    (Expr.Etempvar _t'192 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 234)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'193)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'193 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'194
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'194
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _path_as_is
                                                                    tint)
                                                                    (Expr.Etempvar _t'194 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 237)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'195)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'195 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'196
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'196
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _pipewait
                                                                    tint)
                                                                    (Expr.Etempvar _t'196 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 239)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 4) tint)))
                                                                    (LStmts.LScons (some 10240)
                                                                    Stmt.Sskip
                                                                    (LStmts.LScons (some 10241)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'197)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _dep
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'197 tulong)
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _dep (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    tint)
                                                                    (Stmt.Sset _t'199
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'199
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _dep (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'199 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'198)
                                                                    (Expr.Evar _Curl_data_priority_add_child 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tbool]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _dep (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _option tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 10241) tint)
                                                                    tint)])
                                                                    (Stmt.Sreturn (some (Expr.Etempvar _t'198 tint))))
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                    (LStmts.LScons (some 10243)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'200)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _connect_to
                                                                    (tptr (Ty.Tstruct _curl_slist noattr)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'200 tulong)
                                                                    (tptr (Ty.Tstruct _curl_slist noattr)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 265)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'201)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'201 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'202
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'202
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _suppress_connect_headers
                                                                    tint)
                                                                    (Expr.Etempvar _t'202 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 271)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'203)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'203 tulong)
                                                                    tulong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Ogt
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tuint)
                                                                    tint)
                                                                    (Stmt.Sset _uarg
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr (-1)) tuint)
                                                                    tulong))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _happy_eyeballs_timeout
                                                                    tuint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _uarg tulong)
                                                                    tuint))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 278)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'204)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'204 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'205
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sset _t'205
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _disallow_username_in_url
                                                                    tint)
                                                                    (Expr.Etempvar _t'205 tint)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 281)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'206)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'206 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _upkeep_interval_ms
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 288)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'207)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'207 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _maxage_conn
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 314)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'208)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sset _arg
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'208 tulong)
                                                                    tlong)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Olt
                                                                    (Expr.Etempvar _arg tlong)
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tint)
                                                                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 43) tint)))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _maxlifetime_conn
                                                                    tlong)
                                                                    (Expr.Etempvar _arg tlong))
                                                                    Stmt.Sbreak)))
                                                                    (LStmts.LScons (some 20283)
                                                                    Stmt.Sbreak
                                                                    (LStmts.LScons (some 10284)
                                                                    Stmt.Sbreak
                                                                    (LStmts.LScons (some 20312)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'209)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _fprereq
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'209 tulong)
                                                                    (tptr 
                                                                    (Ty.Tfunction
                                                                    [] tvoid
                                                                    cc_default)))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 10313)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'210)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _prereq_userp
                                                                    (tptr tvoid))
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'210 tulong)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 322)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'211)
                                                                    (Expr.Evar ___compcert_va_int64 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tulong
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _param (tptr tvoid))
                                                                    (tptr (tptr tvoid)))])
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.One
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'211 tulong)
                                                                    tlong)
                                                                    tint)
                                                                    (Stmt.Sset _t'212
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_long (Integers.Int64.repr 1) tlong)
                                                                    tlong))
                                                                    (Stmt.Sset _t'212
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_long (Integers.Int64.repr 0) tlong)
                                                                    tlong))))
                                                                    (Stmt.Sassign
                                                                    (Expr.Efield
                                                                    (Expr.Efield
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Ty.Tstruct _Curl_easy noattr))
                                                                    _set
                                                                    (Ty.Tstruct _UserDefined noattr))
                                                                    _quick_exit
                                                                    tint)
                                                                    (Expr.Etempvar _t'212 tlong)))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons none
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _result
                                                                    (Expr.Econst_int (Integers.Int.repr 48) tint))
                                                                    Stmt.Sbreak)
                                                                    LStmts.LSnil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      (Stmt.Sreturn (some (Expr.Etempvar _result tint))))))
}

def v_deb_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _protocol2num (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _curl_slist SU.Struct
   [(Member.Member_plain _data (tptr tschar)),
    (Member.Member_plain _next (tptr (Ty.Tstruct _curl_slist noattr)))]
   noattr),
 (CompositeDef.Composite _curl_blob SU.Struct
   [(Member.Member_plain _data (tptr tvoid)),
    (Member.Member_plain _len tulong), (Member.Member_plain _flags tuint)]
   noattr),
 (CompositeDef.Composite _ssl_primary_config SU.Struct
   [(Member.Member_bitfield _verifypeer IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _verifyhost IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _verifystatus IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _sessionid IntSize.I32 Signedness.Unsigned noattr
      1 false)]
   noattr),
 (CompositeDef.Composite _ssl_config_data SU.Struct
   [(Member.Member_plain _primary (Ty.Tstruct _ssl_primary_config noattr)),
    (Member.Member_bitfield _falsestart IntSize.I32 Signedness.Unsigned
      noattr 1 false)]
   noattr),
 (CompositeDef.Composite _ssl_general_config SU.Struct
   [(Member.Member_plain _ca_cache_timeout tint)]
   noattr),
 (CompositeDef.Composite _UserDefined SU.Struct
   [(Member.Member_plain _err (tptr (Ty.Tstruct ___sFILE noattr))),
    (Member.Member_plain _debugdata (tptr tvoid)),
    (Member.Member_plain _errorbuffer (tptr tschar)),
    (Member.Member_plain _out (tptr tvoid)),
    (Member.Member_plain _in_set (tptr tvoid)),
    (Member.Member_plain _writeheader (tptr tvoid)),
    (Member.Member_plain _use_port tushort),
    (Member.Member_plain _httpauth tulong),
    (Member.Member_plain _maxage_conn tlong),
    (Member.Member_plain _maxlifetime_conn tlong),
    (Member.Member_plain _filesize tlong),
    (Member.Member_plain _low_speed_limit tlong),
    (Member.Member_plain _low_speed_time tlong),
    (Member.Member_plain _max_send_speed tlong),
    (Member.Member_plain _max_recv_speed tlong),
    (Member.Member_plain _set_resume_from tlong),
    (Member.Member_plain _fwrite_func
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _fwrite_header
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _fread_func_set
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _fprogress
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _fxferinfo
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _fdebug (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _ioctl_func
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _fsockopt (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _sockopt_client (tptr tvoid)),
    (Member.Member_plain _fopensocket
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _opensocket_client (tptr tvoid)),
    (Member.Member_plain _fclosesocket
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _closesocket_client (tptr tvoid)),
    (Member.Member_plain _fprereq (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _prereq_userp (tptr tvoid)),
    (Member.Member_plain _seek_client (tptr tvoid)),
    (Member.Member_plain _seek_func
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _progress_client (tptr tvoid)),
    (Member.Member_plain _ioctl_client (tptr tvoid)),
    (Member.Member_plain _timeout tuint),
    (Member.Member_plain _connecttimeout tuint),
    (Member.Member_plain _happy_eyeballs_timeout tuint),
    (Member.Member_plain _server_response_timeout tuint),
    (Member.Member_plain _upkeep_interval_ms tlong),
    (Member.Member_plain _timevalue tlong),
    (Member.Member_plain _timecondition tuchar),
    (Member.Member_plain _method tuchar),
    (Member.Member_plain _max_filesize tlong),
    (Member.Member_plain _ipver tuchar),
    (Member.Member_plain _maxconnects tulong),
    (Member.Member_plain _ssl (Ty.Tstruct _ssl_config_data noattr)),
    (Member.Member_plain _general_ssl
      (Ty.Tstruct _ssl_general_config noattr)),
    (Member.Member_plain _dns_cache_timeout tint),
    (Member.Member_plain _buffer_size tuint),
    (Member.Member_plain _upload_buffer_size tuint),
    (Member.Member_plain _private_data (tptr tvoid)),
    (Member.Member_plain _connect_to (tptr (Ty.Tstruct _curl_slist noattr))),
    (Member.Member_plain _resolve (tptr (Ty.Tstruct _curl_slist noattr))),
    (Member.Member_plain _localport tushort),
    (Member.Member_plain _localportrange tushort),
    (Member.Member_plain _tcp_keepidle tint),
    (Member.Member_plain _tcp_keepintvl tint),
    (Member.Member_plain _str (tarray (tptr tschar) 79)),
    (Member.Member_plain _blobs
      (tarray (tptr (Ty.Tstruct _curl_blob noattr)) 8)),
    (Member.Member_plain _allowed_protocols tuint),
    (Member.Member_plain _redir_protocols tuint),
    (Member.Member_plain _resolver_start
      (tptr (Ty.Tfunction [] tvoid cc_default))),
    (Member.Member_plain _resolver_start_client (tptr tvoid)),
    (Member.Member_plain _gssapi_delegation tuchar),
    (Member.Member_plain _connect_only tuchar),
    (Member.Member_plain _uh (tptr (Ty.Tstruct _Curl_URL noattr))),
    (Member.Member_bitfield _is_fread_set IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _remote_append IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _list_only IntSize.I32 Signedness.Unsigned noattr
      1 false),
    (Member.Member_bitfield _prefer_ascii IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _http_fail_on_error IntSize.I32
      Signedness.Unsigned noattr 1 false),
    (Member.Member_bitfield _http_keep_sending_on_error IntSize.I32
      Signedness.Unsigned noattr 1 false),
    (Member.Member_bitfield _include_header IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _hide_progress IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _verbose IntSize.I32 Signedness.Unsigned noattr 1
      false),
    (Member.Member_bitfield _crlf IntSize.I32 Signedness.Unsigned noattr 1
      false),
    (Member.Member_bitfield _opt_no_body IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _no_signal IntSize.I32 Signedness.Unsigned noattr
      1 false),
    (Member.Member_bitfield _tcp_nodelay IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _ignorecl IntSize.I32 Signedness.Unsigned noattr
      1 false),
    (Member.Member_bitfield _reuse_forbid IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _reuse_fresh IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _get_filetime IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _tcp_keepalive IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _tcp_fastopen IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _ssl_enable_alpn IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _path_as_is IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _pipewait IntSize.I32 Signedness.Unsigned noattr
      1 false),
    (Member.Member_bitfield _suppress_connect_headers IntSize.I32
      Signedness.Unsigned noattr 1 false),
    (Member.Member_bitfield _sasl_ir IntSize.I32 Signedness.Unsigned noattr 1
      false),
    (Member.Member_bitfield _http_te_skip IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _http_ce_skip IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _disallow_username_in_url IntSize.I32
      Signedness.Unsigned noattr 1 false),
    (Member.Member_bitfield _quick_exit IntSize.I32 Signedness.Unsigned
      noattr 1 false)]
   noattr),
 (CompositeDef.Composite _auth SU.Struct
   [(Member.Member_bitfield _iestyle IntSize.I32 Signedness.Unsigned noattr 1
      false)]
   noattr),
 (CompositeDef.Composite _UrlState SU.Struct
   [(Member.Member_plain _buffer (tptr tschar)),
    (Member.Member_plain _ulbuf (tptr tschar)),
    (Member.Member_plain _authhost (Ty.Tstruct _auth noattr)),
    (Member.Member_plain _resolve (tptr (Ty.Tstruct _curl_slist noattr))),
    (Member.Member_plain _url (tptr tschar)),
    (Member.Member_bitfield _url_alloc IntSize.I32 Signedness.Unsigned noattr
      1 false)]
   noattr),
 (CompositeDef.Composite _Curl_hash SU.Struct
   [(Member.Member_plain _dummy tint)]
   noattr),
 (CompositeDef.Composite _Curl_dns SU.Struct
   [(Member.Member_plain _hostcache (tptr (Ty.Tstruct _Curl_hash noattr))),
    (Member.Member_plain _hostcachetype tint)]
   noattr),
 (CompositeDef.Composite _Progress SU.Struct
   [(Member.Member_plain _flags tint),
    (Member.Member_bitfield _callback IntSize.I32 Signedness.Unsigned noattr
      1 false)]
   noattr),
 (CompositeDef.Composite _ConnSsl SU.Struct
   [(Member.Member_bitfield _verifypeer IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _verifyhost IntSize.I32 Signedness.Unsigned
      noattr 1 false),
    (Member.Member_bitfield _verifystatus IntSize.I32 Signedness.Unsigned
      noattr 1 false)]
   noattr),
 (CompositeDef.Composite _connectdata SU.Struct
   [(Member.Member_plain _ssl_config (Ty.Tstruct _ConnSsl noattr))]
   noattr),
 (CompositeDef.Composite _Curl_share SU.Struct
   [(Member.Member_plain _specifier tuint),
    (Member.Member_plain _dirty tuint),
    (Member.Member_plain _hostcache (Ty.Tstruct _Curl_hash noattr))]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _dns (Ty.Tstruct _Curl_dns noattr)),
    (Member.Member_plain _conn (tptr (Ty.Tstruct _connectdata noattr))),
    (Member.Member_plain _share (tptr (Ty.Tstruct _Curl_share noattr))),
    (Member.Member_plain _set (Ty.Tstruct _UserDefined noattr)),
    (Member.Member_plain _state (Ty.Tstruct _UrlState noattr)),
    (Member.Member_plain _progress (Ty.Tstruct _Progress noattr))]
   noattr),
 (CompositeDef.Composite _Curl_handler SU.Struct
   [(Member.Member_plain _scheme (tptr tschar)),
    (Member.Member_plain _protocol tuint)]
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
 (___stringlit_1, GlobDef.Gvar v___stringlit_1),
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
 (_stderr, GlobDef.Gvar v_stderr),
 (_fwrite,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "fwrite"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xlong,
                                      XType.Xptr] XType.Xlong cc_default))
     [(tptr tvoid), tulong, tulong, (tptr (Ty.Tstruct ___sFILE noattr))]
     tulong cc_default)),
 (_fread,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "fread"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xlong,
                                      XType.Xptr] XType.Xlong cc_default))
     [(tptr tvoid), tulong, tulong, (tptr (Ty.Tstruct ___sFILE noattr))]
     tulong cc_default)),
 (_Curl_cfree,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cfree"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (_Curl_builtin_scheme,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_builtin_scheme"
                                   (mksignature [XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tschar), tulong] (tptr (Ty.Tstruct _Curl_handler noattr))
     cc_default)),
 (_curl_strequal,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_strequal"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_strchr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strchr"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr tschar), tint] (tptr tschar) cc_default)),
 (_strlen,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strlen"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tschar)] tulong
     cc_default)),
 (_Curl_setstropt,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_setstropt"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (tptr tschar)), (tptr tschar)] tint cc_default)),
 (_Curl_setblobopt,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_setblobopt"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (tptr (Ty.Tstruct _curl_blob noattr))),
      (tptr (Ty.Tstruct _curl_blob noattr))] tint cc_default)),
 (_setstropt_userpwd,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "setstropt_userpwd"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr (tptr tschar)), (tptr (tptr tschar))] tint
     cc_default)),
 (_Curl_ssl_supports,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_ssl_supports"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xbool cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tint] tbool cc_default)),
 (_Curl_ssl_cert_status_request,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_ssl_cert_status_request"
                                   (mksignature [] XType.Xbool cc_default))
     [] tbool cc_default)),
 (_Curl_ssl_false_start,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_ssl_false_start"
                                   (mksignature [XType.Xptr] XType.Xbool
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))] tbool cc_default)),
 (_Curl_ssl_set_engine,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_ssl_set_engine"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar)] tint cc_default)),
 (_Curl_ssl_set_engine_default,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_ssl_set_engine_default"
                                   (mksignature [XType.Xptr] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))] tint cc_default)),
 (_Curl_share_lock,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_share_lock"
                                   (mksignature
                                     [XType.Xptr, XType.Xint, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tint, tint] tvoid cc_default)),
 (_Curl_share_unlock,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_share_unlock"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tint] tvoid cc_default)),
 (_Curl_data_priority_add_child,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_data_priority_add_child"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xbool]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr)), tbool] tint cc_default)),
 (_curlx_sltous,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curlx_sltous"
                                   (mksignature [XType.Xlong]
                                     XType.Xint16unsigned cc_default))
     [tlong] tushort cc_default)),
 (_protocol2num, GlobDef.Gfun (FunDef.Internal f_protocol2num)),
 (_Curl_vsetopt, GlobDef.Gfun (FunDef.Internal f_Curl_vsetopt)),
 (_deb_keep, GlobDef.Gvar v_deb_keep)]

def public_idents : List Ident :=
[_deb_keep, _Curl_vsetopt, _curlx_sltous, _Curl_data_priority_add_child,
 _Curl_share_unlock, _Curl_share_lock, _Curl_ssl_set_engine_default,
 _Curl_ssl_set_engine, _Curl_ssl_false_start, _Curl_ssl_cert_status_request,
 _Curl_ssl_supports, _setstropt_userpwd, _Curl_setblobopt, _Curl_setstropt,
 _strlen, _strchr, _curl_strequal, _Curl_builtin_scheme, _Curl_cfree, _fread,
 _fwrite, _stderr, ___builtin_debug, ___builtin_fmin, ___builtin_fmax,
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

end DebBookworm2024_2004_d0

