/-
CVE-2024-2398 bookworm: P0 を修正後の関数（U1）で述べ直す試み（PROTOCOL-auto §3.10）。
このファイルは lakefile の roots に入れていない（試みの記録。証明は通らない）。
2026-11-29 に1回 roots に入れて build し、最後の `exact` が型の不一致で止まった:
事後条件 postLeak は文字列の記録のセルが 1・`used = n` を求めるが、修正後の関数は 0・`used = 0` にする。
-/
import DebBookworm2024_2398U1
open CC CC.Sep CC.HProp
open DebBookworm2024_2398_u1

namespace DebBookworm2024_2398C

theorem P0_on_U1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c)
    (P : FphAt ge f_free_push_headers) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_on_header) (ohSpec c (hdU c) (postLeak c (hdU c))) vs := by
  intro k m hp hf hk hpre hd hag
  obtain ⟨v, m', hp', hs, hpost, hd', hag'⟩ := P1_U1 ge c hc ns X P vs k m hp hf hk hpre hd hag
  refine ⟨v, m', hp', hs, ⟨hpost.1, ?_⟩, hd', hag'⟩
  exact hpost.2

end DebBookworm2024_2398C
