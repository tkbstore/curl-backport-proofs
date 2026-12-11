/-
CVE-2025-10148 bookworm: D1・D0（curl 7.88.1 の `ws_packethead`）の証明で共通に使う部分。

- 入口の状態（`Ctx`）と所有: `data` の3つの欄（`req.p.http`・`set.upload_buffer_size`・`state.ulbuf`）、`ws->ws` の `contfragment`・`mask`・`xori`、
  `out`（`ulbuf`）の 14 バイト
- 本体の 0〜8 番目の文（`ws`・`out` を読む、`opcode`・`firstbyte` を決める、`out[0..3]` と `outi` を書く、`infof` の2つの `do { } while(0)`）。
  D0 と D1 で同じ文なので（`DebBookworm2025_10148D0.lean` の `hd_same`、`rfl`）、ここで D1 の文について1度だけ示し、関数 `f` は任意にする
- `firstbyte`・`opcode` の値は性質に関わらないので、存在で持つ。`contfragment` は書いたあとは中身を問わない
-/
import GenDebBookworm2025_10148D1
import GenDebBookworm2025_10148D0
import Deb2025_10148DebAfter
open CC CC.Sep CC.HProp
open DebBookworm2025_10148_d1
open Case5C (RR boolVal_ofBool_tint)
open Deb2026_3805C (call2 set2 heap_eq heap_imp triple_lift once_loop ex_map)
open Deb2025_10148C (AB sp hdS chain mapsto_anyB bytes_anyB sep_imp_l any3 store_any store_byte if_both
  skip_to post_to pure_l cell_ld conv1 head_split hn_le)

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

namespace DebBookworm2025_10148C

/-! ## 入口の状態 -/

structure Ctx where
  dB : Block               -- data（ブロックの先頭を指す）
  wsB : Block              -- data->req.p.http（ブロックの先頭を指す）
  outB : Block             -- data->state.ulbuf（ブロックの先頭を指す）
  len : Integers.Int64     -- len
  fl : Integers.Int        -- flags
  ub : Integers.Int        -- data->set.upload_buffer_size
  cf : Integers.Int        -- 入口の ws->ws.contfragment（_Bool なので 0 か 1）
  m0 : List MemVal         -- 入口の ws->ws.mask（4バイト）

abbrev pz (b : Block) : Val := .Vptr b Integers.Ptrofs.zero

/-- `data` の3つの欄（読むだけ）。`struct Curl_easy` の `req`（オフセット 0）・`set`（8）・`state`（16）。 -/
abbrev DCl (c : Ctx) : HProp :=
  mapsto .Mint64 .Freeable c.dB 0 (pz c.wsB) ∗ mapsto .Mint32 .Freeable c.dB 8 (.Vint c.ub)
  ∗ mapsto .Mint64 .Freeable c.dB 16 (pz c.outB)

/-- `ws->ws.contfragment`（オフセット 0、`_Bool`）。 -/
abbrev cfC (c : Ctx) : HProp := mapsto .Mbool .Freeable c.wsB 0 (.Vint c.cf)

/-- `ws->ws.mask`（オフセット 1 の4バイト）が `l`。 -/
abbrev mkC (b : Block) (l : List MemVal) : HProp := bytesPtsTo b .Freeable 1 l

/-- 入口の所有。`ws->ws.xori`（オフセット 8）は書くだけ。`out` は 14 バイト。 -/
def preD (c : Ctx) : HProp :=
  AB c.outB 0 14 ∗ (cfC c ∗ (DCl c ∗ (mkC c.wsB c.m0 ∗ AB c.wsB 8 4)))

/-- `contfragment` を書いたあとの所有（中身を問わない）。 -/
def H5 (c : Ctx) : HProp :=
  AB c.outB 0 14 ∗ (AB c.wsB 0 1 ∗ (DCl c ∗ (mkC c.wsB c.m0 ∗ AB c.wsB 8 4)))

macro "acx" : tactic => `(tactic| (
  (try simp only [DebBookworm2025_10148C.preD, DebBookworm2025_10148C.H5, DebBookworm2025_10148C.DCl,
    DebBookworm2025_10148C.cfC, DebBookworm2025_10148C.mkC]) <;> ac_rfl))

/-! ## 一時変数の並び -/

abbrev Lk (c : Ctx) : List (Ident × Val) :=
  [(_flags, .Vint c.fl), (_len, .Vlong c.len), (_data, pz c.dB)]

abbrev Lw (c : Ctx) : List (Ident × Val) := (_out, pz c.outB) :: (_ws, pz c.wsB) :: Lk c

abbrev L2 (c : Ctx) (fb : Integers.Int) : List (Ident × Val) := (_firstbyte, .Vint fb) :: Lw c

abbrev L3 (c : Ctx) (fb op : Integers.Int) : List (Ident × Val) :=
  (_opcode, .Vint op) :: (_firstbyte, .Vint fb) :: Lw c

abbrev L6 (c : Ctx) (k : Nat) : List (Ident × Val) := (_outi, .Vint (Integers.Int.repr k)) :: Lw c

macro "lm" : tactic => `(tactic| (
  try dsimp only [DebBookworm2025_10148C.Lk, DebBookworm2025_10148C.Lw, DebBookworm2025_10148C.L2,
    DebBookworm2025_10148C.L3, DebBookworm2025_10148C.L6]
  repeat (first | exact List.mem_cons_self .. | apply List.mem_cons_of_mem)))

macro "lf" : tactic => `(tactic| (
  try dsimp only [DebBookworm2025_10148C.Lk, DebBookworm2025_10148C.Lw, DebBookworm2025_10148C.L2,
    DebBookworm2025_10148C.L3, DebBookworm2025_10148C.L6]
  repeat' (first | exact fun _ h => absurd h List.not_mem_nil | refine List.forall_mem_cons.mpr ⟨?_, ?_⟩)
  all_goals (try dsimp only)
  all_goals decide))

macro "ls" : tactic => `(tactic| (
  try dsimp only [DebBookworm2025_10148C.Lk, DebBookworm2025_10148C.Lw, DebBookworm2025_10148C.L2,
    DebBookworm2025_10148C.L3, DebBookworm2025_10148C.L6]
  repeat' (first | exact fun _ h => absurd h List.not_mem_nil | refine List.forall_mem_cons.mpr ⟨?_, ?_⟩)
  all_goals lm))

syntax "evb" : tactic
macro_rules
  | `(tactic| evb) => `(tactic| first
      | exact EvalExpr.Econst_int _ _
      | exact EvalExpr.Etempvar _ _ _ ((‹TempsHold _ _›).get (by lm))
      | (refine EvalExpr.Ecast _ _ ?_ ?_ ?_ ?_; all_goals first | evb | rfl | skip)
      | (refine EvalExpr.Ebinop _ _ _ _ ?_ ?_ ?_ ?_ ?_ ?_; all_goals first | evb | rfl | skip)
      | (refine EvalExpr.Eunop _ _ _ ?_ ?_ ?_ ?_; all_goals first | evb | rfl | skip))

/-! ## 構造体 -/

def coOf (i : Ident) : Composite :=
  match prog.prog_comp_env.get i with
  | some co => co
  | none => { co_su := .Struct, co_members := [], co_attr := noattr,
              co_sizeof := 0, co_alignof := 1, co_rank := 0 }

theorem co_easy : prog.prog_comp_env.get _Curl_easy = some (coOf _Curl_easy) := rfl
theorem co_sr : prog.prog_comp_env.get _SingleRequest = some (coOf _SingleRequest) := rfl
theorem co_u : prog.prog_comp_env.get __97 = some (coOf __97) := rfl
theorem co_ud : prog.prog_comp_env.get _UserDefined = some (coOf _UserDefined) := rfl
theorem co_us : prog.prog_comp_env.get _UrlState = some (coOf _UrlState) := rfl
theorem co_http : prog.prog_comp_env.get _HTTP = some (coOf _HTTP) := rfl
theorem co_ws : prog.prog_comp_env.get _websocket = some (coOf _websocket) := rfl

theorem off_req : fieldOffset prog.prog_comp_env _req (coOf _Curl_easy).co_members = .OK (0, .Full) := by decide
theorem off_set : fieldOffset prog.prog_comp_env _set (coOf _Curl_easy).co_members = .OK (8, .Full) := by decide
theorem off_state : fieldOffset prog.prog_comp_env _state (coOf _Curl_easy).co_members = .OK (16, .Full) := by decide
theorem off_p : fieldOffset prog.prog_comp_env _p (coOf _SingleRequest).co_members = .OK (0, .Full) := by decide
theorem off_http : unionFieldOffset prog.prog_comp_env _http (coOf __97).co_members = .OK (0, .Full) := by decide
theorem off_ub : fieldOffset prog.prog_comp_env _upload_buffer_size (coOf _UserDefined).co_members
    = .OK (0, .Full) := by decide
theorem off_ulbuf : fieldOffset prog.prog_comp_env _ulbuf (coOf _UrlState).co_members = .OK (0, .Full) := by decide
theorem off_wsf : fieldOffset prog.prog_comp_env _ws (coOf _HTTP).co_members = .OK (0, .Full) := by decide
theorem off_cf : fieldOffset prog.prog_comp_env _contfragment (coOf _websocket).co_members
    = .OK (0, .Full) := by decide
theorem off_mask : fieldOffset prog.prog_comp_env _mask (coOf _websocket).co_members = .OK (1, .Full) := by decide
theorem off_xori : fieldOffset prog.prog_comp_env _xori (coOf _websocket).co_members = .OK (8, .Full) := by decide

abbrev easyT : Ty := Ty.Tstruct _Curl_easy noattr
abbrev httpT : Ty := Ty.Tstruct _HTTP noattr
abbrev wsT : Ty := Ty.Tstruct _websocket noattr

/-- 構造体の欄（構造体の式は左辺値として評価できるもの）。 -/
theorem lv_fs {ge : CGenv} {E : Env} {le : TempEnv} {m : Mem} {a : Expr} {i : Ident} {ty : Ty}
    {l : Block} {ofs : Integers.Ptrofs} {id : Ident} {co : Composite} {delta : Z} {bf : Bitfield}
    (hl : EvalLvalue ge E le m a l ofs .Full) (hty : typeof a = .Tstruct id noattr)
    (hco : ge.genv_cenv.get id = some co) (hoff : fieldOffset ge.genv_cenv i co.co_members = .OK (delta, bf)) :
    EvalLvalue ge E le m (.Efield a i ty) l (Integers.Ptrofs.add ofs (Integers.Ptrofs.repr delta)) bf :=
  EvalLvalue.Efield_struct _ _ _ l ofs id co noattr delta bf
    (EvalExpr.Elvalue _ l ofs .Full _ hl (DerefLoc.copy (by rw [hty]; rfl))) hty hco hoff

/-- 共用体の欄。 -/
theorem lv_fu {ge : CGenv} {E : Env} {le : TempEnv} {m : Mem} {a : Expr} {i : Ident} {ty : Ty}
    {l : Block} {ofs : Integers.Ptrofs} {id : Ident} {co : Composite} {delta : Z} {bf : Bitfield}
    (hl : EvalLvalue ge E le m a l ofs .Full) (hty : typeof a = .Tunion id noattr)
    (hco : ge.genv_cenv.get id = some co)
    (hoff : unionFieldOffset ge.genv_cenv i co.co_members = .OK (delta, bf)) :
    EvalLvalue ge E le m (.Efield a i ty) l (Integers.Ptrofs.add ofs (Integers.Ptrofs.repr delta)) bf :=
  EvalLvalue.Efield_union _ _ _ l ofs id co noattr delta bf
    (EvalExpr.Elvalue _ l ofs .Full _ hl (DerefLoc.copy (by rw [hty]; rfl))) hty hco hoff

/-- `*data`。 -/
theorem lv_data {ge : CGenv} {E : Env} {le : TempEnv} {m : Mem} {c : Ctx}
    (hle : le.get _data = some (pz c.dB)) :
    EvalLvalue ge E le m (.Ederef (.Etempvar _data (tptr easyT)) easyT) c.dB Integers.Ptrofs.zero .Full :=
  EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ hle)

/-- `ws->ws.fld`。 -/
def wsO (delta : Z) : Integers.Ptrofs :=
  Integers.Ptrofs.add (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.repr 0)) (Integers.Ptrofs.repr delta)

theorem lv_wsf {ge : CGenv} {E : Env} {le : TempEnv} {m : Mem} {c : Ctx} {fld : Ident} {ty : Ty}
    {delta : Z} {bf : Bitfield}
    (hcenv : ge.genv_cenv = prog.prog_comp_env) (hle : le.get _ws = some (pz c.wsB))
    (hoff : fieldOffset prog.prog_comp_env fld (coOf _websocket).co_members = .OK (delta, bf)) :
    EvalLvalue ge E le m (.Efield (.Efield (.Ederef (.Etempvar _ws (tptr httpT)) httpT) _ws wsT) fld ty)
      c.wsB (wsO delta) bf :=
  lv_fs (lv_fs (EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ hle)) rfl (hcenv ▸ co_http)
    (hcenv ▸ off_wsf)) rfl (hcenv ▸ co_ws) (hcenv ▸ hoff)

/-! ## 読み出し -/

theorem ld_ws {X : HProp} {c : Ctx} {hp : Heap} {m : Mem} (h : (DCl c ∗ X) hp) (hag : Heap.Agrees hp m) :
    Mem.load .Mint64 m c.dB 0 = some (pz c.wsB) :=
  cell_ld (chunk := .Mint64) (b := c.dB) (o := 0) (v := pz c.wsB)
    (R := (mapsto .Mint32 .Freeable c.dB 8 (.Vint c.ub) ∗ mapsto .Mint64 .Freeable c.dB 16 (pz c.outB)) ∗ X)
    (by simp only [DCl]; ac_rfl) h hag

theorem ld_ub {X : HProp} {c : Ctx} {hp : Heap} {m : Mem} (h : (DCl c ∗ X) hp) (hag : Heap.Agrees hp m) :
    Mem.load .Mint32 m c.dB 8 = some (.Vint c.ub) :=
  cell_ld (chunk := .Mint32) (b := c.dB) (o := 8) (v := .Vint c.ub) (R := (mapsto .Mint64 .Freeable c.dB 0 (pz c.wsB) ∗ mapsto .Mint64 .Freeable c.dB 16 (pz c.outB)) ∗ X)
    (by simp only [DCl]; ac_rfl) h hag

theorem ld_out {X : HProp} {c : Ctx} {hp : Heap} {m : Mem} (h : (DCl c ∗ X) hp) (hag : Heap.Agrees hp m) :
    Mem.load .Mint64 m c.dB 16 = some (pz c.outB) :=
  cell_ld (chunk := .Mint64) (b := c.dB) (o := 16) (v := pz c.outB) (R := (mapsto .Mint64 .Freeable c.dB 0 (pz c.wsB) ∗ mapsto .Mint32 .Freeable c.dB 8 (.Vint c.ub)) ∗ X)
    (by simp only [DCl]; ac_rfl) h hag

theorem pre_dcl (c : Ctx) : preD c = DCl c ∗ (AB c.outB 0 14 ∗ cfC c ∗ mkC c.wsB c.m0 ∗ AB c.wsB 8 4) := by acx

theorem pre_cf (c : Ctx) : preD c = cfC c ∗ (AB c.outB 0 14 ∗ DCl c ∗ mkC c.wsB c.m0 ∗ AB c.wsB 8 4) := by acx

theorem ld_cf {c : Ctx} {hp : Heap} {m : Mem} (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one)
    (h : preD c hp) (hag : Heap.Agrees hp m) :
    Mem.load .Mbool m c.wsB 0 = some (.Vint c.cf) := by
  rw [cell_ld (pre_cf c) h hag]
  rcases hcf with h0 | h1
  · rw [h0]; rfl
  · rw [h1]; rfl

theorem pre_H5 (c : Ctx) (hp : Heap) (h : preD c hp) : H5 c hp := by
  rw [pre_cf c] at h
  have := sep_imp_l (P' := AB c.wsB 0 1) (fun _ y => mapsto_anyB (chunk := .Mbool) y) h
  exact conv1 (P := AB c.wsB 0 1) (fun _ y => y) (by acx) this

/-- `out + k`（`out` は一時変数で、ブロック `outB` の先頭を指す）。 -/
theorem lv_out {ge : CGenv} {E : Env} {le : TempEnv} {m : Mem} {c : Ctx} (k : Z)
    (hle : le.get _out = some (pz c.outB)) :
    EvalLvalue ge E le m (.Ederef (.Ebinop .Oadd (.Etempvar _out (tptr tuchar))
      (.Econst_int (Integers.Int.repr k) tint) (tptr tuchar)) tuchar) c.outB
      (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.mul (Integers.Ptrofs.repr (sizeof ge.genv_cenv tuchar))
        (Cop.ptrofsOfInt .Signed (Integers.Int.repr k)))) .Full :=
  EvalLvalue.Ederef _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _
    (EvalExpr.Etempvar _ _ _ hle) (EvalExpr.Econst_int _ _) (semAdd_ptr_int _ _ _ _ _ rfl))

/-! ## 規則 -/

/-- `id = a`（値は何かの `int`）。`l'` は `l` から `id` などを落とした並び。 -/
theorem set_int (ge fe f) (E : Env) (l l' : List (Ident × Val)) (H : HProp) (id : Ident) (a : Expr)
    (hsub : ∀ p ∈ l', p ∈ l) (hne : ∀ p ∈ l', p.1 ≠ id)
    (hev : ∀ le m, TempsHold l le → ∃ x, EvalExpr ge E le m a (.Vint x)) :
    Triple ge fe f (LocalSt E l H) (.Sset id a)
      (.only (fun e le hp => ∃ x, LocalSt E ((id, .Vint x) :: l') H e le hp)) := by
  refine Sep.triple_set ge fe f _ _ _ _ (fun e le hp m hP _ => ?_)
  obtain ⟨he, hT, hH⟩ := hP
  subst he
  obtain ⟨x, hx⟩ := hev le m hT
  exact ⟨_, hx, x, rfl, TempsHold_set hne (TempsHold_mono hsub hT), hH⟩

/-- `do { } while(0)`（`infof` を消したもの）。 -/
theorem nop (ge fe f) (P : Sep.Assn) (Ret : Val → HProp) :
    Triple ge fe f P (.Sloop .Sskip .Sbreak) (RR Ret P) :=
  post_to ge _ _ _ (once_loop ge _ _ _ _ _ (triple_skip ge _ _ _)) (fun _ _ _ h => h)

theorem nop_only (ge fe f) (P : Sep.Assn) :
    Triple ge fe f P (.Sloop .Sskip .Sbreak) (.only P) :=
  once_loop ge _ _ _ _ _ (triple_skip ge _ _ _)

/-- 局所変数の無い関数の return。 -/
theorem retE (ge fe f) (l : List (Ident × Val)) (H : HProp) (a : Expr) (v v' : Val)
    (Ret : Val → HProp) (Q : Sep.Assn)
    (hev : ∀ le m, TempsHold l le → EvalExpr ge emptyEnv le m a v)
    (hcast : ∀ m : Mem, Cop.semCast v (typeof a) f.fn_return m = some v')
    (hret : ∀ hp, H hp → Ret v' hp) :
    Triple ge fe f (LocalSt emptyEnv l H) (.Sreturn (some a)) (RR Ret Q) :=
  triple_conseq ge fe f (triple_return_local ge fe f l H a Ret v v' (fun le m _ hT _ _ => hev le m hT) hcast hret)
    (fun _ _ _ x => x) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim)
    (fun _ _ x => x)

/-! ## 一時変数の名前が D1 と D0 で違う文

`clightgen` は一時変数に番号を付ける。D1 は `Curl_rand` の戻り値に `t'1` を使うので、D0 とは番号が1つずれる
（`ulbuf` の読み出しは D1 が `t'5`・D0 が `t'4`、`contfragment` は `t'4`・`t'3` と `t'3`・`t'2`）。
そのため 1 番目と 4 番目の文は、一時変数の名前を引数にした文（D1 の文の字句から機械で作った）について示す。 -/

def stmt1 (tv : Ident) : Stmt :=
  (Stmt.Ssequence
        (Stmt.Sset tv
          (Expr.Efield
            (Expr.Efield
              (Expr.Ederef
                (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                (Ty.Tstruct _Curl_easy noattr)) _state
              (Ty.Tstruct _UrlState noattr)) _ulbuf (tptr tschar)))
        (Stmt.Sset _out
          (Expr.Ecast (Expr.Etempvar tv (tptr tschar)) (tptr tuchar))))

def stmt4 (t4 t3 : Ident) : Stmt :=
  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                (Expr.Ebinop Binop.Oand
                                  (Expr.Etempvar _flags tuint)
                                  (Expr.Ebinop Binop.Oshl
                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                    (Expr.Econst_int (Integers.Int.repr 2) tint)
                                    tint) tuint) tint)
              (Stmt.Ssequence
                (Stmt.Ssequence
                  (Stmt.Sset t4
                    (Expr.Efield
                      (Expr.Efield
                        (Expr.Ederef
                          (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                          (Ty.Tstruct _HTTP noattr)) _ws
                        (Ty.Tstruct _websocket noattr)) _contfragment tbool))
                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                      (Expr.Etempvar t4 tbool) tint)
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
                (Stmt.Sset t3
                  (Expr.Efield
                    (Expr.Efield
                      (Expr.Ederef
                        (Expr.Etempvar _ws (tptr (Ty.Tstruct _HTTP noattr)))
                        (Ty.Tstruct _HTTP noattr)) _ws
                      (Ty.Tstruct _websocket noattr)) _contfragment tbool))
                (Stmt.Sifthenelse (Expr.Etempvar t3 tbool)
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

/-! ## 本体の 0〜8 番目の文（D1 の文。D0 も同じ文） -/

abbrev BD1 : Stmt := DebBookworm2025_10148_d1.f_ws_packethead.fn_body

macro "unf" : tactic => `(tactic| (conv => arg 5; dsimp only [Deb2025_10148C.hdS, Deb2025_10148C.sp,
  DebBookworm2025_10148C.BD1, DebBookworm2025_10148_d1.f_ws_packethead]))

section
variable (ge : CGenv) (fe : EntryRel) (f : Function) (c : Ctx) (Ret : Val → HProp)

def S0 : Sep.Assn := LocalSt emptyEnv (Lk c) (preD c)
def S1 : Sep.Assn := LocalSt emptyEnv ((_ws, pz c.wsB) :: Lk c) (preD c)
def S2 : Sep.Assn := LocalSt emptyEnv (Lw c) (preD c)
def S3 : Sep.Assn := fun e le hp => ∃ fb, LocalSt emptyEnv (L2 c fb) (preD c) e le hp
def S4 : Sep.Assn := fun e le hp => ∃ fb op, LocalSt emptyEnv (L3 c fb op) (preD c) e le hp
def S5 : Sep.Assn := fun e le hp => ∃ fb, LocalSt emptyEnv (L2 c fb) (H5 c) e le hp
def S6 : Sep.Assn := LocalSt emptyEnv (Lw c) (H5 c)
def S7 : Sep.Assn := fun e le hp => ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10) ∧ LocalSt emptyEnv (L6 c k) (H5 c) e le hp

theorem s0 (hcenv : ge.genv_cenv = prog.prog_comp_env) :
    Triple ge fe f (S0 c) (hdS (sp 0 BD1)) (RR Ret (S1 c)) := by
  unf
  unfold S0 S1
  refine post_to ge _ _ _ (set2 ge _ _ _ _ _ _ws _ (pz c.wsB) (by lf) (fun le m hp hT hH hag => ?_))
    (fun _ _ _ h => h)
  refine EvalExpr.Elvalue _ _ _ .Full _
    (lv_fu (lv_fs (lv_fs (lv_data (hT.get (by lm))) rfl (hcenv ▸ co_easy) (hcenv ▸ off_req)) rfl
      (hcenv ▸ co_sr) (hcenv ▸ off_p)) rfl (hcenv ▸ co_u) (hcenv ▸ off_http))
    (DerefLoc.value .Mint64 _ rfl ?_)
  show Mem.load .Mint64 m c.dB 0 = _
  rw [pre_dcl] at hH
  exact ld_ws hH hag

theorem s1 (hcenv : ge.genv_cenv = prog.prog_comp_env) (tv : Ident)
    (hf1 : ∀ q ∈ (_ws, pz c.wsB) :: Lk c, q.1 ≠ tv) (hf2 : tv ≠ _out) :
    Triple ge fe f (S1 c) (stmt1 tv) (RR Ret (S2 c)) := by
  unfold stmt1 S1 S2
  refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv ((tv, pz c.outB) :: (_ws, pz c.wsB) :: Lk c) (preD c))
    _ _ _ ?_ ?_
  · refine set2 ge _ _ _ _ _ tv _ (pz c.outB) hf1 (fun le m hp hT hH hag => ?_)
    refine EvalExpr.Elvalue _ _ _ .Full _
      (lv_fs (lv_fs (lv_data (hT.get (by lm))) rfl (hcenv ▸ co_easy) (hcenv ▸ off_state)) rfl
        (hcenv ▸ co_us) (hcenv ▸ off_ulbuf))
      (DerefLoc.value .Mint64 _ rfl ?_)
    show Mem.load .Mint64 m c.dB 16 = _
    rw [pre_dcl] at hH
    exact ld_out hH hag
  · refine post_to ge _ _ _ (set2 ge _ _ _ _ _ _out _ (pz c.outB) (List.forall_mem_cons.mpr ⟨hf2, by lf⟩) (fun le m hp hT _ _ =>
      EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by lm))) rfl))
      (fun e le hp ⟨he, hT, hH⟩ => ⟨he, TempsHold_mono (by ls) hT, hH⟩)

theorem s2 : Triple ge fe f (S2 c) (hdS (sp 2 BD1)) (RR Ret (S3 c)) := by
  unf
  unfold S2 S3
  refine post_to ge _ _ _ (set_int ge _ _ _ _ (Lw c) _ _firstbyte _ (by ls) (by lf)
    (fun le m hT => ⟨_, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl⟩)) (fun _ _ _ h => h)

/-- `opcode = n; infof(...)`。 -/
theorem opb (fb n : Integers.Int) :
    Triple ge fe f (LocalSt emptyEnv (L2 c fb) (preD c))
      (.Ssequence (.Sset _opcode (.Ecast (.Econst_int n tint) tuchar)) (.Sloop .Sskip .Sbreak))
      (RR Ret (S4 c)) := by
  refine triple_seq_fwd ge _ _ _ (fun e le hp => ∃ op, LocalSt emptyEnv (L3 c fb op) (preD c) e le hp)
    _ _ _ ?_ ?_
  · exact set_int ge _ _ _ _ (L2 c fb) _ _opcode _ (by ls) (by lf)
      (fun le m hT => ⟨_, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl⟩)
  · exact post_to ge _ _ _ (nop_only ge _ _ _) (fun e le hp ⟨op, h⟩ => ⟨fb, op, h⟩)

/-- `flags & (1 << n)` は何かの真偽になる（`n` は数）。 -/
macro "cndT" hm:term : tactic => `(tactic| (
  exact ⟨Val.Vint _, _, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ ((‹TempsHold _ _›).get $hm))
      (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) (EvalExpr.Econst_int _ _) rfl) rfl, rfl⟩))

theorem s3 : Triple ge fe f (S3 c) (hdS (sp 3 BD1)) (RR Ret (S4 c)) := by
  unf
  refine triple_lift ge _ _ (fun fb => LocalSt emptyEnv (L2 c fb) (preD c)) _ _ _
    (fun e le hp h => h) (fun fb => ?_)
  have hm : (_flags, Val.Vint c.fl) ∈ L2 c fb := by lm
  refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT => by cndT hm) (opb ge fe f c Ret fb _) ?_
  refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT => by cndT hm) (opb ge fe f c Ret fb _) ?_
  refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT => by cndT hm) (opb ge fe f c Ret fb _) ?_
  refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT => by cndT hm) (opb ge fe f c Ret fb _) ?_
  exact opb ge fe f c Ret fb _

/-- `contfragment = v; infof(...)`（書いたあとは中身を問わない）。 -/
theorem cf_store (hcenv : ge.genv_cenv = prog.prog_comp_env) (fb n : Integers.Int) :
    Triple ge fe f (LocalSt emptyEnv (L2 c fb) (preD c))
      (.Ssequence (.Sassign (.Efield (.Efield (.Ederef (.Etempvar _ws (tptr httpT)) httpT) _ws wsT)
          _contfragment tbool) (.Econst_int n tint)) (.Sloop .Sskip .Sbreak))
      (.only (S5 c)) := by
  refine heap_imp ge _ _ _ _ _ (H5 c) _ _ (pre_H5 c) ?_
  refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (L2 c fb) (H5 c)) _ _ _ ?_ ?_
  · have e : H5 c = AB c.wsB 0 1 ∗ (AB c.outB 0 14 ∗ DCl c ∗ mkC c.wsB c.m0 ∗ AB c.wsB 8 4) := by acx
    rw [e]
    exact store_any ge _ _ _ _ _ _ _ .Mbool c.wsB (wsO 0) 0 rfl rfl rfl
      (fun le m hT => lv_wsf hcenv (hT.get (by lm)) off_cf)
      (fun le m hT => ⟨_, _, EvalExpr.Econst_int _ _, rfl⟩)
  · exact triple_conseq ge _ _ (nop_only ge _ _ _) (fun _ _ _ x => x) (fun e le hp h => ⟨fb, h⟩)
      (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)

/-- `firstbyte = …`（値は何かの `int`）のあと、`contfragment` を書かずに抜ける。 -/
theorem fb_only (l : List (Ident × Val)) (a : Expr) (hsub : ∀ p ∈ Lw c, p ∈ l)
    (hev : ∀ le m, TempsHold l le → ∃ x, EvalExpr ge emptyEnv le m a (.Vint x)) :
    Triple ge fe f (LocalSt emptyEnv l (preD c)) (.Sset _firstbyte a)
      (.only (fun e le hp => ∃ x, LocalSt emptyEnv (L2 c x) (preD c) e le hp)) :=
  set_int ge _ _ _ _ (Lw c) _ _firstbyte a hsub (by lf) hev

theorem s4 (hcenv : ge.genv_cenv = prog.prog_comp_env)
    (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one) (t4 t3 : Ident)
    (hf4 : ∀ fb op, ∀ q ∈ L3 c fb op, q.1 ≠ t4) (hf3 : ∀ fb op, ∀ q ∈ L3 c fb op, q.1 ≠ t3) :
    Triple ge fe f (S4 c) (stmt4 t4 t3) (RR Ret (S5 c)) := by
  unfold stmt4
  refine triple_lift ge _ _ (fun x : Integers.Int × Integers.Int => LocalSt emptyEnv (L3 c x.1 x.2) (preD c))
    _ _ _ (fun e le hp ⟨fb, op, h⟩ => ⟨(fb, op), h⟩) (fun ⟨fb, op⟩ => ?_)
  have hm : (_flags, Val.Vint c.fl) ∈ L3 c fb op := by lm
  have hcfv : ∀ (l : List (Ident × Val)) le m hp, TempsHold l le → (_ws, pz c.wsB) ∈ l → preD c hp →
      Heap.Agrees hp m →
      EvalExpr ge emptyEnv le m (.Efield (.Efield (.Ederef (.Etempvar _ws (tptr httpT)) httpT) _ws wsT)
        _contfragment tbool) (.Vint c.cf) := fun l le m hp hT hw hH hag =>
    EvalExpr.Elvalue _ _ _ .Full _ (lv_wsf hcenv (hT.get hw) off_cf)
      (DerefLoc.value .Mbool _ rfl (by show Mem.load .Mbool m c.wsB 0 = _; exact ld_cf hcf hH hag))
  refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT => ?_) ?_ ?_
  · exact ⟨Val.ofBool _, _, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _
      (EvalExpr.Etempvar _ _ _ (hT.get hm))
      (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) (EvalExpr.Econst_int _ _) rfl) rfl) rfl,
      boolVal_ofBool_tint _ _⟩
  · -- !(flags & CURLWS_CONT)
    refine triple_seq_fwd ge _ _ _ (fun e le hp => ∃ x, LocalSt emptyEnv (L2 c x) (preD c) e le hp)
      _ _ _ ?_ ?_
    · refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv ((t4, .Vint c.cf) :: L3 c fb op) (preD c))
        _ _ _ ?_ ?_
      · exact set2 ge _ _ _ _ _ t4 _ _ (hf4 fb op)
          (fun le m hp hT hH hag => hcfv _ le m hp hT (by lm) hH hag)
      · refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT =>
          ⟨Val.ofBool _, _, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by lm))) rfl,
            boolVal_ofBool_tint _ _⟩) ?_ ?_
        · exact fb_only ge fe f c _ _ (by ls) (fun le m hT => ⟨_, by evb⟩)
        · exact fb_only ge fe f c _ _ (by ls) (fun le m hT => ⟨_, by evb⟩)
    · refine triple_lift ge _ _ (fun x => LocalSt emptyEnv (L2 c x) (preD c)) _ _ _
        (fun e le hp h => h) (fun x => ?_)
      exact triple_conseq ge _ _ (cf_store ge fe f c hcenv x _) (fun _ _ _ y => y) (fun _ _ _ y => y)
        (fun _ _ _ y => y.elim) (fun _ _ _ y => y.elim) (fun _ _ y => y.elim)
  · -- (flags & CURLWS_CONT)
    refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv ((t3, .Vint c.cf) :: L3 c fb op) (preD c))
      _ _ _ ?_ ?_
    · exact set2 ge _ _ _ _ _ t3 _ _ (hf3 fb op)
        (fun le m hp hT hH hag => hcfv _ le m hp hT (by lm) hH hag)
    · refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT =>
        ⟨_, _, EvalExpr.Etempvar _ _ _ (hT.get (by lm)), rfl⟩) ?_ ?_
      · refine triple_seq_fwd ge _ _ _ (fun e le hp => ∃ x, LocalSt emptyEnv (L2 c x) (preD c) e le hp)
          _ _ _ (fb_only ge fe f c _ _ (by ls) (fun le m hT => ⟨_, by evb⟩)) ?_
        refine triple_lift ge _ _ (fun x => LocalSt emptyEnv (L2 c x) (preD c)) _ _ _
          (fun e le hp h => h) (fun x => ?_)
        refine post_to ge _ _ _ (nop_only ge _ _ _) (fun e le hp ⟨he, hT, hH⟩ => ⟨x, he, hT, pre_H5 c hp hH⟩)
      · refine triple_seq_fwd ge _ _ _ (fun e le hp => ∃ x, LocalSt emptyEnv (L2 c x) (preD c) e le hp)
          _ _ _ (fb_only ge fe f c _ _ (by ls) (fun le m hT => ⟨_, by evb⟩)) ?_
        refine triple_lift ge _ _ (fun x => LocalSt emptyEnv (L2 c x) (preD c)) _ _ _
          (fun e le hp h => h) (fun x => ?_)
        exact triple_conseq ge _ _ (cf_store ge fe f c hcenv x _) (fun _ _ _ y => y) (fun _ _ _ y => y)
          (fun _ _ _ y => y.elim) (fun _ _ _ y => y.elim) (fun _ _ y => y.elim)


/-- `out[k] = a2;`（`out` の 14 バイトの窓の中の位置 `k`。`k`・`r` は数で渡す）。 -/
macro "ostT" k:term "," r:term : tactic => `(tactic| (
  unfold DebBookworm2025_10148C.H5
  refine Deb2025_10148C.store_byte _ _ _ _ _ _ _ _ _ _ 0 $k $r rfl rfl
    (fun le m hT => DebBookworm2025_10148C.lv_out $k (hT.get (by lm))) ?hev
  case hev =>
    intro le m hT
    refine ⟨?v2, ?vn, ?e1, ?e2⟩
    case e1 => evb
    case e2 => rfl))

theorem s5 : Triple ge fe f (S5 c) (hdS (sp 5 BD1)) (RR Ret (S6 c)) := by
  unf
  refine triple_lift ge _ _ (fun fb => LocalSt emptyEnv (L2 c fb) (H5 c)) _ _ _
    (fun e le hp h => h) (fun fb => ?_)
  refine post_to ge _ _ _ (Q := LocalSt emptyEnv (L2 c fb) (H5 c)) ?_
    (fun e le hp ⟨he, hT, hH⟩ => ⟨he, TempsHold_mono (by ls) hT, hH⟩)
  ostT 0, 13

theorem s6 : Triple ge fe f (S6 c) (hdS (sp 6 BD1)) (RR Ret (S7 c)) := by
  unf
  unfold S6
  have hl : (_len, Val.Vlong c.len) ∈ Lw c := by lm
  refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT =>
    ⟨Val.ofBool _, _, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hl))
      (EvalExpr.Econst_int _ _) rfl, boolVal_ofBool_tint _ _⟩) ?_ ?_
  · refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 1, 12) ?_
    refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 2, 11) ?_
    refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 3, 10) ?_
    exact post_to ge _ _ _ (set2 ge _ _ _ _ _ _outi _ _ (by lf) (fun le m hp hT _ _ => EvalExpr.Econst_int _ _))
      (fun e le hp h => ⟨10, by decide, h⟩)
  · refine if_both ge _ _ _ _ _ _ _ _ _ (fun le m hT =>
      ⟨Val.ofBool _, _, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hl))
        (EvalExpr.Econst_int _ _) rfl, boolVal_ofBool_tint _ _⟩) ?_ ?_
    · refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 1, 12) ?_
      refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 2, 11) ?_
      refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 3, 10) ?_
      exact post_to ge _ _ _ (set2 ge _ _ _ _ _ _outi _ _ (by lf) (fun le m hp hT _ _ => EvalExpr.Econst_int _ _))
        (fun e le hp h => ⟨4, by decide, h⟩)
    · refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv (Lw c) (H5 c)) _ _ _ (by ostT 1, 12) ?_
      exact post_to ge _ _ _ (set2 ge _ _ _ _ _ _outi _ _ (by lf) (fun le m hp hT _ _ => EvalExpr.Econst_int _ _))
        (fun e le hp h => ⟨2, by decide, h⟩)

theorem s7 : Triple ge fe f (S7 c) (hdS (sp 7 BD1)) (RR Ret (S7 c)) := by
  unf
  exact nop ge fe f _ Ret

theorem s8 : Triple ge fe f (S7 c) (hdS (sp 8 BD1)) (RR Ret (S7 c)) := by
  unf
  exact nop ge fe f _ Ret

end

end DebBookworm2025_10148C
