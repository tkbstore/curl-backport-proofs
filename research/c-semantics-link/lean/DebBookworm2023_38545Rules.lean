/-
CVE-2023-38545 bookworm: 4つの関数の証明で共通に使う規則と戦術（`Common`・`Frame` の上に置く）。
- `dns_null`: `dns = NULL;`（局所変数の8バイト）
- `call_cell`: セルの並びの1つを外部関数に渡し、書き換えられたものを戻す
- 戦術 `xif`・`xrun`・`xasg`
- `pb_split`: 本体の前条件から4つの局所変数のブロックを取り出す
-/
import DebBookworm2023_38545Frame
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)

set_option maxRecDepth 20000

namespace DebBookworm2023_38545C

/-- `dns = NULL;`（局所変数 `dns` の8バイトに書く。書いた後も中身を問わない所有として持つ）。 -/
theorem dns_null {ge fe f} (E0 : Env) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell)
    (b1 : Block) (r : List (Block × Nat)) (dnsId sid : Ident)
    (hget : E0.get dnsId = some (b1, tptr (Ty.Tstruct sid noattr))) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs ((b1, 8) :: r)))
      (.Sassign (.Evar dnsId (tptr (Ty.Tstruct sid noattr))) (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
      (.only (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs ((b1, 8) :: r)))) := by
  have e : (Cells .Freeable cs ∗ Case3C.Locs ((b1, 8) :: r))
      = (anyBytes .Freeable b1 0 (sizeChunkNat Mptr) ∗ (Cells .Freeable cs ∗ Case3C.Locs r)) := by
    show (Cells .Freeable cs ∗ (anyBytes .Freeable b1 0 8 ∗ Case3C.Locs r)) = (anyBytes .Freeable b1 0 8 ∗ _)
    ac_rfl
  rw [e]
  exact store_loc ge fe f E0 l _ _ _ Mptr b1 rfl (fun le m _ => eval_var_local hget)
    (fun le m _ => ⟨_, _, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl, rfl⟩)

theorem cells_split (cs : List Deb2026_8927.Cell) (idx : Nat) (x : Deb2026_8927.Cell) (hx : cs[idx]? = some x) :
    cs = cs.take idx ++ x :: cs.drop (idx + 1) := by
  have hlt : idx < cs.length := by
    rcases Nat.lt_or_ge idx cs.length with h | h
    · exact h
    · rw [List.getElem?_eq_none h] at hx; cases hx
  have hget : cs[idx] = x := by
    rw [List.getElem?_eq_getElem hlt] at hx; exact Option.some.inj hx
  conv => lhs; rw [← List.take_append_drop idx cs]
  rw [List.drop_eq_getElem_cons hlt, hget]

theorem cells_set (cs : List Deb2026_8927.Cell) (idx : Nat) (x y : Deb2026_8927.Cell) (hx : cs[idx]? = some x) :
    cs.set idx y = cs.take idx ++ y :: cs.drop (idx + 1) := by
  have hlt : idx < cs.length := by
    rcases Nat.lt_or_ge idx cs.length with h | h
    · exact h
    · rw [List.getElem?_eq_none h] at hx; cases hx
  rw [List.set_eq_take_append_cons_drop, if_pos hlt]

/-- セルの並びの `idx` 番目を取り出して文 `s` に渡し、`s` の後に `y` として戻す。 -/
theorem call_cell {ge fe f} (E0 : Env) (l l' : List (Ident × Val)) (K : HProp) (cs : List Deb2026_8927.Cell)
    (idx : Nat) (x y : Deb2026_8927.Cell) (s : Stmt) (hx : cs[idx]? = some x)
    (h : Triple ge fe f (LocalSt E0 l (cellP .Freeable x ∗ (Cells .Freeable (cs.take idx ++ cs.drop (idx + 1)) ∗ K))) s
      (.only (LocalSt E0 l' (cellP .Freeable y ∗ (Cells .Freeable (cs.take idx ++ cs.drop (idx + 1)) ∗ K))))) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K)) s (.only (LocalSt E0 l' (Cells .Freeable (cs.set idx y) ∗ K))) := by
  rw [cells_set cs idx x y hx]
  conv => arg 4; rw [cells_split cs idx x hx]
  rw [cells_middle, cells_middle, sep_assoc_eq, sep_assoc_eq]
  exact h

/-- 前条件の所有を、等しいものに書き換える（セルの値の計算など）。 -/
theorem tri_cells {ge fe f} {E0 : Env} {l : List (Ident × Val)} {cs cs' : List Deb2026_8927.Cell} {K : HProp} {s : Stmt}
    {R : Sep.ExitConds} (h : cs = cs') (t : Triple ge fe f (LocalSt E0 l (Cells .Freeable cs' ∗ K)) s R) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K)) s R := h ▸ t

/-- 本体の前条件から、4つの局所変数のブロックを取り出す。 -/
theorem pb_split {ge : CGenv} {c : Ctx} {f : Function} {Pre : HProp} {s : Stmt} {R : Sep.ExitConds}
    (hv : f.fn_vars.length = 4)
    (h : ∀ b1 b2 b3 b4 : Block,
      (Lof ge.genv_cenv f.fn_vars [b1, b2, b3, b4]).Pairwise (fun a b => a.1 ≠ b.1) →
      Triple ge (FunctionEntry2 ge) f
        (LocalSt (E4 f.fn_vars [b1, b2, b3, b4]) (l0 c)
          (Pre ∗ Case3C.Locs (Lof ge.genv_cenv f.fn_vars [b1, b2, b3, b4]))) s R) :
    Triple ge (FunctionEntry2 ge) f (PB ge.genv_cenv c f.fn_vars Pre) s R := by
  intro k e le hp hf m hd hag ⟨bs, hlen, hpw, hL⟩
  rw [hv] at hlen
  match bs, hlen with
  | [b1, b2, b3, b4], _ => exact h b1 b2 b3 b4 hpw k e le hp hf m hd hag hL

/-- 一時変数の並びを、必要なものだけに減らす。 -/
theorem temps_weaken {E0 : Env} {l l' : List (Ident × Val)} {H : HProp} {e : Env} {le : TempEnv} {hp : Heap}
    (hsub : ∀ p ∈ l', p ∈ l) (h : LocalSt E0 l H e le hp) : LocalSt E0 l' H e le hp :=
  ⟨h.1, TempsHold_mono hsub h.2.1, h.2.2⟩

/-- 場面 S の入力の条件: `conn->bits` の `httpproxy`・`ipv6_ip` は 0、`strlen(sx->hostname)` は 255 より大きい。 -/
structure Sc (c : Ctx) : Prop where
  hp0 : Cop.bitfieldExtract .I32 .Unsigned 0 1 c.bw = Integers.Int.zero
  v60 : Cop.bitfieldExtract .I32 .Unsigned 1 1 c.bw = Integers.Int.zero
  long : Integers.Int64.ltu (Integers.Int64.repr 255) c.n = true

theorem gt255 (ce : CompositeEnv) (m : Mem) (n : Integers.Int64) :
    Cop.semBinaryOperation ce .Ogt (.Vlong n) tulong (.Vint (Integers.Int.repr 255)) tint m
      = some (Val.ofBool (Integers.Int64.ltu (Integers.Int64.repr 255) n)) := rfl

theorem foldl_get_none (id : Ident) : ∀ (ps : List ((Ident × Ty) × Block)) (e : Env), e.get id = none →
    (∀ p ∈ ps, p.1.1 ≠ id) → (ps.foldl (fun e p => e.set p.1.1 (p.2, p.1.2)) e).get id = none
  | [], _, he, _ => he
  | p :: ps, e, he, hn => by
    simp only [List.foldl]
    refine foldl_get_none id ps _ ?_ (fun q hq => hn q (List.mem_cons_of_mem _ hq))
    rw [PTree.gso _ _ _ _ (hn p List.mem_cons_self)]; exact he

/-- 局所変数でない名前は、局所変数の環境に無い（名前の比較は `decide +kernel`）。 -/
theorem e4_none (x : List (Ident × Ty)) (bs : List Block) (id : Ident) (h : (x.map Prod.fst).contains id = false) :
    (E4 x bs).get id = none := by
  refine foldl_get_none id _ _ (PTree.gempty _) ?_
  intro p hp heq
  have := List.of_mem_zip hp |>.1
  have hc : (x.map Prod.fst).contains id = true := by
    rw [List.contains_iff_mem]; exact List.mem_map.mpr ⟨p.1, this, heq⟩
  rw [h] at hc; cases hc

set_option hygiene false in
macro "xif" : tactic => `(tactic| first
  | (apply if_T
     · intro le m hp hT hH hag
       exact ⟨_, by xev, rfl⟩)
  | (apply if_F
     · intro le m hp hT hH hag
       exact ⟨_, by xev, rfl⟩))

macro "xrun" : tactic => `(tactic| repeat (first | xstep | xif))

-- `*(socksreq + t) = v;` を、セルの並びの `idx` 番目への代入として進める。
set_option hygiene false in
macro "xasg" idx:term : tactic => `(tactic| (
  apply simple_then
  · refine assign_idx _ _ _ _ _ _ _ $idx _ _ _ _ _ rfl rfl (by decide) ?_ ?_
    · intro le m hT
      refine EvalLvalue.Ederef _ _ _ _ ?_
      apply EvalExpr.Ebinop
      · exact EvalExpr.Etempvar _ _ _ (hT.get (by xget))
      · exact EvalExpr.Etempvar _ _ _ (hT.get (by xget))
      · rfl
    · intro le m hT
      exact ⟨_, EvalExpr.Econst_int _ _, rfl⟩
  apply wp_of))

-- `sx->f = e;` を、セルの並びの `idx` 番目への代入として進める（右辺は一時変数か定数）。
set_option hygiene false in
macro "xasgf" idx:term "," off:term : tactic => `(tactic| (
  apply simple_then
  · refine assign_idx _ _ _ _ _ _ _ $idx _ _ _ _ _ rfl rfl (by decide) ?_ ?_
    · intro le m hT
      obtain ⟨co, hco, hf⟩ := $off
      exact EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr _ .Full
        (EvalExpr.Elvalue _ _ _ .Full _ (EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))))
          (DerefLoc.copy rfl)) rfl hco hf
    · intro le m hT
      exact ⟨_, by first | exact EvalExpr.Econst_int _ _ | exact EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
  apply wp_of))

theorem goto_to {ge fe f} {P G N B C : Sep.Assn} {Rt : Val → HProp} (lbl : Ident)
    (hres : ∀ kk : Cont, ∃ s' k', findLabel lbl f.fn_body kk = some (s', k'))
    (himp : ∀ e le hp, P e le hp → G e le hp) :
    Triple ge fe f P (.Sgoto lbl) { normal := N, brk := B, cont := C, ret := Rt,
                                    goto := fun l => if l = lbl then G else Sep.Assn.no } :=
  triple_conseq ge fe f (triple_goto ge fe f P lbl hres) (fun _ _ _ x => x)
    (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)
    (fun l e le hp hx => by
      by_cases h : l = lbl
      · subst h; simp only [if_pos rfl] at hx ⊢; exact himp _ _ _ hx
      · simp only [if_neg h] at hx; exact hx.elim)

set_option hygiene false in
syntax "xargsS" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xargsS) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · first | xev | exact ev_glob_arr (e4_none _ _ _ (by decide +kernel)) hsb
       · rfl
       · xargsS))

end DebBookworm2023_38545C
