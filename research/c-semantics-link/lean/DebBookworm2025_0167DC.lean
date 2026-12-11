/-
CVE-2025-0167 bookworm: D1・D0（curl-7_88_1 の系統）の `parsenetrc` に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2025-0167.md`（証明の前にコミットした）。

- 場面 S のメモリ: セルの並び（`*loginp`・`*passwordp`・記録のセル `G`・`FILE` のセル）と、局所変数 `netrcbuffer`（4096 バイト）
- 外部関数の仕様: `fopen`・`Curl_get_line`（1回目は中身 `default\n` を書く。2回目は NULL）・`Curl_strcasecompare`・`Curl_cfree`・`fclose`
- 式の評価の戦術 `zev`・文を進める戦術 `zstep`（CVE-2023-28319 の `xev`・`xstep` を、この関数の式に合わせたもの）
-/
import GenDebBookworm2025_0167D1
import GenDebBookworm2025_0167D0
import DebBookworm2023_28319Common
import DebBookworm2025_0167Tac
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK cells_cons nul
  assign_cellK)

set_option maxRecDepth 20000

namespace DebBookworm2025_0167C

abbrev P := Integers.Ptrofs
abbrev i (s : String) : Ident := identOfString s
abbrev Cell := Deb2026_8927.Cell
def u (o : P) : Z := Integers.Ptrofs.unsigned o

/-! ## 場面 S -/

structure Ctx where
  hB : Block     -- host（関数は strcasecompare に渡すだけ。場面の経路では渡さない）
  hO : P
  lB : Block     -- loginp
  lO : P
  pB : Block     -- passwordp
  pO : P
  nB : Block     -- netrcfile（fopen に渡すだけ）
  nO : P
  gB : Block     -- Curl_get_line の記録のセル（関数からは触れない）
  fB : Block     -- fopen が返す FILE（場面が所有するセル）
  cr : Val → Integers.Int   -- Curl_strcasecompare(a, tok) の戻り値（a ごと）

def vi (n : Z) : Val := .Vint (Integers.Int.repr n)

/-- 中身 `d e f a u l t \n \0`（7 番目は `\n`、字句を切るときに 0 を書く）。 -/
abbrev lineC (b : Block) (c7 : Z) : List Cell :=
  [⟨.Mint8signed, b, 0, vi 100⟩, ⟨.Mint8signed, b, 1, vi 101⟩, ⟨.Mint8signed, b, 2, vi 102⟩,
   ⟨.Mint8signed, b, 3, vi 97⟩, ⟨.Mint8signed, b, 4, vi 117⟩, ⟨.Mint8signed, b, 5, vi 108⟩,
   ⟨.Mint8signed, b, 6, vi 116⟩, ⟨.Mint8signed, b, 7, vi c7⟩, ⟨.Mint8signed, b, 8, vi 0⟩]

/-- 場面のセル（`*loginp`・`*passwordp` の値、`G` の値）。 -/
abbrev base (c : Ctx) (lv pv : Val) (g : Z) : List Cell :=
  [⟨Mptr, c.lB, u c.lO, lv⟩, ⟨Mptr, c.pB, u c.pO, pv⟩, ⟨.Mint32, c.gB, 0, vi g⟩, ⟨.Mint32, c.fB, 0, vi 0⟩]

def fptr (c : Ctx) : Val := .Vptr c.fB Integers.Ptrofs.zero
def bptr (b : Block) : Val := .Vptr b Integers.Ptrofs.zero

/-! ## 外部関数の仕様 -/

abbrev tFILE : Ty := tptr (Ty.Tstruct (i "_IO_FILE") noattr)
abbrev tFopen : Ty := .Tfunction [tptr tschar, tptr tschar] tFILE cc_default
abbrev tGetLine : Ty := .Tfunction [tptr tschar, tint, tFILE] (tptr tschar) cc_default
abbrev tCmp : Ty := .Tfunction [tptr tschar, tptr tschar] tint cc_default
abbrev tFree : Ty := .Tfunction [tptr tvoid] tvoid cc_default
abbrev tFclose : Ty := .Tfunction [tFILE] tint cc_default

/-- `Curl_get_line(buf, 4096, file)`。`first` のとき: 記録のセル `G` が 0 で、`buf` の 4096 バイトを受け取り、
    先頭9バイトに中身を書いて `buf` を返す（`G` は 1）。そうでないとき: `G` が 1 で、NULL を返す。 -/
def getLineSpec (c : Ctx) (a : Block × Bool) : FunSpec where
  tyargs := [tptr tschar, tint, tFILE]
  tyres := tptr tschar
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr a.1 (Integers.Ptrofs.repr 0), vi 4096, fptr c] ∧
    (if a.2 then (mapsto .Mint32 .Freeable c.gB 0 (vi 0) ∗ anyBytes .Freeable a.1 0 4096) hp
     else mapsto .Mint32 .Freeable c.gB 0 (vi 1) hp)
  post := fun v hp =>
    if a.2 then v = .Vptr a.1 (Integers.Ptrofs.repr 0) ∧
      (mapsto .Mint32 .Freeable c.gB 0 (vi 1) ∗ (Cells .Freeable (lineC a.1 10) ∗ anyBytes .Freeable a.1 9 4087)) hp
    else v = nul ∧ mapsto .Mint32 .Freeable c.gB 0 (vi 1) hp
  measure := fun _ => 0

/-- `Curl_strcasecompare(a, tok)`: 1つ目の引数 `a` で決まる値 `cr a` を返し、メモリを変えない。 -/
def cmpSpec (c : Ctx) (a : Val) : FunSpec where
  tyargs := [tptr tschar, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => (∃ t, vargs = [a, t]) ∧ emp hp
  post := fun v hp => v = .Vint (c.cr a) ∧ emp hp
  measure := fun _ => 0

/-- 場面 S の外部関数（D1・D0 で同じ）と文字列定数の記号。 -/
structure XD (ge : CGenv) (c : Ctx) : Prop where
  fopen : ExtF ge "fopen" tFopen (fun _ : Unit => retSpec [tptr tschar, tptr tschar] tFILE (fptr c))
  getl : ExtF ge "Curl_get_line" tGetLine (getLineSpec c)
  cmp : ExtF ge "Curl_strcasecompare" tCmp (cmpSpec c)
  free : ExtF ge "Curl_cfree" tFree (fun _ : Unit => retSpec [tptr tvoid] tvoid .Vundef)
  fclose : ExtF ge "fclose" tFclose (fun _ : Unit => retSpec [tFILE] tint (vi 0))
  lit1 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_1") = some b
  lit4 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_4") = some b ∧ c.cr (bptr b) = Integers.Int.repr 0
  lit5 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_5") = some b ∧ c.cr (bptr b) = Integers.Int.repr 1
  lit6 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_6") = some b ∧ c.cr (bptr b) = Integers.Int.repr 0

/-! ## 局所変数 netrcbuffer -/

def E (bb : Block) : Env := emptyEnv.set (i "netrcbuffer") (bb, tarray tschar 4096)

def KL (bb : Block) : HProp := Case3C.Locs [(bb, 4096)]

theorem E_none (bb : Block) (id : Ident) (h : id ≠ i "netrcbuffer") : (E bb).get id = none := by
  unfold E
  rw [CC.PTree.gso (i "netrcbuffer") id _ _ (Ne.symm h)]
  exact CC.PTree.gempty _

theorem E_get (bb : Block) : (E bb).get (i "netrcbuffer") = some (bb, tarray tschar 4096) := by
  unfold E
  exact CC.PTree.gss _ _ _

theorem blocks_E (ce : CompositeEnv) (bb : Block) : blocksOfEnv ce (E bb) = [(bb, 0, 4096)] := by
  with_unfolding_all rfl

theorem KL_eq (bb : Block) : KL bb = (anyBytes .Freeable bb 0 4096 ∗ emp) := rfl

/-! ## 式の評価 -/

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

/-- `*t`（`char` を1つ読む）。`hu` は具体的な `k` で `decide` が閉じる。 -/
theorem ev_byte {t : Ident} {b : Block} {k : Z} {v : Val} (hle : le.get t = some (.Vptr b (Integers.Ptrofs.repr k)))
    (hu : Integers.Ptrofs.unsigned (Integers.Ptrofs.repr k) = k) (hload : Mem.load .Mint8signed m b k = some v) :
    EvalExpr ge e le m (.Ederef (.Etempvar t (tptr tschar)) tschar) v :=
  Deb2026_8927.eval_lv_load (EvalLvalue.Ederef _ _ b _ (EvalExpr.Etempvar _ _ _ hle)) rfl
    (by rw [hu]; exact hload)

/-- `t + 1`（`char *`）。`hr` は具体的な `k` で `decide` が閉じる。 -/
theorem ev_inc {t : Ident} {b : Block} {k : Z} (hle : le.get t = some (.Vptr b (Integers.Ptrofs.repr k)))
    (hr : Integers.Ptrofs.add (Integers.Ptrofs.repr k)
      (Integers.Ptrofs.mul (Integers.Ptrofs.repr 1) (Cop.ptrofsOfInt .Signed (Integers.Int.repr 1)))
      = Integers.Ptrofs.repr (k + 1)) :
    EvalExpr ge e le m (.Ebinop .Oadd (.Etempvar t (tptr tschar)) (.Econst_int (Integers.Int.repr 1) tint) (tptr tschar))
      (.Vptr b (Integers.Ptrofs.repr (k + 1))) := by
  refine EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ hle) (EvalExpr.Econst_int _ _) ?_
  rw [semAdd_ptr_int _ m b _ _ rfl, ← hr]
  rfl

/-- 配列 `netrcbuffer` の値は、その先頭のポインタ（`repr 0` の形で返す）。 -/
theorem ev_arr {bb : Block} (hget : e.get (i "netrcbuffer") = some (bb, tarray tschar 4096)) :
    EvalExpr ge e le m (.Evar (i "netrcbuffer") (tarray tschar 4096)) (.Vptr bb (Integers.Ptrofs.repr 0)) :=
  EvalExpr.Elvalue _ bb Integers.Ptrofs.zero .Full _ (eval_var_local hget) (DerefLoc.reference rfl)

/-- `*p`（`char **` から `char *` を読む）。 -/
theorem ev_derefp {t : Ident} {b : Block} {o : P} {v : Val} (hle : le.get t = some (.Vptr b o))
    (hload : Mem.load Mptr m b (u o) = some v) :
    EvalExpr ge e le m (.Ederef (.Etempvar t (tptr (tptr tschar))) (tptr tschar)) v :=
  Deb2026_8927.eval_lv_load (EvalLvalue.Ederef _ _ b _ (EvalExpr.Etempvar _ _ _ hle)) rfl hload

theorem ev_sizeof (ty1 ty : Ty) : EvalExpr ge e le m (.Esizeof ty1 ty) (.Vlong (Integers.Int64.repr (sizeof ge.genv_cenv ty1))) :=
  EvalExpr.Esizeof ty1 ty

theorem ev_lit {id : Ident} {n : Z} {b : Block} (hloc : e.get id = none)
    (hs : Genv.findSymbol ge.genv_genv id = some b) :
    EvalExpr ge e le m (.Evar id (tarray tschar n)) (bptr b) :=
  DebBookworm2023_28319C.ev_lit hloc hs

end ev

/-! ## 値の計算 -/

theorem bv_byte {b : Block} {k : Z} {m : Mem} (hu : Integers.Ptrofs.unsigned (Integers.Ptrofs.repr k) = k)
    (hv : Mem.weakValidPointer m b k = true) :
    Cop.boolVal (.Vptr b (Integers.Ptrofs.repr k)) (tptr tschar) m = some true :=
  Deb2026_8927.boolVal_vptr (by rw [hu]; exact hv)

theorem cast_ptr_bool {b : Block} {o : P} {t : Ty} {m : Mem}
    (hv : Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true) :
    Cop.semCast (.Vptr b o) (tptr t) tbool m = some (.Vint Integers.Int.one) := by
  simp only [Cop.semCast, hv]
  rfl

theorem bool_ofBool (x : Bool) (m : Mem) : Cop.boolVal (Val.ofBool x) tint m = some x := by
  cases x <;> rfl

/-! ## 関数の仕様と入口 -/

abbrev tPP : Ty := tptr (tptr tschar)

def args (c : Ctx) : List Val := [.Vptr c.hB c.hO, .Vptr c.lB c.lO, .Vptr c.pB c.pO, .Vptr c.nB c.nO]

/-- 入口の所有: `*loginp = NULL`・`*passwordp = NULL`・`G = 0`・FILE のセル。 -/
def preH (c : Ctx) : HProp := Cells .Freeable (base c nul nul 0)

/-- 事後条件: 戻り値は `r`、`*loginp`・`*passwordp` は NULL（ほかの所有は問わない）。 -/
def post (c : Ctx) (r : Z) : Val → HProp := fun v hp => v = vi r ∧
  (Cells .Freeable [⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩] ∗ (fun _ => True)) hp

def pnSpec (c : Ctx) (Post : Val → HProp) : FunSpec where
  tyargs := [tptr tschar, tPP, tPP, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = args c ∧ preH c hp
  post := Post
  measure := fun _ => 0

def l0 (c : Ctx) : List (Ident × Val) :=
  [(i "host", .Vptr c.hB c.hO), (i "loginp", .Vptr c.lB c.lO), (i "passwordp", .Vptr c.pB c.pO),
   (i "netrcfile", .Vptr c.nB c.nO)]

theorem entry (ge : CGenv) (f : Function) (c : Ctx) (Post : Val → HProp)
    (hvars : f.fn_vars = [(i "netrcbuffer", tarray tschar 4096)])
    (hnp : listNorepet (varNames f.fn_params))
    (hbind : ∃ le, bindParameterTemps f.fn_params (args c) (createUndefTemps f.fn_temps) = some le ∧ TempsHold (l0 c) le)
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hsz : sizeof ge.genv_cenv (tarray tschar 4096) = 4096)
    (body : ∀ b, Triple ge (FunctionEntry2 ge) f
        (LocalSt (E b) (l0 c) (preH c ∗ KL b))
        f.fn_body { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Post })
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f) (pnSpec c Post) vs := by
  by_cases hvs : vs = args c
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  have hnv : listNorepet (varNames f.fn_vars) := by rw [hvars]; decide +kernel
  refine satisfies_internal ge (FunctionEntry2 ge) f _ _
    (fun e le hp => ∃ b : Block, LocalSt (E b) (l0 c) (preH c ∗ KL b) e le hp)
    (fun m hp hf hpre hd' hag => ?_) ?_
  rotate_left
  · apply Sep.triple_exists
    intro b
    exact body b
  let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv (tarray tschar 4096))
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
  have hL : Case3C.Locs [(a1.2, 4096)] hl := by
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

/-! ## 呼び出し -/

/-- 所有を受け渡さず、値 `r` を返す呼び出し（戻り値を一時変数に入れる）。 -/
theorem callP {α : Sort _} {ge f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val) (r : Val)
    (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, emp h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → (⌜v = r⌝ : HProp) h) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E0 l H) (.Scall (some id) (.Evar (i name) ty) al)
      (.only (LocalSt E0 (setLocal l id r) H)) := by
  have h := callX (f := f) X a rfl id al E0 l emp H vargs (fun v => (⌜v = r⌝ : HProp)) hty hloc hargs hpre hpost
  rw [emp_sep_eq] at h
  refine triple_conseq _ _ _ h (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  rintro e le hp ⟨v, he, hT, hH⟩
  obtain ⟨hv, hH'⟩ := pure_sep_elim hH
  subst hv
  exact ⟨he, hT, hH'⟩

/-! ## Curl_get_line の呼び出し -/

abbrev glArgs : List Expr :=
  [.Evar (i "netrcbuffer") (tarray tschar 4096), .Etempvar (i "netrcbuffsize") tint, .Etempvar (i "file") tFILE]

theorem gl_args {ge : CGenv} {bb : Block} {c : Ctx} {l : List (Ident × Val)} {vs : Val}
    (hvs : vs = vi 4096) (hs : (i "netrcbuffsize", vs) ∈ l) (hf : (i "file", fptr c) ∈ l) :
    ∀ le m, TempsHold l le → EvalExprlist ge (E bb) le m glArgs [tptr tschar, tint, tFILE]
      [.Vptr bb (Integers.Ptrofs.repr 0), vi 4096, fptr c] := by
  intro le m hT
  subst hvs
  exact EvalExprlist.cons _ _ _ _ _ _ _ (ev_arr (E_get bb)) rfl
    (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hs)) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hf)) rfl EvalExprlist.nil))

/-- 1回目: 中身を書いて `netrcbuffer` を返す。 -/
theorem call_gl1 {ge : CGenv} {f : Function} (c : Ctx) (X : XD ge c) (bb : Block) (l : List (Ident × Val))
    (id : Ident) (vs : Val) (hvs : vs = vi 4096) (hs : (i "netrcbuffsize", vs) ∈ l) (hf : (i "file", fptr c) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt (E bb) l (Cells .Freeable (base c nul nul 0) ∗ KL bb))
      (.Scall (some id) (.Evar (i "Curl_get_line") tGetLine) glArgs)
      (.only (LocalSt (E bb) (setLocal l id (.Vptr bb (Integers.Ptrofs.repr 0)))
        (Cells .Freeable (base c nul nul 1 ++ lineC bb 10) ∗ anyBytes .Freeable bb 9 4087))) := by
  let Hk : HProp := Cells .Freeable [⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩, ⟨.Mint32, c.fB, 0, vi 0⟩]
  have e0 : (Cells .Freeable (base c nul nul 0) ∗ KL bb) =
      ((mapsto .Mint32 .Freeable c.gB 0 (vi 0) ∗ anyBytes .Freeable bb 0 4096) ∗ Hk) := by
    simp only [Hk, base, Cells, List.map, sepList, cellP, KL, Case3C.Locs, sep_emp_eq]
    ac_rfl
  rw [e0]
  have h := callX (f := f) X.getl (bb, true) rfl id glArgs (E bb) l _ Hk _
    (fun v => (⌜v = .Vptr bb (Integers.Ptrofs.repr 0)⌝ : HProp) ∗ (mapsto .Mint32 .Freeable c.gB 0 (vi 1) ∗
      (Cells .Freeable (lineC bb 10) ∗ anyBytes .Freeable bb 9 4087)))
    rfl (E_none bb _ (by decide +kernel)) (gl_args hvs hs hf)
    (fun h hh => ⟨rfl, by simpa [getLineSpec] using hh⟩)
    (fun v h hh => by
      simp only [getLineSpec, if_true] at hh
      exact pure_sep_intro hh.1 hh.2 |> fun x => by rw [pure_true_sep_eq hh.1]; exact hh.2)
  refine triple_conseq _ _ _ h (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  rintro e le hp ⟨v, he, hT, hH⟩
  rw [sep_assoc_eq] at hH
  obtain ⟨hv, hH'⟩ := pure_sep_elim hH
  subst hv
  refine ⟨he, hT, ?_⟩
  have e1 : ((mapsto .Mint32 .Freeable c.gB 0 (vi 1) ∗ (Cells .Freeable (lineC bb 10) ∗ anyBytes .Freeable bb 9 4087)) ∗ Hk)
      = (Cells .Freeable (base c nul nul 1 ++ lineC bb 10) ∗ anyBytes .Freeable bb 9 4087) := by
    simp only [Hk, base, lineC, Cells, List.map, List.cons_append, List.nil_append, sepList, cellP, sep_emp_eq]
    ac_rfl
  rw [← e1]; exact hH'

/-- 2回目: NULL を返す。 -/
theorem call_gl2 {ge : CGenv} {f : Function} (c : Ctx) (X : XD ge c) (bb : Block) (l : List (Ident × Val))
    (id : Ident) (vs : Val) (c7 : Z) (hvs : vs = vi 4096) (hs : (i "netrcbuffsize", vs) ∈ l) (hf : (i "file", fptr c) ∈ l) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ anyBytes .Freeable bb 9 4087))
      (.Scall (some id) (.Evar (i "Curl_get_line") tGetLine) glArgs)
      (.only (LocalSt (E bb) (setLocal l id nul)
        (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ anyBytes .Freeable bb 9 4087))) := by
  let Hk : HProp := Cells .Freeable ([⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩, ⟨.Mint32, c.fB, 0, vi 0⟩]
    ++ lineC bb c7) ∗ anyBytes .Freeable bb 9 4087
  have e0 : (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ anyBytes .Freeable bb 9 4087) =
      (mapsto .Mint32 .Freeable c.gB 0 (vi 1) ∗ Hk) := by
    simp only [Hk, base, lineC, Cells, List.map, List.cons_append, List.nil_append, sepList, cellP, sep_emp_eq]
    ac_rfl
  rw [e0]
  have h := callX (f := f) X.getl (bb, false) rfl id glArgs (E bb) l _ Hk _
    (fun v => (⌜v = nul⌝ : HProp) ∗ mapsto .Mint32 .Freeable c.gB 0 (vi 1))
    rfl (E_none bb _ (by decide +kernel)) (gl_args hvs hs hf)
    (fun h hh => ⟨rfl, by simpa [getLineSpec] using hh⟩)
    (fun v h hh => by
      simp only [getLineSpec] at hh
      rw [pure_true_sep_eq hh.1]; exact hh.2)
  refine triple_conseq _ _ _ h (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  rintro e le hp ⟨v, he, hT, hH⟩
  rw [sep_assoc_eq] at hH
  obtain ⟨hv, hH'⟩ := pure_sep_elim hH
  subst hv
  exact ⟨he, hT, hH'⟩

/-! ## そのほかの呼び出しと代入 -/

theorem call_cmp {ge : CGenv} {f : Function} (c : Ctx) (X : XD ge c) (a : Val) (r : Integers.Int) (hr : c.cr a = r)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hloc : E0.get (i "Curl_strcasecompare") = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al [tptr tschar, tptr tschar] vargs)
    (hv : ∃ t, vargs = [a, t]) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E0 l H) (.Scall (some id) (.Evar (i "Curl_strcasecompare") tCmp) al)
      (.only (LocalSt E0 (setLocal l id (.Vint r)) H)) :=
  callP X.cmp a id al E0 l H vargs (.Vint r) rfl hloc hargs (fun _ hh => ⟨hv, hh⟩)
    (fun _ _ hh => ⟨hr ▸ hh.1, hh.2⟩)

theorem call_fclose {ge : CGenv} {f : Function} (c : Ctx) (X : XD ge c) (E0 : Env) (l : List (Ident × Val)) (H : HProp)
    (hloc : E0.get (i "fclose") = none) (hf : (i "file", fptr c) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E0 l H)
      (.Scall none (.Evar (i "fclose") tFclose) [.Etempvar (i "file") tFILE]) (.only (LocalSt E0 l H)) := by
  have h := callX_none (f := f) X.fclose () rfl [.Etempvar (i "file") tFILE] E0 l emp H emp [fptr c] rfl hloc
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hf)) rfl EvalExprlist.nil)
    (fun _ hh => hh) (fun _ _ hh => hh.2)
  rw [emp_sep_eq] at h
  exact h

/-- `*tok_end = 0;`（7 番目の `\n` を 0 にする）。 -/
theorem asg_zero7 {ge : CGenv} {f : Function} (c : Ctx) (bb : Block) (l : List (Ident × Val)) (A : HProp) (o : P)
    (hl : (i "tok_end", .Vptr bb o) ∈ l) (hu : Integers.Ptrofs.unsigned o = 7) :
    Triple ge (FunctionEntry2 ge) f (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb 10) ∗ A))
      (.Sassign (.Ederef (.Etempvar (i "tok_end") (tptr tschar)) tschar) (.Econst_int (Integers.Int.repr 0) tint))
      (.only (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb 0) ∗ A))) :=
  assign_cellK ge _ f (E bb) l A _ _
    (base c nul nul 1 ++ [⟨.Mint8signed, bb, 0, vi 100⟩, ⟨.Mint8signed, bb, 1, vi 101⟩, ⟨.Mint8signed, bb, 2, vi 102⟩,
      ⟨.Mint8signed, bb, 3, vi 97⟩, ⟨.Mint8signed, bb, 4, vi 117⟩, ⟨.Mint8signed, bb, 5, vi 108⟩,
      ⟨.Mint8signed, bb, 6, vi 116⟩])
    [⟨.Mint8signed, bb, 8, vi 0⟩] ⟨.Mint8signed, bb, 7, vi 10⟩ _ _ o (vi 0) rfl rfl rfl hu.symm
    (fun le m hT => EvalLvalue.Ederef _ _ bb o (EvalExpr.Etempvar _ _ _ (hT.get hl)))
    (fun le m hT => ⟨_, EvalExpr.Econst_int _ _, rfl⟩)

/-- `*loginp = login;`（`login` は NULL。セルの値は変わらない）。 -/
theorem asg_login {ge : CGenv} {f : Function} (c : Ctx) (bb : Block) (l : List (Ident × Val)) (A : HProp) (c7 : Z) (v : Val)
    (ht : (i "loginp", .Vptr c.lB c.lO) ∈ l) (hs : (i "login", v) ∈ l)
    (hv : ∀ m, Cop.semCast v (tptr tschar) (tptr tschar) m = some nul) :
    Triple ge (FunctionEntry2 ge) f (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ A))
      (.Sassign (.Ederef (.Etempvar (i "loginp") tPP) (tptr tschar)) (.Etempvar (i "login") (tptr tschar)))
      (.only (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ A))) :=
  assign_cellK ge _ f (E bb) l A _ _ [] ([⟨Mptr, c.pB, u c.pO, nul⟩, ⟨.Mint32, c.gB, 0, vi 1⟩, ⟨.Mint32, c.fB, 0, vi 0⟩]
      ++ lineC bb c7) ⟨Mptr, c.lB, u c.lO, nul⟩ _ _ c.lO nul rfl rfl rfl rfl
    (fun le m hT => EvalLvalue.Ederef _ _ c.lB c.lO (EvalExpr.Etempvar _ _ _ (hT.get ht)))
    (fun le m hT => ⟨v, EvalExpr.Etempvar _ _ _ (hT.get hs), hv m⟩)

/-- `*passwordp = password;`（`password` は NULL）。 -/
theorem asg_password {ge : CGenv} {f : Function} (c : Ctx) (bb : Block) (l : List (Ident × Val)) (A : HProp) (c7 : Z) (v : Val)
    (ht : (i "passwordp", .Vptr c.pB c.pO) ∈ l) (hs : (i "password", v) ∈ l)
    (hv : ∀ m, Cop.semCast v (tptr tschar) (tptr tschar) m = some nul) :
    Triple ge (FunctionEntry2 ge) f (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ A))
      (.Sassign (.Ederef (.Etempvar (i "passwordp") tPP) (tptr tschar)) (.Etempvar (i "password") (tptr tschar)))
      (.only (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ A))) :=
  assign_cellK ge _ f (E bb) l A _ _ [⟨Mptr, c.lB, u c.lO, nul⟩] ([⟨.Mint32, c.gB, 0, vi 1⟩, ⟨.Mint32, c.fB, 0, vi 0⟩]
      ++ lineC bb c7) ⟨Mptr, c.pB, u c.pO, nul⟩ _ _ c.pO nul rfl rfl rfl rfl
    (fun le m hT => EvalLvalue.Ederef _ _ c.pB c.pO (EvalExpr.Etempvar _ _ _ (hT.get ht)))
    (fun le m hT => ⟨v, EvalExpr.Etempvar _ _ _ (hT.get hs), hv m⟩)

/-! ## 局所変数 netrcbuffer を戻す -/

theorem cell8_any (b : Block) (k : Z) (x : Z) (h : Heap)
    (hc : cellP .Freeable (⟨.Mint8signed, b, k, vi x⟩ : Cell) h) : anyBytes .Freeable b k 1 h := by
  unfold cellP at hc
  rw [mapsto_eq_bytes (by show k % 1 = 0; exact Int.emod_one k)] at hc
  exact anyBytes_of_bytesPtsTo hc

theorem any_cons (b : Block) (k k' : Z) (n : Nat) (hk : k' = k + 1) :
    (anyBytes .Freeable b k 1 ∗ anyBytes .Freeable b k' n) = anyBytes .Freeable b k (1 + n) := by
  rw [anyBytes_split]
  subst hk
  rfl

theorem step_any (b : Block) (k k' x : Z) (n : Nat) (hk : k' = k + 1) (Q : HProp)
    (hQ : ∀ h, Q h → anyBytes .Freeable b k' n h) :
    ∀ h, (cellP .Freeable (⟨.Mint8signed, b, k, vi x⟩ : Cell) ∗ Q) h → anyBytes .Freeable b k (1 + n) h := by
  intro h hh
  rw [← any_cons b k k' n hk]
  obtain ⟨h1, h2, hd, rfl, h1c, h2q⟩ := hh
  exact ⟨h1, h2, hd, rfl, cell8_any b k x h1 h1c, hQ h2 h2q⟩

/-- 中身の9つのセルと残りの 4087 バイトから、局所変数の 4096 バイトに戻す。 -/
theorem lineC_any (b : Block) (c7 : Z) (h : Heap)
    (hh : (Cells .Freeable (lineC b c7) ∗ anyBytes .Freeable b 9 4087) h) : anyBytes .Freeable b 0 4096 h := by
  have e : (Cells .Freeable (lineC b c7) ∗ anyBytes .Freeable b 9 4087) =
      (cellP .Freeable ⟨.Mint8signed, b, 0, vi 100⟩ ∗ (cellP .Freeable ⟨.Mint8signed, b, 1, vi 101⟩ ∗
      (cellP .Freeable ⟨.Mint8signed, b, 2, vi 102⟩ ∗ (cellP .Freeable ⟨.Mint8signed, b, 3, vi 97⟩ ∗
      (cellP .Freeable ⟨.Mint8signed, b, 4, vi 117⟩ ∗ (cellP .Freeable ⟨.Mint8signed, b, 5, vi 108⟩ ∗
      (cellP .Freeable ⟨.Mint8signed, b, 6, vi 116⟩ ∗ (cellP .Freeable ⟨.Mint8signed, b, 7, vi c7⟩ ∗
      (cellP .Freeable ⟨.Mint8signed, b, 8, vi 0⟩ ∗ anyBytes .Freeable b 9 4087))))))))) := by
    simp only [lineC, Cells, List.map, sepList, sep_emp_eq, sep_assoc_eq]
  rw [e] at hh
  exact step_any b 0 1 100 _ rfl _ (step_any b 1 2 101 _ rfl _ (step_any b 2 3 102 _ rfl _
    (step_any b 3 4 97 _ rfl _ (step_any b 4 5 117 _ rfl _ (step_any b 5 6 108 _ rfl _
    (step_any b 6 7 116 _ rfl _ (step_any b 7 8 c7 _ rfl _ (step_any b 8 9 0 4087 rfl _
    (fun _ x => x))))))))) h hh

theorem cells_append (pm : Permission) (l1 l2 : List Cell) :
    Cells pm (l1 ++ l2) = (Cells pm l1 ∗ Cells pm l2) := by
  induction l1 with
  | nil => exact (emp_sep_eq _).symm
  | cons x xs ih =>
      show (cellP pm x ∗ Cells pm (xs ++ l2)) = ((cellP pm x ∗ Cells pm xs) ∗ Cells pm l2)
      rw [ih, sep_assoc_eq]

theorem post_of_base (c : Ctx) (g r : Z) (hp : Heap) (hh : Cells .Freeable (base c nul nul g) hp) :
    post c r (vi r) hp := by
  refine ⟨rfl, ?_⟩
  have e : Cells .Freeable (base c nul nul g) =
      (Cells .Freeable [⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩] ∗
        Cells .Freeable [⟨.Mint32, c.gB, 0, vi g⟩, ⟨.Mint32, c.fB, 0, vi 0⟩]) := by
    rw [← cells_append]
    rfl
  rw [e] at hh
  obtain ⟨h1, h2, hd, rfl, a1, _⟩ := hh
  exact ⟨h1, h2, hd, rfl, a1, trivial⟩

/-- `return retcode;`（局所変数 netrcbuffer を解放する）。 -/
theorem ret_d {ge : CGenv} {f : Function} (c : Ctx) (bb : Block) (l : List (Ident × Val)) (r c7 : Z)
    (hr : (i "retcode", vi r) ∈ l) (hfr : f.fn_return = tint) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l (Cells .Freeable (base c nul nul 1 ++ lineC bb c7) ∗ anyBytes .Freeable bb 9 4087))
      (.Sreturn (some (.Etempvar (i "retcode") tint)))
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post c r } := by
  refine Deb2026_3805C.heap_imp ge _ f (E bb) l _ (Cells .Freeable (base c nul nul 1) ∗ Case3C.Locs [(bb, 4096)])
    _ _ ?_ ?_
  · intro hp hh
    rw [cells_append, sep_assoc_eq] at hh
    obtain ⟨h1, h2, hd, rfl, a1, a2⟩ := hh
    refine ⟨h1, h2, hd, rfl, a1, ?_⟩
    show (anyBytes .Freeable bb 0 4096 ∗ emp) h2
    rw [sep_emp_eq]
    exact lineC_any bb c7 h2 a2
  · refine Case3C.ret_locs ge _ f (E bb) l _ [(bb, 4096)] _ (vi r) (vi r) _
      (fun le m hp hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get hr)) (fun m => by rw [hfr]; rfl) ?_ ?_
      (fun hp hh => post_of_base c 1 r hp hh)
    · rw [blocks_E]
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      subst hx
      exact ⟨bb, 4096, rfl, by simp⟩
    · rw [blocks_E]
      exact List.pairwise_singleton _ _

end DebBookworm2025_0167C

namespace DebBookworm2025_0167C
attribute [irreducible] u

/-! ## 戦術（衛生を切り、評価の段の `hT`・`hH`・`hag` を使う） -/

syntax "zmem" : tactic
macro_rules
  | `(tactic| zmem) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; zmem)
    | (apply List.mem_append_left; zmem)
    | (apply List.mem_append_right; zmem))

open DebBookworm2023_28319C in
set_option hygiene false in
syntax "zev" : tactic
open DebBookworm2023_28319C in
set_option hygiene false in
macro_rules
  | `(tactic| zev) => `(tactic| first
    | exact EvalExpr.Econst_int _ _
    | exact EvalExpr.Econst_long _ _
    | (apply EvalExpr.Etempvar; apply hT.get; xget)
    | exact ev_arr (E_get _)
    | (apply ev_inc
       · apply hT.get
         xget
       · decide)
    | (apply ev_byte
       · apply hT.get
         xget
       · decide
       · apply ldK hH hag
         zmem)
    | (apply ev_derefp
       · apply hT.get
         xget
       · apply ldK hH hag
         zmem)
    | (apply ev_lit
       · apply E_none
         decide +kernel
       · assumption)
    | (apply EvalExpr.Ecast
       · zev
       · first
         | rfl
         | (apply cast_ptr_bool
            apply wvK hH hag
            · zmem
            · decide))
    | (apply EvalExpr.Ebinop
       · zev
       · zev
       · rfl)
    | (apply EvalExpr.Eunop
       · zev
       · first
         | rfl
         | (apply Deb2026_8927.notbool_vptr
            apply wvK hH hag
            · zmem
            · decide))
    | exact ev_sizeof _ _)

open DebBookworm2023_28319C in
set_option hygiene false in
macro "zbool" : tactic => `(tactic| first
  | rfl
  | (apply bv_byte
     · decide
     · apply wvK hH hag
       · zmem
       · decide)
  | (apply Deb2026_8927.boolVal_vptr
     apply wvK hH hag
     · zmem
     · decide)
  | (apply bv_ptr0
     apply wvK hH hag
     · zmem
     · decide)
  | fail "zbool")

set_option hygiene false in
syntax "zargs" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| zargs) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · zev
       · rfl
       · zargs))

open DebBookworm2023_28319C DebBookworm2025_0167T in
set_option hygiene false in
macro "zstep" : tactic => `(tactic| focus first
  | (apply triple_seq_fwd
     apply triple_set_local_fwd
     intro le m hp hT hH hag
     zev)
  | apply seq_cps
  | (apply if_T
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · zev
       · zbool)
  | (apply if_F
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · zev
       · zbool)
  | (apply simple_then
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       zev
     apply wp_of)
  | refine skip_then (wp_of ?_)
  | refine brk_then (wp_of ?_)
  | refine cont_then (wp_of ?_)
  | apply loop_unroll
  | apply triple_label)

end DebBookworm2025_0167C
