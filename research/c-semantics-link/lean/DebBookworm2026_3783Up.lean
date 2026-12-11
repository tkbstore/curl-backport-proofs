/-
CVE-2026-3783 bookworm: 上流の修正後（U1、e3d7401a32）・修正前（U0、1495489c41）の `output_auth_headers` の上の P1・P0。

上流の2つのコミットは trixie の件（`cases/CVE-2026-3783.md`）と同じである。この件の翻訳単位（前置き `prelude.h`・`enum_u.h`・
`epilogue.h` は trixie の件の写し）から生成した Clight の関数と構造体の環境は、trixie の件のものと同じ構文木になる（`fn_u1_same` など、`rfl`）。
そのため trixie の件で証明した `Deb2026_3783U.oah_after`・`Deb2026_3783U.oah_before` を、等式で書き換えてこの件の関数の上の定理にする。
-/
import GenDebBookworm2026_3783U1
import GenDebBookworm2026_3783U0
import Deb2026_3783U0
open CC CC.Sep CC.HProp

set_option maxRecDepth 20000

namespace DebBookworm2026_3783C
open Deb2026_3783U

theorem fn_u1_same : DebBookworm2026_3783_u1.f_output_auth_headers = Deb2026_3783_u1.f_output_auth_headers := rfl
theorem cenv_u1_same : DebBookworm2026_3783_u1.prog.prog_comp_env = Deb2026_3783_u1.prog.prog_comp_env := rfl
theorem fn_u0_same : DebBookworm2026_3783_u0.f_output_auth_headers = Deb2026_3783_u0.f_output_auth_headers := rfl
theorem cenv_u0_same : DebBookworm2026_3783_u0.prog.prog_comp_env = Deb2026_3783_u0.prog.prog_comp_env := rfl

/-- **U1（P1）**: `picked == CURLAUTH_BEARER` で `Curl_auth_allowed_to_host(data)` が偽を返すなら、修正後の関数は
    `proxy` と Bearer の値によらず、`http_output_bearer` を呼ばずに CURLE_OK を返す（trixie の件の `oah_after`）。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (proxy : Bool) (w : Integers.Int)
    (hcenv : ge.genv_cenv = DebBookworm2026_3783_u1.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (bAl : Block) (fdAl : FunDef)
    (hsAl : Genv.findSymbol ge.genv_genv DebBookworm2026_3783_u1._Curl_auth_allowed_to_host = some bAl)
    (hfAl : FuncPtr ge bAl fdAl)
    (htyAl : typeOfFundef fdAl
      = .Tfunction (allowedSpec false).tyargs (allowedSpec false).tyres (allowedSpec false).cc)
    (hAl : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fdAl (allowedSpec false) vs)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2026_3783_u1.f_output_auth_headers)
      (oahSpecA c proxy w) vs := by
  rw [fn_u1_same]
  exact oah_after ge c proxy w (hcenv.trans cenv_u1_same) hpr hpn hpw bAl fdAl hsAl hfAl htyAl hAl vs

/-- **U0（P0）**: `Curl_auth_allowed_to_host` が偽を返す状況でも、修正前の関数は `proxy` が偽・Bearer が設定済み・
    `Curl_checkheaders` が NULL のとき `http_output_bearer(data)` を呼び、その戻り値 `r` を返す（trixie の件の `oah_before`）。 -/
theorem P0_U0 (ge : CGenv) (c : Ctx) (w r : Integers.Int)
    (hr : Integers.Int.eq r Integers.Int.zero = false) (hbset : c.bset = true)
    (hcenv : ge.genv_cenv = DebBookworm2026_3783_u0.prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (bAl bCh bBe bL1 bL4 : Block) (fdAl fdCh fdBe : FunDef)
    (hsAl : Genv.findSymbol ge.genv_genv DebBookworm2026_3783_u1._Curl_auth_allowed_to_host = some bAl)
    (hfAl : FuncPtr ge bAl fdAl)
    (htyAl : typeOfFundef fdAl
      = .Tfunction (allowedSpec false).tyargs (allowedSpec false).tyres (allowedSpec false).cc)
    (hAl : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fdAl (allowedSpec false) vs)
    (hsCh : Genv.findSymbol ge.genv_genv DebBookworm2026_3783_u0._Curl_checkheaders = some bCh)
    (hfCh : FuncPtr ge bCh fdCh)
    (htyCh : typeOfFundef fdCh = .Tfunction chkSpecNull.tyargs chkSpecNull.tyres chkSpecNull.cc)
    (hCh : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fdCh chkSpecNull vs)
    (hsBe : Genv.findSymbol ge.genv_genv DebBookworm2026_3783_u0._http_output_bearer = some bBe)
    (hfBe : FuncPtr ge bBe fdBe)
    (htyBe : typeOfFundef fdBe = .Tfunction (bearerSpec r).tyargs (bearerSpec r).tyres (bearerSpec r).cc)
    (hBe : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fdBe (bearerSpec r) vs)
    (hsL1 : Genv.findSymbol ge.genv_genv DebBookworm2026_3783_u0.___stringlit_1 = some bL1)
    (hsL4 : Genv.findSymbol ge.genv_genv DebBookworm2026_3783_u0.___stringlit_4 = some bL4)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2026_3783_u0.f_output_auth_headers)
      (oahSpecB c w r) vs := by
  rw [fn_u0_same]
  exact oah_before ge c w r hr hbset (hcenv.trans cenv_u0_same) hpr hpn bAl bCh bBe bL1 bL4 fdAl fdCh fdBe
    hsAl hfAl htyAl hAl hsCh hfCh htyCh hCh hsBe hfBe htyBe hBe hsL1 hsL4 vs

end DebBookworm2026_3783C
