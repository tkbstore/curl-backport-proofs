import Clightdefs
open CC

namespace DebBookworm2025_10148_d1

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
  def source_file : String := "debbookworm2025_10148_d1.c"
  def normalized : Bool := true
end Info

def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_rand : Ident := identOfString "Curl_rand"
def _HTTP : Ident := identOfString "HTTP"
def _SingleRequest : Ident := identOfString "SingleRequest"
def _UrlState : Ident := identOfString "UrlState"
def _UserDefined : Ident := identOfString "UserDefined"
def __97 : Ident := identOfString "_97"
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
def _contfragment : Ident := identOfString "contfragment"
def _data : Ident := identOfString "data"
def _debbookworm2025_10148_keep : Ident := identOfString "debbookworm2025_10148_keep"
def _firstbyte : Ident := identOfString "firstbyte"
def _flags : Ident := identOfString "flags"
def _http : Ident := identOfString "http"
def _len : Ident := identOfString "len"
def _main : Ident := identOfString "main"
def _mask : Ident := identOfString "mask"
def _memcpy : Ident := identOfString "memcpy"
def _opcode : Ident := identOfString "opcode"
def _out : Ident := identOfString "out"
def _outi : Ident := identOfString "outi"
def _p : Ident := identOfString "p"
def _req : Ident := identOfString "req"
def _result : Ident := identOfString "result"
def _set : Ident := identOfString "set"
def _state : Ident := identOfString "state"
def _ulbuf : Ident := identOfString "ulbuf"
def _upload_buffer_size : Ident := identOfString "upload_buffer_size"
def _websocket : Ident := identOfString "websocket"
def _ws : Ident := identOfString "ws"
def _ws_packethead : Ident := identOfString "ws_packethead"
def _xori : Ident := identOfString "xori"
def _t'1 : Ident := (Positive.ofNat 128)
def _t'2 : Ident := (Positive.ofNat 129)
def _t'3 : Ident := (Positive.ofNat 130)
def _t'4 : Ident := (Positive.ofNat 131)
def _t'5 : Ident := (Positive.ofNat 132)

def f_ws_packethead : Function := {
  fn_return := tulong,
  fn_callconv := cc_default,
  fn_params := [(_data, (tptr (Ty.Tstruct _Curl_easy noattr))),
                (_len, tulong), (_flags, tuint)],
  fn_vars := [],
  fn_temps := [(_ws, (tptr (Ty.Tstruct _HTTP noattr))),
               (_out, (tptr tuchar)), (_firstbyte, tuchar), (_outi, tint),
               (_opcode, tuchar), (_result, tint), (_t'1, tint),
               (_t'5, (tptr tschar)), (_t'4, tbool), (_t'3, tbool),
               (_t'2, tuint)],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _ws
    (Expr.Efield
      (Expr.Efield
        (Expr.Efield
          (Expr.Ederef
            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
            (Ty.Tstruct _Curl_easy noattr)) _req
          (Ty.Tstruct _SingleRequest noattr)) _p (Ty.Tunion __97 noattr))
      _http (tptr (Ty.Tstruct _HTTP noattr))))
  (Stmt.Ssequence
    (Stmt.Ssequence
      (Stmt.Sset _t'5
        (Expr.Efield
          (Expr.Efield
            (Expr.Ederef
              (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
              (Ty.Tstruct _Curl_easy noattr)) _state
            (Ty.Tstruct _UrlState noattr)) _ulbuf (tptr tschar)))
      (Stmt.Sset _out
        (Expr.Ecast (Expr.Etempvar _t'5 (tptr tschar)) (tptr tuchar))))
    (Stmt.Ssequence
      (Stmt.Sset _firstbyte
        (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint) tuchar))
      (Stmt.Ssequence
        (Stmt.Sifthenelse (Expr.Ebinop Binop.Oand
                            (Expr.Etempvar _flags tuint)
                            (Expr.Ebinop Binop.Oshl
                              (Expr.Econst_int (Integers.Int.repr 1) tint)
                              (Expr.Econst_int (Integers.Int.repr 0) tint)
                              tint) tuint)
          (Stmt.Ssequence
            (Stmt.Sset _opcode
              (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 1) tint)
                tuchar))
            (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
          (Stmt.Sifthenelse (Expr.Ebinop Binop.Oand
                              (Expr.Etempvar _flags tuint)
                              (Expr.Ebinop Binop.Oshl
                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                (Expr.Econst_int (Integers.Int.repr 3) tint)
                                tint) tuint)
            (Stmt.Ssequence
              (Stmt.Sset _opcode
                (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 8) tint)
                  tuchar))
              (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
            (Stmt.Sifthenelse (Expr.Ebinop Binop.Oand
                                (Expr.Etempvar _flags tuint)
                                (Expr.Ebinop Binop.Oshl
                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                  (Expr.Econst_int (Integers.Int.repr 4) tint)
                                  tint) tuint)
              (Stmt.Ssequence
                (Stmt.Sset _opcode
                  (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 9) tint)
                    tuchar))
                (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
              (Stmt.Sifthenelse (Expr.Ebinop Binop.Oand
                                  (Expr.Etempvar _flags tuint)
                                  (Expr.Ebinop Binop.Oshl
                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                    (Expr.Econst_int (Integers.Int.repr 6) tint)
                                    tint) tuint)
                (Stmt.Ssequence
                  (Stmt.Sset _opcode
                    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 10) tint)
                      tuchar))
                  (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
                (Stmt.Ssequence
                  (Stmt.Sset _opcode
                    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 2) tint)
                      tuchar))
                  (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))))))
        (Stmt.Ssequence
          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                              (Expr.Ebinop Binop.Oand
                                (Expr.Etempvar _flags tuint)
                                (Expr.Ebinop Binop.Oshl
                                  (Expr.Econst_int (Integers.Int.repr 1) tint)
                                  (Expr.Econst_int (Integers.Int.repr 2) tint)
                                  tint) tuint) tint)
            (Stmt.Ssequence
              (Stmt.Ssequence
                (Stmt.Sset _t'4
                  (Expr.Efield
                    (Expr.Efield
                      (Expr.Ederef
                        (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                        (Ty.Tstruct _HTTP noattr)) _ws
                      (Ty.Tstruct _websocket noattr)) _contfragment tbool))
                (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                    (Expr.Etempvar _t'4 tbool) tint)
                  (Stmt.Sset _firstbyte
                    (Expr.Ecast
                      (Expr.Ebinop Binop.Oor
                        (Expr.Etempvar _firstbyte tuchar)
                        (Expr.Ebinop Binop.Oor
                          (Expr.Econst_int (Integers.Int.repr 128) tint)
                          (Expr.Etempvar _opcode tuchar) tint) tint) tuchar))
                  (Stmt.Sset _firstbyte
                    (Expr.Ecast
                      (Expr.Ebinop Binop.Oor
                        (Expr.Etempvar _firstbyte tuchar)
                        (Expr.Ebinop Binop.Oor
                          (Expr.Econst_int (Integers.Int.repr 128) tint)
                          (Expr.Econst_int (Integers.Int.repr 0) tint) tint)
                        tint) tuchar))))
              (Stmt.Ssequence
                (Stmt.Sassign
                  (Expr.Efield
                    (Expr.Efield
                      (Expr.Ederef
                        (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                        (Ty.Tstruct _HTTP noattr)) _ws
                      (Ty.Tstruct _websocket noattr)) _contfragment tbool)
                  (Expr.Econst_int (Integers.Int.repr 0) tint))
                (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)))
            (Stmt.Ssequence
              (Stmt.Sset _t'3
                (Expr.Efield
                  (Expr.Efield
                    (Expr.Ederef
                      (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                      (Ty.Tstruct _HTTP noattr)) _ws
                    (Ty.Tstruct _websocket noattr)) _contfragment tbool))
              (Stmt.Sifthenelse (Expr.Etempvar _t'3 tbool)
                (Stmt.Ssequence
                  (Stmt.Sset _firstbyte
                    (Expr.Ecast
                      (Expr.Ebinop Binop.Oor
                        (Expr.Etempvar _firstbyte tuchar)
                        (Expr.Econst_int (Integers.Int.repr 0) tint) tint)
                      tuchar))
                  (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
                (Stmt.Ssequence
                  (Stmt.Sset _firstbyte
                    (Expr.Ecast (Expr.Etempvar _opcode tuchar) tuchar))
                  (Stmt.Ssequence
                    (Stmt.Sassign
                      (Expr.Efield
                        (Expr.Efield
                          (Expr.Ederef
                            (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                            (Ty.Tstruct _HTTP noattr)) _ws
                          (Ty.Tstruct _websocket noattr)) _contfragment
                        tbool) (Expr.Econst_int (Integers.Int.repr 1) tint))
                    (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))))))
          (Stmt.Ssequence
            (Stmt.Sassign
              (Expr.Ederef
                (Expr.Ebinop Binop.Oadd (Expr.Etempvar _out (tptr tuchar))
                  (Expr.Econst_int (Integers.Int.repr 0) tint) (tptr tuchar))
                tuchar) (Expr.Etempvar _firstbyte tuchar))
            (Stmt.Ssequence
              (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                  (Expr.Etempvar _len tulong)
                                  (Expr.Econst_int (Integers.Int.repr 65535) tint)
                                  tint)
                (Stmt.Ssequence
                  (Stmt.Sassign
                    (Expr.Ederef
                      (Expr.Ebinop Binop.Oadd
                        (Expr.Etempvar _out (tptr tuchar))
                        (Expr.Econst_int (Integers.Int.repr 1) tint)
                        (tptr tuchar)) tuchar)
                    (Expr.Ebinop Binop.Oor
                      (Expr.Econst_int (Integers.Int.repr 127) tint)
                      (Expr.Econst_int (Integers.Int.repr 128) tint) tint))
                  (Stmt.Ssequence
                    (Stmt.Sassign
                      (Expr.Ederef
                        (Expr.Ebinop Binop.Oadd
                          (Expr.Etempvar _out (tptr tuchar))
                          (Expr.Econst_int (Integers.Int.repr 2) tint)
                          (tptr tuchar)) tuchar)
                      (Expr.Ebinop Binop.Oand
                        (Expr.Ebinop Binop.Oshr (Expr.Etempvar _len tulong)
                          (Expr.Econst_int (Integers.Int.repr 8) tint)
                          tulong)
                        (Expr.Econst_int (Integers.Int.repr 255) tint)
                        tulong))
                    (Stmt.Ssequence
                      (Stmt.Sassign
                        (Expr.Ederef
                          (Expr.Ebinop Binop.Oadd
                            (Expr.Etempvar _out (tptr tuchar))
                            (Expr.Econst_int (Integers.Int.repr 3) tint)
                            (tptr tuchar)) tuchar)
                        (Expr.Ebinop Binop.Oand (Expr.Etempvar _len tulong)
                          (Expr.Econst_int (Integers.Int.repr 255) tint)
                          tulong))
                      (Stmt.Sset _outi
                        (Expr.Econst_int (Integers.Int.repr 10) tint)))))
                (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                    (Expr.Etempvar _len tulong)
                                    (Expr.Econst_int (Integers.Int.repr 126) tint)
                                    tint)
                  (Stmt.Ssequence
                    (Stmt.Sassign
                      (Expr.Ederef
                        (Expr.Ebinop Binop.Oadd
                          (Expr.Etempvar _out (tptr tuchar))
                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                          (tptr tuchar)) tuchar)
                      (Expr.Ebinop Binop.Oor
                        (Expr.Econst_int (Integers.Int.repr 126) tint)
                        (Expr.Econst_int (Integers.Int.repr 128) tint) tint))
                    (Stmt.Ssequence
                      (Stmt.Sassign
                        (Expr.Ederef
                          (Expr.Ebinop Binop.Oadd
                            (Expr.Etempvar _out (tptr tuchar))
                            (Expr.Econst_int (Integers.Int.repr 2) tint)
                            (tptr tuchar)) tuchar)
                        (Expr.Ebinop Binop.Oand
                          (Expr.Ebinop Binop.Oshr (Expr.Etempvar _len tulong)
                            (Expr.Econst_int (Integers.Int.repr 8) tint)
                            tulong)
                          (Expr.Econst_int (Integers.Int.repr 255) tint)
                          tulong))
                      (Stmt.Ssequence
                        (Stmt.Sassign
                          (Expr.Ederef
                            (Expr.Ebinop Binop.Oadd
                              (Expr.Etempvar _out (tptr tuchar))
                              (Expr.Econst_int (Integers.Int.repr 3) tint)
                              (tptr tuchar)) tuchar)
                          (Expr.Ebinop Binop.Oand (Expr.Etempvar _len tulong)
                            (Expr.Econst_int (Integers.Int.repr 255) tint)
                            tulong))
                        (Stmt.Sset _outi
                          (Expr.Econst_int (Integers.Int.repr 4) tint)))))
                  (Stmt.Ssequence
                    (Stmt.Sassign
                      (Expr.Ederef
                        (Expr.Ebinop Binop.Oadd
                          (Expr.Etempvar _out (tptr tuchar))
                          (Expr.Econst_int (Integers.Int.repr 1) tint)
                          (tptr tuchar)) tuchar)
                      (Expr.Ebinop Binop.Oor
                        (Expr.Ecast (Expr.Etempvar _len tulong) tuchar)
                        (Expr.Econst_int (Integers.Int.repr 128) tint) tint))
                    (Stmt.Sset _outi
                      (Expr.Econst_int (Integers.Int.repr 2) tint)))))
              (Stmt.Ssequence
                (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                (Stmt.Ssequence
                  (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Scall (some _t'1)
                          (Expr.Evar _Curl_rand (Ty.Tfunction
                                                  [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                   (tptr tuchar), tulong]
                                                  tint cc_default))
                          [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                           (Expr.Ecast
                             (Expr.Eaddrof
                               (Expr.Efield
                                 (Expr.Efield
                                   (Expr.Ederef
                                     (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                                     (Ty.Tstruct _HTTP noattr)) _ws
                                   (Ty.Tstruct _websocket noattr)) _mask
                                 (tarray tuchar 4)) (tptr (tarray tuchar 4)))
                             (tptr tuchar)),
                           (Expr.Esizeof (tarray tuchar 4) tulong)])
                        (Stmt.Sset _result (Expr.Etempvar _t'1 tint)))
                      (Stmt.Sifthenelse (Expr.Etempvar _result tint)
                        (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                        Stmt.Sskip))
                    (Stmt.Ssequence
                      (Stmt.Scall none
                        (Expr.Evar _memcpy (Ty.Tfunction
                                             [(tptr tvoid), (tptr tvoid),
                                              tulong] (tptr tvoid)
                                             cc_default))
                        [(Expr.Ebinop Binop.Oadd
                           (Expr.Etempvar _out (tptr tuchar))
                           (Expr.Etempvar _outi tint) (tptr tuchar)),
                         (Expr.Eaddrof
                           (Expr.Efield
                             (Expr.Efield
                               (Expr.Ederef
                                 (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                                 (Ty.Tstruct _HTTP noattr)) _ws
                               (Ty.Tstruct _websocket noattr)) _mask
                             (tarray tuchar 4)) (tptr (tarray tuchar 4))),
                         (Expr.Econst_int (Integers.Int.repr 4) tint)])
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Sset _t'2
                            (Expr.Efield
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                  (Ty.Tstruct _Curl_easy noattr)) _set
                                (Ty.Tstruct _UserDefined noattr))
                              _upload_buffer_size tuint))
                          (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                              (Expr.Etempvar _t'2 tuint)
                                              (Expr.Ebinop Binop.Oadd
                                                (Expr.Etempvar _len tulong)
                                                (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                tulong) tint)
                            (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                            Stmt.Sskip))
                        (Stmt.Ssequence
                          (Stmt.Sset _outi
                            (Expr.Ebinop Binop.Oadd
                              (Expr.Etempvar _outi tint)
                              (Expr.Econst_int (Integers.Int.repr 4) tint)
                              tint))
                          (Stmt.Ssequence
                            (Stmt.Sassign
                              (Expr.Efield
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                                    (Ty.Tstruct _HTTP noattr)) _ws
                                  (Ty.Tstruct _websocket noattr)) _xori
                                tuint)
                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                            (Stmt.Sreturn (some (Expr.Etempvar _outi tint)))))))))))))))))
}

def v_debbookworm2025_10148_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _ws_packethead (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _websocket SU.Struct
   [(Member.Member_plain _contfragment tbool),
    (Member.Member_plain _mask (tarray tuchar 4)),
    (Member.Member_plain _xori tuint)]
   noattr),
 (CompositeDef.Composite _HTTP SU.Struct
   [(Member.Member_plain _ws (Ty.Tstruct _websocket noattr))]
   noattr),
 (CompositeDef.Composite __97 SU.Union
   [(Member.Member_plain _http (tptr (Ty.Tstruct _HTTP noattr)))]
   noattr),
 (CompositeDef.Composite _SingleRequest SU.Struct
   [(Member.Member_plain _p (Ty.Tunion __97 noattr))]
   noattr),
 (CompositeDef.Composite _UserDefined SU.Struct
   [(Member.Member_plain _upload_buffer_size tuint)]
   noattr),
 (CompositeDef.Composite _UrlState SU.Struct
   [(Member.Member_plain _ulbuf (tptr tschar))]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _req (Ty.Tstruct _SingleRequest noattr)),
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
 (_Curl_rand,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_rand"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tuchar), tulong] tint
     cc_default)),
 (_memcpy,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "memcpy"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), (tptr tvoid), tulong] (tptr tvoid) cc_default)),
 (_ws_packethead, GlobDef.Gfun (FunDef.Internal f_ws_packethead)),
 (_debbookworm2025_10148_keep, GlobDef.Gvar v_debbookworm2025_10148_keep)]

def public_idents : List Ident :=
[_debbookworm2025_10148_keep, _memcpy, _Curl_rand, ___builtin_debug,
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

end DebBookworm2025_10148_d1

