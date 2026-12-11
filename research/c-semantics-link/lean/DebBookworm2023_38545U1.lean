/-
CVE-2023-38545 bookworm: 上流の修正後（U1、curl fb4415d8ae）の `do_SOCKS5`。P1（cases/bookworm/CVE-2023-38545.md）。
-/
import DebBookworm2023_38545Rules
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_38545_u1

set_option maxRecDepth 20000

namespace DebBookworm2023_38545C


/-- P1 の外部関数: `strlen`（`n` を返す）と `Curl_failf2`（何もしない）、文字列定数の記号。 -/
structure XP1U1 (ge : CGenv) (c : Ctx) : Prop where
  len : ExtF ge "strlen" tStrlen (fun _ : Unit => lenSpec c.n)
  fail : ExtF ge "Curl_failf2" tFail2 (fun _ : Unit => failSpec)
  lit : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_22") = some b

/-- P1 の事後条件: 戻り値は `CURLPX_LONG_HOSTNAME`（9）、所有は入口と同じ（`sx->state` は `CONNECT_SOCKS_INIT` のまま）。 -/
def postP1 (c : Ctx) (os op : Val) : Val → HProp := fun v hp =>
  v = vi 9 ∧ Cells .Freeable (fixed c (vi 1) os op) hp

theorem lof_u (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    Lof ce f_do_SOCKS5.fn_vars [b1, b2, b3, b4] = [(b1, 8), (b2, 46), (b3, 4), (b4, 16)] := rfl

theorem blk_u (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    blocksOfEnv ce (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4])
      = (Lof ce f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).map (fun p => (p.1, 0, (p.2 : _root_.Int))) := by
  with_unfolding_all rfl

set_option maxHeartbeats 20000000 in
theorem body_p1_u1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XP1U1 ge c) (os op : Val) (b1 b2 b3 b4 : Block)
    (hpw : (Lof ge.genv_cenv f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).Pairwise (fun a b => a.1 ≠ b.1)) :
    Triple ge (FunctionEntry2 ge) f_do_SOCKS5
      (LocalSt (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]) (l0 c)
        (Cells .Freeable (fixed c (vi 1) os op) ∗ Case3C.Locs (Lof ge.genv_cenv f_do_SOCKS5.fn_vars [b1, b2, b3, b4])))
      f_do_SOCKS5.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postP1 c os op } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u1
  have hpw0 := hpw
  -- conn = cf->conn; socksreq = data->state.buffer;
  xrun
  -- hostname_len = strlen(sx->hostname);
  apply simple_then
  · exact callV0 X.len () rfl _ _ _ _ _ [vp c.hnB] (.Vlong c.n) rfl rfl (fun le m hT => by xargs)
      (fun _ h => h) (fun _ _ h => h)
  apply wp_of
  xrun
  -- dns = NULL;
  rw [lof_u] at hpw ⊢
  apply simple_then
  · exact dns_null _ _ _ b1 _ _ _ rfl
  apply wp_of
  xrun
  -- switch(sx->state): case CONNECT_SOCKS_INIT
  refine triple_switch_const _ _ _ _ _ _ _ 1 ?_ ?_
  rotate_left
  · intro e le hp m ⟨he, hT, hH⟩ hag
    subst he
    exact ⟨_, by xev, rfl⟩
  xrun
  -- if(conn->bits.httpproxy) infof(...);
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)),
      by show Cop.boolVal _ tint m = _; rw [Deb2026_1965C.boolVal_int, sc.hp0]; rfl⟩
  xrun
  -- t'3 = (hostname_len > 255)
  apply simple_then
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (EvalExpr.Econst_int _ _) (gt255 _ _ _)) (by rw [sc.long]; rfl)
  apply wp_of
  xrun
  -- failf(data, "SOCKS5: the destination hostname is too long ...");
  obtain ⟨sb, hsb⟩ := X.lit
  apply simple_then
  · exact callN0 X.fail () rfl _ _ _ _ [vp c.dB, .Vptr sb z0] rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_glob_arr rfl hsb) rfl EvalExprlist.nil))
      (fun _ h => h) (fun _ _ h => h.2)
  apply wp_of
  -- return CURLPX_LONG_HOSTNAME;
  rw [← lof_u ge.genv_cenv] at hpw ⊢
  exact ret4 c _ _ (blk_u _ _ _ _ _) hpw _ _ _ (vi 9) _ (fun le m hT => EvalExpr.Econst_int _ _) (fun _ => rfl)
    (fun hp hh => ⟨rfl, hh⟩)

theorem u1_wf : listDisjoint (varNames f_do_SOCKS5.fn_params) (varNames f_do_SOCKS5.fn_temps) := by
  decide

/-- **P1（U1）**: 修正後の `do_SOCKS5` は、場面 S（`socks5h`、`strlen(sx->hostname)` が 255 より大きい）で `sx->state` が
    `CONNECT_SOCKS_INIT` のとき、`strlen` と `Curl_failf2` の仕様だけのもとで仕様を満たし、`CURLPX_LONG_HOSTNAME`（9）を返す。
    戻ったとき所有するメモリはすべて入口と同じ（`sx->state` は 1 のまま、`sx->outstanding`・`sx->outp` も変えない）。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XP1U1 ge c) (os op : Val) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_do_SOCKS5)
      (s5Spec c (Cells .Freeable (fixed c (vi 1) os op)) (postP1 c os op)) vs := by
  by_cases hvs : vs = [vp c.cfB, vp c.sxB, vp c.dB]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  exact satisfies_internal ge _ f_do_SOCKS5 _ _ _
    (hentry4 ge f_do_SOCKS5 c _ _ _ _ _ _ rfl rfl u1_wf (by decide)
      (by intro v hv; rw [hc]; simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
          rcases hv with rfl | rfl | rfl | rfl <;> decide)
      (fun _ _ _ _ => rfl))
    (pb_split rfl (fun b1 b2 b3 b4 hpw => body_p1_u1 ge c hc sc X os op b1 b2 b3 b4 hpw))

end DebBookworm2023_38545C
