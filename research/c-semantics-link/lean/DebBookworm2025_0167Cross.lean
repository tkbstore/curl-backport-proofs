/-
CVE-2025-0167 bookworm: P0 を修正後の関数（D1）で述べ直したもの（PROTOCOL-auto §3.10）。
`pnSpec c (post c 0)`（戻り値 0、`*loginp`・`*passwordp` は NULL）を D1 の `parsenetrc` で。
D1 は場面 S で 1 を返す（`P1_D1`）ので、成り立たない見込みである。lakefile の roots には入れない（試した結果は件の記録に書く）。
-/
import DebBookworm2025_0167D1
open CC CC.Sep CC.HProp
open DebBookworm2025_0167_d1

namespace DebBookworm2025_0167C

theorem P0_on_D1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (X : XD ge c) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_parsenetrc) (pnSpec c (post c 0)) vs := by
  exact P1_D1 ge c hc X vs

end DebBookworm2025_0167C
