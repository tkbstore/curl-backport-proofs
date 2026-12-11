/-
CVE-2024-2398 bookworm: 4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2024-2398.md`（証明の前にコミットした）。

- 構造体の配置 `Lay`（stream の構造体の名前 `sid` と、`req.p` の無名の構造体の名前 `pid` を引数にとる。U と D で同じ位置）
- 場面 S のメモリ（セルの並び `Deb2026_8927.Cells`）: 構造体の欄 `base`、配列 `arr`、記録のセル `marks`
- 外部関数の仕様（`freeMarkSpec`: 引数のブロック `b` の記録のセル `L b` に 0 を書く）
- 式の評価・文の規則・関数の入口と return（CVE-2023-28319 の `DebBookworm2023_28319Common` の形を、この関数の局所変数1つに合わせたもの）
-/
import GenDebBookworm2024_2398U1
import GenDebBookworm2024_2398U0
import GenDebBookworm2024_2398D1
import GenDebBookworm2024_2398D0
import DebBookworm2023_28319Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff foff_mk coOf ExtF callX callX_none if_T if_F nop_then ldK wvK cells_cons ev_lit
  nb_ptr0 bv_ptr0 nul)

set_option maxRecDepth 20000

namespace DebBookworm2024_2398C

abbrev P := Integers.Ptrofs
abbrev i (s : String) : Ident := identOfString s
abbrev Cell := Deb2026_8927.Cell

def fld (o : P) (d : Z) : P := Integers.Ptrofs.add o (Integers.Ptrofs.repr d)
def u (o : P) : Z := Integers.Ptrofs.unsigned o

theorem fld0 (o : P) : fld o 0 = o := ptrofs_add_zero o

/-! ## 構造体の配置 -/

structure Lay (ce : CompositeEnv) (sid pid : Ident) : Prop where
  f_hd : FOff ce (i "_101") (i "hd") 0
  h_sid : FOff ce (i "_99") (i "stream_id") 0
  h_type : FOff ce (i "_99") (i "type") 4
  e_req : FOff ce (i "Curl_easy") (i "req") 0
  r_p : FOff ce (i "SingleRequest") (i "p") 0
  p_http : FOff ce pid (i "http") 0
  s_ph : FOff ce sid (i "push_headers") 0
  s_used : FOff ce sid (i "push_headers_used") 8
  s_alloc : FOff ce sid (i "push_headers_alloc") 16

/-- U の `struct HTTP` の `h2_ctx`。 -/
def LayH (ce : CompositeEnv) : Prop := FOff ce (i "HTTP") (i "h2_ctx") 0

macro "lay_tac" : tactic => `(tactic| (constructor <;> (apply foff_mk <;> first | rfl | decide)))

set_option maxHeartbeats 2000000 in
theorem lay_u1 : Lay DebBookworm2024_2398_u1.prog.prog_comp_env (i "h2_stream_ctx") (i "_108") := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_u0 : Lay DebBookworm2024_2398_u0.prog.prog_comp_env (i "h2_stream_ctx") (i "_108") := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d1 : Lay DebBookworm2024_2398_d1.prog.prog_comp_env (i "HTTP") (i "_107") := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d0 : Lay DebBookworm2024_2398_d0.prog.prog_comp_env (i "HTTP") (i "_107") := by lay_tac
set_option maxHeartbeats 2000000 in
theorem layh_u1 : LayH DebBookworm2024_2398_u1.prog.prog_comp_env := by
  apply foff_mk <;> first | rfl | decide
set_option maxHeartbeats 2000000 in
theorem layh_u0 : LayH DebBookworm2024_2398_u0.prog.prog_comp_env := by
  apply foff_mk <;> first | rfl | decide

/-! ## 場面 S のメモリ -/

structure Ctx where
  sesB : Block   -- session（関数は nghttp2 に渡すだけ）
  sesO : P
  frB : Block    -- frame
  frO : P
  nmB : Block    -- name（strcmp に渡すだけ）
  nmO : P
  nl : Val       -- namelen
  vlp : Val      -- value
  vll : Val      -- valuelen
  fl : Val       -- flags
  up : Val       -- userp（cf）
  sid : Integers.Int
  dB : Block     -- data_s
  dO : P
  hB : Block     -- U: data_s->req.p.http（struct HTTP）。D では使わない
  hO : P
  sB : Block     -- stream
  sO : P
  aB : Block     -- 配列 A（stream->push_headers）
  n : Nat        -- push_headers_used = push_headers_alloc
  p : Nat → Block   -- A[k] の文字列のブロック
  L : Block → Block -- 記録のセルのブロック
  r : Integers.Int  -- strcmp の戻り値

def vn (k : Nat) : Val := .Vlong (Integers.Int64.repr (k : _root_.Int))
def aptr (c : Ctx) : Val := .Vptr c.aB Integers.Ptrofs.zero

/-- frame の2つの欄。 -/
abbrev frCells (c : Ctx) : List Cell :=
  [ ⟨.Mint32, c.frB, u (fld (fld c.frO 0) 0), .Vint c.sid⟩,
    ⟨.Mint8unsigned, c.frB, u (fld (fld c.frO 0) 4), .Vint (Integers.Int.repr 5)⟩ ]

/-- stream の3つの欄（`ph`・`used`・`alloc` は値）。 -/
abbrev stCells (c : Ctx) (ph us al : Val) : List Cell :=
  [ ⟨Mptr, c.sB, u c.sO, ph⟩, ⟨.Mint64, c.sB, u (fld c.sO 8), us⟩, ⟨.Mint64, c.sB, u (fld c.sO 16), al⟩ ]

/-- D: `data_s->req.p.http` が stream。 -/
abbrev hdD (c : Ctx) : List Cell := [⟨Mptr, c.dB, u c.dO, .Vptr c.sB c.sO⟩]
/-- U: `data_s->req.p.http` が `struct HTTP`、その `h2_ctx` が stream。 -/
abbrev hdU (c : Ctx) : List Cell :=
  [⟨Mptr, c.dB, u c.dO, .Vptr c.hB c.hO⟩, ⟨Mptr, c.hB, u c.hO, .Vptr c.sB c.sO⟩]

/-- 構造体の欄の並び（`hd` は U か D の欄）。 -/
abbrev base (c : Ctx) (hd : List Cell) (ph us al : Val) : List Cell := frCells c ++ hd ++ stCells c ph us al

/-- 配列 A の n 個の欄。 -/
def arr (c : Ctx) : List Cell := (List.range c.n).map (fun (k : Nat) => ⟨Mptr, c.aB, 8 * (k : _root_.Int), .Vptr (c.p k) Integers.Ptrofs.zero⟩)

def mk (c : Ctx) (b : Block) (v : Integers.Int) : Cell := ⟨.Mint32, c.L b, 0, .Vint v⟩

/-- 記録のセル: 文字列 k は `g k`、配列は `ga`。 -/
def marks (c : Ctx) (g : Nat → Integers.Int) (ga : Integers.Int) : List Cell :=
  (List.range c.n).map (fun k => mk c (c.p k) (g k)) ++ [mk c c.aB ga]

def one : Integers.Int := Integers.Int.repr 1
def zero : Integers.Int := Integers.Int.repr 0

/-! ## 外部関数の仕様 -/

/-- `Curl_cfree(p)`: `p` はあるブロック `b` の先頭。記録のセル `L b` を受け取り、0 を書いて返す。ほかの所有は変えない。 -/
def freeMarkSpec (L : Block → Block) (b : Block) : FunSpec where
  tyargs := [tptr tvoid]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr b Integers.Ptrofs.zero] ∧ ∃ x, mapsto .Mint32 .Freeable (L b) 0 x hp
  post := fun _ hp => mapsto .Mint32 .Freeable (L b) 0 (.Vint zero) hp
  measure := fun _ => 0

abbrev tEasy : Ty := tptr (Ty.Tstruct (i "Curl_easy") noattr)
abbrev tSes : Ty := tptr (Ty.Tstruct (i "nghttp2_session") noattr)
abbrev tFail2 : Ty := .Tfunction [tEasy, tptr tschar] tvoid cc_default
abbrev tGet : Ty := .Tfunction [tSes, tint] (tptr tvoid) cc_default
abbrev tCmp : Ty := .Tfunction [tptr tschar, tptr tschar] tint cc_default
abbrev tFree : Ty := .Tfunction [tptr tvoid] tvoid cc_default

/-- 場面 S の外部関数（4つとも同じ）と文字列定数の記号。 -/
structure XS (ge : CGenv) (c : Ctx) : Prop where
  get : ExtF ge "nghttp2_session_get_stream_user_data" tGet
    (fun _ : Unit => retSpec [tSes, tint] (tptr tvoid) (.Vptr c.dB c.dO))
  cmp : ExtF ge "strcmp" tCmp (fun _ : Unit => retSpec [tptr tschar, tptr tschar] tint (.Vint c.r))
  fail : ExtF ge "Curl_failf2" tFail2 (fun _ : Unit => retSpec [tEasy, tptr tschar] tvoid .Vundef)
  free : ExtF ge "Curl_cfree" tFree (fun b : Block => freeMarkSpec c.L b)
  lit2 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_2") = some b
  lit4 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_4") = some b
  hr : Integers.Int.eq c.r Integers.Int.zero = false

/-- 場面 S の数の前提。 -/
structure NS (c : Ctx) : Prop where
  big : 1000 < c.n
  fit : 8 * c.n < 18446744073709551616


/-! ## 所有から読む・有効なポインタ -/

/-- 2つ目の並び（配列 A の欄）のセルから読む。 -/
theorem ld2 {cs cs2 : List Cell} {K : HProp} {hp : Heap} {m : Mem} {x : Cell}
    (hH : (Cells .Freeable cs ∗ (Cells .Freeable cs2 ∗ K)) hp) (hag : Heap.Agrees hp m) (hmem : x ∈ cs2) :
    Mem.load x.chunk m x.b x.o = some (Val.loadResult x.chunk x.v) := by
  obtain ⟨h2, c2, a2⟩ := Case5C.sep_r hH hag
  obtain ⟨h3, c3, a3⟩ := Case5C.sep_l c2 a2
  exact cells_load (by decide) c3 a3 hmem

theorem wv2 {cs cs2 : List Cell} {K : HProp} {hp : Heap} {m : Mem} {x : Cell}
    (hH : (Cells .Freeable cs ∗ (Cells .Freeable cs2 ∗ K)) hp) (hag : Heap.Agrees hp m) (hmem : x ∈ cs2)
    (hsz : 0 < sizeChunkNat x.chunk) : Mem.weakValidPointer m x.b x.o = true := by
  obtain ⟨h2, c2, a2⟩ := Case5C.sep_r hH hag
  obtain ⟨h3, c3, a3⟩ := Case5C.sep_l c2 a2
  exact cells_weakValid (by decide) c3 a3 hmem hsz

theorem arr_mem (c : Ctx) (k : Nat) (hk : k < c.n) :
    (⟨Mptr, c.aB, 8 * (k : _root_.Int), .Vptr (c.p k) Integers.Ptrofs.zero⟩ : Cell) ∈ arr c := by
  unfold arr
  exact List.mem_map.mpr ⟨k, List.mem_range.mpr hk, rfl⟩

/-! ## 式の評価 -/

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

theorem ev_f1 {p sid f : Ident} {ty : Ty} {b : Block} {o : P} {d : Z} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (hoff : FOff ge.genv_cenv sid f d)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u (fld o d)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f ty) v := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact Deb2026_8927.eval_lv_load (Deb2026_8927.lv_f1 hle hco hf) hacc hload

theorem ev_f2 {p sid sid1 f1 f2 : Ident} {ty : Ty} {b : Block} {o : P} {d1 d2 : Z} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (ho1 : FOff ge.genv_cenv sid f1 d1) (ho2 : FOff ge.genv_cenv sid1 f2 d2)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u (fld (fld o d1) d2)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 ty) v := by
  obtain ⟨co, hco, hf⟩ := ho1
  obtain ⟨co1, hco1, hf1⟩ := ho2
  exact Deb2026_8927.eval_lv_load (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) hacc hload

theorem ev_f3 {p sid sid1 sid2 f1 f2 f3 : Ident} {ty : Ty} {b : Block} {o : P} {d1 d2 d3 : Z} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (ho1 : FOff ge.genv_cenv sid f1 d1) (ho2 : FOff ge.genv_cenv sid1 f2 d2)
    (ho3 : FOff ge.genv_cenv sid2 f3 d3)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u (fld (fld (fld o d1) d2) d3)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 (.Tstruct sid2 noattr)) f3 ty) v := by
  obtain ⟨co, hco, hf⟩ := ho1
  obtain ⟨co1, hco1, hf1⟩ := ho2
  obtain ⟨co2, hco2, hf2⟩ := ho3
  exact Deb2026_8927.eval_lv_load
    (EvalLvalue.Efield_struct _ f3 ty b _ sid2 co2 noattr d3 .Full
      (EvalExpr.Elvalue _ _ _ .Full _ (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) (DerefLoc.copy rfl)) rfl hco2 hf2)
    hacc hload

/-- `((struct HTTP *)t)->h2_ctx`（U の `H2_STREAM_CTX`）。 -/
theorem ev_fc {p sid f : Ident} {ty : Ty} {b : Block} {o : P} {d : Z} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (hoff : FOff ge.genv_cenv sid f d)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u (fld o d)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Ecast (.Etempvar p (tptr (.Tstruct sid noattr))) (tptr (.Tstruct sid noattr)))
        (.Tstruct sid noattr)) f ty) v := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact Deb2026_8927.eval_lv_load
    (EvalLvalue.Efield_struct _ f ty b o sid co noattr d .Full
      (EvalExpr.Elvalue _ b o .Full _
        (EvalLvalue.Ederef _ _ b o (EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar p _ _ hle) rfl))
        (DerefLoc.copy rfl)) rfl hco hf) hacc hload

theorem ev_f1z {p sid f : Ident} {ty : Ty} {b : Block} {o : P} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (hoff : FOff ge.genv_cenv sid f 0)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u o) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f ty) v :=
  ev_f1 hle hoff hacc (by rw [fld0]; exact hload)

theorem ev_f3z {p sid sid1 sid2 f1 f2 f3 : Ident} {ty : Ty} {b : Block} {o : P} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (ho1 : FOff ge.genv_cenv sid f1 0) (ho2 : FOff ge.genv_cenv sid1 f2 0)
    (ho3 : FOff ge.genv_cenv sid2 f3 0)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u o) = some v) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 (.Tstruct sid2 noattr)) f3 ty) v :=
  ev_f3 hle ho1 ho2 ho3 hacc (by rw [fld0, fld0, fld0]; exact hload)

theorem ev_fcz {p sid f : Ident} {ty : Ty} {b : Block} {o : P} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (hoff : FOff ge.genv_cenv sid f 0)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u o) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Ecast (.Etempvar p (tptr (.Tstruct sid noattr))) (tptr (.Tstruct sid noattr)))
        (.Tstruct sid noattr)) f ty) v :=
  ev_fc hle hoff hacc (by rw [fld0]; exact hload)

end ev

/-- 先頭の並びのセル（番地 `u o`）から、`(b, o)` が有効なポインタであること。 -/
theorem wvo {cs : List Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : P} {v : Val}
    (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, u o, v⟩ ∈ cs)
    (hsz : 0 < sizeChunkNat ch) : Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true :=
  wvK hH hag hmem hsz

/-- 配列 A の先頭は有効なポインタ（`n > 0`）。 -/
theorem wv_arr0 {c : Ctx} {cs : List Cell} {K : HProp} {hp : Heap} {m : Mem} (hn : 0 < c.n)
    (hH : (Cells .Freeable cs ∗ (Cells .Freeable (arr c) ∗ K)) hp) (hag : Heap.Agrees hp m) :
    Mem.weakValidPointer m c.aB (Integers.Ptrofs.unsigned Integers.Ptrofs.zero) = true := by
  have h := wv2 hH hag (arr_mem c 0 hn) (by show 0 < sizeChunkNat Mptr; decide)
  rw [ptrofs_unsigned_zero]
  simpa using h

/-! ## 値の計算 -/

theorem cast_ptr_bool {b : Block} {o : P} {t : Ty} {m : Mem}
    (hv : Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true) :
    Cop.semCast (.Vptr b o) (tptr t) tbool m = some (.Vint Integers.Int.one) := by
  simp only [Cop.semCast, hv]
  rfl

theorem notbool_int {r : Integers.Int} (hr : Integers.Int.eq r Integers.Int.zero = false) (m : Mem) :
    Cop.semUnaryOperation .Onotbool (.Vint r) tint m = some (Val.ofBool false) := by
  show (Cop.boolVal (.Vint r) tint m).map (fun b => Val.ofBool (!b)) = _
  rw [Deb2026_1965C.boolVal_int]
  simp [hr]

theorem bool_ofBool (x : Bool) (m : Mem) : Cop.boolVal (Val.ofBool x) tint m = some x := by
  cases x <;> rfl

theorem eq_ulong_self (x : Integers.Int64) (ce : CompositeEnv) (m : Mem) :
    Cop.semBinaryOperation ce .Oeq (.Vlong x) tulong (.Vlong x) tulong m = some (Val.ofBool true) := by
  have h : Cop.semBinaryOperation ce .Oeq (.Vlong x) tulong (.Vlong x) tulong m
      = some (Val.ofBool (Integers.Int64.cmpu .Ceq x x)) := rfl
  rw [h]
  simp [Integers.Int64.cmpu, Integers.MI.cmpu, Integers.MI.eq]

theorem gt_1000 (n : Nat) (hn : 1000 < n) (hn2 : n < 18446744073709551616) (ce : CompositeEnv) (m : Mem) :
    Cop.semBinaryOperation ce .Ogt (vn n) tulong (.Vint (Integers.Int.repr 1000)) tint m = some (Val.ofBool true) := by
  have h : Cop.semBinaryOperation ce .Ogt (vn n) tulong (.Vint (Integers.Int.repr 1000)) tint m
      = some (Val.ofBool (Integers.Int64.cmpu .Cgt (Integers.Int64.repr (n : _root_.Int))
          (Integers.Int64.repr (Integers.Int.signed (Integers.Int.repr 1000))))) := rfl
  have hs : Integers.Int.signed (Integers.Int.repr 1000) = ((1000 : Nat) : _root_.Int) := by decide
  rw [h, hs]
  have hl := u64_ltu 1000 n (by omega) hn2
  simp only [Integers.Int64.ltu] at hl
  simp only [Integers.Int64.cmpu, Integers.MI.cmpu, hl]
  simp [hn]

/-! ## 局所変数 buffer と return -/

def E (bb : Block) : Env := emptyEnv.set (i "buffer") (bb, tarray tschar 32)

def KL (bb : Block) : HProp := Case3C.Locs [(bb, 32)]

theorem E_none (bb : Block) (id : Ident) (h : id ≠ i "buffer") : (E bb).get id = none := by
  unfold E
  rw [CC.PTree.gso (i "buffer") id _ _ (Ne.symm h)]
  exact CC.PTree.gempty _

theorem blocks_E (ce : CompositeEnv) (bb : Block) : blocksOfEnv ce (E bb) = [(bb, 0, 32)] := by
  with_unfolding_all rfl

/-- `return -n;`（局所変数 buffer を解放する）。所有の残り `Hk` がそのまま戻り値の条件に渡る。 -/
theorem retNeg {ge fe f} (bb : Block) (l : List (Ident × Val)) (Hk : HProp) (n : Integers.Int) (R : Sep.ExitConds)
    (hcast : ∀ m, Cop.semCast (.Vint (Integers.Int.neg n)) tint f.fn_return m = some (.Vint (Integers.Int.neg n)))
    (hret : ∀ hp, Hk hp → R.ret (.Vint (Integers.Int.neg n)) hp) :
    Triple ge fe f (LocalSt (E bb) l (Hk ∗ KL bb))
      (.Sreturn (some (.Eunop .Oneg (.Econst_int n tint) tint))) R := by
  refine triple_conseq ge fe f
    (Case3C.ret_locs ge fe f (E bb) l Hk [(bb, 32)] _ (.Vint (Integers.Int.neg n)) _ R.ret
      (fun le m _ hT _ _ => EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl) hcast ?_ ?_ hret)
    (fun _ _ _ x => x) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
  · rw [blocks_E]
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    subst hx
    exact ⟨bb, 32, rfl, by simp⟩
  · rw [blocks_E]
    exact List.pairwise_singleton _ _

/-! ## 関数の仕様と入口 -/

abbrev tFrame : Ty := tptr (Ty.Tstruct (i "_101") noattr)

def args (c : Ctx) : List Val :=
  [.Vptr c.sesB c.sesO, .Vptr c.frB c.frO, .Vptr c.nmB c.nmO, c.nl, c.vlp, c.vll, c.fl, c.up]

/-- 入口の所有: 構造体の欄（`push_headers = A`、`used = alloc = n`）、配列 A の欄、記録のセル（すべて 1）。 -/
def preH (c : Ctx) (hd : List Cell) : HProp :=
  Cells .Freeable (base c hd (aptr c) (vn c.n) (vn c.n)) ∗
    (Cells .Freeable (arr c) ∗ Cells .Freeable (marks c (fun _ => one) one))

def ohSpec (c : Ctx) (hd : List Cell) (Post : Val → HProp) : FunSpec where
  tyargs := [tSes, tFrame, tptr tuchar, tulong, tptr tuchar, tulong, tuchar, tptr tvoid]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = args c ∧ preH c hd hp
  post := Post
  measure := fun _ => 0

/-- 関数の中の一時変数の初期値（引数）。 -/
def l0 (c : Ctx) : List (Ident × Val) :=
  [(i "session", .Vptr c.sesB c.sesO), (i "frame", .Vptr c.frB c.frO), (i "name", .Vptr c.nmB c.nmO),
   (i "namelen", c.nl), (i "value", c.vlp), (i "valuelen", c.vll), (i "flags", c.fl), (i "userp", c.up)]

theorem entry (ge : CGenv) (f : Function) (c : Ctx) (hd : List Cell) (Post : Val → HProp)
    (hvars : f.fn_vars = [(i "buffer", tarray tschar 32)])
    (hnp : listNorepet (varNames f.fn_params))
    (hbind : ∃ le, bindParameterTemps f.fn_params (args c) (createUndefTemps f.fn_temps) = some le ∧ TempsHold (l0 c) le)
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hsz : sizeof ge.genv_cenv (tarray tschar 32) = 32)
    (body : ∀ b, Triple ge (FunctionEntry2 ge) f
        (LocalSt (E b) (l0 c) (preH c hd ∗ KL b))
        f.fn_body { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Post })
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f) (ohSpec c hd Post) vs := by
  by_cases hvs : vs = args c
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  have hnv : listNorepet (varNames f.fn_vars) := by rw [hvars]; decide +kernel
  refine satisfies_internal ge (FunctionEntry2 ge) f _ _
    (fun e le hp => ∃ b : Block, LocalSt (E b) (l0 c) (preH c hd ∗ KL b) e le hp)
    (fun m hp hf hpre hd' hag => ?_) ?_
  rotate_left
  · apply Sep.triple_exists
    intro b
    exact body b
  let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv (tarray tschar 32))
  have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (E a1.2) a1.1 := by
    rw [hvars]
    exact .cons _ _ _ _ _ _ _ _ _ rfl (.nil _ _)
  obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv
    (by
      intro v hv
      rw [hvars] at hv
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
      subst hv
      rw [hsz]; decide)
    (Heap.union hp hf) hag
  have hL : Case3C.Locs [(a1.2, 32)] hl := by
    have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
    rw [hvars] at this
    simpa [Case3C.locsOf, E, hsz] using this
  obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
  obtain ⟨le, hle, hT⟩ := hbind
  refine ⟨E a1.2, le, a1.1, hl, FunctionEntry2.intro hnv hnp hdisj hav hle,
    Heap.disjoint_union_left.mpr ⟨hd', Heap.disjoint_comm dfh⟩, ?_, ?_⟩
  · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
    exact hagl
  · exact ⟨a1.2, rfl, hT, ⟨hp, hl, dph, rfl, hpre.2, hL⟩⟩

/-! ## 事後条件 -/

def ret521 : Val := .Vint (Integers.Int.neg (Integers.Int.repr 521))

/-- 所有の形（構造体の欄・配列 A・記録のセル・局所変数）。 -/
abbrev Hs (c : Ctx) (hd : List Cell) (ph us al : Val) (g : Nat → Integers.Int) (ga : Integers.Int) (bb : Block) : HProp :=
  Cells .Freeable (base c hd ph us al) ∗ (Cells .Freeable (arr c) ∗ (Cells .Freeable (marks c g ga) ∗ KL bb))

/-- P0 の事後条件: -521 を返し、`push_headers` は NULL、`used` は n のまま、記録のセルは文字列がすべて 1、配列は 0。 -/
def postLeak (c : Ctx) (hd : List Cell) : Val → HProp := fun v hp => v = ret521 ∧
  (Cells .Freeable (base c hd nul (vn c.n) (vn c.n)) ∗
    (Cells .Freeable (arr c) ∗ Cells .Freeable (marks c (fun _ => one) zero))) hp

/-- P1 の事後条件: -521 を返し、`push_headers` は NULL、`used` は 0、記録のセルはすべて 0。 -/
def postFixed (c : Ctx) (hd : List Cell) : Val → HProp := fun v hp => v = ret521 ∧
  (Cells .Freeable (base c hd nul (vn 0) (vn c.n)) ∗
    (Cells .Freeable (arr c) ∗ Cells .Freeable (marks c (fun _ => zero) zero))) hp

/-- 配列の記録のセルを `free` に渡す形に分ける。 -/
theorem marks_split (c : Ctx) (g : Nat → Integers.Int) (ga : Integers.Int) :
    Cells .Freeable (marks c g ga) =
      (cellP .Freeable (mk c c.aB ga) ∗ Cells .Freeable ((List.range c.n).map (fun k => mk c (c.p k) (g k)))) := by
  unfold marks
  rw [cells_middle, List.append_nil]

end DebBookworm2024_2398C

namespace DebBookworm2024_2398C
attribute [irreducible] fld u

/-! ## 戦術（衛生を切り、文脈の名前 `L`、評価の段の `hT`・`hH`・`hag` を使う） -/

syntax "ymem" : tactic
macro_rules
  | `(tactic| ymem) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; ymem)
    | (apply List.mem_append_left; ymem)
    | (apply List.mem_append_right; ymem))

set_option hygiene false in
macro "yoff" : tactic => `(tactic| first
  | exact L.f_hd | exact L.h_sid | exact L.h_type | exact L.e_req | exact L.r_p | exact L.p_http
  | exact L.s_ph | exact L.s_used | exact L.s_alloc | exact LH)

set_option hygiene false in
syntax "yev" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| yev) => `(tactic| first
    | exact EvalExpr.Econst_int _ _
    | exact EvalExpr.Econst_long _ _
    | (apply EvalExpr.Etempvar; apply hT.get; xget)
    | (apply ev_f3z
       · apply hT.get
         xget
       · yoff
       · yoff
       · yoff
       · rfl
       · apply ldK hH hag
         ymem)
    | (apply ev_f2
       · apply hT.get
         xget
       · yoff
       · yoff
       · rfl
       · apply ldK hH hag
         ymem)
    | (apply ev_fcz
       · apply hT.get
         xget
       · yoff
       · rfl
       · apply ldK hH hag
         ymem)
    | (apply ev_f1z
       · apply hT.get
         xget
       · yoff
       · rfl
       · apply ldK hH hag
         ymem)
    | (apply ev_f1
       · apply hT.get
         xget
       · yoff
       · rfl
       · apply ldK hH hag
         ymem)
    | (apply EvalExpr.Ecast (ty := tbool)
       · yev
       · exact cast_ptr_bool (wvo hH hag (by ymem) (by decide)))
    | (apply EvalExpr.Ecast
       · yev
       · rfl))

set_option hygiene false in
macro "ystep" : tactic => `(tactic| focus first
  | (apply triple_seq_fwd
     apply triple_set_local_fwd
     intro le m hp hT hH hag
     yev)
  | apply seq_cps
  | (apply simple_then
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       yev
     apply wp_of)
  | refine skip_then (wp_of ?_)
  | refine nop_then (wp_of ?_))

end DebBookworm2024_2398C
