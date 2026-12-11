import Clightdefs
open CC

namespace DebBookworm2024_2398_u1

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
  def source_file : String := "debbookworm2024_2398_u1.c"
  def normalized : Bool := true
end Info

def _Curl_cf_data_current : Ident := identOfString "Curl_cf_data_current"
def _Curl_cfilter : Ident := identOfString "Curl_cfilter"
def _Curl_cfree : Ident := identOfString "Curl_cfree"
def _Curl_cmalloc : Ident := identOfString "Curl_cmalloc"
def _Curl_crealloc : Ident := identOfString "Curl_crealloc"
def _Curl_dynhds_add : Ident := identOfString "Curl_dynhds_add"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_expire : Ident := identOfString "Curl_expire"
def _Curl_failf2 : Ident := identOfString "Curl_failf2"
def _Curl_handler : Ident := identOfString "Curl_handler"
def _Curl_headers_push : Ident := identOfString "Curl_headers_push"
def _Curl_http_decode_status : Ident := identOfString "Curl_http_decode_status"
def _Curl_strcasecompare : Ident := identOfString "Curl_strcasecompare"
def _HTTP : Ident := identOfString "HTTP"
def _SingleRequest : Ident := identOfString "SingleRequest"
def __101 : Ident := identOfString "_101"
def __108 : Ident := identOfString "_108"
def __99 : Ident := identOfString "_99"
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
def ___stringlit_2 : Ident := identOfString "__stringlit_2"
def ___stringlit_3 : Ident := identOfString "__stringlit_3"
def ___stringlit_4 : Ident := identOfString "__stringlit_4"
def ___stringlit_5 : Ident := identOfString "__stringlit_5"
def ___stringlit_6 : Ident := identOfString "__stringlit_6"
def ___stringlit_7 : Ident := identOfString "__stringlit_7"
def ___stringlit_8 : Ident := identOfString "__stringlit_8"
def ___stringlit_9 : Ident := identOfString "__stringlit_9"
def _bodystarted : Ident := identOfString "bodystarted"
def _buffer : Ident := identOfString "buffer"
def _cf : Ident := identOfString "cf"
def _check : Ident := identOfString "check"
def _conn : Ident := identOfString "conn"
def _connectdata : Ident := identOfString "connectdata"
def _curl_maprintf : Ident := identOfString "curl_maprintf"
def _curl_msnprintf : Ident := identOfString "curl_msnprintf"
def _data_s : Ident := identOfString "data_s"
def _debbookworm2024_2398_keep : Ident := identOfString "debbookworm2024_2398_keep"
def _defport : Ident := identOfString "defport"
def _dynhds : Ident := identOfString "dynhds"
def _flags : Ident := identOfString "flags"
def _frame : Ident := identOfString "frame"
def _free_push_headers : Ident := identOfString "free_push_headers"
def _given : Ident := identOfString "given"
def _h : Ident := identOfString "h"
def _h2_ctx : Ident := identOfString "h2_ctx"
def _h2_stream_ctx : Ident := identOfString "h2_stream_ctx"
def _hd : Ident := identOfString "hd"
def _hds_len : Ident := identOfString "hds_len"
def _headp : Ident := identOfString "headp"
def _host : Ident := identOfString "host"
def _hostname : Ident := identOfString "hostname"
def _http : Ident := identOfString "http"
def _i : Ident := identOfString "i"
def _id : Ident := identOfString "id"
def _main : Ident := identOfString "main"
def _memcmp : Ident := identOfString "memcmp"
def _name : Ident := identOfString "name"
def _namelen : Ident := identOfString "namelen"
def _nghttp2_session : Ident := identOfString "nghttp2_session"
def _nghttp2_session_get_stream_user_data : Ident := identOfString "nghttp2_session_get_stream_user_data"
def _nghttp2_submit_rst_stream : Ident := identOfString "nghttp2_submit_rst_stream"
def _on_header : Ident := identOfString "on_header"
def _p : Ident := identOfString "p"
def _push_headers : Ident := identOfString "push_headers"
def _push_headers_alloc : Ident := identOfString "push_headers_alloc"
def _push_headers_used : Ident := identOfString "push_headers_used"
def _rc : Ident := identOfString "rc"
def _recvbuf_write_hds : Ident := identOfString "recvbuf_write_hds"
def _remote_port : Ident := identOfString "remote_port"
def _req : Ident := identOfString "req"
def _resp_trailers : Ident := identOfString "resp_trailers"
def _result : Ident := identOfString "result"
def _session : Ident := identOfString "session"
def _status_code : Ident := identOfString "status_code"
def _strcmp : Ident := identOfString "strcmp"
def _stream : Ident := identOfString "stream"
def _stream_id : Ident := identOfString "stream_id"
def _type : Ident := identOfString "type"
def _userp : Ident := identOfString "userp"
def _value : Ident := identOfString "value"
def _valuelen : Ident := identOfString "valuelen"
def _t'1 : Ident := (Positive.ofNat 128)
def _t'10 : Ident := (Positive.ofNat 137)
def _t'11 : Ident := (Positive.ofNat 138)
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
def _t'6 : Ident := (Positive.ofNat 133)
def _t'7 : Ident := (Positive.ofNat 134)
def _t'8 : Ident := (Positive.ofNat 135)
def _t'9 : Ident := (Positive.ofNat 136)

def v___stringlit_2 : GlobVar Ty := {
  gvar_info := (tarray tschar 11),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_4 : GlobVar Ty := {
  gvar_info := (tarray tschar 30),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 84)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 121)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 80)),
                (InitData.Init_int8 (Integers.Int.repr 85)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 72)),
                (InitData.Init_int8 (Integers.Int.repr 95)),
                (InitData.Init_int8 (Integers.Int.repr 80)),
                (InitData.Init_int8 (Integers.Int.repr 82)),
                (InitData.Init_int8 (Integers.Int.repr 79)),
                (InitData.Init_int8 (Integers.Int.repr 77)),
                (InitData.Init_int8 (Integers.Int.repr 73)),
                (InitData.Init_int8 (Integers.Int.repr 83)),
                (InitData.Init_int8 (Integers.Int.repr 69)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_7 : GlobVar Ty := {
  gvar_info := (tarray tschar 12),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 13)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_6 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_8 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 72)),
                (InitData.Init_int8 (Integers.Int.repr 84)),
                (InitData.Init_int8 (Integers.Int.repr 84)),
                (InitData.Init_int8 (Integers.Int.repr 80)),
                (InitData.Init_int8 (Integers.Int.repr 47)),
                (InitData.Init_int8 (Integers.Int.repr 50)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_11 : GlobVar Ty := {
  gvar_info := (tarray tschar 3),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 13)),
                (InitData.Init_int8 (Integers.Int.repr 10)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_3 : GlobVar Ty := {
  gvar_info := (tarray tschar 6),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_5 : GlobVar Ty := {
  gvar_info := (tarray tschar 6),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_9 : GlobVar Ty := {
  gvar_info := (tarray tschar 4),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 13)),
                (InitData.Init_int8 (Integers.Int.repr 10)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_10 : GlobVar Ty := {
  gvar_info := (tarray tschar 3),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_1 : GlobVar Ty := {
  gvar_info := (tarray tschar 21),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 73)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 78)),
                (InitData.Init_int8 (Integers.Int.repr 85)),
                (InitData.Init_int8 (Integers.Int.repr 76)),
                (InitData.Init_int8 (Integers.Int.repr 76)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def f_free_push_headers : Function := {
  fn_return := tvoid,
  fn_callconv := cc_default,
  fn_params := [(_stream, (tptr (Ty.Tstruct _h2_stream_ctx noattr)))],
  fn_vars := [],
  fn_temps := [(_i, tulong), (_t'4, tulong), (_t'3, (tptr tschar)),
               (_t'2, (tptr (tptr tschar))), (_t'1, (tptr (tptr tschar)))],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Ssequence
    (Stmt.Sset _i
      (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) tulong))
    (Stmt.Sloop
      (Stmt.Ssequence
        (Stmt.Ssequence
          (Stmt.Sset _t'4
            (Expr.Efield
              (Expr.Ederef
                (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                (Ty.Tstruct _h2_stream_ctx noattr)) _push_headers_used
              tulong))
          (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt (Expr.Etempvar _i tulong)
                              (Expr.Etempvar _t'4 tulong) tint)
            Stmt.Sskip
            Stmt.Sbreak))
        (Stmt.Ssequence
          (Stmt.Sset _t'2
            (Expr.Efield
              (Expr.Ederef
                (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                (Ty.Tstruct _h2_stream_ctx noattr)) _push_headers
              (tptr (tptr tschar))))
          (Stmt.Ssequence
            (Stmt.Sset _t'3
              (Expr.Ederef
                (Expr.Ebinop Binop.Oadd
                  (Expr.Etempvar _t'2 (tptr (tptr tschar)))
                  (Expr.Etempvar _i tulong) (tptr (tptr tschar)))
                (tptr tschar)))
            (Stmt.Scall none
              (Expr.Evar _Curl_cfree (Ty.Tfunction [(tptr tvoid)] tvoid
                                       cc_default))
              [(Expr.Etempvar _t'3 (tptr tschar))]))))
      (Stmt.Sset _i
        (Expr.Ebinop Binop.Oadd (Expr.Etempvar _i tulong)
          (Expr.Econst_int (Integers.Int.repr 1) tint) tulong))))
  (Stmt.Ssequence
    (Stmt.Sloop
      (Stmt.Ssequence
        (Stmt.Ssequence
          (Stmt.Sset _t'1
            (Expr.Efield
              (Expr.Ederef
                (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                (Ty.Tstruct _h2_stream_ctx noattr)) _push_headers
              (tptr (tptr tschar))))
          (Stmt.Scall none
            (Expr.Evar _Curl_cfree (Ty.Tfunction [(tptr tvoid)] tvoid
                                     cc_default))
            [(Expr.Etempvar _t'1 (tptr (tptr tschar)))]))
        (Stmt.Sassign
          (Expr.Efield
            (Expr.Ederef
              (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
              (Ty.Tstruct _h2_stream_ctx noattr)) _push_headers
            (tptr (tptr tschar)))
          (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
            (tptr tvoid))))
      Stmt.Sbreak)
    (Stmt.Sassign
      (Expr.Efield
        (Expr.Ederef
          (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
          (Ty.Tstruct _h2_stream_ctx noattr)) _push_headers_used tulong)
      (Expr.Econst_int (Integers.Int.repr 0) tint))))
}

def f_on_header : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_session, (tptr (Ty.Tstruct _nghttp2_session noattr))),
                (_frame, (tptr (Ty.Tstruct __101 noattr))),
                (_name, (tptr tuchar)), (_namelen, tulong),
                (_value, (tptr tuchar)), (_valuelen, tulong),
                (_flags, tuchar), (_userp, (tptr tvoid))],
  fn_vars := [(_buffer, (tarray tschar 32))],
  fn_temps := [(_cf, (tptr (Ty.Tstruct _Curl_cfilter noattr))),
               (_stream, (tptr (Ty.Tstruct _h2_stream_ctx noattr))),
               (_data_s, (tptr (Ty.Tstruct _Curl_easy noattr))),
               (_stream_id, tint), (_result, tint), (_h, (tptr tschar)),
               (_rc, tint), (_check, (tptr tschar)),
               (_headp, (tptr (tptr tschar))),
               (_t'26, (tptr (Ty.Tstruct _Curl_easy noattr))), (_t'25, tint),
               (_t'24, tint), (_t'23, tint), (_t'22, tint), (_t'21, tint),
               (_t'20, tint), (_t'19, (tptr (Ty.Tstruct _Curl_easy noattr))),
               (_t'18, tint), (_t'17, tint), (_t'16, tint), (_t'15, tint),
               (_t'14, tint), (_t'13, tint), (_t'12, tulong),
               (_t'11, (tptr tschar)), (_t'10, (tptr tvoid)),
               (_t'9, (tptr tvoid)), (_t'8, tint), (_t'7, tint),
               (_t'6, tint), (_t'5, tint), (_t'4, (tptr tschar)),
               (_t'3, (tptr tvoid)), (_t'2, tint), (_t'1, (tptr tvoid)),
               (_t'53, (tptr (Ty.Tstruct _HTTP noattr))),
               (_t'52, (tptr (Ty.Tstruct _h2_stream_ctx noattr))),
               (_t'51, (tptr (Ty.Tstruct _HTTP noattr))), (_t'50, tint),
               (_t'49, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'48, (tptr tschar)),
               (_t'47, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'46, (tptr tschar)),
               (_t'45, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'44, tlong),
               (_t'43, (tptr (Ty.Tstruct _Curl_handler noattr))),
               (_t'42, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'41, tint),
               (_t'40, (tptr (Ty.Tstruct _connectdata noattr))),
               (_t'39, tulong), (_t'38, (tptr (tptr tschar))),
               (_t'37, tulong), (_t'36, tulong), (_t'35, tulong),
               (_t'34, (tptr (tptr tschar))), (_t'33, tulong),
               (_t'32, tulong), (_t'31, (tptr (tptr tschar))),
               (_t'30, (tptr (tptr tschar))), (_t'29, tuchar),
               (_t'28, tbool), (_t'27, tint)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _cf (Expr.Etempvar _userp (tptr tvoid)))
  (Stmt.Ssequence
    (Stmt.Sset _stream_id
      (Expr.Efield
        (Expr.Efield
          (Expr.Ederef
            (Expr.Etempvar _frame (tptr (Ty.Tstruct __101 noattr)))
            (Ty.Tstruct __101 noattr)) _hd (Ty.Tstruct __99 noattr))
        _stream_id tint))
    (Stmt.Ssequence
      (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
      (Stmt.Ssequence
        (Stmt.Ssequence
          (Stmt.Scall (some _t'1)
            (Expr.Evar _nghttp2_session_get_stream_user_data (Ty.Tfunction
                                                               [(tptr (Ty.Tstruct _nghttp2_session noattr)),
                                                                tint]
                                                               (tptr tvoid)
                                                               cc_default))
            [(Expr.Etempvar _session (tptr (Ty.Tstruct _nghttp2_session noattr))),
             (Expr.Etempvar _stream_id tint)])
          (Stmt.Sset _data_s (Expr.Etempvar _t'1 (tptr tvoid))))
        (Stmt.Ssequence
          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                              (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr)))
                              tint)
            (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                  (Expr.Econst_int (Integers.Int.repr 902) tint)
                                  tint)))
            Stmt.Sskip)
          (Stmt.Ssequence
            (Stmt.Ssequence
              (Stmt.Ssequence
                (Stmt.Sifthenelse (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr)))
                  (Stmt.Ssequence
                    (Stmt.Sset _t'53
                      (Expr.Efield
                        (Expr.Efield
                          (Expr.Efield
                            (Expr.Ederef
                              (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr)))
                              (Ty.Tstruct _Curl_easy noattr)) _req
                            (Ty.Tstruct _SingleRequest noattr)) _p
                          (Ty.Tstruct __108 noattr)) _http
                        (tptr (Ty.Tstruct _HTTP noattr))))
                    (Stmt.Sset _t'2
                      (Expr.Ecast
                        (Expr.Etempvar _t'53 (tptr (Ty.Tstruct _HTTP noattr)))
                        tbool)))
                  (Stmt.Sset _t'2
                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                (Stmt.Sifthenelse (Expr.Etempvar _t'2 tint)
                  (Stmt.Ssequence
                    (Stmt.Sset _t'51
                      (Expr.Efield
                        (Expr.Efield
                          (Expr.Efield
                            (Expr.Ederef
                              (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr)))
                              (Ty.Tstruct _Curl_easy noattr)) _req
                            (Ty.Tstruct _SingleRequest noattr)) _p
                          (Ty.Tstruct __108 noattr)) _http
                        (tptr (Ty.Tstruct _HTTP noattr))))
                    (Stmt.Ssequence
                      (Stmt.Sset _t'52
                        (Expr.Efield
                          (Expr.Ederef
                            (Expr.Ecast
                              (Expr.Etempvar _t'51 (tptr (Ty.Tstruct _HTTP noattr)))
                              (tptr (Ty.Tstruct _HTTP noattr)))
                            (Ty.Tstruct _HTTP noattr)) _h2_ctx
                          (tptr (Ty.Tstruct _h2_stream_ctx noattr))))
                      (Stmt.Sset _t'3
                        (Expr.Ecast
                          (Expr.Etempvar _t'52 (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                          (tptr tvoid)))))
                  (Stmt.Sset _t'3
                    (Expr.Ecast
                      (Expr.Ecast
                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                        (tptr tvoid)) (tptr tvoid)))))
              (Stmt.Sset _stream
                (Expr.Ecast (Expr.Etempvar _t'3 (tptr tvoid))
                  (tptr (Ty.Tstruct _h2_stream_ctx noattr)))))
            (Stmt.Ssequence
              (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                  (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                  tint)
                (Stmt.Ssequence
                  (Stmt.Scall none
                    (Expr.Evar _Curl_failf2 (Ty.Tfunction
                                              [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                               (tptr tschar)] tvoid
                                              cc_default))
                    [(Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                     (Expr.Evar ___stringlit_1 (tarray tschar 21))])
                  (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                        (Expr.Econst_int (Integers.Int.repr 902) tint)
                                        tint))))
                Stmt.Sskip)
              (Stmt.Ssequence
                (Stmt.Ssequence
                  (Stmt.Sset _t'29
                    (Expr.Efield
                      (Expr.Efield
                        (Expr.Ederef
                          (Expr.Etempvar _frame (tptr (Ty.Tstruct __101 noattr)))
                          (Ty.Tstruct __101 noattr)) _hd
                        (Ty.Tstruct __99 noattr)) _type tuchar))
                  (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                      (Expr.Etempvar _t'29 tuchar)
                                      (Expr.Econst_int (Integers.Int.repr 5) tint)
                                      tint)
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Scall (some _t'8)
                          (Expr.Evar _strcmp (Ty.Tfunction
                                               [(tptr tschar), (tptr tschar)]
                                               tint cc_default))
                          [(Expr.Evar ___stringlit_2 (tarray tschar 11)),
                           (Expr.Ecast (Expr.Etempvar _name (tptr tuchar))
                             (tptr tschar))])
                        (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                            (Expr.Etempvar _t'8 tint) tint)
                          (Stmt.Ssequence
                            (Stmt.Sset _rc
                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Sset _t'47
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))
                                        (Ty.Tstruct _Curl_cfilter noattr))
                                      _conn
                                      (tptr (Ty.Tstruct _connectdata noattr))))
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'48
                                      (Expr.Efield
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _t'47 (tptr (Ty.Tstruct _connectdata noattr)))
                                            (Ty.Tstruct _connectdata noattr))
                                          _host
                                          (Ty.Tstruct _hostname noattr))
                                        _name (tptr tschar)))
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'49
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))
                                            (Ty.Tstruct _Curl_cfilter noattr))
                                          _conn
                                          (tptr (Ty.Tstruct _connectdata noattr))))
                                      (Stmt.Ssequence
                                        (Stmt.Sset _t'50
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _t'49 (tptr (Ty.Tstruct _connectdata noattr)))
                                              (Ty.Tstruct _connectdata noattr))
                                            _remote_port tint))
                                        (Stmt.Scall (some _t'4)
                                          (Expr.Evar _curl_maprintf (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
                                          [(Expr.Evar ___stringlit_3 (tarray tschar 6)),
                                           (Expr.Etempvar _t'48 (tptr tschar)),
                                           (Expr.Etempvar _t'50 tint)])))))
                                (Stmt.Sset _check
                                  (Expr.Etempvar _t'4 (tptr tschar))))
                              (Stmt.Ssequence
                                (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                    (Expr.Etempvar _check (tptr tschar))
                                                    tint)
                                  (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                        (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                        tint)))
                                  Stmt.Sskip)
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Scall (some _t'5)
                                        (Expr.Evar _Curl_strcasecompare 
                                        (Ty.Tfunction
                                          [(tptr tschar), (tptr tschar)] tint
                                          cc_default))
                                        [(Expr.Etempvar _check (tptr tschar)),
                                         (Expr.Ecast
                                           (Expr.Etempvar _value (tptr tuchar))
                                           (tptr tschar))])
                                      (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                          (Expr.Etempvar _t'5 tint)
                                                          tint)
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'40
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))
                                                (Ty.Tstruct _Curl_cfilter noattr))
                                              _conn
                                              (tptr (Ty.Tstruct _connectdata noattr))))
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'41
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _t'40 (tptr (Ty.Tstruct _connectdata noattr)))
                                                  (Ty.Tstruct _connectdata noattr))
                                                _remote_port tint))
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'42
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))
                                                    (Ty.Tstruct _Curl_cfilter noattr))
                                                  _conn
                                                  (tptr (Ty.Tstruct _connectdata noattr))))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'43
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _t'42 (tptr (Ty.Tstruct _connectdata noattr)))
                                                      (Ty.Tstruct _connectdata noattr))
                                                    _given
                                                    (tptr (Ty.Tstruct _Curl_handler noattr))))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'44
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _t'43 (tptr (Ty.Tstruct _Curl_handler noattr)))
                                                        (Ty.Tstruct _Curl_handler noattr))
                                                      _defport tlong))
                                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'41 tint)
                                                                    (Expr.Etempvar _t'44 tlong)
                                                                    tint)
                                                    (Stmt.Sset _t'6
                                                      (Expr.Ecast
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                        tbool))
                                                    (Stmt.Ssequence
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _t'45
                                                            (Expr.Efield
                                                              (Expr.Ederef
                                                                (Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))
                                                                (Ty.Tstruct _Curl_cfilter noattr))
                                                              _conn
                                                              (tptr (Ty.Tstruct _connectdata noattr))))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _t'46
                                                              (Expr.Efield
                                                                (Expr.Efield
                                                                  (Expr.Ederef
                                                                    (Expr.Etempvar _t'45 (tptr (Ty.Tstruct _connectdata noattr)))
                                                                    (Ty.Tstruct _connectdata noattr))
                                                                  _host
                                                                  (Ty.Tstruct _hostname noattr))
                                                                _name
                                                                (tptr tschar)))
                                                            (Stmt.Scall (some _t'7)
                                                              (Expr.Evar _Curl_strcasecompare 
                                                              (Ty.Tfunction
                                                                [(tptr tschar),
                                                                 (tptr tschar)]
                                                                tint
                                                                cc_default))
                                                              [(Expr.Etempvar _t'46 (tptr tschar)),
                                                               (Expr.Ecast
                                                                 (Expr.Etempvar _value (tptr tuchar))
                                                                 (tptr tschar))])))
                                                        (Stmt.Sset _t'6
                                                          (Expr.Ecast
                                                            (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _t'7 tint)
                                                              tint) tbool)))
                                                      (Stmt.Sset _t'6
                                                        (Expr.Ecast
                                                          (Expr.Etempvar _t'6 tint)
                                                          tbool)))))))))
                                        (Stmt.Sset _t'6
                                          (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                    (Stmt.Sifthenelse (Expr.Etempvar _t'6 tint)
                                      (Stmt.Ssequence
                                        (Stmt.Scall none
                                          (Expr.Evar _nghttp2_submit_rst_stream 
                                          (Ty.Tfunction
                                            [(tptr (Ty.Tstruct _nghttp2_session noattr)),
                                             tuchar, tint, tuint] tint
                                            cc_default))
                                          [(Expr.Etempvar _session (tptr (Ty.Tstruct _nghttp2_session noattr))),
                                           (Expr.Econst_int (Integers.Int.repr 0) tint),
                                           (Expr.Etempvar _stream_id tint),
                                           (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                        (Stmt.Sset _rc
                                          (Expr.Eunop Unop.Oneg
                                            (Expr.Econst_int (Integers.Int.repr 902) tint)
                                            tint)))
                                      Stmt.Sskip))
                                  (Stmt.Ssequence
                                    (Stmt.Scall none
                                      (Expr.Evar _Curl_cfree (Ty.Tfunction
                                                               [(tptr tvoid)]
                                                               tvoid
                                                               cc_default))
                                      [(Expr.Etempvar _check (tptr tschar))])
                                    (Stmt.Sifthenelse (Expr.Etempvar _rc tint)
                                      (Stmt.Sreturn (some (Expr.Etempvar _rc tint)))
                                      Stmt.Sskip))))))
                          Stmt.Sskip))
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Sset _t'31
                            (Expr.Efield
                              (Expr.Ederef
                                (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                (Ty.Tstruct _h2_stream_ctx noattr))
                              _push_headers (tptr (tptr tschar))))
                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                              (Expr.Etempvar _t'31 (tptr (tptr tschar)))
                                              tint)
                            (Stmt.Ssequence
                              (Stmt.Sassign
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                    (Ty.Tstruct _h2_stream_ctx noattr))
                                  _push_headers_alloc tulong)
                                (Expr.Econst_int (Integers.Int.repr 10) tint))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'39
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                          (Ty.Tstruct _h2_stream_ctx noattr))
                                        _push_headers_alloc tulong))
                                    (Stmt.Scall (some _t'9)
                                      (Expr.Evar _Curl_cmalloc (Ty.Tfunction
                                                                 [tulong]
                                                                 (tptr tvoid)
                                                                 cc_default))
                                      [(Expr.Ebinop Binop.Omul
                                         (Expr.Etempvar _t'39 tulong)
                                         (Expr.Esizeof (tptr tschar) tulong)
                                         tulong)]))
                                  (Stmt.Sassign
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                        (Ty.Tstruct _h2_stream_ctx noattr))
                                      _push_headers (tptr (tptr tschar)))
                                    (Expr.Etempvar _t'9 (tptr tvoid))))
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'38
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                          (Ty.Tstruct _h2_stream_ctx noattr))
                                        _push_headers (tptr (tptr tschar))))
                                    (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _t'38 (tptr (tptr tschar)))
                                                        tint)
                                      (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                            (Expr.Econst_int (Integers.Int.repr 521) tint)
                                                            tint)))
                                      Stmt.Sskip))
                                  (Stmt.Sassign
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                        (Ty.Tstruct _h2_stream_ctx noattr))
                                      _push_headers_used tulong)
                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))))
                            (Stmt.Ssequence
                              (Stmt.Sset _t'32
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                    (Ty.Tstruct _h2_stream_ctx noattr))
                                  _push_headers_used tulong))
                              (Stmt.Ssequence
                                (Stmt.Sset _t'33
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                      (Ty.Tstruct _h2_stream_ctx noattr))
                                    _push_headers_alloc tulong))
                                (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                    (Expr.Etempvar _t'32 tulong)
                                                    (Expr.Etempvar _t'33 tulong)
                                                    tint)
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'37
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                            (Ty.Tstruct _h2_stream_ctx noattr))
                                          _push_headers_alloc tulong))
                                      (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                                          (Expr.Etempvar _t'37 tulong)
                                                          (Expr.Econst_int (Integers.Int.repr 1000) tint)
                                                          tint)
                                        (Stmt.Ssequence
                                          (Stmt.Scall none
                                            (Expr.Evar _Curl_failf2 (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar)]
                                                                    tvoid
                                                                    cc_default))
                                            [(Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                             (Expr.Evar ___stringlit_4 (tarray tschar 30))])
                                          (Stmt.Ssequence
                                            (Stmt.Scall none
                                              (Expr.Evar _free_push_headers 
                                              (Ty.Tfunction
                                                [(tptr (Ty.Tstruct _h2_stream_ctx noattr))]
                                                tvoid cc_default))
                                              [(Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))])
                                            (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                                  (Expr.Econst_int (Integers.Int.repr 521) tint)
                                                                  tint)))))
                                        Stmt.Sskip))
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Sset _t'36
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                              (Ty.Tstruct _h2_stream_ctx noattr))
                                            _push_headers_alloc tulong))
                                        (Stmt.Sassign
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                              (Ty.Tstruct _h2_stream_ctx noattr))
                                            _push_headers_alloc tulong)
                                          (Expr.Ebinop Binop.Omul
                                            (Expr.Etempvar _t'36 tulong)
                                            (Expr.Econst_int (Integers.Int.repr 2) tint)
                                            tulong)))
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'34
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                                  (Ty.Tstruct _h2_stream_ctx noattr))
                                                _push_headers
                                                (tptr (tptr tschar))))
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'35
                                                (Expr.Efield
                                                  (Expr.Ederef
                                                    (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                                    (Ty.Tstruct _h2_stream_ctx noattr))
                                                  _push_headers_alloc tulong))
                                              (Stmt.Scall (some _t'10)
                                                (Expr.Evar _Curl_crealloc 
                                                (Ty.Tfunction
                                                  [(tptr tvoid), tulong]
                                                  (tptr tvoid) cc_default))
                                                [(Expr.Etempvar _t'34 (tptr (tptr tschar))),
                                                 (Expr.Ebinop Binop.Omul
                                                   (Expr.Etempvar _t'35 tulong)
                                                   (Expr.Esizeof (tptr tschar) tulong)
                                                   tulong)])))
                                          (Stmt.Sset _headp
                                            (Expr.Etempvar _t'10 (tptr tvoid))))
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _headp (tptr (tptr tschar)))
                                                              tint)
                                            (Stmt.Ssequence
                                              (Stmt.Scall none
                                                (Expr.Evar _free_push_headers 
                                                (Ty.Tfunction
                                                  [(tptr (Ty.Tstruct _h2_stream_ctx noattr))]
                                                  tvoid cc_default))
                                                [(Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))])
                                              (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 521) tint)
                                                                    tint))))
                                            Stmt.Sskip)
                                          (Stmt.Sassign
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                                (Ty.Tstruct _h2_stream_ctx noattr))
                                              _push_headers
                                              (tptr (tptr tschar)))
                                            (Expr.Etempvar _headp (tptr (tptr tschar))))))))
                                  Stmt.Sskip)))))
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'11)
                              (Expr.Evar _curl_maprintf (Ty.Tfunction
                                                          [(tptr tschar)]
                                                          (tptr tschar)
                                                          { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
                              [(Expr.Evar ___stringlit_5 (tarray tschar 6)),
                               (Expr.Etempvar _name (tptr tuchar)),
                               (Expr.Etempvar _value (tptr tuchar))])
                            (Stmt.Sset _h
                              (Expr.Etempvar _t'11 (tptr tschar))))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Etempvar _h (tptr tschar))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Sset _t'12
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                        (Ty.Tstruct _h2_stream_ctx noattr))
                                      _push_headers_used tulong))
                                  (Stmt.Sassign
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                        (Ty.Tstruct _h2_stream_ctx noattr))
                                      _push_headers_used tulong)
                                    (Expr.Ebinop Binop.Oadd
                                      (Expr.Etempvar _t'12 tulong)
                                      (Expr.Econst_int (Integers.Int.repr 1) tint)
                                      tulong)))
                                (Stmt.Ssequence
                                  (Stmt.Sset _t'30
                                    (Expr.Efield
                                      (Expr.Ederef
                                        (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                        (Ty.Tstruct _h2_stream_ctx noattr))
                                      _push_headers (tptr (tptr tschar))))
                                  (Stmt.Sassign
                                    (Expr.Ederef
                                      (Expr.Ebinop Binop.Oadd
                                        (Expr.Etempvar _t'30 (tptr (tptr tschar)))
                                        (Expr.Etempvar _t'12 tulong)
                                        (tptr (tptr tschar))) (tptr tschar))
                                    (Expr.Etempvar _h (tptr tschar)))))
                              Stmt.Sskip)
                            (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))))))
                    Stmt.Sskip))
                (Stmt.Ssequence
                  (Stmt.Ssequence
                    (Stmt.Sset _t'28
                      (Expr.Efield
                        (Expr.Ederef
                          (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                          (Ty.Tstruct _h2_stream_ctx noattr)) _bodystarted
                        tbool))
                    (Stmt.Sifthenelse (Expr.Etempvar _t'28 tbool)
                      (Stmt.Ssequence
                        (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'13)
                              (Expr.Evar _Curl_dynhds_add (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _dynhds noattr)),
                                                             (tptr tschar),
                                                             tulong,
                                                             (tptr tschar),
                                                             tulong] tint
                                                            cc_default))
                              [(Expr.Eaddrof
                                 (Expr.Efield
                                   (Expr.Ederef
                                     (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                     (Ty.Tstruct _h2_stream_ctx noattr))
                                   _resp_trailers
                                   (Ty.Tstruct _dynhds noattr))
                                 (tptr (Ty.Tstruct _dynhds noattr))),
                               (Expr.Ecast
                                 (Expr.Etempvar _name (tptr tuchar))
                                 (tptr tschar)),
                               (Expr.Etempvar _namelen tulong),
                               (Expr.Ecast
                                 (Expr.Etempvar _value (tptr tuchar))
                                 (tptr tschar)),
                               (Expr.Etempvar _valuelen tulong)])
                            (Stmt.Sset _result (Expr.Etempvar _t'13 tint)))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                              (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                    (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                    tint)))
                              Stmt.Sskip)
                            (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))))
                      Stmt.Sskip))
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                          (Expr.Etempvar _namelen tulong)
                                          (Expr.Ebinop Binop.Osub
                                            (Expr.Esizeof (tarray tschar 8) tulong)
                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                            tulong) tint)
                        (Stmt.Ssequence
                          (Stmt.Scall (some _t'21)
                            (Expr.Evar _memcmp (Ty.Tfunction
                                                 [(tptr tvoid), (tptr tvoid),
                                                  tulong] tint cc_default))
                            [(Expr.Evar ___stringlit_6 (tarray tschar 8)),
                             (Expr.Etempvar _name (tptr tuchar)),
                             (Expr.Etempvar _namelen tulong)])
                          (Stmt.Sset _t'20
                            (Expr.Ecast
                              (Expr.Ebinop Binop.Oeq
                                (Expr.Etempvar _t'21 tint)
                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                tint) tbool)))
                        (Stmt.Sset _t'20
                          (Expr.Econst_int (Integers.Int.repr 0) tint)))
                      (Stmt.Sifthenelse (Expr.Etempvar _t'20 tint)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'14)
                              (Expr.Evar _Curl_http_decode_status (Ty.Tfunction
                                                                    [(tptr tint),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                              [(Expr.Eaddrof
                                 (Expr.Efield
                                   (Expr.Ederef
                                     (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                     (Ty.Tstruct _h2_stream_ctx noattr))
                                   _status_code tint) (tptr tint)),
                               (Expr.Ecast
                                 (Expr.Etempvar _value (tptr tuchar))
                                 (tptr tschar)),
                               (Expr.Etempvar _valuelen tulong)])
                            (Stmt.Sset _result (Expr.Etempvar _t'14 tint)))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                              (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                    (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                    tint)))
                              Stmt.Sskip)
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Sset _t'27
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _stream (tptr (Ty.Tstruct _h2_stream_ctx noattr)))
                                      (Ty.Tstruct _h2_stream_ctx noattr))
                                    _status_code tint))
                                (Stmt.Scall none
                                  (Expr.Evar _curl_msnprintf (Ty.Tfunction
                                                               [(tptr tschar),
                                                                tulong,
                                                                (tptr tschar)]
                                                               tint
                                                               { cc_vararg := (some 3), cc_unproto := false, cc_structret := false }))
                                  [(Expr.Evar _buffer (tarray tschar 32)),
                                   (Expr.Esizeof (tarray tschar 32) tulong),
                                   (Expr.Evar ___stringlit_7 (tarray tschar 12)),
                                   (Expr.Etempvar _t'27 tint)]))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Scall (some _t'15)
                                    (Expr.Evar _Curl_headers_push (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar),
                                                                    tuchar]
                                                                    tint
                                                                    cc_default))
                                    [(Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                     (Expr.Evar _buffer (tarray tschar 32)),
                                     (Expr.Ebinop Binop.Oshl
                                       (Expr.Econst_int (Integers.Int.repr 1) tint)
                                       (Expr.Econst_int (Integers.Int.repr 4) tint)
                                       tint)])
                                  (Stmt.Sset _result
                                    (Expr.Etempvar _t'15 tint)))
                                (Stmt.Ssequence
                                  (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                    (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                          (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                          tint)))
                                    Stmt.Sskip)
                                  (Stmt.Ssequence
                                    (Stmt.Ssequence
                                      (Stmt.Scall (some _t'16)
                                        (Expr.Evar _recvbuf_write_hds 
                                        (Ty.Tfunction
                                          [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                           (tptr (Ty.Tstruct _Curl_easy noattr)),
                                           (tptr tschar), tulong] tint
                                          cc_default))
                                        [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                         (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                         (Expr.Evar ___stringlit_8 (tarray tschar 8)),
                                         (Expr.Ebinop Binop.Osub
                                           (Expr.Esizeof (tarray tschar 8) tulong)
                                           (Expr.Econst_int (Integers.Int.repr 1) tint)
                                           tulong)])
                                      (Stmt.Sset _result
                                        (Expr.Etempvar _t'16 tint)))
                                    (Stmt.Ssequence
                                      (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                        (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                              (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                              tint)))
                                        Stmt.Sskip)
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Scall (some _t'17)
                                            (Expr.Evar _recvbuf_write_hds 
                                            (Ty.Tfunction
                                              [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                               (tptr (Ty.Tstruct _Curl_easy noattr)),
                                               (tptr tschar), tulong] tint
                                              cc_default))
                                            [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                             (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                             (Expr.Ecast
                                               (Expr.Etempvar _value (tptr tuchar))
                                               (tptr tschar)),
                                             (Expr.Etempvar _valuelen tulong)])
                                          (Stmt.Sset _result
                                            (Expr.Etempvar _t'17 tint)))
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                            (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                                  (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                                  tint)))
                                            Stmt.Sskip)
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Scall (some _t'18)
                                                (Expr.Evar _recvbuf_write_hds 
                                                (Ty.Tfunction
                                                  [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                   (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                   (tptr tschar), tulong]
                                                  tint cc_default))
                                                [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                                 (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                 (Expr.Evar ___stringlit_9 (tarray tschar 4)),
                                                 (Expr.Ebinop Binop.Osub
                                                   (Expr.Esizeof (tarray tschar 4) tulong)
                                                   (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                   tulong)])
                                              (Stmt.Sset _result
                                                (Expr.Etempvar _t'18 tint)))
                                            (Stmt.Ssequence
                                              (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                                (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                                    tint)))
                                                Stmt.Sskip)
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Scall (some _t'19)
                                                    (Expr.Evar _Curl_cf_data_current 
                                                    (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _Curl_cfilter noattr))]
                                                      (tptr (Ty.Tstruct _Curl_easy noattr))
                                                      cc_default))
                                                    [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))])
                                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'19 (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                                    tint)
                                                    (Stmt.Scall none
                                                      (Expr.Evar _Curl_expire 
                                                      (Ty.Tfunction
                                                        [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                         tlong, tint] tvoid
                                                        cc_default))
                                                      [(Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                       (Expr.Econst_int (Integers.Int.repr 0) tint),
                                                       (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                                    Stmt.Sskip))
                                                (Stmt.Ssequence
                                                  (Stmt.Sloop
                                                    Stmt.Sskip
                                                    Stmt.Sbreak)
                                                  (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))))))))))))))
                        Stmt.Sskip))
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Scall (some _t'22)
                          (Expr.Evar _recvbuf_write_hds (Ty.Tfunction
                                                          [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                           (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                           (tptr tschar),
                                                           tulong] tint
                                                          cc_default))
                          [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                           (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                           (Expr.Ecast (Expr.Etempvar _name (tptr tuchar))
                             (tptr tschar)), (Expr.Etempvar _namelen tulong)])
                        (Stmt.Sset _result (Expr.Etempvar _t'22 tint)))
                      (Stmt.Ssequence
                        (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                          (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                tint)))
                          Stmt.Sskip)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'23)
                              (Expr.Evar _recvbuf_write_hds (Ty.Tfunction
                                                              [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                               (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                               (tptr tschar),
                                                               tulong] tint
                                                              cc_default))
                              [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                               (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                               (Expr.Evar ___stringlit_10 (tarray tschar 3)),
                               (Expr.Ebinop Binop.Osub
                                 (Expr.Esizeof (tarray tschar 3) tulong)
                                 (Expr.Econst_int (Integers.Int.repr 1) tint)
                                 tulong)])
                            (Stmt.Sset _result (Expr.Etempvar _t'23 tint)))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                              (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                    (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                    tint)))
                              Stmt.Sskip)
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Scall (some _t'24)
                                  (Expr.Evar _recvbuf_write_hds (Ty.Tfunction
                                                                  [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                   (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                   (tptr tschar),
                                                                   tulong]
                                                                  tint
                                                                  cc_default))
                                  [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                   (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                   (Expr.Ecast
                                     (Expr.Etempvar _value (tptr tuchar))
                                     (tptr tschar)),
                                   (Expr.Etempvar _valuelen tulong)])
                                (Stmt.Sset _result
                                  (Expr.Etempvar _t'24 tint)))
                              (Stmt.Ssequence
                                (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                  (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                        (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                        tint)))
                                  Stmt.Sskip)
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Scall (some _t'25)
                                      (Expr.Evar _recvbuf_write_hds (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
                                                                    (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                      [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr))),
                                       (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                       (Expr.Evar ___stringlit_11 (tarray tschar 3)),
                                       (Expr.Ebinop Binop.Osub
                                         (Expr.Esizeof (tarray tschar 3) tulong)
                                         (Expr.Econst_int (Integers.Int.repr 1) tint)
                                         tulong)])
                                    (Stmt.Sset _result
                                      (Expr.Etempvar _t'25 tint)))
                                  (Stmt.Ssequence
                                    (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                                      (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                            (Expr.Econst_int (Integers.Int.repr 902) tint)
                                                            tint)))
                                      Stmt.Sskip)
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Scall (some _t'26)
                                          (Expr.Evar _Curl_cf_data_current 
                                          (Ty.Tfunction
                                            [(tptr (Ty.Tstruct _Curl_cfilter noattr))]
                                            (tptr (Ty.Tstruct _Curl_easy noattr))
                                            cc_default))
                                          [(Expr.Etempvar _cf (tptr (Ty.Tstruct _Curl_cfilter noattr)))])
                                        (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                            (Expr.Etempvar _t'26 (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                            (Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                            tint)
                                          (Stmt.Scall none
                                            (Expr.Evar _Curl_expire (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tlong,
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                            [(Expr.Etempvar _data_s (tptr (Ty.Tstruct _Curl_easy noattr))),
                                             (Expr.Econst_int (Integers.Int.repr 0) tint),
                                             (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                          Stmt.Sskip))
                                      (Stmt.Ssequence
                                        (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                                        (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))))))))))))))))))))))
}

def v_debbookworm2024_2398_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _on_header (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite __99 SU.Struct
   [(Member.Member_plain _stream_id tint),
    (Member.Member_plain _type tuchar)]
   noattr),
 (CompositeDef.Composite __101 SU.Struct
   [(Member.Member_plain _hd (Ty.Tstruct __99 noattr))]
   noattr),
 (CompositeDef.Composite _dynhds SU.Struct
   [(Member.Member_plain _hds_len tulong)]
   noattr),
 (CompositeDef.Composite _h2_stream_ctx SU.Struct
   [(Member.Member_plain _push_headers (tptr (tptr tschar))),
    (Member.Member_plain _push_headers_used tulong),
    (Member.Member_plain _push_headers_alloc tulong),
    (Member.Member_plain _id tint),
    (Member.Member_plain _resp_trailers (Ty.Tstruct _dynhds noattr)),
    (Member.Member_plain _status_code tint),
    (Member.Member_plain _bodystarted tbool)]
   noattr),
 (CompositeDef.Composite _HTTP SU.Struct
   [(Member.Member_plain _h2_ctx (tptr (Ty.Tstruct _h2_stream_ctx noattr)))]
   noattr),
 (CompositeDef.Composite __108 SU.Struct
   [(Member.Member_plain _http (tptr (Ty.Tstruct _HTTP noattr)))]
   noattr),
 (CompositeDef.Composite _SingleRequest SU.Struct
   [(Member.Member_plain _p (Ty.Tstruct __108 noattr))]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _req (Ty.Tstruct _SingleRequest noattr))]
   noattr),
 (CompositeDef.Composite _Curl_handler SU.Struct
   [(Member.Member_plain _defport tlong)]
   noattr),
 (CompositeDef.Composite _hostname SU.Struct
   [(Member.Member_plain _name (tptr tschar))]
   noattr),
 (CompositeDef.Composite _connectdata SU.Struct
   [(Member.Member_plain _host (Ty.Tstruct _hostname noattr)),
    (Member.Member_plain _remote_port tint),
    (Member.Member_plain _given (tptr (Ty.Tstruct _Curl_handler noattr)))]
   noattr),
 (CompositeDef.Composite _Curl_cfilter SU.Struct
   [(Member.Member_plain _conn (tptr (Ty.Tstruct _connectdata noattr)))]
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
 (___stringlit_2, GlobDef.Gvar v___stringlit_2),
 (___stringlit_4, GlobDef.Gvar v___stringlit_4),
 (___stringlit_7, GlobDef.Gvar v___stringlit_7),
 (___stringlit_6, GlobDef.Gvar v___stringlit_6),
 (___stringlit_8, GlobDef.Gvar v___stringlit_8),
 (___stringlit_11, GlobDef.Gvar v___stringlit_11),
 (___stringlit_3, GlobDef.Gvar v___stringlit_3),
 (___stringlit_5, GlobDef.Gvar v___stringlit_5),
 (___stringlit_9, GlobDef.Gvar v___stringlit_9),
 (___stringlit_10, GlobDef.Gvar v___stringlit_10),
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
 (_nghttp2_session_get_stream_user_data,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "nghttp2_session_get_stream_user_data"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr (Ty.Tstruct _nghttp2_session noattr)), tint] (tptr tvoid)
     cc_default)),
 (_nghttp2_submit_rst_stream,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "nghttp2_submit_rst_stream"
                                   (mksignature
                                     [XType.Xptr, XType.Xint8unsigned,
                                      XType.Xint, XType.Xint] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _nghttp2_session noattr)), tuchar, tint, tuint] tint
     cc_default)),
 (_Curl_cfree,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cfree"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (_Curl_cmalloc,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cmalloc"
                                   (mksignature [XType.Xlong] XType.Xptr
                                     cc_default)) [tulong] (tptr tvoid)
     cc_default)),
 (_Curl_crealloc,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_crealloc"
                                   (mksignature [XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), tulong] (tptr tvoid) cc_default)),
 (_Curl_failf2,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_failf2"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar)] tvoid
     cc_default)),
 (_curl_maprintf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_maprintf"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [(tptr tschar)] (tptr tschar)
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (_curl_msnprintf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_msnprintf"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xptr]
                                     XType.Xint
                                     { cc_vararg := (some 3), cc_unproto := false, cc_structret := false }))
     [(tptr tschar), tulong, (tptr tschar)] tint
     { cc_vararg := (some 3), cc_unproto := false, cc_structret := false })),
 (_Curl_strcasecompare,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_strcasecompare"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_strcmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strcmp"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_memcmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "memcmp"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr tvoid), (tptr tvoid), tulong] tint cc_default)),
 (_Curl_headers_push,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_headers_push"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr,
                                      XType.Xint8unsigned] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar), tuchar] tint
     cc_default)),
 (_Curl_expire,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_expire"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tlong, tint] tvoid cc_default)),
 (_Curl_cf_data_current,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cf_data_current"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_cfilter noattr))]
     (tptr (Ty.Tstruct _Curl_easy noattr)) cc_default)),
 (_Curl_dynhds_add,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dynhds_add"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong,
                                      XType.Xptr, XType.Xlong] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _dynhds noattr)), (tptr tschar), tulong,
      (tptr tschar), tulong] tint cc_default)),
 (_Curl_http_decode_status,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_http_decode_status"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr tint), (tptr tschar), tulong] tint cc_default)),
 (_recvbuf_write_hds,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "recvbuf_write_hds"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xlong] XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_cfilter noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar), tulong] tint
     cc_default)),
 (_free_push_headers, GlobDef.Gfun (FunDef.Internal f_free_push_headers)),
 (_on_header, GlobDef.Gfun (FunDef.Internal f_on_header)),
 (_debbookworm2024_2398_keep, GlobDef.Gvar v_debbookworm2024_2398_keep)]

def public_idents : List Ident :=
[_debbookworm2024_2398_keep, _recvbuf_write_hds, _Curl_http_decode_status,
 _Curl_dynhds_add, _Curl_cf_data_current, _Curl_expire, _Curl_headers_push,
 _memcmp, _strcmp, _Curl_strcasecompare, _curl_msnprintf, _curl_maprintf,
 _Curl_failf2, _Curl_crealloc, _Curl_cmalloc, _Curl_cfree,
 _nghttp2_submit_rst_stream, _nghttp2_session_get_stream_user_data,
 ___builtin_debug, ___builtin_fmin, ___builtin_fmax, ___builtin_fnmsub,
 ___builtin_fnmadd, ___builtin_fmsub, ___builtin_fmadd, ___builtin_clsll,
 ___builtin_clsl, ___builtin_cls, ___builtin_expect, ___builtin_unreachable,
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

end DebBookworm2024_2398_u1

