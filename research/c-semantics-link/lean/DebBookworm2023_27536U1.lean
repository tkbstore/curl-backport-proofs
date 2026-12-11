/-
CVE-2023-27536 bookworm: 上流の修正後（U1、curl cb49e67303）の `ConnectionExists`。P1（cases/bookworm/CVE-2023-27536.md）。
-/
import DebBookworm2023_27536Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells retSpec)
open Deb2026_1965C (WP wp_of seq_cps simple_then skip_then)
open DebBookworm2023_27536_u1

set_option maxRecDepth 20000

namespace DebBookworm2023_27536C

abbrev tEasy := tptr (Ty.Tstruct (i "Curl_easy") noattr)
abbrev tConn := tptr (Ty.Tstruct (i "connectdata") noattr)

/-- `PROTO_FAMILY_HTTP` の値（`(1<<0)|(1<<1)|(1<<30)|((curl_prot_t)1<<31)`。`curl_prot_t` は `unsigned int`）。 -/
def famHttp : Integers.Int := Integers.Int.repr 3221225475

/-- 修正後の P1 の一時変数（ループの `continue` の後）。 -/
abbrev lJ (c : Ctx) : List (Ident × Val) :=
  [(i "curr", vnull), (i "chosen", vnull), (i "foundPendingCandidate", vfalse),
   (i "data", .Vptr c.dB c.dO), (i "usethis", .Vptr c.uB c.uO)]

attribute [local irreducible] identOfString in
set_option maxHeartbeats 20000000 in
theorem P1_U1 (ge : CGenv) (c : Ctx) (f0 w0 u0 : Val)
    (hc : ge.genv_cenv = prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (hmu : Integers.Int.eq c.mu (Integers.Int.repr 2) = false)
    (hg : Integers.Int.eq (Integers.Int.zero_ext 8 c.gn) (Integers.Int.zero_ext 8 c.gc) = false)
    (hcr : Integers.Int.eq (Integers.Int.and c.fl (Integers.Int.shl (Integers.Int.repr 1) (Integers.Int.repr 7)))
      Integers.Int.zero = false)
    (XM : Ext ge "IsMultiplexingPossible" [tEasy, tConn] tbool vfalse)
    (XB : Ext ge "Curl_conncache_find_bundle"
      [tEasy, tConn, tptr (Ty.Tstruct (i "conncache") noattr)]
      (tptr (Ty.Tstruct (i "connectbundle") noattr)) (.Vptr c.bB c.bO))
    (XD : Ext ge "extract_if_dead" [tConn, tEasy] tbool vfalse)
    (XR : Ext ge "Curl_resolver_asynch" [] tint vfalse)
    (XC : Ext ge "Curl_conn_is_connected" [tConn, tint] tbool (.Vint (Integers.Int.repr 1)))
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_ConnectionExists)
      (ceSpec c true f0 w0 u0 vfalse u0) vs := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u1
  have LG : LayG ge.genv_cenv := hc ▸ layg_u1
  by_cases hvs : vs = [.Vptr c.dB c.dO, .Vptr c.nB c.nO, .Vptr c.uB c.uO, .Vptr c.fB c.fO, .Vptr c.wB c.wO]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  have hnv : listNorepet (varNames f_ConnectionExists.fn_vars) := by decide +kernel
  have hnp : listNorepet (varNames f_ConnectionExists.fn_params) := by decide +kernel
  have hdisj : listDisjoint (varNames f_ConnectionExists.fn_params)
      (varNames f_ConnectionExists.fn_temps) := by decide +kernel
  refine satisfies_internal_noVars ge (FunctionEntry2 ge) f_ConnectionExists _ _
    (LocalSt emptyEnv [(_data, .Vptr c.dB c.dO), (_needle, .Vptr c.nB c.nO), (_usethis, .Vptr c.uB c.uO),
      (_force_reuse, .Vptr c.fB c.fO), (_waitpipe, .Vptr c.wB c.wO)]
      (Cells c.pm (cells c true f0 w0 u0))) (fun m => ?_) ?_
  · refine ⟨_, FunctionEntry2.intro hnv hnp hdisj (AllocVariables.nil _ _) rfl, fun hp hpre => ?_⟩
    refine ⟨rfl, ?_, hpre.2⟩
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl
  iterate 20 xstep
  refine while_one _ _ _ _ (LocalSt emptyEnv (lJ c) (Cells c.pm (cells c true vfalse vfalse u0))) _ _ _ ?h1 ?h2
  case h1 =>
    iterate 88 xstep
  case h2 =>
    iterate 17 xstep

end DebBookworm2023_27536C
