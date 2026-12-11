/-
CVE-2023-27536 bookworm: Debian の修正前（D0、curl-7_88_1 に series を CVE-2023-27535.patch まで当てたもの）の `ConnectionExists`。P0（cases/bookworm/CVE-2023-27536.md）。
-/
import DebBookworm2023_27536U1
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells retSpec)
open Deb2026_1965C (WP wp_of seq_cps simple_then skip_then)
open DebBookworm2023_27536_d0

set_option maxRecDepth 20000

namespace DebBookworm2023_27536C

attribute [local irreducible] identOfString in
set_option maxHeartbeats 20000000 in
theorem P0_D0 (ge : CGenv) (c : Ctx) (f0 w0 u0 : Val)
    (hc : ge.genv_cenv = prog.prog_comp_env)
    (hpr : permOrder c.pm .Readable = true) (hpn : permOrder c.pm .Nonempty = true)
    (hpw : permOrder c.pm .Writable = true)
    (hmu : Integers.Int.eq c.mu (Integers.Int.repr 2) = false)
    (hcr : Integers.Int.eq (Integers.Int.and c.fl (Integers.Int.shl (Integers.Int.repr 1) (Integers.Int.repr 7)))
      Integers.Int.zero = false)
    (hssl : Integers.Int.eq (Integers.Int.and c.fl (Integers.Int.shl (Integers.Int.repr 1) (Integers.Int.repr 0)))
      Integers.Int.zero = true)
    (hhttp : Integers.Int.eq (Integers.Int.and c.pr famHttp) Integers.Int.zero = false)
    (XM : Ext ge "IsMultiplexingPossible" [tEasy, tConn] tbool vfalse)
    (XB : Ext ge "Curl_conncache_find_bundle"
      [tEasy, tConn, tptr (Ty.Tstruct (i "conncache") noattr)]
      (tptr (Ty.Tstruct (i "connectbundle") noattr)) (.Vptr c.bB c.bO))
    (XD : Ext ge "extract_if_dead" [tConn, tEasy] tbool vfalse)
    (XR : Ext ge "Curl_resolver_asynch" [] tint vfalse)
    (XC : Ext ge "Curl_conn_is_connected" [tConn, tint] tbool (.Vint (Integers.Int.repr 1)))
    (XG : Ext ge "get_protocol_family" [tptr (Ty.Tstruct (i "Curl_handler") noattr)] tuint
      (.Vint (Integers.Int.repr 1)))
    (XA : Ext ge "Curl_attach_connection" [tEasy, tConn] tvoid .Vundef)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_ConnectionExists)
      (ceSpec c false f0 w0 u0 (.Vint (Integers.Int.repr 1)) (.Vptr c.cB c.cO)) vs := by
  have L : Lay ge.genv_cenv := hc ▸ lay_d0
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
      (Cells c.pm (cells c false f0 w0 u0))) (fun m => ?_) ?_
  · refine ⟨_, FunctionEntry2.intro hnv hnp hdisj (AllocVariables.nil _ _) rfl, fun hp hpre => ?_⟩
    refine ⟨rfl, ?_, hpre.2⟩
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl
  repeat xstep
  refine while_one _ _ _ _ Sep.Assn.no _ _ _ ?h1 (Sep.triple_vacuous _ _ _ _ _)
  case h1 =>
    repeat xstep

end DebBookworm2023_27536C
