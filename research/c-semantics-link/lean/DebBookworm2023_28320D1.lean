/-
CVE-2023-28320 bookworm: Debian の修正後（D1、7.88.1 に series を CVE-2023-28320.patch まで当てたもの）の `Curl_resolv_timeout`。P1。
D1 の翻訳単位から生成した Clight の関数と構造体の環境は U1 と同じ（`fn_same_d1`・`cenv_same_d1` が `rfl`）。U1 の定理を等式で写す。
-/
import DebBookworm2023_28320U1
open CC CC.Sep CC.HProp

namespace DebBookworm2023_28320C

theorem fn_same_d1 :
    DebBookworm2023_28320_d1.f_Curl_resolv_timeout = DebBookworm2023_28320_u1.f_Curl_resolv_timeout := rfl

theorem cenv_same_d1 :
    DebBookworm2023_28320_d1.prog.prog_comp_env = DebBookworm2023_28320_u1.prog.prog_comp_env := rfl

/-- **P1（D1）**: Debian の修正後の `Curl_resolv_timeout` について、P1_U1 と同じ主張。 -/
theorem P1_D1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = DebBookworm2023_28320_d1.prog.prog_comp_env) (sc : Sc c)
    (hB lkB jB aB : Block) (r t : Integers.Int) (X : XP1 ge c hB lkB jB aB r t) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2023_28320_d1.f_Curl_resolv_timeout)
      (rtSpec c (cellH hB 0) (post1 c hB r)) vs := by
  rw [fn_same_d1]
  exact P1_U1 ge c (hc.trans cenv_same_d1) sc hB lkB jB aB r t X vs

end DebBookworm2023_28320C
