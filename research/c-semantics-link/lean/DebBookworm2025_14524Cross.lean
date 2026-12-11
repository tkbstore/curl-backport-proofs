/-
CVE-2025-14524 bookworm: PROTOCOL-auto §3.10。P0（`P0_D0`）を修正後の関数（D1）で述べ直す試み。
P0 の前提（リダイレクトのあと・許可なし・Bearer あり・OAUTHBEARER・force_ir）と事後条件（戻り値 `r`、0 でない）はそのまま。
D1 の関数は Bearer を NULL として扱うので、成り立たない見込み。証明は P0_D0 の証明（D0 の本体）をそのまま使う試みで、
関数が違うので型が合わずに止まる。lakefile の roots には入れない（試すときだけ1回入れる）。
-/
import DebBookworm2025_14524Main
open CC CC.Sep CC.HProp
open Deb2025_14524
open Case5C (bitOf)

namespace DebBookworm2025_14524C
open DebBookworm2025_14524D

theorem P0_on_D1 (ge : CGenv) (c : Ctx) (bL : Block) (hv : Val) (pv r : Integers.Int)
    (hcenv : ge.genv_cenv = DebBookworm2025_14524_d1.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (hfollow : bitOf c.stw 0 = true) (hallow : bitOf c.setw 0 = false)
    (hE : Integers.Int.and (em c) (Integers.Int.repr 32) = Integers.Int.zero)
    (hr : Integers.Int.eq r Integers.Int.zero = false)
    (hbset : c.bset = true)
    (hO : Integers.Int.eq (Integers.Int.and (em c) (Integers.Int.repr 256)) Integers.Int.zero = false)
    (hcu : Case4debC.IsPtr c.cuV) (hhv : Case4debC.IsPtr hv)
    (X : ExtD0 ge c bL hv pv r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_14524_d1.f_Curl_sasl_start)
      (startSpecBB c r) vs :=
  P0_D0 ge c bL hv pv r (hcenv.trans DebBookworm2025_14524D.cenv_same.symm) hpr hpn hpw hfollow hallow hE hr hbset hO hcu hhv X vs

end DebBookworm2025_14524C
