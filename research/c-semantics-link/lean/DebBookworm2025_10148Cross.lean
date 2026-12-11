/-
CVE-2025-10148 bookworm: P0 を修正後の関数（D1）で述べ直したもの（PROTOCOL-auto §3.10）。lakefile の roots には入れない。

P0（`P0_D0`）の事後条件 `postD0`（`k + 4` を返し、ヘッダのマスクと `ws->ws.mask` が入口の `m0`）を、D1 の `ws_packethead` で述べる。
D1 にだけある `Curl_rand` の出力 `rb` は、P0 の入力と同じく ∀ の側に置く（`ExtD1 ge c.wsB rb` の `rb` は任意）。
証明は `P1_D1` をそのまま使う試み。D1 の事後条件は「0 を返す、または `rb`」なので、`postD0` とは合わない見込み。
-/
import DebBookworm2025_10148D0
open CC CC.Sep CC.HProp

namespace DebBookworm2025_10148C

theorem P0_on_D1 (ge : CGenv) (hcenv : ge.genv_cenv = DebBookworm2025_10148_d1.prog.prog_comp_env)
    (c : Ctx) (rb : List MemVal) (X : ExtD1 ge c.wsB rb)
    (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one) (hm0 : c.m0.length = 4)
    (hub : Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
      (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))) = false)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal FD1) (specD c (postD0 c)) vs := by
  exact P1_D1 ge hcenv c rb X hcf hm0 hub vs

end DebBookworm2025_10148C
