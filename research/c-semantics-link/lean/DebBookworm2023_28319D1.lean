/-
CVE-2023-28319 bookworm: Debian の修正後（D1、7.88.1 に series を CVE-2023-28319.patch まで当てたもの）の `ssh_check_fingerprint`。P1。
D1 の翻訳単位から生成した Clight の関数と構造体の環境は U1 と同じ（`fn_same`・`cenv_same` が `rfl`）。U1 の定理を等式で写す。
-/
import DebBookworm2023_28319U1
open CC CC.Sep CC.HProp

namespace DebBookworm2023_28319C

theorem fn_same_d1 :
    DebBookworm2023_28319_d1.f_ssh_check_fingerprint = DebBookworm2023_28319_u1.f_ssh_check_fingerprint := rfl

theorem cenv_same_d1 :
    DebBookworm2023_28319_d1.prog.prog_comp_env = DebBookworm2023_28319_u1.prog.prog_comp_env := rfl

/-- **P1（D1）**: Debian の修正後の `ssh_check_fingerprint` について、P1_U1 と同じ主張。 -/
theorem P1_D1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = DebBookworm2023_28319_d1.prog.prog_comp_env)
    (r : Integers.Int) (X : XP1 ge c r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2023_28319_d1.f_ssh_check_fingerprint)
      (scfSpec c emp (post1 c emp)) vs := by
  rw [fn_same_d1]
  exact P1_U1 ge c (hc.trans cenv_same_d1) r X vs

end DebBookworm2023_28319C
