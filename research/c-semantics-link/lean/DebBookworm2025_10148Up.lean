/-
CVE-2025-10148 bookworm: 上流の修正後（U1、84db7a9eae）・修正前（U0、7c9878ff0c）の `ws_enc_add_frame` の上の P1・P0。

上流の2つのコミットは trixie の件（`cases/CVE-2025-10148.md`）と同じである。この件の翻訳単位（前置き `prelude_u.h` は trixie の件の
`prelude.h` の写し）から生成した Clight の関数と構造体の環境は、trixie の件の上流の翻訳単位から生成したものと同じ構文木になる
（`fn_u1_same` など、`rfl`。違いは epilogue の大域変数の名前だけ）。
そのため trixie の件で証明した `Deb2025_10148C.add_frame_after`・`Deb2025_10148C.add_frame_before` を、等式で書き換えてこの件の関数の上の定理にする。
外部関数の記号（`_Curl_rand_bytes` など）は名前の文字列から作る識別子なので、trixie の件のものと同じ値である（`sym_same`）。
-/
import GenDebBookworm2025_10148U1
import GenDebBookworm2025_10148U0
import Deb2025_10148After
import Deb2025_10148Before
open CC CC.Sep CC.HProp
open Case4debC (IsPtr)

set_option maxRecDepth 20000

namespace DebBookworm2025_10148C
open Deb2025_10148C

theorem fn_u1_same : DebBookworm2025_10148_u1.f_ws_enc_add_frame
    = Deb2025_10148_up_after.f_ws_enc_add_frame := rfl
theorem cenv_u1_same : DebBookworm2025_10148_u1.prog.prog_comp_env
    = Deb2025_10148_up_after.prog.prog_comp_env := rfl
theorem fn_u0_same : DebBookworm2025_10148_u0.f_ws_enc_add_frame
    = Deb2025_10148_up_before.f_ws_enc_add_frame := rfl
theorem cenv_u0_same : DebBookworm2025_10148_u0.prog.prog_comp_env
    = Deb2025_10148_up_before.prog.prog_comp_env := rfl

theorem sym_same :
    DebBookworm2025_10148_u1._Curl_rand_bytes = Deb2025_10148_up_after._Curl_rand_bytes
    ∧ DebBookworm2025_10148_u1._Curl_bufq_write = Deb2025_10148_up_after._Curl_bufq_write
    ∧ DebBookworm2025_10148_u1._memcpy = Deb2025_10148_up_after._memcpy
    ∧ DebBookworm2025_10148_u0._Curl_bufq_write = Deb2025_10148_up_before._Curl_bufq_write := ⟨rfl, rfl, rfl, rfl⟩

/-- **U1（P1）**: 上流の修正後の関数は、`Curl_rand` が `enc->mask` に書いた4バイト `rb` を、`Curl_bufq_write` に渡すヘッダの
    最後の4バイトにする（`bufqSpec` の前提。trixie の件の `add_frame_after`）。 -/
theorem P1_U1 (ge : CGenv) (hcenv : ge.genv_cenv = DebBookworm2025_10148_u1.prog.prog_comp_env)
    (c : Ctx) (rb : List MemVal) (X : Ext ge c.encB rb)
    (hpl : Integers.Int64.lt c.pl (Integers.Int64.repr 0) = false)
    (hrem : Integers.Int64.lt (Integers.Int64.repr 0) c.rem = false)
    (hdata : IsPtr c.dataV) (hout : IsPtr c.outV) (hm0 : c.m0.length = 4) (hrb : rb.length = 4)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_10148_u1.f_ws_enc_add_frame) (specA c) vs := by
  rw [fn_u1_same]
  exact add_frame_after ge (hcenv.trans cenv_u1_same) c rb X hpl hrem hdata hout hm0 hrb vs

/-- **U0（P0）**: 上流の修正前の関数は `Curl_rand` を仮定せずに仕様を満たし、ヘッダの最後の4バイトは入口の `enc->mask`（`m0`）で、
    戻ったあとも `enc->mask` は `m0`（trixie の件の `add_frame_before`）。 -/
theorem P0_U0 (ge : CGenv) (hcenv : ge.genv_cenv = DebBookworm2025_10148_u0.prog.prog_comp_env)
    (c : Ctx) (X : ExtB ge c.encB c.m0)
    (hpl : Integers.Int64.lt c.pl (Integers.Int64.repr 0) = false)
    (hrem : Integers.Int64.lt (Integers.Int64.repr 0) c.rem = false)
    (hdata : IsPtr c.dataV) (hout : IsPtr c.outV) (hm0 : c.m0.length = 4) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebBookworm2025_10148_u0.f_ws_enc_add_frame) (specB c) vs := by
  rw [fn_u0_same]
  exact add_frame_before ge (hcenv.trans cenv_u0_same) c X hpl hrem hdata hout hm0 vs

end DebBookworm2025_10148C
