/-
CVE-2025-14524 bookworm: 上流の修正後（U1、1a822275d3）・修正前（U0、bb134bba29）の `Curl_sasl_start` の上の P1・P0。

上流の2つのコミットは trixie の件（`cases/CVE-2025-14524.md`）と同じである。この件の翻訳単位（前置き `prelude.h`・`enum_u.h` は
trixie の件の写し）から生成した Clight の関数と構造体の環境は、trixie の件のものと同じ構文木になる（`fn_u1_same` など、`rfl`）。
そのため trixie の件で証明した `Deb2025_14524U.start_after`・`Deb2025_14524U.start_before` を、等式で書き換えてこの件の関数の上の定理にする。
P0 には、脆弱性の場面（リダイレクトのあとで `allow_auth_to_other_hosts` が 0）を示す前提 `hfollow`・`hallow` を足す（使わない）。
-/
import GenDebBookworm2025_14524U1
import GenDebBookworm2025_14524U0
import Deb2025_14524U1
import Deb2025_14524Main0
open CC CC.Sep CC.HProp
open Deb2025_14524
open Case5C (addr bitOf)

set_option maxRecDepth 20000

namespace DebBookworm2025_14524C
open Deb2025_14524U

theorem fn_u1_same : DebBookworm2025_14524_u1.f_Curl_sasl_start = Deb2025_14524_u1.f_Curl_sasl_start := rfl
theorem cenv_u1_same : DebBookworm2025_14524_u1.prog.prog_comp_env
    = Deb2025_14524_u1.prog.prog_comp_env := rfl
theorem fn_u0_same : DebBookworm2025_14524_u0.f_Curl_sasl_start = Deb2025_14524_u0.f_Curl_sasl_start := rfl
theorem cenv_u0_same : DebBookworm2025_14524_u0.prog.prog_comp_env
    = Deb2025_14524_u0.prog.prog_comp_env := rfl
/-- 呼ばれる `sasl_choose_*` も trixie の件と同じ関数（`ExtU1`・`ExtU0` はそれらの置き場所を求める）。 -/
theorem choose_same :
    DebBookworm2025_14524_u1.f_sasl_choose_external = Deb2025_14524_u1.f_sasl_choose_external
    ∧ DebBookworm2025_14524_u1.f_sasl_choose_oauth = Deb2025_14524_u1.f_sasl_choose_oauth
    ∧ DebBookworm2025_14524_u1.f_sasl_choose_oauth2 = Deb2025_14524_u1.f_sasl_choose_oauth2
    ∧ DebBookworm2025_14524_u1.f_sasl_choose_plain = Deb2025_14524_u1.f_sasl_choose_plain
    ∧ DebBookworm2025_14524_u1.f_sasl_choose_login = Deb2025_14524_u1.f_sasl_choose_login
    ∧ DebBookworm2025_14524_u0.f_sasl_choose_external = Deb2025_14524_u0.f_sasl_choose_external
    ∧ DebBookworm2025_14524_u0.f_sasl_choose_oauth = Deb2025_14524_u0.f_sasl_choose_oauth :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **U1（P1）**: リダイレクトのあとで許可が無く、`enabledmechs` が EXTERNAL・PLAIN・LOGIN を含まないなら、修正後の関数は
    Bearer を使う方式を選ばずに CURLE_OK を返す（trixie の件の `start_after`）。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (fir : Bool)
    (hcenv : ge.genv_cenv = DebBookworm2025_14524_u1.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (hfollow : bitOf c.stw 0 = true) (hallow : bitOf c.setw 0 = false)
    (hE : Integers.Int.and (em c) (Integers.Int.repr 32) = Integers.Int.zero)
    (hP : Integers.Int.and (em c) (Integers.Int.repr 2) = Integers.Int.zero)
    (hL : Integers.Int.and (em c) (Integers.Int.repr 1) = Integers.Int.zero)
    (X : ExtU1 ge c fir) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_14524_u1.f_Curl_sasl_start)
      (startSpecA c fir) vs := by
  rw [fn_u1_same]
  exact start_after ge c fir (hcenv.trans cenv_u1_same) hpr hpn hpw hfollow hallow hE hP hL X vs

/-- **U0（P0）**: リダイレクトのあとで許可が無くても、修正前の関数は Bearer を渡して
    `Curl_auth_create_oauth_bearer_message` を呼び、その戻り値 `r` を返す（trixie の件の `start_before`）。 -/
theorem P0_U0 (ge : CGenv) (c : Ctx) (bL : Block) (hv : Val) (pv : Integers.Int)
    (rd rp rl : Val) (r : Integers.Int)
    (hcenv : ge.genv_cenv = DebBookworm2025_14524_u0.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (_hfollow : bitOf c.stw 0 = true) (_hallow : bitOf c.setw 0 = false)
    (hE : Integers.Int.and (em c) (Integers.Int.repr 32) = Integers.Int.zero)
    (hr : Integers.Int.eq r Integers.Int.zero = false)
    (hbset : c.bset = true)
    (hO : Integers.Int.eq (Integers.Int.and (em c) (Integers.Int.repr 256)) Integers.Int.zero = false)
    (hsir : bitOf c.setw 1 = true) (hal : addr c.sO 28 % 4 = 0)
    (hcu : Case4debC.IsPtr c.cuV) (hhv : Case4debC.IsPtr hv)
    (X : ExtU0 ge c bL hv pv rd rp rl r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_14524_u0.f_Curl_sasl_start)
      (startSpecB c r) vs := by
  rw [fn_u0_same]
  exact start_before ge c bL hv pv rd rp rl r (hcenv.trans cenv_u0_same) hpr hpn hpw hE hr hbset hO
    hsir hal hcu hhv X vs

end DebBookworm2025_14524C
