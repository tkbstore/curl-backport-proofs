/-
CVE-2025-14524 bookworm: 7.88.1 の `Curl_sasl_start` の上の P1（D1）・P0（D0）。証明は `DebBookworm2025_14524D1`・`D0` と
`D1Main`・`D0Main`（trixie の件の D の証明を 7.88.1 の配置に写したもの）。P0 には `hfollow`・`hallow` を足す（使わない）。
-/
import DebBookworm2025_14524D0Main
open CC CC.Sep CC.HProp
open Deb2025_14524
open Case5C (bitOf)

set_option maxRecDepth 20000

namespace DebBookworm2025_14524C
open DebBookworm2025_14524D

/-- **D1（P1）**: U1 の `P1_U1` と同じ形（仕様は 7.88.1 の配置の `startSpecAB`）。 -/
theorem P1_D1 (ge : CGenv) (c : Ctx) (fir : Bool)
    (hcenv : ge.genv_cenv = DebBookworm2025_14524_d1.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (hfollow : bitOf c.stw 0 = true) (hallow : bitOf c.setw 0 = false)
    (hE : Integers.Int.and (em c) (Integers.Int.repr 32) = Integers.Int.zero)
    (hP : Integers.Int.and (em c) (Integers.Int.repr 2) = Integers.Int.zero)
    (hL : Integers.Int.and (em c) (Integers.Int.repr 1) = Integers.Int.zero)
    (X : ExtD1 ge c fir) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_14524_d1.f_Curl_sasl_start)
      (startSpecAB c fir) vs :=
  start_after ge c fir hcenv hpr hpn hpw hfollow hallow hE hP hL X vs

/-- **D0（P0）**: U0 の `P0_U0` と同じ形（仕様は 7.88.1 の配置の `startSpecBB`）。 -/
theorem P0_D0 (ge : CGenv) (c : Ctx) (bL : Block) (hv : Val) (pv r : Integers.Int)
    (hcenv : ge.genv_cenv = DebBookworm2025_14524_d0.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (_hfollow : bitOf c.stw 0 = true) (_hallow : bitOf c.setw 0 = false)
    (hE : Integers.Int.and (em c) (Integers.Int.repr 32) = Integers.Int.zero)
    (hr : Integers.Int.eq r Integers.Int.zero = false)
    (hbset : c.bset = true)
    (hO : Integers.Int.eq (Integers.Int.and (em c) (Integers.Int.repr 256)) Integers.Int.zero = false)
    (hcu : Case4debC.IsPtr c.cuV) (hhv : Case4debC.IsPtr hv)
    (X : ExtD0 ge c bL hv pv r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_14524_d0.f_Curl_sasl_start)
      (startSpecBB c r) vs :=
  start_before ge c bL hv pv r hcenv hpr hpn hpw hE hr hbset hO hcu hhv X vs

end DebBookworm2025_14524C
