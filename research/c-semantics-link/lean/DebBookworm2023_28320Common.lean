/-
CVE-2023-28320 bookworm: 4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2023-28320.md`（証明の前にコミットした）。

- 構造体の配置 `Lay`（4つの翻訳単位で同じ。`decide` で示す）
- 場面 S のメモリ（セルの並び `Deb2026_8927.Cells`）と局所変数の環境
- 外部関数の仕様（錠の `lockSpec`、`sigsetjmp` の `sjSpec`、`sigaction` の `saSpec`、`alarm` の `alarmSpec`、`Curl_resolv` の `resSpec`）
- 文の規則と、関数の入口（局所変数2つの割り当て）・`return`
-/
import GenDebBookworm2023_28320U1
import GenDebBookworm2023_28320U0
import GenDebBookworm2023_28320D1
import GenDebBookworm2023_28320D0
import Deb2026_8927Cells
import Deb2026_3805Common
import Deb2026_1965Tac
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)

set_option maxRecDepth 20000

namespace DebBookworm2023_28320C

abbrev P := Integers.Ptrofs

abbrev i (s : String) : Ident := identOfString s

def fld (o : P) (d : Z) : P := Integers.Ptrofs.add o (Integers.Ptrofs.repr d)
def u (o : P) : Z := Integers.Ptrofs.unsigned o
theorem u_eq (o : P) : u o = Integers.Ptrofs.unsigned o := rfl

/-! ## 構造体の配置 -/

def FOff (ce : CompositeEnv) (sid f : Ident) (d : Z) (bf : Bitfield) : Prop :=
  ∃ co, ce.get sid = some co ∧ fieldOffset ce f co.co_members = .OK (d, bf)

structure Lay (ce : CompositeEnv) : Prop where
  e_set : FOff ce (i "Curl_easy") (i "set") 8 .Full
  ud_ns : FOff ce (i "UserDefined") (i "no_signal") 0 (.Bits .I32 .Unsigned 0 1)
  sa_h : FOff ce (i "sigaction__1") (i "sa_handler") 0 .Full
  sa_f : FOff ce (i "sigaction__1") (i "sa_flags") 8 .Full
  sz_sa : sizeof ce (Ty.Tstruct (i "sigaction__1") noattr) = 16
  al_sa : alignofBlockcopy ce (Ty.Tstruct (i "sigaction__1") noattr) = 8

def coOf (ce : CompositeEnv) (id : Ident) : Composite :=
  match ce.get id with
  | some co => co
  | none => { co_su := .Struct, co_members := [], co_attr := noattr,
              co_sizeof := 0, co_alignof := 1, co_rank := 0 }

theorem foff_mk {ce : CompositeEnv} {sid f : Ident} {d : Z} {bf : Bitfield} (h1 : ce.get sid = some (coOf ce sid))
    (h2 : fieldOffset ce f (coOf ce sid).co_members = .OK (d, bf)) : FOff ce sid f d bf := ⟨_, h1, h2⟩

macro "lay_tac" : tactic => `(tactic| (constructor <;> first | (apply foff_mk <;> first | rfl | decide) | decide | rfl))

set_option maxHeartbeats 2000000 in
theorem lay_u1 : Lay DebBookworm2023_28320_u1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_u0 : Lay DebBookworm2023_28320_u0.prog.prog_comp_env := by lay_tac

set_option maxHeartbeats 2000000 in
theorem lay_d1 : Lay DebBookworm2023_28320_d1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d0 : Lay DebBookworm2023_28320_d0.prog.prog_comp_env := by lay_tac

/-! ## 場面 S のメモリ -/

structure Ctx where
  dB : Block    -- data
  dO : P
  hnB : Block   -- hostname（関数は Curl_resolv に渡すだけ）
  hnO : P
  port : Integers.Int
  eB : Block    -- entry
  eO : P
  ev : Val      -- 入口の *entry
  tms : Integers.Int64  -- timeoutms
  w : Integers.Int      -- data->set の no_signal を含む 32 bit の単位
  kB : Block    -- 局所変数 keep_sigact
  sB : Block    -- 局所変数 sigact

def nul : Val := .Vlong (Integers.Int64.repr 0)

/-- `data->set.no_signal` の単位の番地。 -/
def nsO (c : Ctx) : P := fld (fld c.dO 8) 0

abbrev base (c : Ctx) (ev : Val) : List Deb2026_8927.Cell :=
  [ ⟨.Mint32, c.dB, u (nsO c), .Vint c.w⟩,     -- data->set（no_signal の単位）
    ⟨Mptr, c.eB, u c.eO, ev⟩ ]                -- *entry

abbrev tSa : Ty := Ty.Tstruct (i "sigaction__1") noattr
abbrev tJb : Ty := tptr (Ty.Tstruct (i "__jmp_buf_tag") noattr)
abbrev tEasy : Ty := tptr (Ty.Tstruct (i "Curl_easy") noattr)
abbrev tEnt : Ty := tptr (tptr (Ty.Tstruct (i "Curl_dns_entry") noattr))

/-- 局所変数の環境（`fn_vars` の順に割り当てたもの）。 -/
def E (c : Ctx) : Env :=
  (emptyEnv.set (i "keep_sigact") (c.kB, tSa)).set (i "sigact") (c.sB, tSa)

/-! ## 外部関数の仕様 -/

def vi (n : Z) : Val := .Vint (Integers.Int.repr n)

/-- 錠の状態のセル `H` に `n` が入っている。 -/
def cellH (hB : Block) (n : Z) : HProp := mapsto .Mint32 .Freeable hB 0 (vi n)
def anyH (hB : Block) : HProp := fun h => ∃ v, mapsto .Mint32 .Freeable hB 0 v h

/-- `curl_simple_lock_lock(lk)`（`n` = 1）・`curl_simple_lock_unlock(lk)`（`n` = 0）: 引数が `lk` であることと `H` の所有を前提に、`H` に `n` を書く。 -/
def lockSpec (lk : Val) (hB : Block) (n : Z) : FunSpec where
  tyargs := [tptr tint]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => vargs = [lk] ∧ anyH hB hp
  post := fun _ hp => cellH hB n hp
  measure := fun _ => 0

/-- `__sigsetjmp(curl_jmpenv, 1)`: 引数が `curl_jmpenv` の番地と 1 であることと `A` を前提に、0 を返し（直接の戻り）、所有を `B` にする。 -/
def sjSpec (jB : Block) (A B : HProp) : FunSpec where
  tyargs := [tJb, tint]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr jB Integers.Ptrofs.zero, vi 1] ∧ A hp
  post := fun v hp => v = vi 0 ∧ B hp
  measure := fun _ => 0

/-- `sigaction` が `oact` に書く中身: `sa_handler` に任意の値、`sa_flags` に int の値、残りの4バイトは任意。 -/
def sigOut (b : Block) : HProp := fun h => ∃ hv fl,
  (mapsto Mptr .Freeable b 0 hv ∗ (mapsto .Mint32 .Freeable b 8 (.Vint fl) ∗ anyBytes .Freeable b 12 4)) h

/-- `sigaction(SIGALRM, act, oact)`。`x.1` が真なら `act` は NULL で `oact = x.2` に書く（取り出し）、偽なら `act = x.2` を読むだけ（設定）。
    どちらも `W` を前提にし、`W` を変えず、0 を返す。 -/
def saSpec (W : HProp) (x : Bool × Block) : FunSpec where
  tyargs := [tint, tptr tSa, tptr tSa]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp =>
    cond x.1 (vargs = [vi 14, nul, .Vptr x.2 Integers.Ptrofs.zero])
      (vargs = [vi 14, .Vptr x.2 Integers.Ptrofs.zero, nul]) ∧ (W ∗ anyBytes .Freeable x.2 0 16) hp
  post := fun v hp => v = vi 0 ∧ (W ∗ cond x.1 (sigOut x.2) (anyBytes .Freeable x.2 0 16)) hp
  measure := fun _ => 0

/-- `alarm(s)`: `W` を前提にし、`W` を変えず、0 を返す（前に仕掛けた alarm は無い）。 -/
def alarmSpec (W : HProp) : FunSpec where
  tyargs := [tuint]
  tyres := tuint
  cc := cc_default
  pre := fun vargs hp => (∃ a, vargs = [a]) ∧ W hp
  post := fun v hp => v = vi 0 ∧ W hp
  measure := fun _ => 0

/-- `Curl_resolv(data, hostname, port, TRUE, entry)`: `*entry` の所有を受け取り、`r` を返し、`*entry` に任意の値を書く。 -/
def resSpec (c : Ctx) (r : Integers.Int) : FunSpec where
  tyargs := [tEasy, tptr tschar, tint, tbool, tEnt]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr c.dB c.dO, .Vptr c.hnB c.hnO, .Vint c.port, vi 1, .Vptr c.eB c.eO]
    ∧ (∃ v, mapsto Mptr .Freeable c.eB (u c.eO) v hp)
  post := fun v hp => v = .Vint r ∧ ∃ x, mapsto Mptr .Freeable c.eB (u c.eO) x hp
  measure := fun _ => 0

/-- 呼ばれる側の関数（記号・型・仕様の族）。 -/
def ExtF {α : Sort _} (ge : CGenv) (name : String) (ty : Ty) (S : α → FunSpec) : Prop :=
  ∃ b fd, Genv.findSymbol ge.genv_genv (i name) = some b ∧ FuncPtr ge b fd ∧ typeOfFundef fd = ty
    ∧ ∀ a vs, SatisfiesAt ge (FunctionEntry2 ge) fd (S a) vs

abbrev tLock : Ty := .Tfunction [tptr tint] tvoid cc_default
abbrev tSj : Ty := .Tfunction [tJb, tint] tint cc_default
abbrev tSaF : Ty := .Tfunction [tint, tptr tSa, tptr tSa] tint cc_default
abbrev tAl : Ty := .Tfunction [tuint] tuint cc_default
abbrev tSl : Ty := .Tfunction [tlong] tuint cc_default
abbrev tRes : Ty := .Tfunction [tEasy, tptr tschar, tint, tbool, tEnt] tint cc_default

/-- 大域の記号（`curl_jmpenv`・`alarmfunc`）。 -/
structure Glob (ge : CGenv) (jB aB : Block) : Prop where
  jmp : Genv.findSymbol ge.genv_genv (i "curl_jmpenv") = some jB
  af : Genv.findSymbol ge.genv_genv (i "alarmfunc") = some aB

/-- 場面 S の外部関数のうち、P1・P0 で同じ形のもの（`W` は sigaction・alarm が前提にする所有）。 -/
structure XC (ge : CGenv) (c : Ctx) (W : HProp) (r t : Integers.Int) : Prop where
  sa : ExtF ge "sigaction" tSaF (saSpec W)
  al : ExtF ge "alarm" tAl (fun _ : Unit => alarmSpec W)
  sl : ExtF ge "curlx_sltoui" tSl (fun _ : Unit => retSpec [tlong] tuint (.Vint t))
  res : ExtF ge "Curl_resolv" tRes (fun _ : Unit => resSpec c r)

instance : Std.Associative (α := HProp) (· ∗ ·) := ⟨sep_assoc_eq⟩
instance : Std.Commutative (α := HProp) (· ∗ ·) := ⟨sep_comm_eq⟩

/-! ## 所有から読む・文の規則・呼び出し（CVE-2023-28319 の件の Common から写したもの） -/

theorem cells_cons (pm : Permission) (x : Deb2026_8927.Cell) (cs : List Deb2026_8927.Cell) :
    Cells pm (x :: cs) = (cellP pm x ∗ Cells pm cs) := rfl

theorem ldK {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : Z}
    {v : Val} (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, o, v⟩ ∈ cs) :
    Mem.load ch m b o = some (Val.loadResult ch v) := by
  obtain ⟨h1, c1, a1⟩ := Case5C.sep_l hH hag
  exact cells_load (by decide) c1 a1 hmem

theorem wvK {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : Z}
    {v : Val} (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, o, v⟩ ∈ cs)
    (hsz : 0 < sizeChunkNat ch) : Mem.weakValidPointer m b o = true := by
  obtain ⟨h1, c1, a1⟩ := Case5C.sep_l hH hag
  exact cells_weakValid (by decide) c1 a1 hmem hsz

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}
theorem ev_var {id : Ident} {ty : Ty} {b : Block} {ch : Chunk} {v : Val}
    (hget : e.get id = some (b, ty)) (hacc : accessMode ty = .By_value ch)
    (hload : Mem.load ch m b 0 = some v) : EvalExpr ge e le m (.Evar id ty) v :=
  EvalExpr.Elvalue _ b Integers.Ptrofs.zero .Full v (eval_var_local hget)
    (DerefLoc.value ch v hacc (by show Mem.load ch m b (Integers.Ptrofs.unsigned Integers.Ptrofs.zero) = some v; rw [ptrofs_unsigned_zero]; exact hload))

theorem ev_addr_var {id : Ident} {ty : Ty} {b : Block} (hget : e.get id = some (b, ty)) :
    EvalExpr ge e le m (.Eaddrof (.Evar id ty) (tptr ty)) (.Vptr b Integers.Ptrofs.zero) :=
  EvalExpr.Eaddrof _ _ _ _ (eval_var_local hget)

end ev

/-- セルへの代入（所有の残り `K` は枠）。 -/
theorem assign_cellK (ge fe f) (E0 : Env) (l : List (Ident × Val)) (K : HProp)
    (cs cs' pre post : List Deb2026_8927.Cell) (x : Deb2026_8927.Cell) (a1 a2 : Expr) (ofs : P) (vnew : Val)
    (hcs : cs = pre ++ x :: post) (hcs' : cs' = pre ++ { x with v := vnew } :: post)
    (hacc : accessMode (typeof a1) = .By_value x.chunk)
    (hofs : x.o = Integers.Ptrofs.unsigned ofs)
    (hlv : ∀ le m, TempsHold l le → EvalLvalue ge E0 le m a1 x.b ofs .Full)
    (hrv : ∀ le m, TempsHold l le →
        ∃ v2, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) (typeof a1) m = some vnew) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K)) (.Sassign a1 a2)
      (.only (LocalSt E0 l (Cells .Freeable cs' ∗ K))) := by
  subst hcs hcs'
  refine triple_assign ge fe f _ _ a1 a2 x.chunk .Freeable x.b ofs (by decide) hacc
    (fun e le hp m hP hag => ?_)
  obtain ⟨he, hT, hH⟩ := hP
  subst he
  rw [cells_middle, sep_assoc_eq] at hH
  obtain ⟨h1, h2, hd, rfl, hx, hrest⟩ := hH
  refine ⟨x.v, vnew, h1, h2, hd, rfl, ?_, hlv le m hT, hrv le m hT, ?_⟩
  · rw [← hofs]; exact hx
  · intro h1' hm' hd'
    refine ⟨rfl, hT, ?_⟩
    rw [cells_middle, sep_assoc_eq]
    refine ⟨h1', h2, hd', rfl, ?_, hrest⟩
    show mapsto x.chunk .Freeable x.b x.o vnew h1'
    rw [hofs]; exact hm'

theorem if_T {ge fe f} {E0 : Env} {l : List (Ident × Val)} {H : HProp} {a : Expr} {s1 s2 : Stmt}
    {R : Sep.ExitConds}
    (hev : ∀ le m hp, TempsHold l le → H hp → Heap.Agrees hp m →
      ∃ v, EvalExpr ge E0 le m a v ∧ Cop.boolVal v (typeof a) m = some true)
    (h : Triple ge fe f (LocalSt E0 l H) s1 R) :
    Triple ge fe f (LocalSt E0 l H) (.Sifthenelse a s1 s2) R :=
  triple_if_local ge fe f E0 l H a true s1 s2 R hev h

theorem if_F {ge fe f} {E0 : Env} {l : List (Ident × Val)} {H : HProp} {a : Expr} {s1 s2 : Stmt}
    {R : Sep.ExitConds}
    (hev : ∀ le m hp, TempsHold l le → H hp → Heap.Agrees hp m →
      ∃ v, EvalExpr ge E0 le m a v ∧ Cop.boolVal v (typeof a) m = some false)
    (h : Triple ge fe f (LocalSt E0 l H) s2 R) :
    Triple ge fe f (LocalSt E0 l H) (.Sifthenelse a s1 s2) R :=
  triple_if_local ge fe f E0 l H a false s1 s2 R hev h

theorem nop_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hn : ∀ e le hp, P e le hp → R.normal e le hp) :
    Triple ge fe f P (.Sloop .Sskip .Sbreak) R :=
  triple_fallthrough ge fe f P P _ R
    (Deb2026_8927.triple_once ge fe f P P .Sskip (triple_skip ge fe f P)) hn

/-- 戻り値を一時変数に入れる呼び出し（呼ばれる側は `Hpre` だけを受け取る）。 -/
theorem callX {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (Hpre Hkeep : HProp) (vargs : List Val)
    (Q : Val → HProp) (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, Hpre h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → Q v h) :
    Triple ge fe f (LocalSt E0 l (Hpre ∗ Hkeep)) (.Scall (some id) (.Evar (i name) ty) al)
      (.only (fun e le hp => ∃ v, LocalSt E0 (setLocal l id v) (Q v ∗ Hkeep) e le hp)) := by
  subst hfe hty
  obtain ⟨b, fd, hs, hf, ht, hsat⟩ := X
  exact Deb2026_3805C.call_some ge _ f (S a) id _ al E0 l Hpre Hkeep vargs b fd Q (hsat a) hf ht rfl
    (fun _ _ _ => eval_callee_global hloc hs rfl) hargs hpre hpost

/-- 戻り値の無い呼び出し。 -/
theorem callX_none {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (Hpre Hkeep Hpost : HProp) (vargs : List Val)
    (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, Hpre h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → Hpost h) :
    Triple ge fe f (LocalSt E0 l (Hpre ∗ Hkeep)) (.Scall none (.Evar (i name) ty) al)
      (.only (LocalSt E0 l (Hpost ∗ Hkeep))) := by
  subst hfe hty
  obtain ⟨b, fd, hs, hf, ht, hsat⟩ := X
  refine triple_call ge _ f (S a) none _ al _ _ b fd (hsat a) hf ht rfl (fun e le hp m hP _ => ?_)
  obtain ⟨he, hT, h1, h2, hd, heq, hH1, hH2⟩ := hP
  subst he
  refine ⟨vargs, h1, h2, hd, heq, eval_callee_global hloc hs rfl, hargs le m hT, hpre h1 hH1,
    fun v h1' hS hd' => ⟨rfl, hT, h1', h2, hd', rfl, hpost v h1' hS, hH2⟩⟩

/-- 任意の引数で決まった値 `r` を返し、メモリを変えない関数の呼び出し。 -/
theorem callR {ge fe f} {name : String} {targs : List Ty} {tres : Ty} {r : Val}
    (X : ExtF ge name (.Tfunction targs tres cc_default) (fun _ : Unit => retSpec targs tres r))
    (hfe : fe = FunctionEntry2 ge)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al targs vargs) :
    Triple ge fe f (LocalSt E0 l H) (.Scall (some id) (.Evar (i name) (.Tfunction targs tres cc_default)) al)
      (.only (LocalSt E0 (setLocal l id r) H)) := by
  subst hfe
  obtain ⟨b, fd, hs, hf, ht, hsat⟩ := X
  exact Deb2026_8927.call_ret ge _ f targs tres r id _ al E0 l H vargs b fd (hsat ()) hf ht rfl
    (fun _ _ _ => eval_callee_global hloc hs rfl) hargs

theorem callR_none {ge fe f} {name : String} {targs : List Ty} {r : Val}
    (X : ExtF ge name (.Tfunction targs tvoid cc_default) (fun _ : Unit => retSpec targs tvoid r))
    (hfe : fe = FunctionEntry2 ge)
    (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al targs vargs) :
    Triple ge fe f (LocalSt E0 l H) (.Scall none (.Evar (i name) (.Tfunction targs tvoid cc_default)) al)
      (.only (LocalSt E0 l H)) := by
  have h := callX_none (f := f) X () hfe al E0 l emp H emp vargs rfl hloc hargs (fun _ hh => hh)
    (fun _ _ hh => hh.2)
  rw [emp_sep_eq] at h
  exact h


/-! ## この件の規則 -/

theorem tri_rw {ge fe f} {E0 : Env} {l : List (Ident × Val)} {A B : HProp} {s : Stmt} {R : Sep.ExitConds}
    (h : A = B) (t : Triple ge fe f (LocalSt E0 l B) s R) : Triple ge fe f (LocalSt E0 l A) s R := h ▸ t

/-- 戻り値が仕様で決まる呼び出し（戻り値を一時変数に入れる）。 -/
theorem callV {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (Hpre Hkeep B : HProp) (vargs : List Val)
    (vret : Val)
    (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, Hpre h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → v = vret ∧ B h) :
    Triple ge fe f (LocalSt E0 l (Hpre ∗ Hkeep)) (.Scall (some id) (.Evar (i name) ty) al)
      (.only (LocalSt E0 (setLocal l id vret) (B ∗ Hkeep))) := by
  refine triple_conseq ge fe f
    (callX X a hfe id al E0 l Hpre Hkeep vargs (fun v h => v = vret ∧ B h) hty hloc hargs hpre hpost)
    (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  intro e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨hv, hB⟩, hK⟩
  subst hv
  exact ⟨he, hT, h1, h2, hd, heq, hB, hK⟩

theorem bool_of (x : Bool) (m : Mem) : Cop.boolVal (Val.ofBool x) tint m = some x := by
  cases x <;> rfl

theorem bool_int (x : Integers.Int) (m : Mem) :
    Cop.boolVal (.Vint x) tint m = some (!Integers.Int.eq x Integers.Int.zero) := rfl

/-- `data->set.no_signal`（ビットフィールド）。 -/
theorem ev_nosig {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem} (L : Lay ge.genv_cenv) {c : Ctx}
    (hle : le.get (i "data") = some (.Vptr c.dB c.dO))
    (hload : Mem.load .Mint32 m c.dB (u (nsO c)) = some (.Vint c.w)) :
    EvalExpr ge e le m (.Efield (.Efield (.Ederef (.Etempvar (i "data") tEasy) (.Tstruct (i "Curl_easy") noattr))
        (i "set") (.Tstruct (i "UserDefined") noattr)) (i "no_signal") tint)
      (.Vint (Cop.bitfieldExtract .I32 .Unsigned 0 1 c.w)) := by
  obtain ⟨co, hco, hf⟩ := L.e_set
  obtain ⟨co1, hco1, hf1⟩ := L.ud_ns
  exact Deb2026_8927.eval_lv_bit (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) (by decide) (by decide) hload

/-! ### 局所変数 sigact の欄 -/

abbrev sigC (c : Ctx) (hv : Val) (fl : Integers.Int) : List Deb2026_8927.Cell :=
  [⟨Mptr, c.sB, 0, hv⟩, ⟨.Mint32, c.sB, 8, .Vint fl⟩]

theorem sig_bytes (b : Block) (hv : Val) (fl : Integers.Int) (pad : List MemVal) :
    (mapsto Mptr .Freeable b 0 hv ∗ (mapsto .Mint32 .Freeable b 8 (.Vint fl) ∗ bytesPtsTo b .Freeable 12 pad))
      = bytesPtsTo b .Freeable 0 (encodeVal Mptr hv ++ (encodeVal .Mint32 (.Vint fl) ++ pad)) := by
  rw [bytesPtsTo_append, bytesPtsTo_append, length_encodeVal, length_encodeVal,
    mapsto_eq_bytes (by decide), mapsto_eq_bytes (by decide)]
  rfl

theorem sig_len (hv : Val) (fl : Integers.Int) (pad : List MemVal) (h : pad.length = 4) :
    (encodeVal Mptr hv ++ (encodeVal .Mint32 (.Vint fl) ++ pad)).length = 16 := by
  simp [length_encodeVal, h]; rfl

theorem any_elim {b : Block} {o : Z} {n : Nat} {h : Heap} (ha : anyBytes .Freeable b o n h) :
    ∃ bs : List MemVal, bs.length = n ∧ bytesPtsTo b .Freeable o bs h := by
  obtain ⟨bs, hb⟩ := ha
  exact ⟨bs, pure_sep_elim hb⟩

/-- 取り出しの `sigaction` の後: `sigact` の2つの欄をセルの並びの先頭に置く。 -/
theorem open_sig {ge fe f} (c : Ctx) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (K : HProp)
    (s : Stmt) (R : Sep.ExitConds)
    (h : ∀ hv fl, Triple ge fe f (LocalSt (E c) l (Cells .Freeable (sigC c hv fl ++ cs) ∗
      (anyBytes .Freeable c.sB 12 4 ∗ K))) s R) :
    Triple ge fe f (LocalSt (E c) l (sigOut c.sB ∗ (Cells .Freeable cs ∗ K))) s R := by
  intro k e le hp hf m hd hag ⟨he, hT, hH⟩
  obtain ⟨h1, h2, hd12, rfl, ⟨hv, fl, hs⟩, hr⟩ := hH
  refine h hv fl k e le _ hf m hd hag ⟨he, hT, ?_⟩
  have eq : (Cells .Freeable (sigC c hv fl ++ cs) ∗ (anyBytes .Freeable c.sB 12 4 ∗ K))
      = ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗
          anyBytes .Freeable c.sB 12 4)) ∗ (Cells .Freeable cs ∗ K)) := by
    show ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗ Cells .Freeable cs))
      ∗ (anyBytes .Freeable c.sB 12 4 ∗ K)) = _
    ac_rfl
  rw [eq]
  exact ⟨h1, h2, hd12, rfl, hs, hr⟩

/-- 設定の `sigaction` の前: `sigact` の2つの欄と残りの4バイトを、16バイトの所有にまとめる。 -/
theorem close_sig {ge fe f} (c : Ctx) (l : List (Ident × Val)) (hv : Val) (fl : Integers.Int)
    (cs : List Deb2026_8927.Cell) (K : HProp) (s : Stmt) (R : Sep.ExitConds)
    (h : Triple ge fe f (LocalSt (E c) l (anyBytes .Freeable c.sB 0 16 ∗ (Cells .Freeable cs ∗ K))) s R) :
    Triple ge fe f (LocalSt (E c) l (Cells .Freeable (sigC c hv fl ++ cs) ∗ (anyBytes .Freeable c.sB 12 4 ∗ K))) s R := by
  intro k e le hp hf m hd hag ⟨he, hT, hH⟩
  refine h k e le hp hf m hd hag ⟨he, hT, ?_⟩
  have eq : (Cells .Freeable (sigC c hv fl ++ cs) ∗ (anyBytes .Freeable c.sB 12 4 ∗ K))
      = ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗
          anyBytes .Freeable c.sB 12 4)) ∗ (Cells .Freeable cs ∗ K)) := by
    show ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗ Cells .Freeable cs))
      ∗ (anyBytes .Freeable c.sB 12 4 ∗ K)) = _
    ac_rfl
  rw [eq] at hH
  obtain ⟨h1, h2, hd12, rfl, hs, hr⟩ := hH
  refine ⟨h1, h2, hd12, rfl, ?_, hr⟩
  obtain ⟨h3, h4, hd34, rfl, hm1, h5⟩ := hs
  obtain ⟨h6, h7, hd67, rfl, hm2, hpad⟩ := h5
  obtain ⟨pad, hlen, hpb⟩ := any_elim hpad
  have hb : bytesPtsTo c.sB .Freeable 0 (encodeVal Mptr hv ++ (encodeVal .Mint32 (.Vint fl) ++ pad))
      (Heap.union h3 (Heap.union h6 h7)) := by
    rw [← sig_bytes]
    exact ⟨h3, _, hd34, rfl, hm1, h6, h7, hd67, rfl, hm2, hpb⟩
  have := anyBytes_of_bytesPtsTo hb
  rwa [sig_len hv fl pad hlen] at this

/-- `keep_sigact = sigact;`（16バイトの写し）。写した先は中身を問わない所有に戻す。 -/
theorem copy_ok {ge fe f} (L : Lay ge.genv_cenv) (c : Ctx) (l : List (Ident × Val)) (hv : Val) (fl : Integers.Int)
    (cs : List Deb2026_8927.Cell) (K : HProp) :
    Triple ge fe f (LocalSt (E c) l (Cells .Freeable (sigC c hv fl ++ cs) ∗
        (anyBytes .Freeable c.sB 12 4 ∗ (anyBytes .Freeable c.kB 0 16 ∗ K))))
      (.Sassign (.Evar (i "keep_sigact") tSa) (.Evar (i "sigact") tSa))
      (.only (LocalSt (E c) l (Cells .Freeable (sigC c hv fl ++ cs) ∗
        (anyBytes .Freeable c.sB 12 4 ∗ (anyBytes .Freeable c.kB 0 16 ∗ K))))) := by
  intro k e le hp hf m hd hag ⟨he, hT, hH⟩
  have eq : (Cells .Freeable (sigC c hv fl ++ cs) ∗
        (anyBytes .Freeable c.sB 12 4 ∗ (anyBytes .Freeable c.kB 0 16 ∗ K)))
      = (anyBytes .Freeable c.kB 0 16 ∗ ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗
          anyBytes .Freeable c.sB 12 4)) ∗ (Cells .Freeable cs ∗ K))) := by
    show ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗ Cells .Freeable cs))
      ∗ (anyBytes .Freeable c.sB 12 4 ∗ (anyBytes .Freeable c.kB 0 16 ∗ K))) = _
    ac_rfl
  rw [eq] at hH
  obtain ⟨hk, hrest, hdk, rfl, hka, hsr⟩ := hH
  obtain ⟨hs, hR, hdsR, rfl, hsig, hRr⟩ := hsr
  obtain ⟨old, hold, hkb⟩ := any_elim hka
  obtain ⟨h3, h4, hd34, rfl, hm1, h5⟩ := hsig
  obtain ⟨h6, h7, hd67, rfl, hm2, hpad⟩ := h5
  obtain ⟨pad, hlen, hpb⟩ := any_elim hpad
  let src := encodeVal Mptr hv ++ (encodeVal .Mint32 (.Vint fl) ++ pad)
  have hb : bytesPtsTo c.sB .Freeable 0 src (Heap.union h3 (Heap.union h6 h7)) := by
    show bytesPtsTo c.sB .Freeable 0 (encodeVal Mptr hv ++ (encodeVal .Mint32 (.Vint fl) ++ pad)) _
    rw [← sig_bytes]
    exact ⟨h3, _, hd34, rfl, hm1, h6, h7, hd67, rfl, hm2, hpb⟩
  have hsl : src.length = 16 := sig_len hv fl pad hlen
  let Q : Sep.Assn := fun e' le' hp' => e' = E c ∧ TempsHold l le' ∧
    (anyBytes .Freeable c.kB 0 16 ∗ ((mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗
          anyBytes .Freeable c.sB 12 4)) ∗ (Cells .Freeable cs ∗ K))) hp'
  let P0 : Sep.Assn := fun e' le' hp' => e' = E c ∧ TempsHold l le' ∧
    (bytesPtsTo c.kB .Freeable 0 old ∗ (bytesPtsTo c.sB .Freeable 0 src ∗ (Cells .Freeable cs ∗ K))) hp'
  have hcp := triple_assign_copy ge fe f P0 Q (.Evar (i "keep_sigact") tSa) (.Evar (i "sigact") tSa)
    .Freeable .Freeable c.sB Integers.Ptrofs.zero c.kB Integers.Ptrofs.zero src old rfl rfl rfl
    (by rw [hsl]; show ((16 : Nat) : _root_.Int) = sizeof ge.genv_cenv tSa; rw [L.sz_sa]; rfl) (by rw [hold, hsl]) (fun _ => by show _ % alignofBlockcopy ge.genv_cenv tSa = 0; rw [L.al_sa]; rfl) (fun _ => by show _ % alignofBlockcopy ge.genv_cenv tSa = 0; rw [L.al_sa]; rfl)
    (fun e' le' hp' m' hP' _ => by
      obtain ⟨he', hT', hd0, hd1, hdd, heq, hdst, hsrc0⟩ := hP'
      obtain ⟨hS, hRR, hdS, rfl, hsrc, hrr⟩ := hsrc0
      subst he'
      refine ⟨hS, hd0, hRR, hdS, hdd, heq, ?_, hdst, eval_var_local rfl,
        EvalExpr.Elvalue _ _ _ .Full _ (eval_var_local rfl) (DerefLoc.copy rfl),
        semCast_struct_same _ _ _ _ _ _, fun hD' hb' hd' => ?_⟩
      · exact hsrc
      · refine ⟨rfl, hT', hD', _, hd', rfl, ?_, ?_⟩
        · have := anyBytes_of_bytesPtsTo hb'
          rwa [hsl] at this
        · refine ⟨hS, hRR, hdS, rfl, ?_, hrr⟩
          have hx : (mapsto Mptr .Freeable c.sB 0 hv ∗ (mapsto .Mint32 .Freeable c.sB 8 (.Vint fl) ∗
              bytesPtsTo c.sB .Freeable 12 pad)) hS := by rw [sig_bytes]; exact hsrc
          obtain ⟨a1, a2, d12, rfl, x1, a3, a4, d34, rfl, x2, x3⟩ := hx
          have x4 := anyBytes_of_bytesPtsTo x3
          rw [hlen] at x4
          exact ⟨a1, _, d12, rfl, x1, a3, a4, d34, rfl, x2, x4⟩)
  have hP0 : P0 e le (Heap.union hk (Heap.union (Heap.union h3 (Heap.union h6 h7)) hR)) :=
    ⟨he, hT, hk, _, hdk, rfl, hkb, _, hR, hdsR, rfl, hb, hRr⟩
  obtain ⟨o, hp', hs', hd', hag', hR'⟩ := hcp k e le _ hf m hd hag hP0
  refine ⟨o, hp', hs', hd', hag', ?_⟩
  cases o with
  | Normal e1 le1 m1 =>
    obtain ⟨h1, h2, h3'⟩ := hR'
    exact ⟨h1, h2, by rw [eq]; exact h3'⟩
  | Break _ _ _ => exact hR'.elim
  | Continue _ _ _ => exact hR'.elim
  | Return _ _ => exact hR'.elim
  | Goto _ _ _ _ => exact hR'.elim

/-! ## 関数の入口（局所変数2つの割り当て）と return -/

def args (c : Ctx) : List Val :=
  [.Vptr c.dB c.dO, .Vptr c.hnB c.hnO, .Vint c.port, .Vptr c.eB c.eO, .Vlong c.tms]

abbrev l0 (c : Ctx) : List (Ident × Val) :=
  [(i "data", .Vptr c.dB c.dO), (i "hostname", .Vptr c.hnB c.hnO), (i "port", .Vint c.port),
   (i "entry", .Vptr c.eB c.eO), (i "timeoutms", .Vlong c.tms)]

/-- 関数の仕様。事前条件は引数と、場面 S の所有に `G`（錠の状態のセル。P0 は印のセルも）。 -/
def rtSpec (c : Ctx) (G : HProp) (Post : Val → HProp) : FunSpec where
  tyargs := [tEasy, tptr tschar, tint, tEnt, tlong]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = args c ∧ (Cells .Freeable (base c c.ev) ∗ G) hp
  post := Post
  measure := fun _ => 0

def withV (c : Ctx) (b1 b2 : Block) : Ctx := { c with kB := b1, sB := b2 }

abbrev Lall (c : Ctx) : List (Block × Nat) := [(c.kB, 16), (c.sB, 16)]

theorem blocks_E (c : Ctx) : blocksOfEnv DebBookworm2023_28320_u1.prog.prog_comp_env (E c) =
    [(c.sB, 0, 16), (c.kB, 0, 16)] := by
  with_unfolding_all rfl

/-- `return a;`（局所変数の2つのブロックを解放する）。 -/
theorem retE {ge fe f} (hc : ge.genv_cenv = DebBookworm2023_28320_u1.prog.prog_comp_env) (c : Ctx) (hd : c.kB ≠ c.sB)
    (l : List (Ident × Val)) (Hk : HProp) (a : Expr) (v : Val) (R : Sep.ExitConds)
    (hev : ∀ le m, TempsHold l le → EvalExpr ge (E c) le m a v)
    (hcast : ∀ m, Cop.semCast v (typeof a) f.fn_return m = some v)
    (hret : ∀ hp, Hk hp → R.ret v hp) :
    Triple ge fe f (LocalSt (E c) l (Hk ∗ Case3C.Locs (Lall c))) (.Sreturn (some a)) R := by
  refine triple_conseq ge fe f
    (Case3C.ret_locs ge fe f (E c) l Hk (Lall c) a v v (R.ret)
      (fun le m _ hT _ _ => hev le m hT) hcast ?_ ?_ hret)
    (fun _ _ _ x => x)
    (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
  · rw [hc, blocks_E]
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl
    · exact ⟨c.sB, 16, rfl, by simp⟩
    · exact ⟨c.kB, 16, rfl, by simp⟩
  · rw [hc, blocks_E]
    simp [Ne.symm hd]

theorem locs_ne (c : Ctx) (h : Heap) (hL : Case3C.Locs (Lall c) h) : c.kB ≠ c.sB := by
  obtain ⟨h1, h2, hd, rfl, ha, hr⟩ := hL
  obtain ⟨hb, hs, hab⟩ := Case3C.locs_piece hr (List.mem_cons_self)
  exact Case3C.anyBytes_ne ha hab (Case1C.disjoint_sub hs (Heap.disjoint_comm hd) |> Heap.disjoint_comm)
    (by omega) (by omega)

theorem entry (ge : CGenv) (f : Function) (c : Ctx) (G : HProp) (Post : Val → HProp)
    (hc : ge.genv_cenv = DebBookworm2023_28320_u1.prog.prog_comp_env)
    (hvars : f.fn_vars = [(i "keep_sigact", tSa), (i "sigact", tSa)])
    (hparams : f.fn_params = [(i "data", tEasy), (i "hostname", tptr tschar), (i "port", tint),
      (i "entry", tEnt), (i "timeoutms", tlong)])
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (body : ∀ b1 b2, b1 ≠ b2 →
      Triple ge (FunctionEntry2 ge) f
        (LocalSt (E (withV c b1 b2)) (l0 c)
          ((Cells .Freeable (base c c.ev) ∗ G) ∗ Case3C.Locs (Lall (withV c b1 b2))))
        f.fn_body { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Post })
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f) (rtSpec c G Post) vs := by
  by_cases hvs : vs = args c
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  have hnv : listNorepet (varNames f.fn_vars) := by rw [hvars]; decide +kernel
  have hnp : listNorepet (varNames f.fn_params) := by rw [hparams]; decide +kernel
  refine satisfies_internal ge (FunctionEntry2 ge) f _ _
    (fun e le hp => ∃ bs : Block × Block, bs.1 ≠ bs.2 ∧
      LocalSt (E (withV c bs.1 bs.2)) (l0 c)
        ((Cells .Freeable (base c c.ev) ∗ G) ∗ Case3C.Locs (Lall (withV c bs.1 bs.2))) e le hp)
    (fun m hp hf hpre hd hag => ?_) ?_
  rotate_left
  · apply Sep.triple_exists
    intro bs
    intro k e le hp hf m hd hag ⟨hne, hL⟩
    exact body _ _ hne k e le hp hf m hd hag hL
  let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv tSa)
  let a2 := Mem.alloc a1.1 0 (sizeof ge.genv_cenv tSa)
  let c' := withV c a1.2 a2.2
  have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (E c') a2.1 := by
    rw [hvars]
    exact .cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl (.nil _ _))
  obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv
    (by
      intro v hv
      rw [hvars] at hv
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
      rcases hv with rfl | rfl <;> (rw [hc]; decide))
    (Heap.union hp hf) hag
  have hL : Case3C.Locs (Lall c') hl := by
    have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
    rw [hvars, hc] at this
    exact this
  obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
  refine ⟨E c', PTree.set (i "timeoutms") (.Vlong c.tms) (PTree.set (i "entry") (.Vptr c.eB c.eO)
      (PTree.set (i "port") (.Vint c.port) (PTree.set (i "hostname") (.Vptr c.hnB c.hnO)
        (PTree.set (i "data") (.Vptr c.dB c.dO) (createUndefTemps f.fn_temps))))),
    a2.1, hl, FunctionEntry2.intro hnv hnp hdisj hav (by rw [hparams]; rfl),
    Heap.disjoint_union_left.mpr ⟨hd, Heap.disjoint_comm dfh⟩, ?_, ?_⟩
  · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
    exact hagl
  · refine ⟨(a1.2, a2.2), locs_ne c' hl hL, rfl, ?_, ⟨hp, hl, dph, rfl, hpre.2, hL⟩⟩
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;>
      (dsimp only; repeat (first | exact PTree.gss _ _ _ | (rw [PTree.gso _ _ _ _ (by decide)])))

/-- `sigact.sa_flags` を読む（局所の構造体の欄）。 -/
theorem ev_saf {ge : CGenv} {le : TempEnv} {m : Mem} (L : Lay ge.genv_cenv) (c : Ctx) {fl : Integers.Int}
    (hload : Mem.load .Mint32 m c.sB 8 = some (.Vint fl)) :
    EvalExpr ge (E c) le m (.Efield (.Evar (i "sigact") tSa) (i "sa_flags") tint) (.Vint fl) := by
  obtain ⟨co, hco, hf⟩ := L.sa_f
  refine EvalExpr.Elvalue _ c.sB _ .Full _
    (EvalLvalue.Efield_struct _ _ _ c.sB Integers.Ptrofs.zero _ co noattr 8 .Full
      (EvalExpr.Elvalue _ _ _ .Full _ (eval_var_local rfl) (DerefLoc.copy rfl)) rfl hco hf)
    (DerefLoc.value .Mint32 _ rfl ?_)
  exact hload

theorem lv_sa {ge : CGenv} {le : TempEnv} {m : Mem} (c : Ctx) {f : Ident} {ty : Ty} {d : Z}
    (hoff : FOff ge.genv_cenv (i "sigaction__1") f d .Full) :
    EvalLvalue ge (E c) le m (.Efield (.Evar (i "sigact") tSa) f ty) c.sB
      (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.repr d)) .Full := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact EvalLvalue.Efield_struct _ _ _ c.sB Integers.Ptrofs.zero _ co noattr d .Full
      (EvalExpr.Elvalue _ _ _ .Full _ (eval_var_local rfl) (DerefLoc.copy rfl)) rfl hco hf

theorem div_ok (ce : CompositeEnv) (t : Integers.Int64) (m : Mem) :
    Cop.semBinaryOperation ce .Odiv (.Vlong t) tlong (.Vlong (Integers.Int64.repr 1000)) tlong m
      = some (.Vlong (Integers.Int64.divs t (Integers.Int64.repr 1000))) := by
  show (if Integers.Int64.eq (Integers.Int64.repr 1000) Integers.Int64.zero
             || (Integers.Int64.eq t (Integers.Int64.repr Integers.Int64.min_signed) && Integers.Int64.eq (Integers.Int64.repr 1000) Integers.Int64.mone)
          then (none : Option Val) else some (Val.Vlong (Integers.Int64.divs t (Integers.Int64.repr 1000)))) = _
  have h1 : Integers.Int64.eq (Integers.Int64.repr 1000) Integers.Int64.zero = false := by decide
  have h2 : Integers.Int64.eq (Integers.Int64.repr 1000) Integers.Int64.mone = false := by decide
  rw [h1, h2, Bool.and_false, Bool.or_false]; rfl

theorem cells_base (c : Ctx) (v : Val) : Cells .Freeable (base c v)
    = (mapsto .Mint32 .Freeable c.dB (u (nsO c)) (.Vint c.w) ∗ (mapsto Mptr .Freeable c.eB (u c.eO) v ∗ emp)) := rfl

/-- `Curl_resolv` の後: `*entry` の値を取り出す。 -/
theorem open_ent {ge fe f} (c : Ctx) (l : List (Ident × Val)) (K : HProp) (s : Stmt) (R : Sep.ExitConds)
    (h : ∀ x, Triple ge fe f (LocalSt (E c) l (Cells .Freeable (base c x) ∗ K)) s R) :
    Triple ge fe f (LocalSt (E c) l ((fun hp => ∃ x, mapsto Mptr .Freeable c.eB (u c.eO) x hp) ∗
      (mapsto .Mint32 .Freeable c.dB (u (nsO c)) (.Vint c.w) ∗ K))) s R := by
  intro k e le hp hf m hd hag ⟨he, hT, hH⟩
  obtain ⟨h1, h2, hd12, rfl, ⟨x, hx⟩, hr⟩ := hH
  refine h x k e le _ hf m hd hag ⟨he, hT, ?_⟩
  have eq : (Cells .Freeable (base c x) ∗ K) = (mapsto Mptr .Freeable c.eB (u c.eO) x ∗
      (mapsto .Mint32 .Freeable c.dB (u (nsO c)) (.Vint c.w) ∗ K)) := by
    rw [cells_base, sep_emp_eq]; ac_rfl
  rw [eq]
  exact ⟨h1, h2, hd12, rfl, hx, hr⟩

end DebBookworm2023_28320C

namespace DebBookworm2023_28320C
attribute [irreducible] fld u

/-! ## 戦術（衛生を切り、文脈の名前 `L`・`hc`、評価の段の `hT`・`hH`・`hag` を使う） -/

macro "xget" : tactic => `(tactic| focus
  repeat (first
    | exact CC.Sep.mem_setLocal_head _ _ _
    | (apply CC.Sep.mem_setLocal_of_mem'; rotate_left; decide +kernel)
    | exact List.mem_cons_self
    | apply List.mem_cons_of_mem
    | fail "xget")
  done)

syntax "xmem" : tactic
macro_rules
  | `(tactic| xmem) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; xmem))

set_option hygiene false in
syntax "xev" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xev) => `(tactic| first
    | exact EvalExpr.Econst_int _ _
    | exact EvalExpr.Econst_long _ _
    | (apply EvalExpr.Etempvar; apply hT.get; xget)
    | (apply ev_nosig L
       · apply hT.get
         xget
       · apply ldK hH hag
         xmem)
    | (apply ev_saf L
       apply ldK hH hag
       xmem)
    | exact ev_addr_var rfl
    | (apply EvalExpr.Ecast
       · xev
       · rfl)
    | (apply EvalExpr.Ebinop
       · xev
       · xev
       · rfl)
    | (apply EvalExpr.Eunop
       · xev
       · rfl))

syntax "xargs" : tactic
macro_rules
  | `(tactic| xargs) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · xev
       · rfl
       · xargs))

set_option hygiene false in
macro "xstep" : tactic => `(tactic| focus first
  | (apply triple_seq_fwd
     apply triple_set_local_fwd
     intro le m hp hT hH hag
     xev)
  | apply seq_cps
  | (apply simple_then
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       xev
     apply wp_of)
  | refine skip_then (wp_of ?_)
  | refine nop_then (wp_of ?_))

end DebBookworm2023_28320C
