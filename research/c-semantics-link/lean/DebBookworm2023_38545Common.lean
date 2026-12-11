/-
CVE-2023-38545 bookworm: 4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2023-38545.md`（証明の前にコミットした）。

- 構造体の配置 `Lay`（4つの翻訳単位で同じ。`decide` で示す）
- 場面 S のメモリ（セルの並び `Deb2026_8927.Cells`。構造体と緩衝はどれもブロックの先頭にある）
- 外部関数の仕様
- 式の評価・代入・呼び出しの規則、goto の着地点から戻るまでの規則
- 戦術 `xev`（式の評価）

`callX`・`callX_none`・`callV`・`if_T`・`if_F`・`nop_then`・`tri_rw` は CVE-2023-28320 の件の Common から写した。
-/
import GenDebBookworm2023_38545U1
import GenDebBookworm2023_38545U0
import GenDebBookworm2023_38545D1
import GenDebBookworm2023_38545D0
import Deb2026_8927Cells
import Deb2026_3805Common
import Deb2026_1965Tac
import Deb2025_10148Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)

set_option maxRecDepth 20000

namespace DebBookworm2023_38545C

abbrev P := Integers.Ptrofs
abbrev i (s : String) : Ident := identOfString s
abbrev z0 : P := Integers.Ptrofs.zero

/-! ## 構造体の配置 -/

def FOff (ce : CompositeEnv) (sid f : Ident) (d : Z) (bf : Bitfield) : Prop :=
  ∃ co, ce.get sid = some co ∧ fieldOffset ce f co.co_members = .OK (d, bf)

structure Lay (ce : CompositeEnv) : Prop where
  cf_conn : FOff ce (i "Curl_cfilter") (i "conn") 0 .Full
  cn_sp : FOff ce (i "connectdata") (i "socks_proxy") 0 .Full
  pi_pt : FOff ce (i "proxy_info") (i "proxytype") 0 .Full
  cn_bits : FOff ce (i "connectdata") (i "bits") 4 .Full
  cb_hp : FOff ce (i "ConnectBits") (i "httpproxy") 0 (.Bits .I32 .Unsigned 0 1)
  cb_v6 : FOff ce (i "ConnectBits") (i "ipv6_ip") 0 (.Bits .I32 .Unsigned 1 1)
  cn_gss : FOff ce (i "connectdata") (i "socks5_gssapi_enctype") 8 .Full
  e_state : FOff ce (i "Curl_easy") (i "state") 0 .Full
  us_buf : FOff ce (i "UrlState") (i "buffer") 0 .Full
  e_set : FOff ce (i "Curl_easy") (i "set") 24 .Full
  ud_auth : FOff ce (i "UserDefined") (i "socks5auth") 0 .Full
  sx_state : FOff ce (i "socks_state") (i "state") 0 .Full
  sx_out : FOff ce (i "socks_state") (i "outstanding") 8 .Full
  sx_outp : FOff ce (i "socks_state") (i "outp") 16 .Full
  sx_host : FOff ce (i "socks_state") (i "hostname") 24 .Full
  sx_port : FOff ce (i "socks_state") (i "remote_port") 32 .Full
  sx_user : FOff ce (i "socks_state") (i "proxy_user") 40 .Full

def coOf (ce : CompositeEnv) (id : Ident) : Composite :=
  match ce.get id with
  | some co => co
  | none => { co_su := .Struct, co_members := [], co_attr := noattr,
              co_sizeof := 0, co_alignof := 1, co_rank := 0 }

theorem foff_mk {ce : CompositeEnv} {sid f : Ident} {d : Z} {bf : Bitfield} (h1 : ce.get sid = some (coOf ce sid))
    (h2 : fieldOffset ce f (coOf ce sid).co_members = .OK (d, bf)) : FOff ce sid f d bf := ⟨_, h1, h2⟩

macro "lay_tac" : tactic => `(tactic| (constructor <;> first | (apply foff_mk <;> first | rfl | decide) | decide | rfl))

set_option maxHeartbeats 4000000 in
theorem lay_u1 : Lay DebBookworm2023_38545_u1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 4000000 in
theorem lay_u0 : Lay DebBookworm2023_38545_u0.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 4000000 in
theorem lay_d1 : Lay DebBookworm2023_38545_d1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 4000000 in
theorem lay_d0 : Lay DebBookworm2023_38545_d0.prog.prog_comp_env := by lay_tac

/-! ## 場面 S のメモリ -/

/-- 場面のブロックと値。構造体・緩衝・ホスト名はどれもブロックの先頭（番地の差分 0）にある。 -/
structure Ctx where
  cfB : Block   -- cf
  cnB : Block   -- conn
  dB : Block    -- data
  sxB : Block   -- sx
  bB : Block    -- data->state.buffer（socksreq）
  hnB : Block   -- sx->hostname
  bw : Integers.Int       -- conn->bits の 32 bit の単位
  port : Integers.Int     -- sx->remote_port
  n : Integers.Int64      -- strlen(sx->hostname)

def vi (n : Z) : Val := .Vint (Integers.Int.repr n)
def vl (n : Z) : Val := .Vlong (Integers.Int64.repr n)
def nul : Val := .Vlong (Integers.Int64.repr 0)
def vp (b : Block) : Val := .Vptr b z0

abbrev tCf : Ty := tptr (Ty.Tstruct (i "Curl_cfilter") noattr)
abbrev tSx : Ty := tptr (Ty.Tstruct (i "socks_state") noattr)
abbrev tEasy : Ty := tptr (Ty.Tstruct (i "Curl_easy") noattr)

/-- 構造体の欄のセル（4つの場面で共通の部分）。`st`・`os`・`op` は `sx->state`・`sx->outstanding`・`sx->outp`。 -/
abbrev fixed (c : Ctx) (st : Val) (os : Val) (op : Val) : List Deb2026_8927.Cell :=
  [ ⟨Mptr, c.cfB, 0, vp c.cnB⟩,                 -- cf->conn
    ⟨.Mint8unsigned, c.cnB, 0, vi 7⟩,           -- conn->socks_proxy.proxytype = CURLPROXY_SOCKS5_HOSTNAME
    ⟨.Mint32, c.cnB, 4, .Vint c.bw⟩,            -- conn->bits
    ⟨.Mint32, c.cnB, 8, vi 0⟩,                  -- conn->socks5_gssapi_enctype
    ⟨Mptr, c.dB, 0, vp c.bB⟩,                   -- data->state.buffer
    ⟨.Mint8unsigned, c.dB, 24, vi 1⟩,           -- data->set.socks5auth = CURLAUTH_BASIC
    ⟨.Mint32, c.sxB, 0, st⟩,                    -- sx->state
    ⟨.Mint64, c.sxB, 8, os⟩,                    -- sx->outstanding
    ⟨Mptr, c.sxB, 16, op⟩,                      -- sx->outp
    ⟨Mptr, c.sxB, 24, vp c.hnB⟩,                -- sx->hostname
    ⟨.Mint32, c.sxB, 32, .Vint c.port⟩,         -- sx->remote_port
    ⟨Mptr, c.sxB, 40, nul⟩ ]                    -- sx->proxy_user = NULL

/-- `socksreq[k]` のセル。 -/
def rq (c : Ctx) (k : Z) (v : Val) : Deb2026_8927.Cell := ⟨.Mint8unsigned, c.bB, k, v⟩

/-- 局所変数（U: dns・dest[46]・ip4・ip6、D: dest[256]・dns・ip4・ip6）。 -/
structure Lv where
  dnsB : Block
  destB : Block
  ip4B : Block
  ip6B : Block

/-! ## 所有から読む -/

theorem cells_cons (pm : Permission) (x : Deb2026_8927.Cell) (cs : List Deb2026_8927.Cell) :
    Cells pm (x :: cs) = (cellP pm x ∗ Cells pm cs) := rfl

/-- セルの並びから読む（番地は計算した形でよい）。 -/
theorem ldO {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o o' : Z}
    {v : Val} (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, o', v⟩ ∈ cs)
    (ho : o = o') : Mem.load ch m b o = some (Val.loadResult ch v) := by
  subst ho
  obtain ⟨h1, c1, a1⟩ := Case5C.sep_l hH hag
  exact cells_load (by decide) c1 a1 hmem

theorem ld_tail {x : Deb2026_8927.Cell} {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap}
    (hH : (Cells .Freeable (x :: cs) ∗ K) hp) : (Cells .Freeable cs ∗ (cellP .Freeable x ∗ K)) hp := by
  rw [cells_cons] at hH
  have e : (cellP .Freeable x ∗ Cells .Freeable cs) ∗ K = Cells .Freeable cs ∗ (cellP .Freeable x ∗ K) := by
    rw [sep_assoc_eq, ← sep_assoc_eq (cellP _ x), sep_comm_eq (cellP _ x) (Cells _ cs), sep_assoc_eq]
  rw [e] at hH; exact hH

/-! ## 式の評価 -/

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

theorem ev_f1 {p sid fld : Ident} {ty : Ty} {chunk : Chunk} {b : Block} {d : Z} {v : Val}
    (hoff : FOff ge.genv_cenv sid fld d .Full)
    (hle : le.get p = some (.Vptr b z0))
    (hacc : accessMode ty = .By_value chunk)
    (hload : Mem.load chunk m b (Integers.Ptrofs.unsigned (Integers.Ptrofs.add z0 (Integers.Ptrofs.repr d))) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) fld ty) v := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact Case5C.eval_field hle hco hf hacc hload

theorem ev_f2 {p sid sid1 f1 f2 : Ident} {ty : Ty} {chunk : Chunk} {b : Block} {d1 d2 : Z} {v : Val}
    (h1 : FOff ge.genv_cenv sid f1 d1 .Full) (h2 : FOff ge.genv_cenv sid1 f2 d2 .Full)
    (hle : le.get p = some (.Vptr b z0))
    (hacc : accessMode ty = .By_value chunk)
    (hload : Mem.load chunk m b (Integers.Ptrofs.unsigned (Integers.Ptrofs.add (Integers.Ptrofs.add z0
      (Integers.Ptrofs.repr d1)) (Integers.Ptrofs.repr d2))) = some v) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 ty) v := by
  obtain ⟨co, hco, hf⟩ := h1
  obtain ⟨co1, hco1, hf1⟩ := h2
  exact Deb2026_8927.eval_lv_load (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) hacc hload

theorem ev_bit2 {p sid sid1 f1 f2 : Ident} {b : Block} {d1 d2 pos : Z} {w : Integers.Int}
    (h1 : FOff ge.genv_cenv sid f1 d1 .Full) (h2 : FOff ge.genv_cenv sid1 f2 d2 (.Bits .I32 .Unsigned pos 1))
    (hpos0 : 0 ≤ pos) (hpos : pos + 1 ≤ 32)
    (hle : le.get p = some (.Vptr b z0))
    (hload : Mem.load .Mint32 m b (Integers.Ptrofs.unsigned (Integers.Ptrofs.add (Integers.Ptrofs.add z0
      (Integers.Ptrofs.repr d1)) (Integers.Ptrofs.repr d2))) = some (.Vint w)) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 tint) (.Vint (Cop.bitfieldExtract .I32 .Unsigned pos 1 w)) := by
  obtain ⟨co, hco, hf⟩ := h1
  obtain ⟨co1, hco1, hf1⟩ := h2
  exact Deb2026_8927.eval_lv_bit (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) hpos0 hpos hload

/-- `*(p + a)`（`p` は `unsigned char *`）。 -/
theorem ev_idx {p : Ident} {a : Expr} {b : Block} {o : P} {v : Val} {ofs : P}
    (hev : EvalExpr ge e le m (.Ebinop .Oadd (.Etempvar p (tptr tuchar)) a (tptr tuchar)) (.Vptr b ofs))
    (hload : Mem.load .Mint8unsigned m b (Integers.Ptrofs.unsigned ofs) = some v) :
    EvalExpr ge e le m (.Ederef (.Ebinop .Oadd (.Etempvar p (tptr tuchar)) a (tptr tuchar)) tuchar) v :=
  EvalExpr.Elvalue _ b ofs .Full v (EvalLvalue.Ederef _ _ b ofs hev) (DerefLoc.value .Mint8unsigned v rfl hload)

/-- 配列の大域変数（文字列定数）は、その番地に評価される。 -/
theorem ev_glob_arr {id : Ident} {ty : Ty} {n : Z} {b : Block} (hloc : e.get id = none)
    (hs : Genv.findSymbol ge.genv_genv id = some b) :
    EvalExpr ge e le m (.Evar id (tarray ty n)) (.Vptr b z0) :=
  EvalExpr.Elvalue _ b z0 .Full _ (eval_var_global hloc hs) (DerefLoc.reference rfl)

theorem ev_addr_var {id : Ident} {ty : Ty} {b : Block} (hget : e.get id = some (b, ty)) :
    EvalExpr ge e le m (.Eaddrof (.Evar id ty) (tptr ty)) (.Vptr b z0) :=
  EvalExpr.Eaddrof _ _ _ _ (eval_var_local hget)

end ev

/-! ## 文の規則 -/

theorem tri_rw {ge fe f} {E0 : Env} {l : List (Ident × Val)} {A B : HProp} {s : Stmt} {R : Sep.ExitConds}
    (h : A = B) (t : Triple ge fe f (LocalSt E0 l B) s R) : Triple ge fe f (LocalSt E0 l A) s R := h ▸ t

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

/-- 前条件が偽の文（到達しない続き）。 -/
theorem tri_false {ge fe f} {s : Stmt} {R : Sep.ExitConds} :
    Triple ge fe f Sep.Assn.no s R := by
  intro k e le hp hf m hd hag hP; exact hP.elim

/-- セルの並びの `idx` 番目への代入（所有の残り `K` は枠）。 -/
theorem assign_idx (ge fe f) (E0 : Env) (l : List (Ident × Val)) (K : HProp)
    (cs : List Deb2026_8927.Cell) (idx : Nat) (x : Deb2026_8927.Cell) (a1 a2 : Expr) (ofs : P) (vnew : Val)
    (hx : cs[idx]? = some x)
    (hacc : accessMode (typeof a1) = .By_value x.chunk)
    (hofs : x.o = Integers.Ptrofs.unsigned ofs)
    (hlv : ∀ le m, TempsHold l le → EvalLvalue ge E0 le m a1 x.b ofs .Full)
    (hrv : ∀ le m, TempsHold l le →
        ∃ v2, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) (typeof a1) m = some vnew) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K)) (.Sassign a1 a2)
      (.only (LocalSt E0 l (Cells .Freeable (cs.set idx { x with v := vnew }) ∗ K))) := by
  have hlt : idx < cs.length := by
    rcases Nat.lt_or_ge idx cs.length with h | h
    · exact h
    · rw [List.getElem?_eq_none h] at hx; cases hx
  have hget : cs[idx] = x := by
    rw [List.getElem?_eq_getElem hlt] at hx; exact Option.some.inj hx
  have hcs : cs = cs.take idx ++ x :: cs.drop (idx + 1) := by
    conv => lhs; rw [← List.take_append_drop idx cs]
    rw [List.drop_eq_getElem_cons hlt, hget]
  have hcs' : cs.set idx { x with v := vnew } = cs.take idx ++ { x with v := vnew } :: cs.drop (idx + 1) := by
    rw [List.set_eq_take_append_cons_drop, if_pos hlt]
  rw [hcs']
  generalize hpre : cs.take idx = pre at hcs
  generalize hpost : cs.drop (idx + 1) = post at hcs
  subst hcs
  refine triple_assign ge fe f _ _ a1 a2 x.chunk .Freeable x.b ofs (by decide) hacc
    (fun e le hp m hP hag => ?_)
  obtain ⟨he, hT, hH⟩ := hP
  subst he
  rw [cells_middle, sep_assoc_eq] at hH
  obtain ⟨h1, h2, hd, rfl, hx1, hrest⟩ := hH
  refine ⟨x.v, vnew, h1, h2, hd, rfl, ?_, hlv le m hT, hrv le m hT, ?_⟩
  · rw [← hofs]; exact hx1
  · intro h1' hm' hd'
    refine ⟨rfl, hT, ?_⟩
    rw [cells_middle, sep_assoc_eq]
    refine ⟨h1', h2, hd', rfl, ?_, hrest⟩
    show mapsto x.chunk .Freeable x.b x.o vnew h1'
    rw [hofs]; exact hm'

/-- 書くだけの局所変数（`anyBytes` の窓）への代入。 -/
theorem store_loc (ge fe f) (E0 : Env) (l : List (Ident × Val)) (R : HProp)
    (a1 a2 : Expr) (chunk : Chunk) (b : Block)
    (hacc : accessMode (typeof a1) = .By_value chunk)
    (hlv : ∀ le m, TempsHold l le → EvalLvalue ge E0 le m a1 b z0 .Full)
    (hev : ∀ le m, TempsHold l le →
      ∃ v2 vnew, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) (typeof a1) m = some vnew) :
    Triple ge fe f (LocalSt E0 l (anyBytes .Freeable b 0 (sizeChunkNat chunk) ∗ R)) (.Sassign a1 a2)
      (.only (LocalSt E0 l (anyBytes .Freeable b 0 (sizeChunkNat chunk) ∗ R))) :=
  Deb2025_10148C.store_any ge fe f E0 l R a1 a2 chunk b z0 0 hacc rfl (by
    cases chunk <;> rfl) hlv hev

/-! ## 呼ばれる側の関数 -/

def ExtF {α : Sort _} (ge : CGenv) (name : String) (ty : Ty) (S : α → FunSpec) : Prop :=
  ∃ b fd, Genv.findSymbol ge.genv_genv (i name) = some b ∧ FuncPtr ge b fd ∧ typeOfFundef fd = ty
    ∧ ∀ a vs, SatisfiesAt ge (FunctionEntry2 ge) fd (S a) vs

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

/-- 所有を触らない呼び出し（戻り値は仕様で決まる）。 -/
theorem callV0 {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (vret : Val)
    (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, emp h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → v = vret ∧ emp h) :
    Triple ge fe f (LocalSt E0 l H) (.Scall (some id) (.Evar (i name) ty) al)
      (.only (LocalSt E0 (setLocal l id vret) H)) := by
  have t := callV (f := f) X a hfe id al E0 l emp H emp vargs vret hty hloc hargs
    hpre hpost
  rw [emp_sep_eq] at t
  exact t

theorem callN0 {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, emp h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → emp h) :
    Triple ge fe f (LocalSt E0 l H) (.Scall none (.Evar (i name) ty) al)
      (.only (LocalSt E0 l H)) := by
  have t := callX_none (f := f) X a hfe al E0 l emp H emp vargs hty hloc hargs
    hpre hpost
  rw [emp_sep_eq] at t
  exact t

instance : Std.Associative (α := HProp) (· ∗ ·) := ⟨sep_assoc_eq⟩
instance : Std.Commutative (α := HProp) (· ∗ ·) := ⟨sep_comm_eq⟩

/-! ## 外部関数の仕様 -/

abbrev tStr : Ty := tptr tschar
abbrev tStrlen : Ty := .Tfunction [tptr tschar] tulong cc_default
abbrev tFail2 : Ty := .Tfunction [tEasy, tptr tschar] tvoid cc_default
abbrev tState : Ty := .Tfunction [tSx, tEasy, tint] tvoid cc_default
abbrev tSR : Ty := .Tfunction [tCf, tSx, tEasy, tint, tptr tschar] tint cc_default
abbrev tPton : Ty := .Tfunction [tint, tptr tschar, tptr tvoid] tint cc_default
abbrev tCpy : Ty := .Tfunction [tptr tvoid, tptr tvoid, tulong] (tptr tvoid) cc_default

/-- `strlen(s)`: 何も所有せず、`n` を返す（引数は問わない）。 -/
def lenSpec (n : Integers.Int64) : FunSpec := retSpec [tptr tschar] tulong (.Vlong n)

/-- `Curl_failf2(data, fmt)`: 何もしない。 -/
def failSpec : FunSpec := retSpec [tEasy, tptr tschar] tvoid .Vundef

/-- `socksstate(sx, data, s)`: `sx->state` の所有を受け取り、`s` を書く。 -/
def stSpec (c : Ctx) (s : Integers.Int) : FunSpec where
  tyargs := [tSx, tEasy, tint]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => vargs = [vp c.sxB, vp c.dB, .Vint s] ∧ ∃ v, mapsto .Mint32 .Freeable c.sxB 0 v hp
  post := fun _ hp => mapsto .Mint32 .Freeable c.sxB 0 (.Vint s) hp
  measure := fun _ => 0

/-- 送受信の関数の引数の形（`failcode`・`description` は問わない）。 -/
def srArgs (c : Ctx) (vargs : List Val) : Prop := ∃ x y, vargs = [vp c.cfB, vp c.sxB, vp c.dB, x, y]

/-- `socks_state_send`（送り終えた）: `sx->outstanding` に 0 を書き、`CURLPX_OK` を返す。 -/
def sendOk (c : Ctx) : FunSpec where
  tyargs := [tCf, tSx, tEasy, tint, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => srArgs c vargs ∧ ∃ v, mapsto .Mint64 .Freeable c.sxB 8 v hp
  post := fun v hp => v = vi 0 ∧ mapsto .Mint64 .Freeable c.sxB 8 (vl 0) hp
  measure := fun _ => 0

/-- 何も所有せず `r` を返す送受信の関数（`socks_state_recv` の受信が終わらない場合は `r` = 0、
    送信の失敗 `CURLPX_SEND_REQUEST` は `r` = 30）。 -/
def srRet (c : Ctx) (r : Z) : FunSpec where
  tyargs := [tCf, tSx, tEasy, tint, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => srArgs c vargs ∧ emp hp
  post := fun v hp => v = vi r ∧ emp hp
  measure := fun _ => 0

/-- `socks_state_recv`（認証なしを選んだプロキシの応答を受け取り終えた）: `socksreq[0]`・`socksreq[1]`・`sx->outstanding` の
    所有を受け取り、5・0・0 を書いて `CURLPX_OK` を返す。 -/
def recvNoAuth (c : Ctx) : FunSpec where
  tyargs := [tCf, tSx, tEasy, tint, tptr tschar]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => srArgs c vargs ∧ ((fun h => ∃ v, mapsto .Mint64 .Freeable c.sxB 8 v h) ∗
    ((fun h => ∃ v, mapsto .Mint8unsigned .Freeable c.bB 0 v h) ∗
     (fun h => ∃ v, mapsto .Mint8unsigned .Freeable c.bB 1 v h))) hp
  post := fun v hp => v = vi 0 ∧ (mapsto .Mint64 .Freeable c.sxB 8 (vl 0) ∗
    (mapsto .Mint8unsigned .Freeable c.bB 0 (vi 5) ∗ mapsto .Mint8unsigned .Freeable c.bB 1 (vi 0))) hp
  measure := fun _ => 0

/-- 記録のセル `G`（8バイト）。 -/
def cellG (gB : Block) (v : Val) : HProp := mapsto .Mint64 .Freeable gB 0 v
def anyG (gB : Block) : HProp := fun h => ∃ v, cellG gB v h

/-- `memcpy(d, s, k)`: `G` の所有を受け取り、長さ `k` を `G` に書く（写すことは仕様に入れない）。 -/
def cpyLog (gB : Block) (k : Integers.Int64) : FunSpec where
  tyargs := [tptr tvoid, tptr tvoid, tulong]
  tyres := tptr tvoid
  cc := cc_default
  pre := fun vargs hp => (∃ d s, vargs = [d, s, .Vlong k]) ∧ anyG gB hp
  post := fun _ hp => cellG gB (.Vlong k) hp
  measure := fun _ => 0

/-! ## goto の着地点から戻るまで -/

/-- 着地した文 `s` が `goto lbl` で抜けうる場合: 抜けた先（`findLabel` の結果）から戻ることを示せば、`s` から戻る。 -/
theorem lands_goto (ge fe f) {P G : Sep.Assn} {s : Stmt} {kl kk : Cont} {Ret : Val → HProp}
    (lbl : Ident) {s' : Stmt} {k' : Cont}
    (h : Triple ge fe f P s { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Ret,
                                   goto := fun l => if l = lbl then G else Sep.Assn.no })
    (hkc : callCont kl = kk)
    (hfind : findLabel lbl f.fn_body kk = some (s', k'))
    (h2 : LandsReturn ge fe f G s' k' kk Ret) :
    LandsReturn ge fe f P s kl kk Ret := by
  intro e le hp hf m hd hag hP
  obtain ⟨o, hp', hs, hd', hag', hR⟩ := h kl e le hp hf m hd hag hP
  cases o with
  | Normal _ _ _ => exact False.elim hR
  | Break _ _ _ => exact False.elim hR
  | Continue _ _ _ => exact False.elim hR
  | Return v m' =>
    refine ⟨v, m', hp', ?_, hd', hag', hR⟩
    have hs' : Steps (SStep ge fe) (.State f s kl e le m) (.Returnstate v (callCont kl) m') := hs
    rw [hkc] at hs'; exact hs'
  | Goto lbl' e' le' m' =>
    by_cases hl : lbl' = lbl
    · subst hl
      have hG : G e' le' hp' := by
        have hx : (if lbl' = lbl' then G else Sep.Assn.no) e' le' hp' := hR
        rwa [if_pos rfl] at hx
      have hst : gotoTarget f kl lbl' e' le' m' = .State f s' k' e' le' m' := by
        unfold gotoTarget; rw [hkc, hfind]
      obtain ⟨v, m'', hp2, hs2, hd2, hag2, hRet⟩ := h2 e' le' hp' hf m' hd' hag' hG
      refine ⟨v, m'', hp2, ?_, hd2, hag2, hRet⟩
      exact Steps.trans (hst ▸ hs) hs2
    · have hx : (if lbl' = lbl then G else Sep.Assn.no) e' le' hp' := hR
      rw [if_neg hl] at hx
      exact False.elim hx

/-- 着地した文の後ろに続く文 `s2`（`Kseq`）が戻る場合。 -/
theorem lands_seq_ret (ge fe f) {P Q : Sep.Assn} {s1 s2 : Stmt} {k kk : Cont} {Ret : Val → HProp}
    (h1 : Triple ge fe f P s1 (.only Q))
    (hkc : callCont k = kk)
    (h2 : Triple ge fe f Q s2 { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Ret }) :
    LandsReturn ge fe f P s1 (.Kseq s2 k) kk Ret := by
  have := landsReturn_seq ge fe f P Q s1 s2 k (callCont k) h1 (landsReturn_of_triple ge fe f k h2)
  rw [hkc] at this; exact this

theorem lands_seq_goto (ge fe f) {P Q G : Sep.Assn} {s1 s2 : Stmt} {k kk : Cont} {Ret : Val → HProp}
    (lbl : Ident) {s' : Stmt} {k' : Cont}
    (h1 : Triple ge fe f P s1 (.only Q))
    (hkc : callCont k = kk)
    (h2 : Triple ge fe f Q s2 { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Ret,
                                   goto := fun l => if l = lbl then G else Sep.Assn.no })
    (hfind : findLabel lbl f.fn_body kk = some (s', k'))
    (h3 : LandsReturn ge fe f G s' k' kk Ret) :
    LandsReturn ge fe f P s1 (.Kseq s2 k) kk Ret :=
  landsReturn_seq ge fe f P Q s1 s2 k kk h1 (lands_goto ge fe f lbl h2 hkc hfind h3)

/-- 一時変数に入れた値を、等しい値（計算した定数）に置き換える。 -/
theorem set_norm {ge fe f} {E0 : Env} {l : List (Ident × Val)} {id : Ident} {v v' : Val} {H : HProp} {s : Stmt}
    {R : Sep.ExitConds} (h : v = v') (t : Triple ge fe f (LocalSt E0 (setLocal l id v') H) s R) :
    Triple ge fe f (LocalSt E0 (setLocal l id v) H) s R := h ▸ t

end DebBookworm2023_38545C

namespace DebBookworm2023_38545C

/-! ## 戦術（衛生を切り、文脈の名前 `L`・`hc`、評価の段の `hT`・`hH`・`hag` を使う） -/

macro "xget" : tactic => `(tactic| focus
  repeat (first
    | exact CC.Sep.mem_setLocal_head _ _ _
    | (apply CC.Sep.mem_setLocal_of_mem'; rotate_left; decide +kernel)
    | exact List.mem_cons_self
    | apply List.mem_cons_of_mem
    | fail "xget")
  done)

set_option hygiene false in
syntax "xmem2" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xmem2) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; xmem2))

-- セルの並びから読む（番地が一致するセルを探す）。
set_option hygiene false in
syntax "xld" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xld) => `(tactic| first
    | exact ldO hH hag List.mem_cons_self (by decide)
    | (have hH := ld_tail hH; xld))

-- 読んだ値の形を合わせて読む。
set_option hygiene false in
syntax "xldv" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xldv) => `(tactic| xld)

set_option hygiene false in
syntax "xev" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xev) => `(tactic| first
    | exact EvalExpr.Econst_int _ _
    | exact EvalExpr.Econst_long _ _
    | (apply EvalExpr.Etempvar; apply hT.get; xget)
    | (apply ev_bit2 L.cn_bits L.cb_hp (by decide) (by decide) (hT.get (by xget)); xldv)
    | (apply ev_bit2 L.cn_bits L.cb_v6 (by decide) (by decide) (hT.get (by xget)); xldv)
    | (apply ev_f2 L.cn_sp L.pi_pt (hT.get (by xget)) rfl; xldv)
    | (apply ev_f2 L.e_state L.us_buf (hT.get (by xget)) rfl; xldv)
    | (apply ev_f2 L.e_set L.ud_auth (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.cf_conn (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.cn_gss (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.sx_state (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.sx_out (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.sx_outp (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.sx_host (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.sx_port (hT.get (by xget)) rfl; xldv)
    | (apply ev_f1 L.sx_user (hT.get (by xget)) rfl; xldv)
    | (apply ev_idx
       · xev
       · xldv)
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

-- 先頭の一時変数の値が閉じた定数なら、`decide +kernel` で定数に置き換える（値の計算を elaborator に繰り返させない）。
macro "xnorm" : tactic => `(tactic| first
  | (refine set_norm (v' := vi 0) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 1) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 2) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 3) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 4) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 5) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 7) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 9) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 29) (by decide +kernel) ?_)
  | (refine set_norm (v' := vi 30) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 0) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 1) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 2) (by decide +kernel) ?_)
  | (refine set_norm (v' := vl 3) (by decide +kernel) ?_)
)

-- `t = e;` と、それに続く `if`・並びの規則。
set_option hygiene false in
macro "xstep" : tactic => `(tactic| focus first
  | (apply triple_seq_fwd
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       xev
     try xnorm)
  | apply seq_cps
  | (apply simple_then
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       xev
     apply wp_of
     try xnorm)
  | refine skip_then (wp_of ?_)
  | refine nop_then (wp_of ?_))

end DebBookworm2023_38545C
