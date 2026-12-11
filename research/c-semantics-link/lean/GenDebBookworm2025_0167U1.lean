import Clightdefs
open CC

namespace DebBookworm2025_0167_u1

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
  def source_file : String := "debbookworm2025_0167_u1.c"
  def normalized : Bool := true
end Info

def _Curl_cfree : Ident := identOfString "Curl_cfree"
def _Curl_cstrdup : Ident := identOfString "Curl_cstrdup"
def _Curl_dyn_addn : Ident := identOfString "Curl_dyn_addn"
def _Curl_dyn_free : Ident := identOfString "Curl_dyn_free"
def _Curl_dyn_init : Ident := identOfString "Curl_dyn_init"
def _Curl_dyn_ptr : Ident := identOfString "Curl_dyn_ptr"
def _Curl_dyn_reset : Ident := identOfString "Curl_dyn_reset"
def _Curl_strcasecompare : Ident := identOfString "Curl_strcasecompare"
def _Curl_timestrcmp : Ident := identOfString "Curl_timestrcmp"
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
def ___stringlit_2 : Ident := identOfString "__stringlit_2"
def ___stringlit_3 : Ident := identOfString "__stringlit_3"
def ___stringlit_4 : Ident := identOfString "__stringlit_4"
def ___stringlit_5 : Ident := identOfString "__stringlit_5"
def ___stringlit_6 : Ident := identOfString "__stringlit_6"
def _allc : Ident := identOfString "allc"
def _bufr : Ident := identOfString "bufr"
def _debbookworm2025_0167_keep : Ident := identOfString "debbookworm2025_0167_keep"
def _done : Ident := identOfString "done"
def _dynbuf : Ident := identOfString "dynbuf"
def _endquote : Ident := identOfString "endquote"
def _escape : Ident := identOfString "escape"
def _file2memory : Ident := identOfString "file2memory"
def _filebuf : Ident := identOfString "filebuf"
def _found : Ident := identOfString "found"
def _host : Ident := identOfString "host"
def _keyword : Ident := identOfString "keyword"
def _len : Ident := identOfString "len"
def _leng : Ident := identOfString "leng"
def _loaded : Ident := identOfString "loaded"
def _login : Ident := identOfString "login"
def _loginp : Ident := identOfString "loginp"
def _main : Ident := identOfString "main"
def _netrcbuffer : Ident := identOfString "netrcbuffer"
def _netrcfile : Ident := identOfString "netrcfile"
def _nl : Ident := identOfString "nl"
def _our_login : Ident := identOfString "our_login"
def _out : Ident := identOfString "out"
def _parsenetrc : Ident := identOfString "parsenetrc"
def _password : Ident := identOfString "password"
def _passwordp : Ident := identOfString "passwordp"
def _quoted : Ident := identOfString "quoted"
def _retcode : Ident := identOfString "retcode"
def _s : Ident := identOfString "s"
def _specific_login : Ident := identOfString "specific_login"
def _state : Ident := identOfString "state"
def _store : Ident := identOfString "store"
def _store_netrc : Ident := identOfString "store_netrc"
def _strchr : Ident := identOfString "strchr"
def _tok : Ident := identOfString "tok"
def _tok_end : Ident := identOfString "tok_end"
def _token : Ident := identOfString "token"
def _toobig : Ident := identOfString "toobig"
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
def _t'6 : Ident := (Positive.ofNat 133)
def _t'7 : Ident := (Positive.ofNat 134)
def _t'8 : Ident := (Positive.ofNat 135)
def _t'9 : Ident := (Positive.ofNat 136)

def v___stringlit_5 : GlobVar Ty := {
  gvar_info := (tarray tschar 7),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_1 : GlobVar Ty := {
  gvar_info := (tarray tschar 6),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_2 : GlobVar Ty := {
  gvar_info := (tarray tschar 9),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 119)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_3 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_4 : GlobVar Ty := {
  gvar_info := (tarray tschar 8),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_6 : GlobVar Ty := {
  gvar_info := (tarray tschar 1),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def f_parsenetrc : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_store, (tptr (Ty.Tstruct _store_netrc noattr))),
                (_host, (tptr tschar)), (_loginp, (tptr (tptr tschar))),
                (_passwordp, (tptr (tptr tschar))),
                (_netrcfile, (tptr tschar))],
  fn_vars := [(_token, (Ty.Tstruct _dynbuf noattr)), (_s, tschar)],
  fn_temps := [(_retcode, tint), (_login, (tptr tschar)),
               (_password, (tptr tschar)), (_specific_login, tbool),
               (_state, tint), (_keyword, tint), (_found, tuchar),
               (_our_login, tbool), (_done, tbool),
               (_netrcbuffer, (tptr tschar)),
               (_filebuf, (tptr (Ty.Tstruct _dynbuf noattr))),
               (_tok, (tptr tschar)), (_tok_end, (tptr tschar)),
               (_quoted, tbool), (_len, tulong), (_escape, tbool),
               (_endquote, tbool), (_nl, (tptr tschar)), (_t'31, tint),
               (_t'30, tint), (_t'29, (tptr tschar)), (_t'28, (tptr tschar)),
               (_t'27, (tptr tschar)), (_t'26, tint), (_t'25, tint),
               (_t'24, tint), (_t'23, tint), (_t'22, tint), (_t'21, tint),
               (_t'20, (tptr tschar)), (_t'19, (tptr tschar)), (_t'18, tint),
               (_t'17, tint), (_t'16, tint), (_t'15, tint), (_t'14, tint),
               (_t'13, (tptr tschar)), (_t'12, tint), (_t'11, tint),
               (_t'10, tint), (_t'9, tint), (_t'8, tint), (_t'7, tint),
               (_t'6, tint), (_t'5, tint), (_t'4, tint), (_t'3, tint),
               (_t'2, (tptr tschar)), (_t'1, tint), (_t'49, tuint),
               (_t'48, tschar), (_t'47, tschar), (_t'46, tschar),
               (_t'45, tschar), (_t'44, tschar), (_t'43, tschar),
               (_t'42, tschar), (_t'41, tschar), (_t'40, tschar),
               (_t'39, tschar), (_t'38, tschar), (_t'37, tschar),
               (_t'36, tschar), (_t'35, tschar), (_t'34, tschar),
               (_t'33, tschar), (_t'32, tschar)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _retcode (Expr.Econst_int (Integers.Int.repr 1) tint))
  (Stmt.Ssequence
    (Stmt.Sset _login
      (Expr.Ederef (Expr.Etempvar _loginp (tptr (tptr tschar)))
        (tptr tschar)))
    (Stmt.Ssequence
      (Stmt.Sset _password
        (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
          (tptr tvoid)))
      (Stmt.Ssequence
        (Stmt.Sset _specific_login
          (Expr.Ecast
            (Expr.Eunop Unop.Onotbool
              (Expr.Eunop Unop.Onotbool (Expr.Etempvar _login (tptr tschar))
                tint) tint) tbool))
        (Stmt.Ssequence
          (Stmt.Sset _state (Expr.Econst_int (Integers.Int.repr 0) tint))
          (Stmt.Ssequence
            (Stmt.Sset _keyword (Expr.Econst_int (Integers.Int.repr 0) tint))
            (Stmt.Ssequence
              (Stmt.Sset _found
                (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
                  tuchar))
              (Stmt.Ssequence
                (Stmt.Sset _our_login
                  (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
                    tbool))
                (Stmt.Ssequence
                  (Stmt.Sset _done
                    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
                      tbool))
                  (Stmt.Ssequence
                    (Stmt.Sset _filebuf
                      (Expr.Eaddrof
                        (Expr.Efield
                          (Expr.Ederef
                            (Expr.Etempvar _store (tptr (Ty.Tstruct _store_netrc noattr)))
                            (Ty.Tstruct _store_netrc noattr)) _filebuf
                          (Ty.Tstruct _dynbuf noattr))
                        (tptr (Ty.Tstruct _dynbuf noattr))))
                    (Stmt.Ssequence
                      (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                      (Stmt.Ssequence
                        (Stmt.Scall none
                          (Expr.Evar _Curl_dyn_init (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _dynbuf noattr)),
                                                       tulong] tvoid
                                                      cc_default))
                          [(Expr.Eaddrof
                             (Expr.Evar _token (Ty.Tstruct _dynbuf noattr))
                             (tptr (Ty.Tstruct _dynbuf noattr))),
                           (Expr.Econst_int (Integers.Int.repr 4096) tint)])
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Sset _t'49
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _store (tptr (Ty.Tstruct _store_netrc noattr)))
                                  (Ty.Tstruct _store_netrc noattr)) _loaded
                                tuint))
                            (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                (Expr.Etempvar _t'49 tuint)
                                                tint)
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Scall (some _t'1)
                                    (Expr.Evar _file2memory (Ty.Tfunction
                                                              [(tptr tschar),
                                                               (tptr (Ty.Tstruct _dynbuf noattr))]
                                                              tint
                                                              cc_default))
                                    [(Expr.Etempvar _netrcfile (tptr tschar)),
                                     (Expr.Etempvar _filebuf (tptr (Ty.Tstruct _dynbuf noattr)))])
                                  (Stmt.Sifthenelse (Expr.Etempvar _t'1 tint)
                                    (Stmt.Sreturn (some (Expr.Eunop Unop.Oneg
                                                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                          tint)))
                                    Stmt.Sskip))
                                (Stmt.Sassign
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _store (tptr (Ty.Tstruct _store_netrc noattr)))
                                      (Ty.Tstruct _store_netrc noattr))
                                    _loaded tuint)
                                  (Expr.Econst_int (Integers.Int.repr 1) tint)))
                              Stmt.Sskip))
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Scall (some _t'2)
                                (Expr.Evar _Curl_dyn_ptr (Ty.Tfunction
                                                           [(tptr (Ty.Tstruct _dynbuf noattr))]
                                                           (tptr tschar)
                                                           cc_default))
                                [(Expr.Etempvar _filebuf (tptr (Ty.Tstruct _dynbuf noattr)))])
                              (Stmt.Sset _netrcbuffer
                                (Expr.Etempvar _t'2 (tptr tschar))))
                            (Stmt.Ssequence
                              (swhile
                                (Expr.Eunop Unop.Onotbool
                                  (Expr.Etempvar _done tbool) tint)
                                (Stmt.Ssequence
                                  (Stmt.Sset _tok
                                    (Expr.Etempvar _netrcbuffer (tptr tschar)))
                                  (Stmt.Ssequence
                                    (Stmt.Sloop
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Etempvar _tok (tptr tschar))
                                            (Stmt.Sset _t'3
                                              (Expr.Ecast
                                                (Expr.Eunop Unop.Onotbool
                                                  (Expr.Etempvar _done tbool)
                                                  tint) tbool))
                                            (Stmt.Sset _t'3
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'3 tint)
                                            Stmt.Sskip
                                            Stmt.Sbreak))
                                        (Stmt.Ssequence
                                          (Stmt.Scall none
                                            (Expr.Evar _Curl_dyn_reset 
                                            (Ty.Tfunction
                                              [(tptr (Ty.Tstruct _dynbuf noattr))]
                                              tvoid cc_default))
                                            [(Expr.Eaddrof
                                               (Expr.Evar _token (Ty.Tstruct _dynbuf noattr))
                                               (tptr (Ty.Tstruct _dynbuf noattr)))])
                                          (Stmt.Ssequence
                                            (Stmt.Sloop
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'47
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _tok (tptr tschar))
                                                        tschar))
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Ebinop Binop.Oeq
                                                        (Expr.Etempvar _t'47 tschar)
                                                        (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                        tint)
                                                      (Stmt.Sset _t'4
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'48
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _tok (tptr tschar))
                                                            tschar))
                                                        (Stmt.Sset _t'4
                                                          (Expr.Ecast
                                                            (Expr.Ebinop Binop.Oeq
                                                              (Expr.Etempvar _t'48 tschar)
                                                              (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                              tint) tbool)))))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'4 tint)
                                                    Stmt.Sskip
                                                    Stmt.Sbreak))
                                                (Stmt.Sset _tok
                                                  (Expr.Ebinop Binop.Oadd
                                                    (Expr.Etempvar _tok (tptr tschar))
                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                    (tptr tschar))))
                                              Stmt.Sskip)
                                            (Stmt.Ssequence
                                              (Stmt.Sifthenelse (Expr.Ebinop Binop.Oeq
                                                                  (Expr.Etempvar _state tint)
                                                                  (Expr.Econst_int (Integers.Int.repr 3) tint)
                                                                  tint)
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'45
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _tok (tptr tschar))
                                                        tschar))
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Ebinop Binop.Oeq
                                                        (Expr.Etempvar _t'45 tschar)
                                                        (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                        tint)
                                                      (Stmt.Sset _t'5
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'46
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _tok (tptr tschar))
                                                            tschar))
                                                        (Stmt.Sset _t'5
                                                          (Expr.Ecast
                                                            (Expr.Ebinop Binop.Oeq
                                                              (Expr.Etempvar _t'46 tschar)
                                                              (Expr.Econst_int (Integers.Int.repr 13) tint)
                                                              tint) tbool)))))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'5 tint)
                                                    (Stmt.Sset _state
                                                      (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                    Stmt.Sskip))
                                                Stmt.Sskip)
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'43
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _tok (tptr tschar))
                                                        tschar))
                                                    (Stmt.Sifthenelse 
                                                      (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _t'43 tschar)
                                                        tint)
                                                      (Stmt.Sset _t'6
                                                        (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                      (Stmt.Ssequence
                                                        (Stmt.Sset _t'44
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _tok (tptr tschar))
                                                            tschar))
                                                        (Stmt.Sset _t'6
                                                          (Expr.Ecast
                                                            (Expr.Ebinop Binop.Oeq
                                                              (Expr.Etempvar _t'44 tschar)
                                                              (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                              tint) tbool)))))
                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'6 tint)
                                                    Stmt.Sbreak
                                                    Stmt.Sskip))
                                                (Stmt.Ssequence
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'42
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _tok (tptr tschar))
                                                        tschar))
                                                    (Stmt.Sset _quoted
                                                      (Expr.Ecast
                                                        (Expr.Ebinop Binop.Oeq
                                                          (Expr.Etempvar _t'42 tschar)
                                                          (Expr.Econst_int (Integers.Int.repr 34) tint)
                                                          tint) tbool)))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _tok_end
                                                      (Expr.Etempvar _tok (tptr tschar)))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sifthenelse 
                                                        (Expr.Eunop Unop.Onotbool
                                                          (Expr.Etempvar _quoted tbool)
                                                          tint)
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _len
                                                            (Expr.Ecast
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              tulong))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sloop
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'40
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'40 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 32) tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'7
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'41
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'7
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'41 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint)
                                                                    tint)
                                                                    tbool)))))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'7 tint)
                                                                    (Stmt.Sset _t'8
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'38
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oge
                                                                    (Expr.Etempvar _t'38 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'39
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sset _t'8
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Ole
                                                                    (Expr.Etempvar _t'39 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 13) tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'8
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'8 tint)
                                                                    tbool)))
                                                                    (Stmt.Sset _t'8
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))))))
                                                                  (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'8 tint)
                                                                    tint)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _tok_end
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))
                                                                  (Stmt.Sset _len
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _len tulong)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tulong))))
                                                              Stmt.Sskip)
                                                            (Stmt.Ssequence
                                                              (Stmt.Sifthenelse 
                                                                (Expr.Eunop Unop.Onotbool
                                                                  (Expr.Etempvar _len tulong)
                                                                  tint)
                                                                (Stmt.Sset _t'9
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'10)
                                                                    (Expr.Evar _Curl_dyn_addn 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _dynbuf noattr)),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _token (Ty.Tstruct _dynbuf noattr))
                                                                    (tptr (Ty.Tstruct _dynbuf noattr))),
                                                                    (Expr.Etempvar _tok (tptr tschar)),
                                                                    (Expr.Etempvar _len tulong)])
                                                                  (Stmt.Sset _t'9
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _t'10 tint)
                                                                    tbool))))
                                                              (Stmt.Sifthenelse (Expr.Etempvar _t'9 tint)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sset _retcode
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                  (Stmt.Sgoto _out))
                                                                Stmt.Sskip))))
                                                        (Stmt.Ssequence
                                                          (Stmt.Sset _escape
                                                            (Expr.Ecast
                                                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                              tbool))
                                                          (Stmt.Ssequence
                                                            (Stmt.Sset _endquote
                                                              (Expr.Ecast
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                tbool))
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _tok_end
                                                                (Expr.Ebinop Binop.Oadd
                                                                  (Expr.Etempvar _tok_end (tptr tschar))
                                                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                  (tptr tschar)))
                                                              (Stmt.Ssequence
                                                                (Stmt.Sloop
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'37
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'37 tschar)
                                                                    Stmt.Sskip
                                                                    Stmt.Sbreak))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'36
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sassign
                                                                    (Expr.Evar _s tschar)
                                                                    (Expr.Etempvar _t'36 tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _escape tbool)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _escape
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'35
                                                                    (Expr.Evar _s tschar))
                                                                    (Stmt.Sswitch (Expr.Etempvar _t'35 tschar)
                                                                    (LStmts.LScons (some 110)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Evar _s tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 10) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 114)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Evar _s tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 13) tint))
                                                                    Stmt.Sbreak)
                                                                    (LStmts.LScons (some 116)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sassign
                                                                    (Expr.Evar _s tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 9) tint))
                                                                    Stmt.Sbreak)
                                                                    LStmts.LSnil))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'33
                                                                    (Expr.Evar _s tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'33 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 92) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _escape
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _tok_end
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))
                                                                    Stmt.Scontinue))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _t'34
                                                                    (Expr.Evar _s tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _t'34 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 34) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _tok_end
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _endquote
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak))
                                                                    Stmt.Sskip)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'11)
                                                                    (Expr.Evar _Curl_dyn_addn 
                                                                    (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _dynbuf noattr)),
                                                                    (tptr tvoid),
                                                                    tulong]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Eaddrof
                                                                    (Expr.Evar _token (Ty.Tstruct _dynbuf noattr))
                                                                    (tptr (Ty.Tstruct _dynbuf noattr))),
                                                                    (Expr.Eaddrof
                                                                    (Expr.Evar _s tschar)
                                                                    (tptr tschar)),
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'11 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sgoto _out))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Sset _tok_end
                                                                    (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar)))))))
                                                                  Stmt.Sskip)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Sifthenelse (Expr.Etempvar _escape tbool)
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'12
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _endquote tbool)
                                                                    tint)
                                                                    tbool)))
                                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'12 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sgoto _out))
                                                                    Stmt.Sskip)))))))
                                                      (Stmt.Ssequence
                                                        (Stmt.Ssequence
                                                          (Stmt.Scall (some _t'13)
                                                            (Expr.Evar _Curl_dyn_ptr 
                                                            (Ty.Tfunction
                                                              [(tptr (Ty.Tstruct _dynbuf noattr))]
                                                              (tptr tschar)
                                                              cc_default))
                                                            [(Expr.Eaddrof
                                                               (Expr.Evar _token (Ty.Tstruct _dynbuf noattr))
                                                               (tptr (Ty.Tstruct _dynbuf noattr)))])
                                                          (Stmt.Sset _tok
                                                            (Expr.Etempvar _t'13 (tptr tschar))))
                                                        (Stmt.Ssequence
                                                          (Stmt.Sswitch (Expr.Etempvar _state tint)
                                                            (LStmts.LScons (some 0)
                                                              (Stmt.Ssequence
                                                                (Stmt.Ssequence
                                                                  (Stmt.Scall (some _t'16)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_5 (tarray tschar 7)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                  (Stmt.Sifthenelse (Expr.Etempvar _t'16 tint)
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 3) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'15)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_3 (tarray tschar 8)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'15 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _keyword
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _found
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _our_login
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _password (tptr tschar))])
                                                                    (Stmt.Sset _password
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _specific_login tbool)
                                                                    tint)
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _login (tptr tschar))])
                                                                    (Stmt.Sset _login
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'14)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_4 (tarray tschar 8)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'14 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint))
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    Stmt.Sskip))))))
                                                                Stmt.Sbreak)
                                                              (LStmts.LScons (some 3)
                                                                (Stmt.Ssequence
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Sset _t'32
                                                                    (Expr.Ederef
                                                                    (Expr.Etempvar _tok (tptr tschar))
                                                                    tschar))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'32 tschar)
                                                                    tint)
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    Stmt.Sskip))
                                                                  Stmt.Sbreak)
                                                                (LStmts.LScons (some 1)
                                                                  (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'17)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _host (tptr tschar)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'17 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint))
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    Stmt.Sbreak)
                                                                  (LStmts.LScons (some 2)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _keyword tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _specific_login tbool)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'18)
                                                                    (Expr.Evar _Curl_timestrcmp 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Etempvar _login (tptr tschar)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sset _our_login
                                                                    (Expr.Ecast
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _t'18 tint)
                                                                    tint)
                                                                    tbool)))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _our_login
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _login (tptr tschar))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'19)
                                                                    (Expr.Evar _Curl_cstrdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sset _login
                                                                    (Expr.Etempvar _t'19 (tptr tschar))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _login (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sgoto _out))
                                                                    Stmt.Sskip)))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _found
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _found tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tuchar))
                                                                    (Stmt.Sset _keyword
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _keyword tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _password (tptr tschar))])
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'20)
                                                                    (Expr.Evar _Curl_cstrdup 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar)]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                                    [(Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sset _password
                                                                    (Expr.Etempvar _t'20 (tptr tschar))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _password (tptr tschar))
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Eunop Unop.Oneg
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint))
                                                                    (Stmt.Sgoto _out))
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _specific_login tbool)
                                                                    tint)
                                                                    (Stmt.Sset _t'21
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Sset _t'21
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _our_login tbool)
                                                                    tbool)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'21 tint)
                                                                    (Stmt.Sset _found
                                                                    (Expr.Ecast
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Etempvar _found tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    tuchar))
                                                                    Stmt.Sskip))
                                                                    (Stmt.Sset _keyword
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'25)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_1 (tarray tschar 6)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'25 tint)
                                                                    (Stmt.Sset _keyword
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'24)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_2 (tarray tschar 9)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'24 tint)
                                                                    (Stmt.Sset _keyword
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'23)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_3 (tarray tschar 8)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'23 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oand
                                                                    (Expr.Etempvar _found tuchar)
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _done
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _keyword
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _found
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    tuchar))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _password (tptr tschar))])
                                                                    (Stmt.Sset _password
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _specific_login tbool)
                                                                    tint)
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _login (tptr tschar))])
                                                                    (Stmt.Sset _login
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall (some _t'22)
                                                                    (Expr.Evar _Curl_strcasecompare 
                                                                    (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                                                    [(Expr.Evar ___stringlit_4 (tarray tschar 8)),
                                                                    (Expr.Etempvar _tok (tptr tschar))])
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'22 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _state
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _retcode
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _password (tptr tschar))])
                                                                    (Stmt.Sset _password
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Eunop Unop.Onotbool
                                                                    (Expr.Etempvar _specific_login tbool)
                                                                    tint)
                                                                    (Stmt.Sloop
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Scall none
                                                                    (Expr.Evar _Curl_cfree 
                                                                    (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                                                    [(Expr.Etempvar _login (tptr tschar))])
                                                                    (Stmt.Sset _login
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                    (tptr tvoid))))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))))
                                                                    Stmt.Sskip))))))))))
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sifthenelse 
                                                                    (Expr.Ebinop Binop.Oeq
                                                                    (Expr.Etempvar _found tuchar)
                                                                    (Expr.Ebinop Binop.Oor
                                                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tint)
                                                                    tint)
                                                                    (Stmt.Sset _t'26
                                                                    (Expr.Ecast
                                                                    (Expr.Etempvar _our_login tbool)
                                                                    tbool))
                                                                    (Stmt.Sset _t'26
                                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                                                    (Stmt.Sifthenelse (Expr.Etempvar _t'26 tint)
                                                                    (Stmt.Ssequence
                                                                    (Stmt.Sset _done
                                                                    (Expr.Ecast
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    tbool))
                                                                    Stmt.Sbreak)
                                                                    Stmt.Sskip))
                                                                    Stmt.Sbreak))
                                                                    LStmts.LSnil)))))
                                                          (Stmt.Ssequence
                                                            (Stmt.Ssequence
                                                              (Stmt.Sset _t'27
                                                                (Expr.Ecast
                                                                  (Expr.Ebinop Binop.Oadd
                                                                    (Expr.Etempvar _tok_end (tptr tschar))
                                                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                                    (tptr tschar))
                                                                  (tptr tschar)))
                                                              (Stmt.Sset _tok_end
                                                                (Expr.Etempvar _t'27 (tptr tschar))))
                                                            (Stmt.Sset _tok
                                                              (Expr.Etempvar _t'27 (tptr tschar))))))))))))))
                                      Stmt.Sskip)
                                    (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _done tbool)
                                                        tint)
                                      (Stmt.Ssequence
                                        (Stmt.Sset _nl
                                          (Expr.Ecast
                                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                                            (tptr tvoid)))
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Etempvar _tok (tptr tschar))
                                            (Stmt.Ssequence
                                              (Stmt.Scall (some _t'28)
                                                (Expr.Evar _strchr (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    tint]
                                                                    (tptr tschar)
                                                                    cc_default))
                                                [(Expr.Etempvar _tok (tptr tschar)),
                                                 (Expr.Econst_int (Integers.Int.repr 10) tint)])
                                              (Stmt.Sset _nl
                                                (Expr.Etempvar _t'28 (tptr tschar))))
                                            Stmt.Sskip)
                                          (Stmt.Ssequence
                                            (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                                (Expr.Etempvar _nl (tptr tschar))
                                                                tint)
                                              Stmt.Sbreak
                                              Stmt.Sskip)
                                            (Stmt.Sset _netrcbuffer
                                              (Expr.Ebinop Binop.Oadd
                                                (Expr.Etempvar _nl (tptr tschar))
                                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                                (tptr tschar))))))
                                      Stmt.Sskip))))
                              (Stmt.Ssequence
                                (Stmt.Slabel _out
                                  (Stmt.Scall none
                                    (Expr.Evar _Curl_dyn_free (Ty.Tfunction
                                                                [(tptr (Ty.Tstruct _dynbuf noattr))]
                                                                tvoid
                                                                cc_default))
                                    [(Expr.Eaddrof
                                       (Expr.Evar _token (Ty.Tstruct _dynbuf noattr))
                                       (tptr (Ty.Tstruct _dynbuf noattr)))]))
                                (Stmt.Ssequence
                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                      (Expr.Etempvar _retcode tint)
                                                      tint)
                                    (Stmt.Ssequence
                                      (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                          (Expr.Etempvar _password (tptr tschar))
                                                          tint)
                                        (Stmt.Sset _t'31
                                          (Expr.Ecast
                                            (Expr.Etempvar _our_login tbool)
                                            tbool))
                                        (Stmt.Sset _t'31
                                          (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                      (Stmt.Sifthenelse (Expr.Etempvar _t'31 tint)
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Scall (some _t'29)
                                              (Expr.Evar _Curl_cstrdup 
                                              (Ty.Tfunction [(tptr tschar)]
                                                (tptr tschar) cc_default))
                                              [(Expr.Evar ___stringlit_6 (tarray tschar 1))])
                                            (Stmt.Sset _password
                                              (Expr.Etempvar _t'29 (tptr tschar))))
                                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _password (tptr tschar))
                                                              tint)
                                            (Stmt.Sset _retcode
                                              (Expr.Econst_int (Integers.Int.repr 1) tint))
                                            Stmt.Sskip))
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _login (tptr tschar))
                                                              tint)
                                            (Stmt.Sset _t'30
                                              (Expr.Ecast
                                                (Expr.Eunop Unop.Onotbool
                                                  (Expr.Etempvar _password (tptr tschar))
                                                  tint) tbool))
                                            (Stmt.Sset _t'30
                                              (Expr.Econst_int (Integers.Int.repr 0) tint)))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'30 tint)
                                            (Stmt.Sset _retcode
                                              (Expr.Econst_int (Integers.Int.repr 1) tint))
                                            Stmt.Sskip))))
                                    Stmt.Sskip)
                                  (Stmt.Ssequence
                                    (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                        (Expr.Etempvar _retcode tint)
                                                        tint)
                                      (Stmt.Ssequence
                                        (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                            (Expr.Etempvar _specific_login tbool)
                                                            tint)
                                          (Stmt.Sassign
                                            (Expr.Ederef
                                              (Expr.Etempvar _loginp (tptr (tptr tschar)))
                                              (tptr tschar))
                                            (Expr.Etempvar _login (tptr tschar)))
                                          Stmt.Sskip)
                                        (Stmt.Sassign
                                          (Expr.Ederef
                                            (Expr.Etempvar _passwordp (tptr (tptr tschar)))
                                            (tptr tschar))
                                          (Expr.Etempvar _password (tptr tschar))))
                                      (Stmt.Ssequence
                                        (Stmt.Scall none
                                          (Expr.Evar _Curl_dyn_free (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _dynbuf noattr))]
                                                                    tvoid
                                                                    cc_default))
                                          [(Expr.Etempvar _filebuf (tptr (Ty.Tstruct _dynbuf noattr)))])
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                              (Expr.Etempvar _specific_login tbool)
                                                              tint)
                                            (Stmt.Scall none
                                              (Expr.Evar _Curl_cfree 
                                              (Ty.Tfunction [(tptr tvoid)]
                                                tvoid cc_default))
                                              [(Expr.Etempvar _login (tptr tschar))])
                                            Stmt.Sskip)
                                          (Stmt.Scall none
                                            (Expr.Evar _Curl_cfree (Ty.Tfunction
                                                                    [(tptr tvoid)]
                                                                    tvoid
                                                                    cc_default))
                                            [(Expr.Etempvar _password (tptr tschar))]))))
                                    (Stmt.Sreturn (some (Expr.Etempvar _retcode tint)))))))))))))))))))))
}

def v_debbookworm2025_0167_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _parsenetrc (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _dynbuf SU.Struct
   [(Member.Member_plain _bufr (tptr tschar)),
    (Member.Member_plain _leng tulong), (Member.Member_plain _allc tulong),
    (Member.Member_plain _toobig tulong)]
   noattr),
 (CompositeDef.Composite _store_netrc SU.Struct
   [(Member.Member_plain _filebuf (Ty.Tstruct _dynbuf noattr)),
    (Member.Member_plain _loaded tuint)]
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
 (___stringlit_1, GlobDef.Gvar v___stringlit_1),
 (___stringlit_2, GlobDef.Gvar v___stringlit_2),
 (___stringlit_3, GlobDef.Gvar v___stringlit_3),
 (___stringlit_4, GlobDef.Gvar v___stringlit_4),
 (___stringlit_6, GlobDef.Gvar v___stringlit_6),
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
 (_Curl_dyn_init,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dyn_init"
                                   (mksignature [XType.Xptr, XType.Xlong]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _dynbuf noattr)), tulong] tvoid cc_default)),
 (_Curl_dyn_free,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dyn_free"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _dynbuf noattr))] tvoid cc_default)),
 (_Curl_dyn_addn,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dyn_addn"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _dynbuf noattr)), (tptr tvoid), tulong] tint
     cc_default)),
 (_Curl_dyn_reset,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dyn_reset"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _dynbuf noattr))] tvoid cc_default)),
 (_Curl_dyn_ptr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dyn_ptr"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default))
     [(tptr (Ty.Tstruct _dynbuf noattr))] (tptr tschar) cc_default)),
 (_file2memory,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "file2memory"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr (Ty.Tstruct _dynbuf noattr))] tint cc_default)),
 (_strchr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strchr"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr tschar), tint] (tptr tschar) cc_default)),
 (_Curl_strcasecompare,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_strcasecompare"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_Curl_timestrcmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_timestrcmp"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_Curl_cfree,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cfree"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (_Curl_cstrdup,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cstrdup"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default)) [(tptr tschar)]
     (tptr tschar) cc_default)),
 (_parsenetrc, GlobDef.Gfun (FunDef.Internal f_parsenetrc)),
 (_debbookworm2025_0167_keep, GlobDef.Gvar v_debbookworm2025_0167_keep)]

def public_idents : List Ident :=
[_debbookworm2025_0167_keep, _Curl_cstrdup, _Curl_cfree, _Curl_timestrcmp,
 _Curl_strcasecompare, _strchr, _file2memory, _Curl_dyn_ptr, _Curl_dyn_reset,
 _Curl_dyn_addn, _Curl_dyn_free, _Curl_dyn_init, ___builtin_debug,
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

end DebBookworm2025_0167_u1

