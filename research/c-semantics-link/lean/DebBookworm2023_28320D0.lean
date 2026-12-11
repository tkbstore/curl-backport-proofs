/-
CVE-2023-28320 bookworm: Debian の修正前（D0、7.88.1 に series をこのパッチの直前まで当てたもの）の `Curl_resolv_timeout`。P0。
D0 の翻訳単位から生成した Clight の関数と構造体の環境は U0 と同じ（`fn_same_d0`・`cenv_same_d0` が `rfl`）。U0 の定理を等式で写す。
-/
import DebBookworm2023_28320U0
open CC CC.Sep CC.HProp

namespace DebBookworm2023_28320C

theorem fn_same_d0 :
    DebBookworm2023_28320_d0.f_Curl_resolv_timeout = DebBookworm2023_28320_u0.f_Curl_resolv_timeout := rfl

theorem cenv_same_d0 :
    DebBookworm2023_28320_d0.prog.prog_comp_env = DebBookworm2023_28320_u0.prog.prog_comp_env := rfl

/-- **P0（D0）**: Debian の修正前の `Curl_resolv_timeout` について、P0_U0 と同じ主張。 -/
theorem P0_D0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = DebBookworm2023_28320_d0.prog.prog_comp_env) (sc : Sc c)
    (hB gB jB aB : Block) (r t : Integers.Int) (X : XP0 ge c hB gB jB aB r t) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2023_28320_d0.f_Curl_resolv_timeout)
      (rtSpec c (cellH hB 0 ∗ cellH gB 0) (post0 c hB gB r)) vs := by
  rw [fn_same_d0]
  exact P0_U0 ge c (hc.trans cenv_same_d0) sc hB gB jB aB r t X vs

end DebBookworm2023_28320C
