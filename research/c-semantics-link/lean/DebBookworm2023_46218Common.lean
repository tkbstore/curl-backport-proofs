/-
CVE-2023-46218 bookworm: 4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2023-46218.md`（証明の前にコミットした）。

- 構造体の配置 `Lay`（`decide` で示す）
- 場面 S のメモリ（セルの並び `Deb2026_8927.Cells`。構造体はどれもブロックの先頭にある）
- 関数の入口（引数8つ、局所変数 n 個の割り当て）と、ループを1回で抜ける規則
- 式の評価と1文ずつ進める戦術 `xstep`

規則の多くは CVE-2023-38545 の件（`DebBookworm2023_38545Rules`）のものを使う。
-/
import Lean
import GenDebBookworm2023_46218U1
import GenDebBookworm2023_46218U0
import GenDebBookworm2023_46218D1
import GenDebBookworm2023_46218D0
import DebBookworm2023_38545Rules
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_38545C (FOff foff_mk coOf ldO ld_tail cells_cons ExtF callX callX_none callV callV0 callN0
  if_T if_F nop_then tri_rw tri_false assign_idx set_norm e4_none E4 Lof locs_pairwise call_cell cells_split
  cells_set ev_glob_arr ev_addr_var)

set_option maxRecDepth 20000

namespace DebBookworm2023_46218C

abbrev P := Integers.Ptrofs
abbrev i (s : String) : Ident := identOfString s
abbrev z0 : P := Integers.Ptrofs.zero
def vi (n : Z) : Val := .Vint (Integers.Int.repr n)
def vl (n : Z) : Val := .Vlong (Integers.Int64.repr n)
def nul : Val := .Vlong (Integers.Int64.repr 0)
def vp (b : Block) : Val := .Vptr b z0

abbrev tEasy : Ty := tptr (Ty.Tstruct (i "Curl_easy") noattr)
abbrev tCI : Ty := tptr (Ty.Tstruct (i "CookieInfo") noattr)
abbrev tCk : Ty := tptr (Ty.Tstruct (i "Cookie") noattr)
abbrev tPsl : Ty := tptr (Ty.Tstruct (i "psl_ctx_st") noattr)
abbrev tStr : Ty := tptr tschar

/-! ## 構造体の配置（`Cookie` の欄の位置は版で違うので引数にする） -/

/-- `Cookie` の欄の位置（U と D で違う3つ）。 -/
structure CkOff where
  ct : Z     -- creationtime
  pre : Z    -- prefix
  live : Z   -- livecookie

def ckU : CkOff := ⟨56, 60, 63⟩
def ckD : CkOff := ⟨72, 76, 79⟩

structure Lay (ce : CompositeEnv) (k : CkOff) : Prop where
  e_req : FOff ce (i "Curl_easy") (i "req") 0 .Full
  r_sc : FOff ce (i "SingleRequest") (i "setcookies") 0 .Full
  ci_ck : FOff ce (i "CookieInfo") (i "cookies") 0 .Full
  ci_nexp : FOff ce (i "CookieInfo") (i "next_expiration") 504 .Full
  ci_num : FOff ce (i "CookieInfo") (i "numcookies") 512 .Full
  ci_lct : FOff ce (i "CookieInfo") (i "lastct") 520 .Full
  ci_run : FOff ce (i "CookieInfo") (i "running") 524 .Full
  ci_ns : FOff ce (i "CookieInfo") (i "newsession") 525 .Full
  c_next : FOff ce (i "Cookie") (i "next") 0 .Full
  c_name : FOff ce (i "Cookie") (i "name") 8 .Full
  c_value : FOff ce (i "Cookie") (i "value") 16 .Full
  c_path : FOff ce (i "Cookie") (i "path") 24 .Full
  c_spath : FOff ce (i "Cookie") (i "spath") 32 .Full
  c_domain : FOff ce (i "Cookie") (i "domain") 40 .Full
  c_exp : FOff ce (i "Cookie") (i "expires") 48 .Full
  c_ct : FOff ce (i "Cookie") (i "creationtime") k.ct .Full
  c_pre : FOff ce (i "Cookie") (i "prefix") k.pre .Full
  c_live : FOff ce (i "Cookie") (i "livecookie") k.live .Full

macro "lay_tac" : tactic => `(tactic| (constructor <;> first | (apply foff_mk <;> first | rfl | decide) | decide | rfl))

set_option maxHeartbeats 4000000 in
theorem lay_u1 : Lay DebBookworm2023_46218_u1.prog.prog_comp_env ckU := by lay_tac
set_option maxHeartbeats 4000000 in
theorem lay_u0 : Lay DebBookworm2023_46218_u0.prog.prog_comp_env ckU := by lay_tac
set_option maxHeartbeats 4000000 in
theorem lay_d1 : Lay DebBookworm2023_46218_d1.prog.prog_comp_env ckD := by lay_tac
set_option maxHeartbeats 4000000 in
theorem lay_d0 : Lay DebBookworm2023_46218_d0.prog.prog_comp_env ckD := by lay_tac

/-! ## 関数の入口（引数8つ、局所変数 `x` を割り当てる）と `return` -/

def allocB (ce : CompositeEnv) : Mem → List (Ident × Ty) → List Block × Mem
  | m, [] => ([], m)
  | m, (_, ty) :: r =>
    let a := Mem.alloc m 0 (sizeof ce ty)
    ((a.2 :: (allocB ce a.1 r).1), (allocB ce a.1 r).2)

def foldE (ps : List ((Ident × Ty) × Block)) (e : Env) : Env :=
  ps.foldl (fun e p => e.set p.1.1 (p.2, p.1.2)) e

theorem allocB_av (ce : CompositeEnv) : ∀ (x : List (Ident × Ty)) (e0 : Env) (m : Mem),
    AllocVariables ce e0 m x (foldE (List.zip x (allocB ce m x).1) e0) (allocB ce m x).2
  | [], e0, m => .nil _ _
  | (id, ty) :: r, e0, m => by
    refine .cons _ _ _ _ _ _ _ _ _ rfl ?_
    exact allocB_av ce r _ _

theorem allocB_len (ce : CompositeEnv) : ∀ (x : List (Ident × Ty)) (m : Mem), (allocB ce m x).1.length = x.length
  | [], _ => rfl
  | _ :: r, m => by simp [allocB, allocB_len ce r]

/-- 関数の仕様。引数 `args`、事前条件の所有 `Pre`、事後条件 `Post`。 -/
def caSpec (args : List Val) (Pre : HProp) (Post : Val → HProp) : FunSpec where
  tyargs := [tEasy, tCI, tbool, tbool, tStr, tStr, tStr, tbool]
  tyres := tCk
  cc := cc_default
  pre := fun vargs hp => vargs = args ∧ Pre hp
  post := Post
  measure := fun _ => 0

/-- 本体の前条件: 局所変数のブロック `bs`（互いに異なる）と、`Pre` に局所変数の所有を足したもの。 -/
def PB (ce : CompositeEnv) (l0 : List (Ident × Val)) (x : List (Ident × Ty)) (Pre : HProp) : Sep.Assn := fun e le hp =>
  ∃ bs : List Block, bs.length = x.length ∧ (Lof ce x bs).Pairwise (fun a b => a.1 ≠ b.1) ∧
    LocalSt (E4 x bs) l0 (Pre ∗ Case3C.Locs (Lof ce x bs)) e le hp

theorem e4_foldE (x : List (Ident × Ty)) (bs : List Block) : E4 x bs = foldE (List.zip x bs) emptyEnv := rfl

/-- 入口: 局所変数を割り当て、8つの引数を一時変数に入れる。 -/
theorem hentry (ge : CGenv) (f : Function) (Pre : HProp) (Post : Val → HProp)
    (ps : List (Ident × Ty)) (args : List Val) (l0 : List (Ident × Val))
    (hparams : f.fn_params = ps)
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hnv : listNorepet (varNames f.fn_vars))
    (hnp : listNorepet (varNames f.fn_params))
    (hpos : ∀ v ∈ f.fn_vars, 0 < sizeof ge.genv_cenv v.2)
    (hlocs : ∀ bs : List Block, bs.length = f.fn_vars.length →
      Case3C.locsOf ge.genv_cenv (E4 f.fn_vars bs) f.fn_vars = Lof ge.genv_cenv f.fn_vars bs)
    (hbind : ∃ le, bindParameterTemps f.fn_params args (createUndefTemps f.fn_temps) = some le ∧
      ∀ p ∈ l0, le.get p.1 = some p.2) :
    ∀ (m : Mem) (hp hf : Heap), (caSpec args Pre Post).pre args hp → Heap.disjoint hp hf →
        Heap.Agrees (Heap.union hp hf) m →
        ∃ (e : Env) (le : TempEnv) (m1 : Mem) (hl : Heap),
          FunctionEntry2 ge f args m e le m1
          ∧ Heap.disjoint (Heap.union hp hl) hf
          ∧ Heap.Agrees (Heap.union (Heap.union hp hl) hf) m1
          ∧ PB ge.genv_cenv l0 f.fn_vars Pre e le (Heap.union hp hl) := by
  intro m hp hf hpre hd hag
  let bs := (allocB ge.genv_cenv m f.fn_vars).1
  have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (E4 f.fn_vars bs)
      (allocB ge.genv_cenv m f.fn_vars).2 := allocB_av _ _ _ _
  obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv
    (by intro v hv; exact Int.le_of_lt (hpos v hv)) (Heap.union hp hf) hag
  have hL : Case3C.Locs (Lof ge.genv_cenv f.fn_vars bs) hl := by
    have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
    rw [hlocs _ (allocB_len _ _ _)] at this
    exact this
  obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
  obtain ⟨le, hle, hget⟩ := hbind
  refine ⟨E4 f.fn_vars bs, le, _, hl, FunctionEntry2.intro hnv hnp hdisj hav hle,
    Heap.disjoint_union_left.mpr ⟨hd, Heap.disjoint_comm dfh⟩, ?_, ?_⟩
  · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
    exact hagl
  · refine ⟨bs, allocB_len _ _ _, locs_pairwise hL ?_, rfl, ?_, ⟨hp, hl, dph, rfl, hpre.2, hL⟩⟩
    · intro y hy
      obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hy
      have := hpos q.1 (List.of_mem_zip hq).1
      show 0 < (sizeof ge.genv_cenv q.1.2).toNat
      exact Int.lt_toNat.mpr this
    · intro p hp; exact hget p hp

/-- `return a;`（局所変数のブロックを解放する）。 -/
theorem retL {ge fe f} (x : List (Ident × Ty)) (bs : List Block)
    (hblk : blocksOfEnv ge.genv_cenv (E4 x bs) = (Lof ge.genv_cenv x bs).map (fun p => (p.1, 0, (p.2 : _root_.Int))))
    (hpw : (Lof ge.genv_cenv x bs).Pairwise (fun a b => a.1 ≠ b.1))
    (l : List (Ident × Val)) (Hk : HProp) (a : Expr) (v v' : Val) (R : Sep.ExitConds)
    (hev : ∀ le m, TempsHold l le → EvalExpr ge (E4 x bs) le m a v)
    (hcast : ∀ m, Cop.semCast v (typeof a) f.fn_return m = some v')
    (hret : ∀ hp, Hk hp → R.ret v' hp) :
    Triple ge fe f (LocalSt (E4 x bs) l (Hk ∗ Case3C.Locs (Lof ge.genv_cenv x bs))) (.Sreturn (some a)) R := by
  refine triple_conseq ge fe f
    (Case3C.ret_locs ge fe f (E4 x bs) l Hk _ a v v' (R.ret)
      (fun le m _ hT _ _ => hev le m hT) hcast ?_ ?_ hret)
    (fun _ _ _ x => x)
    (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
  · rw [hblk]
    intro y hy
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hy
    exact ⟨p.1, p.2, rfl, hp⟩
  · rw [hblk, List.pairwise_map]
    exact hpw

/-- 本体の前条件から、局所変数のブロックを取り出す。 -/
theorem pb_split {ge : CGenv} {f : Function} {l0 : List (Ident × Val)} {Pre : HProp} {s : Stmt} {R : Sep.ExitConds}
    (h : ∀ bs : List Block, bs.length = f.fn_vars.length →
      (Lof ge.genv_cenv f.fn_vars bs).Pairwise (fun a b => a.1 ≠ b.1) →
      Triple ge (FunctionEntry2 ge) f
        (LocalSt (E4 f.fn_vars bs) l0 (Pre ∗ Case3C.Locs (Lof ge.genv_cenv f.fn_vars bs))) s R) :
    Triple ge (FunctionEntry2 ge) f (PB ge.genv_cenv l0 f.fn_vars Pre) s R := by
  intro k e le hp hf m hd hag ⟨bs, hlen, hpw, hL⟩
  exact h bs hlen hpw k e le hp hf m hd hag hL

/-! ## ループ（本体の1回目で `break` する） -/

theorem loop_brk (ge fe f) (P : Sep.Assn) (s1 s2 : Stmt) (R : Sep.ExitConds)
    (h : Triple ge fe f P s1
      { normal := Sep.Assn.no, brk := R.normal, cont := Sep.Assn.no, ret := R.ret, goto := R.goto }) :
    Triple ge fe f P (.Sloop s1 s2) R := by
  let I : Nat → Sep.Assn := fun n => match n with
    | 0 => Sep.Assn.no
    | _ + 1 => P
  refine Sep.triple_loop ge fe f R I (fun _ => Sep.Assn.no) s1 s2 (fun n => ?_) (fun n => ?_) 1
  · cases n with
    | zero => exact Sep.triple_vacuous ge fe f _ _
    | succ n => exact h
  · exact Sep.triple_vacuous ge fe f _ _

theorem break_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hb : ∀ e le hp, P e le hp → R.brk e le hp) : Triple ge fe f P .Sbreak R :=
  triple_conseq ge fe f (triple_break ge fe f P) (fun _ _ _ x => x) (fun _ _ _ x => x.elim) hb
    (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)

/-- 前条件の所有を弱める。 -/
theorem tri_weak {ge fe f} {E0 : Env} {l : List (Ident × Val)} {A B : HProp} {s : Stmt} {R : Sep.ExitConds}
    (hab : ∀ h, A h → B h) (t : Triple ge fe f (LocalSt E0 l B) s R) : Triple ge fe f (LocalSt E0 l A) s R :=
  triple_conseq ge fe f t (fun _ _ _ ⟨he, hT, hH⟩ => ⟨he, hT, hab _ hH⟩) (fun _ _ _ x => x) (fun _ _ _ x => x)
    (fun _ _ _ x => x) (fun _ _ x => x)

/-- 並びのセルがあるブロックのポインタは有効。 -/
theorem wvC {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : P} {z : Z}
    {v : Val} (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, z, v⟩ ∈ cs)
    (hz : Integers.Ptrofs.unsigned o = z) (hsz : 0 < sizeChunkNat ch) :
    Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true := by
  subst hz
  obtain ⟨h1, c1, a1⟩ := Case5C.sep_l hH hag
  exact cells_weakValid (by decide) c1 a1 hmem hsz

theorem cast_bool_ptr {b : Block} {o : Integers.Ptrofs} {m : Mem}
    (hv : Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true) :
    Cop.semCast (.Vptr b o) (tptr tschar) tbool m = some (.Vint Integers.Int.one) := by
  simp only [Cop.semCast, hv]
  rfl

theorem cast_ofBool_bool (b : Bool) (m : Mem) :
    Cop.semCast (Val.ofBool b) tint tbool m = some (Val.ofBool b) := by
  cases b <;> rfl

/-! ## 式の評価 -/

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

theorem ev_drf {a : Expr} {ty : Ty} {ch : Chunk} {b : Block} {o : P} {v : Val}
    (hacc : accessMode ty = .By_value ch) (hev : EvalExpr ge e le m a (.Vptr b o))
    (hload : Mem.load ch m b (Integers.Ptrofs.unsigned o) = some v) :
    EvalExpr ge e le m (.Ederef a ty) v :=
  EvalExpr.Elvalue _ b o .Full v (EvalLvalue.Ederef _ _ b o hev) (DerefLoc.value ch v hacc hload)

theorem ev_f1 {p sid fld : Ident} {ty : Ty} {chunk : Chunk} {b : Block} {d : Z} {v : Val}
    (hoff : FOff ge.genv_cenv sid fld d .Full)
    (hle : le.get p = some (.Vptr b z0))
    (hacc : accessMode ty = .By_value chunk)
    (hload : Mem.load chunk m b (Integers.Ptrofs.unsigned (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d))) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) fld ty) v :=
  DebBookworm2023_38545C.ev_f1 hoff hle hacc hload

theorem ev_f2 {p sid sid1 f1 f2 : Ident} {ty : Ty} {chunk : Chunk} {b : Block} {d1 d2 : Z} {v : Val}
    (h1 : FOff ge.genv_cenv sid f1 d1 .Full) (h2 : FOff ge.genv_cenv sid1 f2 d2 .Full)
    (hle : le.get p = some (.Vptr b z0))
    (hacc : accessMode ty = .By_value chunk)
    (hload : Mem.load chunk m b (Integers.Ptrofs.unsigned (Integers.Ptrofs.add (Integers.Ptrofs.add z0
      (Integers.Ptrofs.repr d1)) (Integers.Ptrofs.repr d2))) = some v) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 ty) v :=
  DebBookworm2023_38545C.ev_f2 h1 h2 hle hacc hload

/-- `&p->f`。 -/
theorem ev_addr_f1 {p sid fld : Ident} {ty : Ty} {b : Block} {d : Z}
    (hoff : FOff ge.genv_cenv sid fld d .Full) (hle : le.get p = some (.Vptr b z0)) :
    EvalExpr ge e le m
      (.Eaddrof (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) fld ty) (tptr ty))
      (.Vptr b (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d))) := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact EvalExpr.Eaddrof _ _ _ _ (EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr _ .Full
    (EvalExpr.Elvalue _ _ _ .Full _ (EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ hle)) (DerefLoc.copy rfl))
    rfl hco hf)

/-- `p->f`（`f` は配列）は、その欄の番地に評価される。 -/
theorem ev_arrf {p sid fld : Ident} {ty : Ty} {n : Z} {b : Block} {d : Z}
    (hoff : FOff ge.genv_cenv sid fld d .Full) (hle : le.get p = some (.Vptr b z0)) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) fld (tarray ty n))
      (.Vptr b (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d))) := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact EvalExpr.Elvalue _ _ _ .Full _ (Deb2026_8927.lv_f1 hle hco hf) (DerefLoc.reference rfl)

/-- 局所変数の配列は、そのブロックの先頭に評価される。 -/
theorem ev_loc_arr {id : Ident} {ty : Ty} {n : Z} {b : Block} (hget : e.get id = some (b, tarray ty n)) :
    EvalExpr ge e le m (.Evar id (tarray ty n)) (.Vptr b z0) :=
  EvalExpr.Elvalue _ b z0 .Full _ (eval_var_local hget) (DerefLoc.reference rfl)

end ev

/-! ## 場面 S -/

structure Ctx where
  dB : Block    -- data
  cB : Block    -- c（struct CookieInfo）
  lB : Block    -- lineptr（"a=b"）
  mB : Block    -- domain
  coB : Block   -- calloc が返す co
  kB : Block    -- strdup(domain)（co->domain になる）
  sB : Block    -- strstore が co->name・co->value に書くもの
  pB : Block    -- Curl_psl_use が返す psl
  lct : Integers.Int    -- c->lastct
  k0 : Integers.Int     -- co->domain[0]（ポインタが有効であることを言うために所有する1バイト）
  m0 : Integers.Int     -- domain[0]
  s0 : Integers.Int     -- sB の先頭のバイト
  p0 : Integers.Int     -- psl の先頭のバイト
  t0 : Integers.Int64   -- time(NULL)
  sl : Val → Integers.Int64   -- strlen の戻り値（引数ごと）
  dl : Integers.Int64   -- strlen(domain)
  cl : Integers.Int64   -- strlen(co->domain)

/-- 場面の条件。 -/
structure Sc (c : Ctx) : Prop where
  sl_l : c.sl (vp c.lB) = Integers.Int64.repr 3
  sl_m : c.sl (vp c.mB) = c.dl
  sl_k : c.sl (vp c.kB) = c.cl
  dl_lt : Integers.Int64.ltu c.dl (Integers.Int64.repr 256) = true
  cl_lt : Integers.Int64.ltu c.cl (Integers.Int64.repr 256) = true

/-- 入口のメモリ（4つの翻訳単位で共通。`Cookie` の欄の位置 `k` だけが違う）。 -/
abbrev cells0 (k : CkOff) (c : Ctx) : List Deb2026_8927.Cell :=
  [ ⟨.Mint8unsigned, c.dB, 0, vi 0⟩,     -- data->req.setcookies
    ⟨.Mbool, c.cB, 524, vi 1⟩,           -- c->running
    ⟨.Mint32, c.cB, 520, .Vint c.lct⟩,   -- c->lastct
    ⟨Mptr, c.coB, 8, nul⟩,               -- co->name
    ⟨Mptr, c.coB, 16, nul⟩,              -- co->value
    ⟨Mptr, c.coB, 24, nul⟩,              -- co->path
    ⟨Mptr, c.coB, 40, nul⟩,              -- co->domain
    ⟨.Mint8unsigned, c.coB, k.pre, vi 0⟩, -- co->prefix
    ⟨.Mbool, c.coB, k.live, vi 0⟩,       -- co->livecookie
    ⟨.Mint32, c.coB, k.ct, vi 0⟩,        -- co->creationtime
    ⟨.Mint8signed, c.lB, 0, vi 97⟩,      -- lineptr[0] = 'a'
    ⟨.Mint8signed, c.lB, 1, vi 61⟩,      -- lineptr[1] = '='
    ⟨.Mint8signed, c.lB, 2, vi 98⟩,      -- lineptr[2] = 'b'
    ⟨.Mint8signed, c.lB, 3, vi 0⟩,       -- lineptr[3] = 0
    ⟨Mptr, c.cB, 0, nul⟩,                -- c->cookies[0]（P0 の経路で読む）
    ⟨.Mint64, c.cB, 512, vl 0⟩,          -- c->numcookies
    ⟨.Mint64, c.coB, 48, vl 0⟩,          -- co->expires
    ⟨Mptr, c.coB, 0, nul⟩,               -- co->next
    ⟨.Mint8unsigned, c.kB, 0, .Vint c.k0⟩,
    ⟨.Mint8unsigned, c.mB, 0, .Vint c.m0⟩,
    ⟨.Mint8unsigned, c.sB, 0, .Vint c.s0⟩,
    ⟨.Mint8unsigned, c.pB, 0, .Vint c.p0⟩ ]

def args (c : Ctx) : List Val := [vp c.dB, vp c.cB, vi 1, vi 1, vp c.lB, vp c.mB, nul, vi 0]

abbrev l0 (c : Ctx) : List (Ident × Val) :=
  [(i "data", vp c.dB), (i "c", vp c.cB), (i "httpheader", vi 1), (i "noexpire", vi 1),
   (i "lineptr", vp c.lB), (i "domain", vp c.mB), (i "path", nul), (i "secure", vi 0)]

/-! ## 外部関数の仕様 -/

abbrev tyF (a : List Ty) (r : Ty) : Ty := .Tfunction a r cc_default

/-- `strlen(p)` は `c.sl p` を返し、メモリを変えない。 -/
def lenSpec (c : Ctx) (p : Val) : FunSpec where
  tyargs := [tStr]
  tyres := tulong
  cc := cc_default
  pre := fun vargs hp => vargs = [p] ∧ emp hp
  post := fun v hp => v = .Vlong (c.sl p) ∧ emp hp
  measure := fun _ => 0

/-- `strstore(&co->f, s, n)`（U）: `co->f`（位置 `d`）に NULL でない `sB` を書く。 -/
def storeSpecU (c : Ctx) (d : Z) : FunSpec where
  tyargs := [tptr tStr, tStr, tulong]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => (∃ a b, vargs = [.Vptr c.coB (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d)), a, b]) ∧
    ∃ v0, cellP .Freeable ⟨Mptr, c.coB, d, v0⟩ hp
  post := fun _ hp => cellP .Freeable ⟨Mptr, c.coB, d, vp c.sB⟩ hp
  measure := fun _ => 0

/-- `Curl_strntolower(dst, src, n)`: `dst` の 256 バイトに、`Lw dst src` が成り立つ中身を書く。 -/
def lowerSpec (Lw : Block → Val → HProp) (a : Block × Val) : FunSpec where
  tyargs := [tStr, tStr, tulong]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => (∃ n, vargs = [vp a.1, a.2, n]) ∧ anyBytes .Freeable a.1 0 256 hp
  post := fun _ hp => Lw a.1 a.2 hp
  measure := fun _ => 0

/-- P1 の `psl_is_cookie_domain_acceptable(psl, lcase, lcookie)`: 2つ目・3つ目の引数が
    `Curl_strntolower` の出力（`Lw lcase domain`・`Lw lcookie co->domain`）であることを求め、0 を返す。 -/
def pslSpec1 (c : Ctx) (Lw : Block → Val → HProp) (a : Block × Block) : FunSpec where
  tyargs := [tPsl, tStr, tStr]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [vp c.pB, vp a.1, vp a.2] ∧ (Lw a.1 (vp c.mB) ∗ Lw a.2 (vp c.kB)) hp
  post := fun v hp => v = vi 0 ∧ (Lw a.1 (vp c.mB) ∗ Lw a.2 (vp c.kB)) hp
  measure := fun _ => 0

/-- P0 の `psl_is_cookie_domain_acceptable(psl, domain, co->domain)`: 引数が元の `domain`・`co->domain` の
    ポインタそのものであることを求め、1 を返す。 -/
def pslSpec0 (c : Ctx) : FunSpec where
  tyargs := [tPsl, tStr, tStr]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [vp c.pB, vp c.mB, vp c.kB] ∧ emp hp
  post := fun v hp => v = vi 1 ∧ emp hp
  measure := fun _ => 0

/-- 4つの翻訳単位で共通の外部関数（P1・P0 とも）。 -/
structure XC (ge : CGenv) (c : Ctx) : Prop where
  time : ExtF ge "time" (tyF [tptr tlong] tlong) (fun _ : Unit => retSpec [tptr tlong] tlong (.Vlong c.t0))
  calloc : ExtF ge "calloc" (tyF [tulong, tulong] (tptr tvoid))
    (fun _ : Unit => retSpec [tulong, tulong] (tptr tvoid) (vp c.coB))
  len : ExtF ge "strlen" (tyF [tStr] tulong) (lenSpec c)
  inv : ExtF ge "invalid_octets" (tyF [tStr] tint) (fun _ : Unit => retSpec [tStr] tint (vi 0))
  dup : ExtF ge "strdup" (tyF [tStr] tStr) (fun _ : Unit => retSpec [tStr] tStr (vp c.kB))
  ipn : ExtF ge "Curl_host_is_ipnum" (tyF [tStr] tbool) (fun _ : Unit => retSpec [tStr] tbool (vi 0))
  puse : ExtF ge "Curl_psl_use" (tyF [tEasy] tPsl) (fun _ : Unit => retSpec [tEasy] tPsl (vp c.pB))
  prel : ExtF ge "Curl_psl_release" (tyF [tEasy] tvoid) (fun _ : Unit => retSpec [tEasy] tvoid .Vundef)
  free : ExtF ge "freecookie" (tyF [tCk] tvoid) (fun _ : Unit => retSpec [tCk] tvoid .Vundef)

/-- U の解析で呼ぶ外部関数。 -/
structure XU (ge : CGenv) (c : Ctx) : Prop where
  cspn : ExtF ge "strcspn" (tyF [tStr, tStr] tulong) (fun _ : Unit => retSpec [tStr, tStr] tulong (vl 1))
  mchr : ExtF ge "memchr" (tyF [tptr tvoid, tint, tulong] (tptr tvoid))
    (fun _ : Unit => retSpec [tptr tvoid, tint, tulong] (tptr tvoid) nul)
  store : ExtF ge "strstore" (tyF [tptr tStr, tStr, tulong] tvoid) (storeSpecU c)
  lit3 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_9") = some b
  lit10 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_10") = some b

/-! ## 戦術（衛生を切り、文脈の名前 `L`・`hs9`・`hs10`、評価の段の `hT`・`hH`・`hag` を使う） -/


-- セルの並びから読む（番地が一致するセルを探す。入れ子の `by` を使わず、失敗は後戻りする）。
set_option hygiene false in
syntax "yld" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| yld) => `(tactic| first
    | (apply ldO hH hag List.mem_cons_self; first | decide | rfl)
    | (have hH := ld_tail hH; yld))

-- 並びの中で、ブロック `b` の番地 0 にあるセル。
set_option hygiene false in
syntax "ymem0" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| ymem0) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; ymem0))


/-! ## 構造体の欄への代入 -/

theorem asg_f1 {ge fe f} (E0 : Env) (l : List (Ident × Val)) (K : HProp) (cs : List Deb2026_8927.Cell) (idx : Nat)
    (x : Deb2026_8927.Cell) {p sid fld : Ident} {ty : Ty} {d : Z} (a2 : Expr) (vnew : Val)
    (hoff : FOff ge.genv_cenv sid fld d .Full) (hx : cs[idx]? = some x)
    (hacc : accessMode ty = .By_value x.chunk)
    (hofs : x.o = Integers.Ptrofs.unsigned (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d)))
    (hle : ∀ le, TempsHold l le → le.get p = some (.Vptr x.b z0))
    (hrv : ∀ le m, TempsHold l le →
        ∃ v2, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) ty m = some vnew) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K))
      (.Sassign (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) fld ty) a2)
      (.only (LocalSt E0 l (Cells .Freeable (cs.set idx { x with v := vnew }) ∗ K))) := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact assign_idx ge fe f E0 l K cs idx x _ a2 _ vnew hx hacc hofs
    (fun le m hT => Deb2026_8927.lv_f1 (hle le hT) hco hf) hrv

theorem asg_f2 {ge fe f} (E0 : Env) (l : List (Ident × Val)) (K : HProp) (cs : List Deb2026_8927.Cell) (idx : Nat)
    (x : Deb2026_8927.Cell) {p sid sid1 f1 f2 : Ident} {ty : Ty} {d1 d2 : Z} (a2 : Expr) (vnew : Val)
    (hoff1 : FOff ge.genv_cenv sid f1 d1 .Full) (hoff2 : FOff ge.genv_cenv sid1 f2 d2 .Full)
    (hx : cs[idx]? = some x)
    (hacc : accessMode ty = .By_value x.chunk)
    (hofs : x.o = Integers.Ptrofs.unsigned (Integers.Ptrofs.add (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d1))
      (Integers.Ptrofs.repr d2)))
    (hle : ∀ le, TempsHold l le → le.get p = some (.Vptr x.b z0))
    (hrv : ∀ le m, TempsHold l le →
        ∃ v2, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) ty m = some vnew) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K))
      (.Sassign (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 ty) a2)
      (.only (LocalSt E0 l (Cells .Freeable (cs.set idx { x with v := vnew }) ∗ K))) := by
  obtain ⟨co, hco, hf⟩ := hoff1
  obtain ⟨co1, hco1, hf1⟩ := hoff2
  exact assign_idx ge fe f E0 l K cs idx x _ a2 _ vnew hx hacc hofs
    (fun le m hT => Deb2026_8927.lv_f2 (hle le hT) hco hf hco1 hf1) hrv

/-- U の `cells0` での欄の位置（代入する欄だけ）。 -/
def idxOf : String → Option Nat
  | "setcookies" => some 0 | "lastct" => some 2 | "name" => some 3 | "value" => some 4 | "path" => some 5
  | "domain" => some 6 | "prefix" => some 7 | "livecookie" => some 8 | "creationtime" => some 9
  | "numcookies" => some 15 | _ => none

/-! ## 形で選ぶ戦術（失敗する候補を試さない） -/

open Lean Elab Tactic Meta in
/-- `Expr`（Lean の項）の定数名の最後の部分から、先頭の `_` を除いたもの。 -/
def identStr (e : Lean.Expr) : Option String :=
  match e.getAppFn.constName? with
  | some n => match n with
    | .str _ s => some (if s.startsWith "_" then (s.drop 1).toString else s)
    | _ => none
  | none => none

/-- 欄の名前 → `Lay` の欄。 -/
def fldOf : String → Option String
  | "running" => some "ci_run" | "lastct" => some "ci_lct" | "newsession" => some "ci_ns"
  | "numcookies" => some "ci_num" | "next_expiration" => some "ci_nexp" | "cookies" => some "ci_ck"
  | "name" => some "c_name" | "value" => some "c_value" | "path" => some "c_path" | "spath" => some "c_spath"
  | "domain" => some "c_domain" | "expires" => some "c_exp" | "creationtime" => some "c_ct"
  | "prefix" => some "c_pre" | "livecookie" => some "c_live" | "next" => some "c_next"
  | "setcookies" => some "r_sc"
  | _ => none

syntax "ycallN" str : tactic

open Lean Elab Tactic Meta in
set_option hygiene false in
/-- `p->f`・`p->f1.f2` を `Lay` の欄で評価する。 -/
elab "yfld" : tactic => do
  let g ← getMainTarget
  let g := (← instantiateMVars g).consumeMData
  let args := g.getAppArgs
  let a ← whnfR args[args.size - 2]!
  unless a.isAppOfArity ``Expr.Efield 3 do throwError "yfld: not a field"
  let some fs := identStr (a.getArg! 1) | throwError "yfld: field name"
  Lean.Elab.Term.withoutErrToSorry do
  let inner := a.getArg! 0
   if inner.isAppOfArity ``Expr.Efield 3 then
    evalTactic (← `(tactic| (apply ev_f2 L.e_req L.r_sc (hT.get (by xget)) rfl; yld)))
   else
    let some lf := fldOf fs | throwError "yfld: unknown field {fs}"
    let id := mkIdent (Name.mkStr `L lf)
    evalTactic (← `(tactic| (apply ev_f1 $id (hT.get (by xget)) rfl; yld)))


open Lean Elab Tactic Meta in
set_option hygiene false in
/-- 式の形で規則を選んで評価する（`yev` の代わり。失敗した所の誤りがそのまま出る）。 -/
partial def yevM : TacticM Unit := do
  let g ← getMainTarget
  let g := (← instantiateMVars g).consumeMData
  let args := g.getAppArgs
  let a ← whnfR args[args.size - 2]!
  let sub (k : List (TacticM Unit)) : TacticM Unit := do
    let gs ← getGoals
    let gs ← gs.filterM (fun g => do return (← isProp (← g.getType)))
    let mut rest := gs
    for t in k do
      match rest with
      | g1 :: r => setGoals [g1]; t; rest := (← getGoals) ++ r
      | [] => throwError "yevM: missing goal"
    let rest2 ← rest.filterM (fun g => do return !(← g.isAssigned))
    setGoals rest2
  let rflT : TacticM Unit := evalTactic (← `(tactic| rfl))
  if a.isAppOf ``Expr.Econst_int then evalTactic (← `(tactic| exact EvalExpr.Econst_int _ _))
  else if a.isAppOf ``Expr.Econst_long then evalTactic (← `(tactic| exact EvalExpr.Econst_long _ _))
  else if a.isAppOf ``Expr.Esizeof then evalTactic (← `(tactic| exact EvalExpr.Esizeof _ _))
  else if a.isAppOf ``Expr.Etempvar then evalTactic (← `(tactic| (apply EvalExpr.Etempvar; apply hT.get; xget)))
  else if a.isAppOf ``Expr.Efield && ((a.getArg! 2).isAppOf ``tarray || (a.getArg! 2).isAppOf ``Ty.Tarray) then
    evalTactic (← `(tactic| exact ev_arrf L.ci_ck (hT.get (by xget))))
  else if a.isAppOf ``Expr.Efield then evalTactic (← `(tactic| yfld))
  else if a.isAppOf ``Expr.Eaddrof then
    let inner ← whnfR (a.getArg! 0)
    let some fs := identStr (inner.getArg! 1) | throwError "yevM: addrof"
    let some lf := fldOf fs | throwError "yevM: addrof field {fs}"
    let id := mkIdent (Name.mkStr `L lf)
    evalTactic (← `(tactic| exact ev_addr_f1 $id (hT.get (by xget))))
  else if a.isAppOf ``Expr.Evar then
    let some nm := identStr (a.getArg! 0) | throwError "yevM: var"
    if nm == "__stringlit_9" then evalTactic (← `(tactic| exact ev_glob_arr (e4_none _ _ _ (by decide +kernel)) hs9))
    else if nm == "__stringlit_10" then evalTactic (← `(tactic| exact ev_glob_arr (e4_none _ _ _ (by decide +kernel)) hs10))
    else evalTactic (← `(tactic| (apply ev_loc_arr; with_unfolding_all rfl)))
  else if a.isAppOf ``Expr.Ederef then
    evalTactic (← `(tactic| apply ev_drf rfl))
    sub [yevM, evalTactic (← `(tactic| yld))]
  else if a.isAppOf ``Expr.Ecast then
    evalTactic (← `(tactic| apply EvalExpr.Ecast))
    sub [yevM, evalTactic (← `(tactic| first
      | rfl
      | exact cast_ofBool_bool _ _
      | (apply cast_bool_ptr; apply wvC (z := 0) hH hag; ymem0; decide; decide)))]
  else if a.isAppOf ``Expr.Ebinop then
    evalTactic (← `(tactic| apply EvalExpr.Ebinop))
    sub [yevM, yevM, rflT]
  else if a.isAppOf ``Expr.Eunop then
    evalTactic (← `(tactic| apply EvalExpr.Eunop))
    sub [yevM, evalTactic (← `(tactic| first
      | rfl
      | (apply Deb2026_8927.notbool_vptr; apply wvC (z := 0) hH hag; ymem0; decide; decide)))]
  else throwError "yevM: unknown expression {a}"

elab "yev2" : tactic => Lean.Elab.Term.withoutErrToSorry yevM

set_option hygiene false in
syntax "yev" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| yev) => `(tactic| yev2)

set_option hygiene false in
syntax "yargs" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| yargs) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · yev
       · rfl
       · yargs))

macro "ynorm" : tactic => `(tactic| first
  | (refine set_norm (v' := vi 0) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 1) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 97) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 61) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 98) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 0) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 1) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 3) (by decide +kernel) ?_)
  | (refine set_norm (v' := nul) (by decide +kernel) ?_))

set_option hygiene false in
macro "ystep" : tactic => `(tactic| focus first
  | apply seq_cps
  | (apply simple_then
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       yev
     apply wp_of
     try ynorm)
  | refine skip_then (wp_of ?_)
  | refine nop_then (wp_of ?_)
  | refine break_then (wp_of ?_)
  | apply loop_brk)

set_option hygiene false in
macro "yif" : tactic => `(tactic| first
  | (apply if_T
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · yev
       · rfl)
  | (apply if_F
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · yev
       · rfl)
  | (apply if_T
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · yev
       · apply Deb2026_8927.boolVal_vptr
         apply wvC (z := 0) hH hag
         · ymem0
         · decide
         · decide)
  | (apply if_T
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · yev
       · refine (Deb2026_8927.boolVal_ofBool _ _ _ (by first | exact .inl rfl | exact .inr rfl)).trans ?_
         first | exact congrArg some sc.dl_lt | exact congrArg some sc.cl_lt))

-- 所有を触らない外部関数の呼び出し（戻り値を一時変数に入れる／入れない）。
set_option hygiene false in
macro "ycall" x:term : tactic => `(tactic| first
  | (apply simple_then
     · exact callV0 $x () rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel)) (fun le m hT => by yargs)
         (fun _ h => h) (fun _ _ h => h)
     apply wp_of)
  | (apply simple_then
     · exact callN0 $x () rfl _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel)) (fun le m hT => by yargs)
         (fun _ h => h) (fun _ _ h => h.2)
     apply wp_of))

set_option hygiene false in
macro "yasg1" idx:num "," off:term : tactic => `(tactic| (
  apply simple_then
  · apply asg_f1 (idx := $idx) (hoff := $off) (hx := rfl) (hacc := rfl)
    case hofs => first | decide | rfl
    case hle => exact fun le hT => hT.get (by xget)
    case hrv =>
      intro le m hT
      apply Exists.intro
      constructor
      · yev
      · rfl
  apply wp_of
  dsimp only [List.set]))

set_option hygiene false in
macro "yasg2" idx:num : tactic => `(tactic| (
  apply simple_then
  · apply asg_f2 (idx := $idx) (hoff1 := L.e_req) (hoff2 := L.r_sc) (hx := rfl) (hacc := rfl)
    case hofs => first | decide | rfl
    case hle => exact fun le hT => hT.get (by xget)
    case hrv =>
      intro le m hT
      apply Exists.intro
      constructor
      · yev
      · rfl
  apply wp_of
  dsimp only [List.set]))

set_option hygiene false in
macro "yset" : tactic => `(tactic| (
  apply simple_then
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    yev
  apply wp_of
  try ynorm))

open Lean Elab Tactic Meta in
set_option hygiene false in
/-- 1文ずつ、文の形で規則を選んで進める。呼び出しは `ycallN "<名前>"`（証明のファイルで規則を与える）。 -/
partial def ygoLoop (n : Nat) : TacticM Unit := do
  if n = 0 then return
  let gs ← getGoals
  if gs.isEmpty then return
  let g ← getMainTarget
  let g := (← instantiateMVars g).consumeMData
  unless g.isAppOf ``Sep.Triple do return
  let args := g.getAppArgs
  let s ← whnf args[args.size - 2]!
  let hd := s.getAppFn.constName?.getD `none
  let extra := if s.isAppOf ``Stmt.Scall then toString ((identStr ((s.getArg! 1).getArg! 0)).getD "") else ""
  let _ := (hd, extra)
  let s0 ← saveState
  let ok : Bool ← try Lean.Elab.Term.withoutErrToSorry (do
    if s.isAppOf ``Stmt.Ssequence then
      evalTactic (← `(tactic| apply seq_cps))
    else if s.isAppOf ``Stmt.Sset then
      evalTactic (← `(tactic| yset))
      if (← instantiateMVars (← getMainTarget)).hasExprMVar then throwError "yset left a metavariable"
    else if s.isAppOf ``Stmt.Sifthenelse then
      evalTactic (← `(tactic| yif))
    else if s.isAppOf ``Stmt.Sskip then
      evalTactic (← `(tactic| refine skip_then (wp_of ?_)))
    else if s.isAppOf ``Stmt.Sbreak then
      evalTactic (← `(tactic| refine break_then (wp_of ?_)))
    else if s.isAppOf ``Stmt.Sloop then
      evalTactic (← `(tactic| first | refine nop_then (wp_of ?_) | apply loop_brk))
    else if s.isAppOf ``Stmt.Sassign then
      let lhs ← whnfR (s.getArg! 0)
      let some fs := identStr (lhs.getArg! 1) | throwError "assign: field"
      let some ix := idxOf fs | throwError "assign: unknown field {fs}"
      let inner ← whnfR (lhs.getArg! 0)
      if inner.isAppOf ``Expr.Efield then
        evalTactic (← `(tactic| yasg2 $(Syntax.mkNumLit (toString ix))))
      else
        let some lf := fldOf fs | throwError "assign: lay {fs}"
        let id := mkIdent (Name.mkStr `L lf)
        evalTactic (← `(tactic| yasg1 $(Syntax.mkNumLit (toString ix)), $id))
      if (← instantiateMVars (← getMainTarget)).hasExprMVar then throwError "yasg left a metavariable"
    else if s.isAppOf ``Stmt.Scall then
      let callee := s.getArg! 1
      let some nm := identStr (callee.getArg! 0) | throwError "callee"
      let nm ← if nm == "strstore" then do
          let hd ← whnfR ((← whnfR (s.getArg! 2)).getArg! 1)
          let fe ← whnfR (hd.getArg! 0)
          pure (nm ++ "_" ++ ((identStr (fe.getArg! 1)).getD "?"))
        else pure nm
      evalTactic (← `(tactic| ycallN $(Syntax.mkStrLit nm)))
    else throwError "stop"
    pure true) catch _ => (do s0.restore; pure false)
  if ok then ygoLoop (n - 1)

elab "ygo" : tactic => ygoLoop 100000
elab "ygon" n:num : tactic => ygoLoop n.getNat

macro "yrun" : tactic => `(tactic| repeat (first | ystep | yif))

end DebBookworm2023_46218C
