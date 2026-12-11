/-
CVE-2025-0167 bookworm: U1・U0（上流 0e120c5b92 とその親）の `parsenetrc` に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2025-0167.md`（証明の前にコミットした）。

- 場面 S のメモリ: セルの並び（`*loginp`・`*passwordp`・`store->loaded`・中身の9バイト `C`）と、局所変数 `token`（32 バイト）・`s`（1 バイト）
- 外部関数の仕様: `Curl_dyn_init`・`Curl_dyn_ptr`・`Curl_dyn_reset`・`Curl_dyn_addn`・`Curl_strcasecompare`・`strchr`・`Curl_dyn_free`・`Curl_cfree`
- 字句の切り出しは D と同じ戦術（`DebBookworm2025_0167DC` の `zstep`）で進める
-/
import GenDebBookworm2025_0167U1
import GenDebBookworm2025_0167U0
import DebBookworm2025_0167DC
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff foff_mk ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK
  cells_cons nul assign_cellK)
open DebBookworm2025_0167C (P i u vi lineC callP cells_append)
abbrev Cell := Deb2026_8927.Cell

set_option maxRecDepth 20000

namespace DebBookworm2025_0167U

/-! ## 構造体の配置 -/

structure Lay (ce : CompositeEnv) : Prop where
  s_fb : FOff ce (i "store_netrc") (i "filebuf") 0
  s_ld : FOff ce (i "store_netrc") (i "loaded") 32

set_option maxHeartbeats 2000000 in
theorem lay_u1 : Lay DebBookworm2025_0167_u1.prog.prog_comp_env := by
  constructor <;> (apply foff_mk <;> first | rfl | decide)
set_option maxHeartbeats 2000000 in
theorem lay_u0 : Lay DebBookworm2025_0167_u0.prog.prog_comp_env := by
  constructor <;> (apply foff_mk <;> first | rfl | decide)

/-! ## 場面 S -/

structure Ctx where
  sB : Block     -- store
  sO : P
  hB : Block     -- host
  hO : P
  lB : Block     -- loginp
  lO : P
  pB : Block     -- passwordp
  pO : P
  nB : Block     -- netrcfile
  nO : P
  cB : Block     -- 中身（store->filebuf の中のバッファ。場面が所有する）
  dp : Val → Val -- Curl_dyn_ptr(a) の戻り値（a ごと）
  cr : Val → Integers.Int   -- Curl_strcasecompare(a, tok) の戻り値（a ごと）

def fbp (c : Ctx) : Val := .Vptr c.sB (Integers.Ptrofs.add c.sO (Integers.Ptrofs.repr 0))
def ldo (c : Ctx) : Z := u (Integers.Ptrofs.add c.sO (Integers.Ptrofs.repr 32))

/-- 場面のセル（`*loginp`・`*passwordp` の値、`store->loaded` は 1、中身の9バイト）。 -/
abbrev base (c : Ctx) : List Deb2026_8927.Cell :=
  [⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩, ⟨.Mint32, c.sB, ldo c, vi 1⟩] ++ lineC c.cB 10

/-! ## 外部関数の仕様 -/

abbrev tDyn : Ty := tptr (Ty.Tstruct (i "dynbuf") noattr)
abbrev tInit : Ty := .Tfunction [tDyn, tulong] tvoid cc_default
abbrev tPtr : Ty := .Tfunction [tDyn] (tptr tschar) cc_default
abbrev tVoid1 : Ty := .Tfunction [tDyn] tvoid cc_default
abbrev tAddn : Ty := .Tfunction [tDyn, tptr tvoid, tulong] tint cc_default
abbrev tChr : Ty := .Tfunction [tptr tschar, tint] (tptr tschar) cc_default
abbrev tCmp : Ty := .Tfunction [tptr tschar, tptr tschar] tint cc_default
abbrev tFree : Ty := .Tfunction [tptr tvoid] tvoid cc_default

/-- `Curl_dyn_ptr(a)`: `a` で決まる値 `dp a` を返し、メモリを変えない。 -/
def ptrSpec (c : Ctx) (a : Val) : FunSpec where
  tyargs := [tDyn]
  tyres := tptr tschar
  cc := cc_default
  pre := fun vargs hp => vargs = [a] ∧ emp hp
  post := fun v hp => v = c.dp a ∧ emp hp
  measure := fun _ => 0

/-- `strchr(C + 8, '\n')`: 中身の終わり（`\0`）を渡されたとき NULL を返す（中身のとおり）。 -/
def chrSpec (c : Ctx) : FunSpec where
  tyargs := [tptr tschar, tint]
  tyres := tptr tschar
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr c.cB (Integers.Ptrofs.repr 8), vi 10] ∧ emp hp
  post := fun v hp => v = nul ∧ emp hp
  measure := fun _ => 0

def cmpSpec (c : Ctx) (a : Val) : FunSpec where
  tyargs := [tptr tschar, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => (∃ t, vargs = [a, t]) ∧ emp hp
  post := fun v hp => v = .Vint (c.cr a) ∧ emp hp
  measure := fun _ => 0

/-- 場面 S の外部関数（U1・U0 で同じ）と文字列定数の記号。 -/
structure XU (ge : CGenv) (c : Ctx) : Prop where
  init : ExtF ge "Curl_dyn_init" tInit (fun _ : Unit => retSpec [tDyn, tulong] tvoid .Vundef)
  ptr : ExtF ge "Curl_dyn_ptr" tPtr (ptrSpec c)
  reset : ExtF ge "Curl_dyn_reset" tVoid1 (fun _ : Unit => retSpec [tDyn] tvoid .Vundef)
  addn : ExtF ge "Curl_dyn_addn" tAddn (fun _ : Unit => retSpec [tDyn, tptr tvoid, tulong] tint (vi 0))
  cmp : ExtF ge "Curl_strcasecompare" tCmp (cmpSpec c)
  chr : ExtF ge "strchr" tChr (fun _ : Unit => chrSpec c)
  dfree : ExtF ge "Curl_dyn_free" tVoid1 (fun _ : Unit => retSpec [tDyn] tvoid .Vundef)
  free : ExtF ge "Curl_cfree" tFree (fun _ : Unit => retSpec [tptr tvoid] tvoid .Vundef)
  hfb : c.dp (fbp c) = .Vptr c.cB (Integers.Ptrofs.repr 0)
  hptr : ∀ a, ∃ b o, c.dp a = .Vptr b o
  -- U の文字列定数は "machine" が 3、"default" が 4、"macdef" が 5（D とは番号が違う）
  lit4 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_3") = some b ∧ c.cr (.Vptr b Integers.Ptrofs.zero) = Integers.Int.repr 0
  lit5 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_4") = some b ∧ c.cr (.Vptr b Integers.Ptrofs.zero) = Integers.Int.repr 1
  lit6 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_5") = some b ∧ c.cr (.Vptr b Integers.Ptrofs.zero) = Integers.Int.repr 0

/-! ## 局所変数 token・s -/

abbrev tTok : Ty := Ty.Tstruct (i "dynbuf") noattr

def E (tk sv : Block) : Env := (emptyEnv.set (i "token") (tk, tTok)).set (i "s") (sv, tschar)

def KL (tk sv : Block) : HProp := Case3C.Locs [(tk, 32), (sv, 1)]

theorem E_none (tk sv : Block) (id : Ident) (h1 : id ≠ i "token") (h2 : id ≠ i "s") : (E tk sv).get id = none := by
  unfold E
  rw [CC.PTree.gso (i "s") id _ _ (Ne.symm h2), CC.PTree.gso (i "token") id _ _ (Ne.symm h1)]
  exact CC.PTree.gempty _

theorem E_tok (tk sv : Block) : (E tk sv).get (i "token") = some (tk, tTok) := by
  unfold E
  rw [CC.PTree.gso (i "s") (i "token") _ _ (by decide +kernel)]
  exact CC.PTree.gss _ _ _

theorem blocks_E1 (tk sv : Block) :
    blocksOfEnv DebBookworm2025_0167_u1.prog.prog_comp_env (E tk sv) = [(tk, 0, 32), (sv, 0, 1)] ∨
    blocksOfEnv DebBookworm2025_0167_u1.prog.prog_comp_env (E tk sv) = [(sv, 0, 1), (tk, 0, 32)] := by
  first
  | (left; with_unfolding_all rfl)
  | (right; with_unfolding_all rfl)

theorem blocks_E0 (tk sv : Block) :
    blocksOfEnv DebBookworm2025_0167_u0.prog.prog_comp_env (E tk sv) = [(tk, 0, 32), (sv, 0, 1)] ∨
    blocksOfEnv DebBookworm2025_0167_u0.prog.prog_comp_env (E tk sv) = [(sv, 0, 1), (tk, 0, 32)] := by
  first
  | (left; with_unfolding_all rfl)
  | (right; with_unfolding_all rfl)

/-! ## 式 -/

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

/-- `&store->filebuf` -/
theorem ev_fb {c : Ctx} (L : Lay ge.genv_cenv)
    (hle : le.get (i "store") = some (.Vptr c.sB c.sO)) :
    EvalExpr ge e le m (.Eaddrof (.Efield (.Ederef (.Etempvar (i "store") (tptr (.Tstruct (i "store_netrc") noattr)))
      (.Tstruct (i "store_netrc") noattr)) (i "filebuf") tTok) tDyn) (fbp c) := by
  obtain ⟨co, hco, hf⟩ := L.s_fb
  exact EvalExpr.Eaddrof _ _ _ _
    (EvalLvalue.Efield_struct _ _ _ c.sB c.sO _ co noattr 0 .Full
      (EvalExpr.Elvalue _ c.sB c.sO .Full _ (EvalLvalue.Ederef _ _ c.sB c.sO (EvalExpr.Etempvar _ _ _ hle))
        (DerefLoc.copy rfl)) rfl hco hf)

/-- `store->loaded` -/
theorem ev_ld {c : Ctx} (L : Lay ge.genv_cenv) (v : Val)
    (hle : le.get (i "store") = some (.Vptr c.sB c.sO)) (hload : Mem.load .Mint32 m c.sB (ldo c) = some v) :
    EvalExpr ge e le m (.Efield (.Ederef (.Etempvar (i "store") (tptr (.Tstruct (i "store_netrc") noattr)))
      (.Tstruct (i "store_netrc") noattr)) (i "loaded") tuint) v := by
  obtain ⟨co, hco, hf⟩ := L.s_ld
  exact Deb2026_8927.eval_lv_load
    (EvalLvalue.Efield_struct _ _ _ c.sB c.sO _ co noattr 32 .Full
      (EvalExpr.Elvalue _ c.sB c.sO .Full _ (EvalLvalue.Ederef _ _ c.sB c.sO (EvalExpr.Etempvar _ _ _ hle))
        (DerefLoc.copy rfl)) rfl hco hf) rfl (by simp only [ldo, u] at hload; exact hload)

theorem ev_tok {tk sv : Block} :
    EvalExpr ge (E tk sv) le m (.Eaddrof (.Evar (i "token") tTok) tDyn) (.Vptr tk Integers.Ptrofs.zero) :=
  EvalExpr.Eaddrof _ _ _ _ (eval_var_local (E_tok tk sv))

end ev

/-! ## 関数の仕様と入口 -/

abbrev tPP : Ty := tptr (tptr tschar)
abbrev tStore : Ty := tptr (Ty.Tstruct (i "store_netrc") noattr)

def args (c : Ctx) : List Val :=
  [.Vptr c.sB c.sO, .Vptr c.hB c.hO, .Vptr c.lB c.lO, .Vptr c.pB c.pO, .Vptr c.nB c.nO]

def preH (c : Ctx) : HProp := Cells .Freeable (base c)

def post (c : Ctx) (r : Z) : Val → HProp := fun v hp => v = vi r ∧
  (Cells .Freeable [⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩] ∗ (fun _ => True)) hp

def pnSpec (c : Ctx) (Post : Val → HProp) : FunSpec where
  tyargs := [tStore, tptr tschar, tPP, tPP, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = args c ∧ preH c hp
  post := Post
  measure := fun _ => 0

def l0 (c : Ctx) : List (Ident × Val) :=
  [(i "store", .Vptr c.sB c.sO), (i "host", .Vptr c.hB c.hO), (i "loginp", .Vptr c.lB c.lO),
   (i "passwordp", .Vptr c.pB c.pO), (i "netrcfile", .Vptr c.nB c.nO)]

theorem entry (ge : CGenv) (f : Function) (c : Ctx) (Post : Val → HProp)
    (hvars : f.fn_vars = [(i "token", tTok), (i "s", tschar)])
    (hnp : listNorepet (varNames f.fn_params))
    (hbind : ∃ le, bindParameterTemps f.fn_params (args c) (createUndefTemps f.fn_temps) = some le ∧ TempsHold (l0 c) le)
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hsz1 : sizeof ge.genv_cenv tTok = 32) (hsz2 : sizeof ge.genv_cenv tschar = 1)
    (body : ∀ tk sv, tk ≠ sv → Triple ge (FunctionEntry2 ge) f
        (LocalSt (E tk sv) (l0 c) (preH c ∗ KL tk sv))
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
    (fun e le hp => ∃ tk sv : Block, tk ≠ sv ∧ LocalSt (E tk sv) (l0 c) (preH c ∗ KL tk sv) e le hp)
    (fun m hp hf hpre hd' hag => ?_) ?_
  rotate_left
  · rintro k e le hp hf m hd hag ⟨tk, sv, hne, hP⟩
    exact body tk sv hne k e le hp hf m hd hag hP
  let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv tTok)
  let a2 := Mem.alloc a1.1 0 (sizeof ge.genv_cenv tschar)
  have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (E a1.2 a2.2) a2.1 := by
    rw [hvars]
    exact .cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl (.nil _ _))
  obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv
    (by
      intro v hv
      rw [hvars] at hv
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
      rcases hv with rfl | rfl
      · rw [hsz1]; decide
      · rw [hsz2]; decide)
    (Heap.union hp hf) hag
  have hL : Case3C.Locs [(a1.2, 32), (a2.2, 1)] hl := by
    have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
    rw [hvars] at this
    have h1 : (E a1.2 a2.2).get (i "token") = some (a1.2, tTok) := E_tok _ _
    have h2 : (E a1.2 a2.2).get (i "s") = some (a2.2, tschar) := by unfold E; exact CC.PTree.gss _ _ _
    simpa [Case3C.locsOf, h1, h2, hsz1, hsz2] using this
  obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
  obtain ⟨le, hle, hT⟩ := hbind
  refine ⟨E a1.2 a2.2, le, a2.1, hl, FunctionEntry2.intro hnv hnp hdisj hav hle,
    Heap.disjoint_union_left.mpr ⟨hd', Heap.disjoint_comm dfh⟩, ?_, ?_⟩
  · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
    exact hagl
  · have hne : a1.2 ≠ a2.2 := by
      obtain ⟨h1, r1, d1, heq1, x1, hr1⟩ := hL
      obtain ⟨h2, r2, d2, heq2, x2, _⟩ := hr1
      subst heq1 heq2
      exact Case3C.anyBytes_ne x1 x2
        (Heap.disjoint_comm (Case1C.disjoint_sub (Case1C.sub_left h2 _) (Heap.disjoint_comm d1))) (by decide) (by decide)
    exact ⟨a1.2, a2.2, hne, rfl, hT, ⟨hp, hl, dph, rfl, hpre.2, hL⟩⟩

/-! ## 呼び出し・代入・return -/

theorem call_cmp {ge : CGenv} {f : Function} (c : Ctx) (X : XU ge c) (a : Val) (r : Integers.Int) (hr : c.cr a = r)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hloc : E0.get (i "Curl_strcasecompare") = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al [tptr tschar, tptr tschar] vargs)
    (hv : ∃ t, vargs = [a, t]) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E0 l H) (.Scall (some id) (.Evar (i "Curl_strcasecompare") tCmp) al)
      (.only (LocalSt E0 (setLocal l id (.Vint r)) H)) :=
  callP X.cmp a id al E0 l H vargs (.Vint r) rfl hloc hargs (fun _ hh => ⟨hv, hh⟩)
    (fun _ _ hh => ⟨hr ▸ hh.1, hh.2⟩)

theorem asg_login {ge : CGenv} {f : Function} (c : Ctx) (E0 : Env) (l : List (Ident × Val)) (A : HProp) (v : Val)
    (ht : (i "loginp", .Vptr c.lB c.lO) ∈ l) (hs : (i "login", v) ∈ l)
    (hv : ∀ m, Cop.semCast v (tptr tschar) (tptr tschar) m = some nul) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E0 l (Cells .Freeable (base c) ∗ A))
      (.Sassign (.Ederef (.Etempvar (i "loginp") tPP) (tptr tschar)) (.Etempvar (i "login") (tptr tschar)))
      (.only (LocalSt E0 l (Cells .Freeable (base c) ∗ A))) :=
  assign_cellK ge _ f E0 l A _ _ [] ([⟨Mptr, c.pB, u c.pO, nul⟩, ⟨.Mint32, c.sB, ldo c, vi 1⟩] ++ lineC c.cB 10)
    ⟨Mptr, c.lB, u c.lO, nul⟩ _ _ c.lO nul rfl rfl rfl (by rw [u])
    (fun le m hT => EvalLvalue.Ederef _ _ c.lB c.lO (EvalExpr.Etempvar _ _ _ (hT.get ht)))
    (fun le m hT => ⟨v, EvalExpr.Etempvar _ _ _ (hT.get hs), hv m⟩)

theorem asg_password {ge : CGenv} {f : Function} (c : Ctx) (E0 : Env) (l : List (Ident × Val)) (A : HProp) (v : Val)
    (ht : (i "passwordp", .Vptr c.pB c.pO) ∈ l) (hs : (i "password", v) ∈ l)
    (hv : ∀ m, Cop.semCast v (tptr tschar) (tptr tschar) m = some nul) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E0 l (Cells .Freeable (base c) ∗ A))
      (.Sassign (.Ederef (.Etempvar (i "passwordp") tPP) (tptr tschar)) (.Etempvar (i "password") (tptr tschar)))
      (.only (LocalSt E0 l (Cells .Freeable (base c) ∗ A))) :=
  assign_cellK ge _ f E0 l A _ _ [⟨Mptr, c.lB, u c.lO, nul⟩] ([⟨.Mint32, c.sB, ldo c, vi 1⟩] ++ lineC c.cB 10)
    ⟨Mptr, c.pB, u c.pO, nul⟩ _ _ c.pO nul rfl rfl rfl (by rw [u])
    (fun le m hT => EvalLvalue.Ederef _ _ c.pB c.pO (EvalExpr.Etempvar _ _ _ (hT.get ht)))
    (fun le m hT => ⟨v, EvalExpr.Etempvar _ _ _ (hT.get hs), hv m⟩)

theorem post_of_base (c : Ctx) (r : Z) (hp : Heap) (hh : Cells .Freeable (base c) hp) : post c r (vi r) hp := by
  refine ⟨rfl, ?_⟩
  have e : Cells .Freeable (base c) =
      (Cells .Freeable [⟨Mptr, c.lB, u c.lO, nul⟩, ⟨Mptr, c.pB, u c.pO, nul⟩] ∗
        Cells .Freeable ([⟨.Mint32, c.sB, ldo c, vi 1⟩] ++ lineC c.cB 10)) := by
    rw [← cells_append]
    rfl
  rw [e] at hh
  obtain ⟨h1, h2, hd, rfl, a1, _⟩ := hh
  exact ⟨h1, h2, hd, rfl, a1, trivial⟩

/-- `return retcode;`（局所変数 token・s を解放する）。 -/
theorem ret_u {ge : CGenv} {f : Function} (c : Ctx) (tk sv : Block) (hne : tk ≠ sv) (l : List (Ident × Val)) (r : Z)
    (hb : blocksOfEnv ge.genv_cenv (E tk sv) = [(tk, 0, 32), (sv, 0, 1)] ∨
      blocksOfEnv ge.genv_cenv (E tk sv) = [(sv, 0, 1), (tk, 0, 32)])
    (hr : (i "retcode", vi r) ∈ l) (hfr : f.fn_return = tint) :
    Triple ge (FunctionEntry2 ge) f (LocalSt (E tk sv) l (Cells .Freeable (base c) ∗ KL tk sv))
      (.Sreturn (some (.Etempvar (i "retcode") tint)))
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post c r } := by
  refine Case3C.ret_locs ge _ f (E tk sv) l _ [(tk, 32), (sv, 1)] _ (vi r) (vi r) _
    (fun le m hp hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get hr)) (fun m => by rw [hfr]; rfl) ?_ ?_
    (fun hp hh => post_of_base c r hp hh)
  · intro x hx
    rcases hb with hb | hb <;> rw [hb] at hx <;>
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx <;> rcases hx with rfl | rfl
    all_goals first
      | exact ⟨tk, 32, rfl, by simp⟩
      | exact ⟨sv, 1, rfl, by simp⟩
  · rcases hb with hb | hb <;> rw [hb] <;> simp [hne, Ne.symm hne]

end DebBookworm2025_0167U

namespace DebBookworm2025_0167U

set_option hygiene false in
syntax "uargs" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| uargs) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · first
         | exact ev_tok
         | zev
       · rfl
       · uargs))

end DebBookworm2025_0167U
