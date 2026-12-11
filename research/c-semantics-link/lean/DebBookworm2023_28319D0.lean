/-
CVE-2023-28319 bookworm: Debian の修正前（D0、7.88.1 に series をこのパッチの直前まで当てたもの）の `ssh_check_fingerprint`。P0。
D0 の翻訳単位から生成した Clight の関数と構造体の環境は U0 と同じ（`fn_same_d0`・`cenv_same_d0` が `rfl`）。U0 の定理を等式で写す。
-/
import DebBookworm2023_28319U0
open CC CC.Sep CC.HProp

namespace DebBookworm2023_28319C

theorem fn_same_d0 :
    DebBookworm2023_28319_d0.f_ssh_check_fingerprint = DebBookworm2023_28319_u0.f_ssh_check_fingerprint := rfl

theorem cenv_same_d0 :
    DebBookworm2023_28319_d0.prog.prog_comp_env = DebBookworm2023_28319_u0.prog.prog_comp_env := rfl

/-- **P0（D0）**: Debian の修正前の `ssh_check_fingerprint` について、P0_U0 と同じ主張。 -/
theorem P0_D0 (ge : CGenv) (c : Ctx) (fB gB : Block) (hc : ge.genv_cenv = DebBookworm2023_28319_d0.prog.prog_comp_env)
    (r : Integers.Int) (X : XP0 ge c fB gB r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2023_28319_d0.f_ssh_check_fingerprint)
      (scfSpec c (G0 fB gB nul (.Vint (Integers.Int.repr 0))) (post0 c fB gB)) vs := by
  rw [fn_same_d0]
  exact P0_U0 ge c fB gB (hc.trans cenv_same_d0) r X vs

end DebBookworm2023_28319C
