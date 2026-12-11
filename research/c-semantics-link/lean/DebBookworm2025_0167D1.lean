/-
CVE-2025-0167 bookworm: Debian の修正後（D1、curl-7_88_1 に series をこのパッチまで）の `parsenetrc`。
P1（cases/bookworm/CVE-2025-0167.md）: 場面 S（中身が `default\n`）で 1（見つからない）を返し、`*loginp`・`*passwordp` は NULL。
-/
import DebBookworm2025_0167DC
import DebBookworm2025_0167Tac
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK assign_cellK nul)
open DebBookworm2025_0167T (loop_unroll brk_then cont_then switch_then)
open DebBookworm2025_0167_d1

set_option maxRecDepth 20000

namespace DebBookworm2025_0167C

set_option maxHeartbeats 400000000 in
set_option hygiene false in
theorem body_d1 (ge : CGenv) (c : Ctx) (bb : Block) (hc : ge.genv_cenv = prog.prog_comp_env) (X : XD ge c) :
    Triple ge (FunctionEntry2 ge) f_parsenetrc
      (LocalSt (E bb) (l0 c) (preH c ∗ KL bb)) f_parsenetrc.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post c 1 } := by
  obtain ⟨l1, hl1⟩ := X.lit1
  obtain ⟨l4, hl4, hc4⟩ := X.lit4
  obtain ⟨l5, hl5, hc5⟩ := X.lit5
  obtain ⟨l6, hl6, hc6⟩ := X.lit6
  show Triple ge (FunctionEntry2 ge) f_parsenetrc
      (LocalSt (E bb) (l0 c) (Cells .Freeable (base c nul nul 0) ∗ KL bb)) f_parsenetrc.fn_body _
  repeat zstep
  -- file = fopen(netrcfile, "r")
  apply simple_then (callR X.fopen rfl _ _ _ _ _ _ (E_none _ _ (by decide +kernel)) (fun le m hT => by zargs))
  apply wp_of
  repeat zstep
  -- Curl_get_line（1回目）
  apply simple_then (call_gl1 c X bb _ _ _ (by rfl) (by xget) (by xget))
  apply wp_of
  repeat zstep
  -- *tok_end = 0
  apply simple_then (asg_zero7 c bb _ _ _ (by xget) (by decide))
  apply wp_of
  repeat zstep
  -- switch(state): NOTHING
  apply switch_then 0 (fun e le hp m hP _ => ⟨_, EvalExpr.Etempvar _ _ _ (hP.2.1.get (by xget)), rfl⟩)
  repeat zstep
  apply simple_then (call_cmp c X _ _ hc6 _ _ _ _ _ _ (E_none _ _ (by decide +kernel)) (fun le m hT => by zargs) ⟨_, rfl⟩)
  apply wp_of
  repeat zstep
  apply simple_then (call_cmp c X _ _ hc4 _ _ _ _ _ _ (E_none _ _ (by decide +kernel)) (fun le m hT => by zargs) ⟨_, rfl⟩)
  apply wp_of
  repeat zstep
  apply simple_then (call_cmp c X _ _ hc5 _ _ _ _ _ _ (E_none _ _ (by decide +kernel)) (fun le m hT => by zargs) ⟨_, rfl⟩)
  apply wp_of
  repeat zstep
  -- Curl_get_line（2回目）
  apply simple_then (call_gl2 c X bb _ _ _ 0 (by rfl) (by xget) (by xget))
  apply wp_of
  repeat zstep
  -- 修正後: 資格情報の無い default は retcode = 1。free(login); free(password);
  apply simple_then (callR_none X.free rfl _ _ _ _ _ (E_none _ _ (by decide +kernel)) (fun le m hT => by zargs))
  apply wp_of
  repeat zstep
  apply simple_then (callR_none X.free rfl _ _ _ _ _ (E_none _ _ (by decide +kernel)) (fun le m hT => by zargs))
  apply wp_of
  repeat zstep
  -- fclose(file)
  apply simple_then (call_fclose c X _ _ _ (E_none _ _ (by decide +kernel)) (by xget))
  apply wp_of
  repeat zstep
  exact ret_d c bb _ 1 0 (by xget) rfl

theorem d1_wf : listDisjoint (varNames f_parsenetrc.fn_params) (varNames f_parsenetrc.fn_temps) := by
  decide +kernel

/-- **P1（D1）**: 修正後の Debian の `parsenetrc` は、場面 S（中身が `default\n`、`*loginp` は NULL）で 1（`NETRC_FILE_MISSING`）を返し、
    戻ったとき `*loginp`・`*passwordp` は NULL のまま。 -/
theorem P1_D1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (X : XD ge c) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_parsenetrc) (pnSpec c (post c 1)) vs :=
  entry ge f_parsenetrc c _ rfl (by decide +kernel)
    ⟨_, rfl, by
      intro q hq
      simp only [l0, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl <;> with_unfolding_all rfl⟩
    d1_wf (by rw [hc]; rfl) (fun b => body_d1 ge c b hc X) vs

end DebBookworm2025_0167C
