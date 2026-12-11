/-
CVE-2024-2398 bookworm: 修正後（U1・D1）の `on_header` の打ち切り（`failf` の後の `free_push_headers(stream); return -521;`）。
`free_push_headers` は翻訳単位の中の関数で、その仕様 `fphSpec` は `DebBookworm2024_2398Fph.fph_sat` で証明したもの（仮定しない）。
-/
import DebBookworm2024_2398Fph
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff ExtF callX_none nul)

set_option maxRecDepth 20000
attribute [local irreducible] CC.identOfString

namespace DebBookworm2024_2398C

theorem cells_append (pm : Permission) (a b : List Cell) :
    Cells pm (a ++ b) = (Cells pm a ∗ Cells pm b) := by
  induction a with
  | nil => simp [Cells, sepList, emp_sep_eq]
  | cons x r ih =>
    show (cellP pm x ∗ Cells pm (r ++ b)) = ((cellP pm x ∗ Cells pm r) ∗ Cells pm b)
    rw [ih, sep_assoc_eq]

/-- 翻訳単位の中の `free_push_headers` の置き場所（記号と関数ポインタ）。 -/
structure FphAt (ge : CGenv) (f : Function) : Prop where
  at_ : ∃ b, Genv.findSymbol ge.genv_genv (i "free_push_headers") = some b ∧ FuncPtr ge b (.Internal f)

theorem abort1 (ge : CGenv) (f fph : Function) (sid pid : Ident) (hd : List Cell) (c : Ctx)
    (L : Lay ge.genv_cenv sid pid) (X : XS ge c) (ns : NS c) (P : FphAt ge fph)
    (hty : typeOfFundef (.Internal fph) = .Tfunction [tS sid] tvoid cc_default)
    (hsat : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) (.Internal fph) (fphSpec sid c) vs)
    (bb : Block) (l : List (Ident × Val)) (hs : (i "stream", .Vptr c.sB c.sO) ∈ l)
    (hloc : (E bb).get (i "free_push_headers") = none) (hfr : f.fn_return = tint) (R : Sep.ExitConds)
    (hR : ∀ hp, postFixed c hd ret521 hp → R.ret ret521 hp) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l (Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb))
      (.Ssequence
        (.Scall none (.Evar (i "free_push_headers") (.Tfunction [tS sid] tvoid cc_default))
          [.Etempvar (i "stream") (tS sid)])
        (.Sreturn (some (.Eunop .Oneg (.Econst_int (Integers.Int.repr 521) tint) tint)))) R := by
  obtain ⟨b, hsym, hfp⟩ := P.at_
  have XF : ExtF ge "free_push_headers" (.Tfunction [tS sid] tvoid cc_default) (fun _ : Unit => fphSpec sid c) :=
    ⟨b, _, hsym, hfp, hty, fun _ vs => hsat vs⟩
  let Kk : HProp := Cells .Freeable (frCells c ++ hd) ∗ KL bb
  have e1 : Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb =
      (Hf c (aptr c) (vn c.n) (marks c (fun _ => one) one) ∗ Kk) := by
    simp only [Hs, Hf, Kk, base, cells_append]; ac_rfl
  have hcall := callX_none (f := f) XF () rfl [.Etempvar (i "stream") (tS sid)] (E bb) l
    (Hf c (aptr c) (vn c.n) (marks c (fun _ => one) one)) Kk (Hf c nul (vn 0) (marks c (fun _ => zero) zero))
    [.Vptr c.sB c.sO] rfl hloc
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hs)) rfl EvalExprlist.nil)
    (fun h hh => ⟨rfl, hh⟩) (fun _ h hh => hh)
  rw [← e1] at hcall
  refine seq_cps (simple_then hcall (wp_of ?_))
  refine Deb2026_3805C.heap_imp ge _ _ (E bb) l _
    ((Cells .Freeable (base c hd nul (vn 0) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗
      Cells .Freeable (marks c (fun _ => zero) zero))) ∗ KL bb) _ _ ?_
    (retNeg bb l _ (Integers.Int.repr 521) R (fun _ => by rw [hfr]; rfl) (fun hp hh => hR hp ⟨rfl, hh⟩))
  intro hp hh
  have e2 : (Hf c nul (vn 0) (marks c (fun _ => zero) zero) ∗ Kk) =
      ((Cells .Freeable (base c hd nul (vn 0) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗
        Cells .Freeable (marks c (fun _ => zero) zero))) ∗ KL bb) := by
    simp only [Hf, Kk, base, cells_append]; ac_rfl
  rw [← e2]; exact hh

end DebBookworm2024_2398C
