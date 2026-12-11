/-
CVE-2025-0167 bookworm: ループを1回ずつ展開する規則と、その後ろへ進む規則（4つの翻訳単位で共通）。

場面 S は中身が具体的（`default\n`）なので、ループの回数は中身から決まる。不変条件を書かず、`loop_unroll` で
1回ずつ展開して、条件の値を計算しながら進む（展開は有限で終わる）。規則はすべて Clight の意味から証明してある。
-/
import Deb2026_1965Tac
open CC CC.Sep CC.HProp
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)

namespace DebBookworm2025_0167T

/-- ループの後半 `s2` の出口: 落ちたらループをもう一度、`break` ならループを抜ける。 -/
def R2 (ge : CGenv) (fe : EntryRel) (f : Function) (s1 s2 : Stmt) (R : Sep.ExitConds) : Sep.ExitConds :=
  { normal := WP ge fe f (.Sloop s1 s2) R, brk := R.normal, cont := Sep.Assn.no, ret := R.ret, goto := R.goto }

/-- **ループを1回展開する。** `s1` が落ちる（または `continue`）なら `s2` を、`s2` が落ちたらループをもう一度走らせる。 -/
theorem loop_unroll (ge fe f) (P : Sep.Assn) (R : Sep.ExitConds) (s1 s2 : Stmt)
    (h : Triple ge fe f P s1
      { normal := WP ge fe f s2 (R2 ge fe f s1 s2 R), brk := R.normal,
        cont := WP ge fe f s2 (R2 ge fe f s1 s2 R), ret := R.ret, goto := R.goto }) :
    Triple ge fe f P (.Sloop s1 s2) R := by
  intro k e le hp hf m hd hag hP
  have hstart : SStep ge fe (.State f (.Sloop s1 s2) k e le m)
                            (.State f s1 (.Kloop1 s1 s2 k) e le m) := Step.loop f s1 s2 k e le m
  obtain ⟨o1, hp1, hs1, hd1, hag1, hR1⟩ := h (.Kloop1 s1 s2 k) e le hp hf m hd hag hP
  have hcase : ∀ (x : Stmt) (e1 : Env) (le1 : TempEnv) (m1 : Mem) (hpm : Heap),
      (x = Stmt.Sskip ∨ x = Stmt.Scontinue) →
      Heap.disjoint hpm hf → Heap.Agrees (Heap.union hpm hf) m1 →
      WP ge fe f s2 (R2 ge fe f s1 s2 R) e1 le1 hpm →
      Steps (SStep ge fe) (.State f s1 (.Kloop1 s1 s2 k) e le m)
            (.State f x (.Kloop1 s1 s2 k) e1 le1 m1) →
      ∃ o hp', Steps (SStep ge fe) (.State f (.Sloop s1 s2) k e le m) (o.state f k)
             ∧ Heap.disjoint hp' hf ∧ Heap.Agrees (Heap.union hp' hf) (outMem o)
             ∧ R.holds o hp' := by
    intro x e1 le1 m1 hpm hx hdm hagm hW hreach
    have hto2 : SStep ge fe (.State f x (.Kloop1 s1 s2 k) e1 le1 m1)
                            (.State f s2 (.Kloop2 s1 s2 k) e1 le1 m1) :=
      Step.skip_or_continue_loop1 f s1 s2 k e1 le1 m1 x hx
    obtain ⟨o2, hp2, hs2, hd2, hag2, hR2⟩ := hW (.Kloop2 s1 s2 k) e1 le1 hpm hf m1 hdm hagm ⟨rfl, rfl, rfl⟩
    cases o2 with
    | Goto lbl e2 le2 m2 =>
        exact ⟨.Goto lbl e2 le2 m2, hp2,
               Steps.trans (Steps.one hstart) (Steps.trans hreach (Steps.step _ _ _ hto2 hs2)),
               hd2, hag2, hR2⟩
    | Normal e2 le2 m2 =>
        obtain ⟨o, hp3, hs3, hd3, hag3, hR3⟩ := hR2 k e2 le2 hp2 hf m2 hd2 hag2 ⟨rfl, rfl, rfl⟩
        refine ⟨o, hp3, ?_, hd3, hag3, hR3⟩
        refine Steps.trans (Steps.one hstart) (Steps.trans hreach ?_)
        refine Steps.step _ _ _ hto2 (Steps.trans hs2 ?_)
        exact Steps.step _ _ _ (Step.skip_loop2 f s1 s2 k e2 le2 m2) hs3
    | Break e2 le2 m2 =>
        refine ⟨.Normal e2 le2 m2, hp2, ?_, hd2, hag2, hR2⟩
        refine Steps.trans (Steps.one hstart) (Steps.trans hreach ?_)
        refine Steps.step _ _ _ hto2 (Steps.trans hs2 ?_)
        exact Steps.one (Step.break_loop2 f s1 s2 k e2 le2 m2)
    | Continue _ _ _ => exact False.elim hR2
    | Return v m2 =>
        refine ⟨.Return v m2, hp2, ?_, hd2, hag2, hR2⟩
        refine Steps.trans (Steps.one hstart) (Steps.trans hreach ?_)
        exact Steps.step _ _ _ hto2 hs2
  cases o1 with
  | Normal e1 le1 m1 => exact hcase .Sskip e1 le1 m1 hp1 (.inl rfl) hd1 hag1 hR1 hs1
  | Continue e1 le1 m1 => exact hcase .Scontinue e1 le1 m1 hp1 (.inr rfl) hd1 hag1 hR1 hs1
  | Break e1 le1 m1 =>
      refine ⟨.Normal e1 le1 m1, hp1, ?_, hd1, hag1, hR1⟩
      refine Steps.trans (Steps.one hstart) (Steps.trans hs1 ?_)
      exact Steps.one (Step.break_loop1 f s1 s2 k e1 le1 m1)
  | Return v m1 =>
      exact ⟨.Return v m1, hp1, Steps.trans (Steps.one hstart) hs1, hd1, hag1, hR1⟩
  | Goto lbl e1 le1 m1 =>
      exact ⟨.Goto lbl e1 le1 m1, hp1, Steps.trans (Steps.one hstart) hs1, hd1, hag1, hR1⟩

/-- `break;`（出口の条件 `R.brk` へ）。 -/
theorem brk_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hb : ∀ e le hp, P e le hp → R.brk e le hp) : Triple ge fe f P .Sbreak R :=
  triple_conseq ge fe f (triple_break ge fe f P) (fun _ _ _ x => x) (fun _ _ _ x => False.elim x) hb
    (fun _ _ _ x => False.elim x) (fun _ _ x => False.elim x) (fun _ _ _ _ x => x.elim)

/-- `continue;`（出口の条件 `R.cont` へ）。 -/
theorem cont_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hc : ∀ e le hp, P e le hp → R.cont e le hp) : Triple ge fe f P .Scontinue R :=
  triple_conseq ge fe f (triple_continue ge fe f P) (fun _ _ _ x => x) (fun _ _ _ x => False.elim x)
    (fun _ _ _ x => False.elim x) hc (fun _ _ x => False.elim x) (fun _ _ _ _ x => x.elim)

/-- `switch` の本体の出口: `break` は `switch` の後ろへ落ちる。 -/
theorem switch_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds} {a : Expr} {sl : LStmts} (n₀ : Z)
    (hsel : ∀ e le hp m, P e le hp → Heap.Agrees hp m →
            ∃ v, EvalExpr ge e le m a v ∧ Cop.semSwitchArg v (typeof a) = some n₀)
    (hbody : Triple ge fe f P (seqOfLabeledStatement (selectSwitch n₀ sl))
      { normal := R.normal, brk := R.normal, cont := R.cont, ret := R.ret, goto := R.goto }) :
    Triple ge fe f P (.Sswitch a sl) R :=
  Sep.triple_switch_const ge fe f P R a sl n₀ hbody hsel

end DebBookworm2025_0167T
