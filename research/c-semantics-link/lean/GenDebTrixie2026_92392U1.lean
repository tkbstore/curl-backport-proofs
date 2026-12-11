import Clightdefs
open CC

namespace DebTrixie2026_92392_u1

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
  def source_file : String := "debtrixie2026_92392_u1.c"
  def normalized : Bool := true
end Info

def _Curl_1st_fatal : Ident := identOfString "Curl_1st_fatal"
def _Curl_conn_ev_data_done : Ident := identOfString "Curl_conn_ev_data_done"
def _Curl_cpool_return : Ident := identOfString "Curl_cpool_return"
def _Curl_detach_connection : Ident := identOfString "Curl_detach_connection"
def _Curl_dnscache_prune : Ident := identOfString "Curl_dnscache_prune"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_multi : Ident := identOfString "Curl_multi"
def _Curl_netrc_cleanup : Ident := identOfString "Curl_netrc_cleanup"
def _Curl_pgrsDone : Ident := identOfString "Curl_pgrsDone"
def _Curl_pgrs_now : Ident := identOfString "Curl_pgrs_now"
def _Curl_protocol : Ident := identOfString "Curl_protocol"
def _Curl_req_done : Ident := identOfString "Curl_req_done"
def _Curl_resolv_shutdown_all : Ident := identOfString "Curl_resolv_shutdown_all"
def _Curl_scheme : Ident := identOfString "Curl_scheme"
def _Curl_xfer_write_done : Ident := identOfString "Curl_xfer_write_done"
def _SingleRequest : Ident := identOfString "SingleRequest"
def _UrlState : Ident := identOfString "UrlState"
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
def _conn : Ident := identOfString "conn"
def _connectdata : Ident := identOfString "connectdata"
def _curltime : Ident := identOfString "curltime"
def _data : Ident := identOfString "data"
def _debtrixie2026_92392_keep : Ident := identOfString "debtrixie2026_92392_keep"
def _done : Ident := identOfString "done"
def _filename : Ident := identOfString "filename"
def _free : Ident := identOfString "free"
def _location : Ident := identOfString "location"
def _main : Ident := identOfString "main"
def _mdctx : Ident := identOfString "mdctx"
def _memset : Ident := identOfString "memset"
def _mstate : Ident := identOfString "mstate"
def _multi : Ident := identOfString "multi"
def _multi_done : Ident := identOfString "multi_done"
def _multi_done_ctx : Ident := identOfString "multi_done_ctx"
def _multi_done_locked : Ident := identOfString "multi_done_locked"
def _multi_schedule_pending : Ident := identOfString "multi_schedule_pending"
def _netrc : Ident := identOfString "netrc"
def _newurl : Ident := identOfString "newurl"
def _pnow : Ident := identOfString "pnow"
def _premature : Ident := identOfString "premature"
def _rc : Ident := identOfString "rc"
def _req : Ident := identOfString "req"
def _result : Ident := identOfString "result"
def _run : Ident := identOfString "run"
def _scheme : Ident := identOfString "scheme"
def _state : Ident := identOfString "state"
def _status : Ident := identOfString "status"
def _store_netrc : Ident := identOfString "store_netrc"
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
def _t'3 : Ident := (Positive.ofNat 130)
def _t'4 : Ident := (Positive.ofNat 131)
def _t'5 : Ident := (Positive.ofNat 132)
def _t'6 : Ident := (Positive.ofNat 133)
def _t'7 : Ident := (Positive.ofNat 134)
def _t'8 : Ident := (Positive.ofNat 135)
def _t'9 : Ident := (Positive.ofNat 136)

def f_multi_done : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_data, (tptr (Ty.Tstruct _Curl_easy noattr))),
                (_status, tint), (_premature, tbool)],
  fn_vars := [(_mdctx, (Ty.Tstruct _multi_done_ctx noattr))],
  fn_temps := [(_result, tint),
               (_conn, (tptr (Ty.Tstruct _connectdata noattr))),
               (_pnow, (tptr (Ty.Tstruct _curltime noattr))), (_rc, tint),
               (_t'10, tint), (_t'9, tint), (_t'8, tint), (_t'7, tint),
               (_t'6, tint), (_t'5, tint), (_t'4, tint), (_t'3, tint),
               (_t'2, tint), (_t'1, (tptr (Ty.Tstruct _curltime noattr))),
               (_t'23, tint), (_t'22, (tptr tschar)), (_t'21, (tptr tschar)),
               (_t'20,
                (tptr (Ty.Tfunction
                        [(tptr (Ty.Tstruct _Curl_easy noattr)), tint, tbool]
                        tint cc_default))),
               (_t'19, (tptr (Ty.Tstruct _Curl_protocol noattr))),
               (_t'18, (tptr (Ty.Tstruct _Curl_scheme noattr))),
               (_t'17, tint),
               (_t'16,
                (tptr (Ty.Tfunction
                        [(tptr (Ty.Tstruct _Curl_easy noattr)), tint, tbool]
                        tint cc_default))),
               (_t'15, (tptr (Ty.Tstruct _Curl_protocol noattr))),
               (_t'14, (tptr (Ty.Tstruct _Curl_scheme noattr))),
               (_t'13, tint),
               (_t'12, (tptr (Ty.Tstruct _Curl_multi noattr))),
               (_t'11, (tptr (Ty.Tstruct _Curl_multi noattr)))],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _conn
    (Expr.Efield
      (Expr.Ederef
        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
        (Ty.Tstruct _Curl_easy noattr)) _conn
      (tptr (Ty.Tstruct _connectdata noattr))))
  (Stmt.Ssequence
    (Stmt.Ssequence
      (Stmt.Scall (some _t'1)
        (Expr.Evar _Curl_pgrs_now (Ty.Tfunction
                                    [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                    (tptr (Ty.Tstruct _curltime noattr))
                                    cc_default))
        [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
      (Stmt.Sset _pnow
        (Expr.Etempvar _t'1 (tptr (Ty.Tstruct _curltime noattr)))))
    (Stmt.Ssequence
      (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
      (Stmt.Ssequence
        (Stmt.Ssequence
          (Stmt.Sset _t'23
            (Expr.Efield
              (Expr.Efield
                (Expr.Ederef
                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                  (Ty.Tstruct _Curl_easy noattr)) _state
                (Ty.Tstruct _UrlState noattr)) _done tint))
          (Stmt.Sifthenelse (Expr.Etempvar _t'23 tint)
            (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
            Stmt.Sskip))
        (Stmt.Ssequence
          (Stmt.Sassign
            (Expr.Efield
              (Expr.Efield
                (Expr.Ederef
                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                  (Ty.Tstruct _Curl_easy noattr)) _state
                (Ty.Tstruct _UrlState noattr)) _done tint)
            (Expr.Econst_int (Integers.Int.repr 1) tint))
          (Stmt.Ssequence
            (Stmt.Scall none
              (Expr.Evar _Curl_resolv_shutdown_all (Ty.Tfunction
                                                     [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                                     tvoid cc_default))
              [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
            (Stmt.Ssequence
              (Stmt.Sloop
                (Stmt.Ssequence
                  (Stmt.Ssequence
                    (Stmt.Sset _t'22
                      (Expr.Efield
                        (Expr.Efield
                          (Expr.Ederef
                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                            (Ty.Tstruct _Curl_easy noattr)) _req
                          (Ty.Tstruct _SingleRequest noattr)) _newurl
                        (tptr tschar)))
                    (Stmt.Scall none
                      (Expr.Evar _free (Ty.Tfunction [(tptr tvoid)] tvoid
                                         cc_default))
                      [(Expr.Etempvar _t'22 (tptr tschar))]))
                  (Stmt.Sassign
                    (Expr.Efield
                      (Expr.Efield
                        (Expr.Ederef
                          (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                          (Ty.Tstruct _Curl_easy noattr)) _req
                        (Ty.Tstruct _SingleRequest noattr)) _newurl
                      (tptr tschar))
                    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
                      (tptr tvoid))))
                Stmt.Sbreak)
              (Stmt.Ssequence
                (Stmt.Sloop
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Sset _t'21
                        (Expr.Efield
                          (Expr.Efield
                            (Expr.Ederef
                              (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                              (Ty.Tstruct _Curl_easy noattr)) _req
                            (Ty.Tstruct _SingleRequest noattr)) _location
                          (tptr tschar)))
                      (Stmt.Scall none
                        (Expr.Evar _free (Ty.Tfunction [(tptr tvoid)] tvoid
                                           cc_default))
                        [(Expr.Etempvar _t'21 (tptr tschar))]))
                    (Stmt.Sassign
                      (Expr.Efield
                        (Expr.Efield
                          (Expr.Ederef
                            (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                            (Ty.Tstruct _Curl_easy noattr)) _req
                          (Ty.Tstruct _SingleRequest noattr)) _location
                        (tptr tschar))
                      (Expr.Ecast
                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                        (tptr tvoid))))
                  Stmt.Sbreak)
                (Stmt.Ssequence
                  (Stmt.Sswitch (Expr.Etempvar _status tint)
                    (LStmts.LScons (some 42)
                      Stmt.Sskip
                      (LStmts.LScons (some 26)
                        Stmt.Sskip
                        (LStmts.LScons (some 23)
                          (Stmt.Ssequence
                            (Stmt.Sset _premature
                              (Expr.Ecast
                                (Expr.Econst_int (Integers.Int.repr 1) tint)
                                tbool))
                            (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
                          (LStmts.LScons none Stmt.Sbreak LStmts.LSnil)))))
                  (Stmt.Ssequence
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Sifthenelse (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                          (Stmt.Ssequence
                            (Stmt.Sset _t'18
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                  (Ty.Tstruct _connectdata noattr)) _scheme
                                (tptr (Ty.Tstruct _Curl_scheme noattr))))
                            (Stmt.Ssequence
                              (Stmt.Sset _t'19
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _t'18 (tptr (Ty.Tstruct _Curl_scheme noattr)))
                                    (Ty.Tstruct _Curl_scheme noattr)) _run
                                  (tptr (Ty.Tstruct _Curl_protocol noattr))))
                              (Stmt.Ssequence
                                (Stmt.Sset _t'20
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _t'19 (tptr (Ty.Tstruct _Curl_protocol noattr)))
                                      (Ty.Tstruct _Curl_protocol noattr))
                                    _done
                                    (tptr (Ty.Tfunction
                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                             tint, tbool] tint cc_default))))
                                (Stmt.Sset _t'3
                                  (Expr.Ecast
                                    (Expr.Etempvar _t'20 (tptr (Ty.Tfunction
                                                                 [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                  tint,
                                                                  tbool] tint
                                                                 cc_default)))
                                    tbool)))))
                          (Stmt.Sset _t'3
                            (Expr.Econst_int (Integers.Int.repr 0) tint)))
                        (Stmt.Sifthenelse (Expr.Etempvar _t'3 tint)
                          (Stmt.Ssequence
                            (Stmt.Sset _t'17
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                  (Ty.Tstruct _Curl_easy noattr)) _mstate
                                tint))
                            (Stmt.Sset _t'4
                              (Expr.Ecast
                                (Expr.Ebinop Binop.Oge
                                  (Expr.Etempvar _t'17 tint)
                                  (Expr.Econst_int (Integers.Int.repr 7) tint)
                                  tint) tbool)))
                          (Stmt.Sset _t'4
                            (Expr.Econst_int (Integers.Int.repr 0) tint))))
                      (Stmt.Sifthenelse (Expr.Etempvar _t'4 tint)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Sset _t'14
                              (Expr.Efield
                                (Expr.Ederef
                                  (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                                  (Ty.Tstruct _connectdata noattr)) _scheme
                                (tptr (Ty.Tstruct _Curl_scheme noattr))))
                            (Stmt.Ssequence
                              (Stmt.Sset _t'15
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _t'14 (tptr (Ty.Tstruct _Curl_scheme noattr)))
                                    (Ty.Tstruct _Curl_scheme noattr)) _run
                                  (tptr (Ty.Tstruct _Curl_protocol noattr))))
                              (Stmt.Ssequence
                                (Stmt.Sset _t'16
                                  (Expr.Efield
                                    (Expr.Ederef
                                      (Expr.Etempvar _t'15 (tptr (Ty.Tstruct _Curl_protocol noattr)))
                                      (Ty.Tstruct _Curl_protocol noattr))
                                    _done
                                    (tptr (Ty.Tfunction
                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                             tint, tbool] tint cc_default))))
                                (Stmt.Scall (some _t'2)
                                  (Expr.Etempvar _t'16 (tptr (Ty.Tfunction
                                                               [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                tint, tbool]
                                                               tint
                                                               cc_default)))
                                  [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                   (Expr.Etempvar _status tint),
                                   (Expr.Etempvar _premature tbool)]))))
                          (Stmt.Sset _result (Expr.Etempvar _t'2 tint)))
                        (Stmt.Sset _result (Expr.Etempvar _status tint))))
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Sset _t'13
                            (Expr.Efield
                              (Expr.Ederef
                                (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                (Ty.Tstruct _Curl_easy noattr)) _mstate tint))
                          (Stmt.Sifthenelse (Expr.Ebinop Binop.Ogt
                                              (Expr.Etempvar _t'13 tint)
                                              (Expr.Econst_int (Integers.Int.repr 5) tint)
                                              tint)
                            (Stmt.Sset _t'7
                              (Expr.Ecast
                                (Expr.Ebinop Binop.One
                                  (Expr.Etempvar _result tint)
                                  (Expr.Econst_int (Integers.Int.repr 42) tint)
                                  tint) tbool))
                            (Stmt.Sset _t'7
                              (Expr.Econst_int (Integers.Int.repr 0) tint))))
                        (Stmt.Sifthenelse (Expr.Etempvar _t'7 tint)
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Scall (some _t'5)
                                (Expr.Evar _Curl_pgrsDone (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                             (tptr (Ty.Tstruct _curltime noattr))]
                                                            tint cc_default))
                                [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                 (Expr.Etempvar _pnow (tptr (Ty.Tstruct _curltime noattr)))])
                              (Stmt.Sset _rc (Expr.Etempvar _t'5 tint)))
                            (Stmt.Ssequence
                              (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                  (Expr.Etempvar _result tint)
                                                  tint)
                                (Stmt.Sset _t'6
                                  (Expr.Ecast (Expr.Etempvar _rc tint) tbool))
                                (Stmt.Sset _t'6
                                  (Expr.Econst_int (Integers.Int.repr 0) tint)))
                              (Stmt.Sifthenelse (Expr.Etempvar _t'6 tint)
                                (Stmt.Sset _result
                                  (Expr.Econst_int (Integers.Int.repr 42) tint))
                                Stmt.Sskip)))
                          Stmt.Sskip))
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Scall (some _t'8)
                              (Expr.Evar _Curl_xfer_write_done (Ty.Tfunction
                                                                 [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                  tbool] tint
                                                                 cc_default))
                              [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                               (Expr.Etempvar _premature tbool)])
                            (Stmt.Scall (some _t'9)
                              (Expr.Evar _Curl_1st_fatal (Ty.Tfunction
                                                           [tint, tint] tint
                                                           cc_default))
                              [(Expr.Etempvar _result tint),
                               (Expr.Etempvar _t'8 tint)]))
                          (Stmt.Sset _result (Expr.Etempvar _t'9 tint)))
                        (Stmt.Ssequence
                          (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                              (Expr.Etempvar _result tint)
                                              tint)
                            (Stmt.Ssequence
                              (Stmt.Scall (some _t'10)
                                (Expr.Evar _Curl_req_done (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _SingleRequest noattr)),
                                                             (tptr (Ty.Tstruct _Curl_easy noattr)),
                                                             tbool] tint
                                                            cc_default))
                                [(Expr.Eaddrof
                                   (Expr.Efield
                                     (Expr.Ederef
                                       (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                       (Ty.Tstruct _Curl_easy noattr)) _req
                                     (Ty.Tstruct _SingleRequest noattr))
                                   (tptr (Ty.Tstruct _SingleRequest noattr))),
                                 (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                 (Expr.Etempvar _premature tbool)])
                              (Stmt.Sset _result (Expr.Etempvar _t'10 tint)))
                            Stmt.Sskip)
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
                              (Stmt.Ssequence
                                (Stmt.Scall none
                                  (Expr.Evar _Curl_conn_ev_data_done 
                                  (Ty.Tfunction
                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                     tbool] tvoid cc_default))
                                  [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                   (Expr.Etempvar _premature tbool)])
                                (Stmt.Ssequence
                                  (Stmt.Scall none
                                    (Expr.Evar _Curl_detach_connection 
                                    (Ty.Tfunction
                                      [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                      tvoid cc_default))
                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                                  (Stmt.Ssequence
                                    (Stmt.Scall none
                                      (Expr.Evar _Curl_dnscache_prune 
                                      (Ty.Tfunction
                                        [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                         (tptr (Ty.Tstruct _curltime noattr))]
                                        tvoid cc_default))
                                      [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                       (Expr.Etempvar _pnow (tptr (Ty.Tstruct _curltime noattr)))])
                                    (Stmt.Ssequence
                                      (Stmt.Scall none
                                        (Expr.Evar _memset (Ty.Tfunction
                                                             [(tptr tvoid),
                                                              tint, tulong]
                                                             (tptr tvoid)
                                                             cc_default))
                                        [(Expr.Eaddrof
                                           (Expr.Evar _mdctx (Ty.Tstruct _multi_done_ctx noattr))
                                           (tptr (Ty.Tstruct _multi_done_ctx noattr))),
                                         (Expr.Econst_int (Integers.Int.repr 0) tint),
                                         (Expr.Esizeof (Ty.Tstruct _multi_done_ctx noattr) tulong)])
                                      (Stmt.Ssequence
                                        (Stmt.Sassign
                                          (Expr.Efield
                                            (Expr.Evar _mdctx (Ty.Tstruct _multi_done_ctx noattr))
                                            _premature tint)
                                          (Expr.Etempvar _premature tbool))
                                        (Stmt.Ssequence
                                          (Stmt.Scall none
                                            (Expr.Evar _Curl_cpool_return 
                                            (Ty.Tfunction
                                              [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                               (tptr (Ty.Tstruct _connectdata noattr)),
                                               (tptr (Ty.Tfunction
                                                       [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                        (tptr (Ty.Tstruct _connectdata noattr)),
                                                        (tptr tvoid),
                                                        (tptr (Ty.Tstruct _curltime noattr))]
                                                       tint cc_default)),
                                               (tptr tvoid),
                                               (tptr (Ty.Tstruct _curltime noattr))]
                                              tvoid cc_default))
                                            [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                             (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr))),
                                             (Expr.Evar _multi_done_locked 
                                             (Ty.Tfunction
                                               [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                (tptr (Ty.Tstruct _connectdata noattr)),
                                                (tptr tvoid),
                                                (tptr (Ty.Tstruct _curltime noattr))]
                                               tint cc_default)),
                                             (Expr.Eaddrof
                                               (Expr.Evar _mdctx (Ty.Tstruct _multi_done_ctx noattr))
                                               (tptr (Ty.Tstruct _multi_done_ctx noattr))),
                                             (Expr.Etempvar _pnow (tptr (Ty.Tstruct _curltime noattr)))])
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'11
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                  (Ty.Tstruct _Curl_easy noattr))
                                                _multi
                                                (tptr (Ty.Tstruct _Curl_multi noattr))))
                                            (Stmt.Sifthenelse (Expr.Etempvar _t'11 (tptr (Ty.Tstruct _Curl_multi noattr)))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'12
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                      (Ty.Tstruct _Curl_easy noattr))
                                                    _multi
                                                    (tptr (Ty.Tstruct _Curl_multi noattr))))
                                                (Stmt.Scall none
                                                  (Expr.Evar _multi_schedule_pending 
                                                  (Ty.Tfunction
                                                    [(tptr (Ty.Tstruct _Curl_multi noattr))]
                                                    tvoid cc_default))
                                                  [(Expr.Etempvar _t'12 (tptr (Ty.Tstruct _Curl_multi noattr)))]))
                                              Stmt.Sskip))))))))
                              Stmt.Sskip)
                            (Stmt.Ssequence
                              (Stmt.Scall none
                                (Expr.Evar _Curl_netrc_cleanup (Ty.Tfunction
                                                                 [(tptr (Ty.Tstruct _store_netrc noattr))]
                                                                 tvoid
                                                                 cc_default))
                                [(Expr.Eaddrof
                                   (Expr.Efield
                                     (Expr.Efield
                                       (Expr.Ederef
                                         (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                         (Ty.Tstruct _Curl_easy noattr))
                                       _state (Ty.Tstruct _UrlState noattr))
                                     _netrc (Ty.Tstruct _store_netrc noattr))
                                   (tptr (Ty.Tstruct _store_netrc noattr)))])
                              (Stmt.Sreturn (some (Expr.Etempvar _result tint))))))))))))))))))
}

def v_debtrixie2026_92392_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _multi_done (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _Curl_protocol SU.Struct
   [(Member.Member_plain _done
      (tptr (Ty.Tfunction
              [(tptr (Ty.Tstruct _Curl_easy noattr)), tint, tbool] tint
              cc_default)))]
   noattr),
 (CompositeDef.Composite _Curl_scheme SU.Struct
   [(Member.Member_plain _run (tptr (Ty.Tstruct _Curl_protocol noattr)))]
   noattr),
 (CompositeDef.Composite _connectdata SU.Struct
   [(Member.Member_plain _scheme (tptr (Ty.Tstruct _Curl_scheme noattr)))]
   noattr),
 (CompositeDef.Composite _store_netrc SU.Struct
   [(Member.Member_plain _filename (tptr tschar))]
   noattr),
 (CompositeDef.Composite _UrlState SU.Struct
   [(Member.Member_bitfield _done IntSize.I32 Signedness.Unsigned noattr 1
      false), (Member.Member_plain _netrc (Ty.Tstruct _store_netrc noattr))]
   noattr),
 (CompositeDef.Composite _SingleRequest SU.Struct
   [(Member.Member_plain _newurl (tptr tschar)),
    (Member.Member_plain _location (tptr tschar))]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _conn (tptr (Ty.Tstruct _connectdata noattr))),
    (Member.Member_plain _state (Ty.Tstruct _UrlState noattr)),
    (Member.Member_plain _req (Ty.Tstruct _SingleRequest noattr)),
    (Member.Member_plain _mstate tint),
    (Member.Member_plain _multi (tptr (Ty.Tstruct _Curl_multi noattr)))]
   noattr),
 (CompositeDef.Composite _multi_done_ctx SU.Struct
   [(Member.Member_bitfield _premature IntSize.I32 Signedness.Unsigned noattr
      1 false)]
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
 (_free,
   GlobDef.Gfun (FunDef.External ExtFun.EF_free [(tptr tvoid)] tvoid
     cc_default)),
 (_memset,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "memset"
                                   (mksignature
                                     [XType.Xptr, XType.Xint, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), tint, tulong] (tptr tvoid) cc_default)),
 (_Curl_pgrs_now,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_pgrs_now"
                                   (mksignature [XType.Xptr] XType.Xptr
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))]
     (tptr (Ty.Tstruct _curltime noattr)) cc_default)),
 (_Curl_resolv_shutdown_all,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_resolv_shutdown_all"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))] tvoid cc_default)),
 (_Curl_pgrsDone,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_pgrsDone"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _curltime noattr))] tint cc_default)),
 (_Curl_xfer_write_done,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_xfer_write_done"
                                   (mksignature [XType.Xptr, XType.Xbool]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tbool] tint cc_default)),
 (_Curl_1st_fatal,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_1st_fatal"
                                   (mksignature [XType.Xint, XType.Xint]
                                     XType.Xint cc_default)) [tint, tint]
     tint cc_default)),
 (_Curl_conn_ev_data_done,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_conn_ev_data_done"
                                   (mksignature [XType.Xptr, XType.Xbool]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tbool] tvoid cc_default)),
 (_multi_schedule_pending,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "multi_schedule_pending"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_multi noattr))] tvoid cc_default)),
 (_Curl_req_done,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_req_done"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xbool]
                                     XType.Xint cc_default))
     [(tptr (Ty.Tstruct _SingleRequest noattr)),
      (tptr (Ty.Tstruct _Curl_easy noattr)), tbool] tint cc_default)),
 (_Curl_detach_connection,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_detach_connection"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))] tvoid cc_default)),
 (_Curl_dnscache_prune,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_dnscache_prune"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _curltime noattr))] tvoid cc_default)),
 (_multi_done_locked,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "multi_done_locked"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xptr] XType.Xint cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _connectdata noattr)), (tptr tvoid),
      (tptr (Ty.Tstruct _curltime noattr))] tint cc_default)),
 (_Curl_cpool_return,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cpool_return"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xptr, XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)),
      (tptr (Ty.Tstruct _connectdata noattr)),
      (tptr (Ty.Tfunction
              [(tptr (Ty.Tstruct _Curl_easy noattr)),
               (tptr (Ty.Tstruct _connectdata noattr)), (tptr tvoid),
               (tptr (Ty.Tstruct _curltime noattr))] tint cc_default)),
      (tptr tvoid), (tptr (Ty.Tstruct _curltime noattr))] tvoid cc_default)),
 (_Curl_netrc_cleanup,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_netrc_cleanup"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default))
     [(tptr (Ty.Tstruct _store_netrc noattr))] tvoid cc_default)),
 (_multi_done, GlobDef.Gfun (FunDef.Internal f_multi_done)),
 (_debtrixie2026_92392_keep, GlobDef.Gvar v_debtrixie2026_92392_keep)]

def public_idents : List Ident :=
[_debtrixie2026_92392_keep, _Curl_netrc_cleanup, _Curl_cpool_return,
 _multi_done_locked, _Curl_dnscache_prune, _Curl_detach_connection,
 _Curl_req_done, _multi_schedule_pending, _Curl_conn_ev_data_done,
 _Curl_1st_fatal, _Curl_xfer_write_done, _Curl_pgrsDone,
 _Curl_resolv_shutdown_all, _Curl_pgrs_now, _memset, _free, ___builtin_debug,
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

end DebTrixie2026_92392_u1

