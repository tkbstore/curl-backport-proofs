/-
CVE-2023-38545 bookworm: 上流の修正前（U0、curl 09e25b9d94）の `do_SOCKS5`。P0 の A（cases/bookworm/CVE-2023-38545.md）。
-/
import DebBookworm2023_38545Rules
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_38545_u0

set_option maxRecDepth 20000

namespace DebBookworm2023_38545C

/-- 場面 A の入力の条件（P1 と同じ）。 -/
abbrev ScA := Sc

/-- A の外部関数。 -/
structure XA (ge : CGenv) (c : Ctx) : Prop where
  len : ExtF ge "strlen" tStrlen (fun _ : Unit => lenSpec c.n)
  send : ExtF ge "socks_state_send" tSR (fun _ : Unit => sendOk c)
  recv : ExtF ge "socks_state_recv" tSR (fun _ : Unit => srRet c 0)
  st : ExtF ge "socksstate" tState (stSpec c)
  lit21 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_21") = some b
  lit15 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_15") = some b

abbrev csA (c : Ctx) (st os op r0 r1 r2 : Val) : List Deb2026_8927.Cell :=
  fixed c st os op ++ [rq c 0 r0, rq c 1 r1, rq c 2 r2]

/-- A の事後条件: 戻り値は `CURLPX_OK`、`sx->state` は `CONNECT_SOCKS_READ`（4）、`sx->outstanding` は 2。 -/
def postA (c : Ctx) : Val → HProp := fun v hp =>
  v = vi 0 ∧ ∃ op r0 r1 r2, Cells .Freeable (csA c (vi 4) (vl 2) op r0 r1 r2) hp

theorem lof_u0 (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    Lof ce f_do_SOCKS5.fn_vars [b1, b2, b3, b4] = [(b1, 8), (b2, 46), (b3, 4), (b4, 16)] := rfl

theorem blk_u0 (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    blocksOfEnv ce (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4])
      = (Lof ce f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).map (fun p => (p.1, 0, (p.2 : _root_.Int))) := by
  with_unfolding_all rfl

/-- `goto CONNECT_SOCKS_READ_INIT` の着地点での条件。 -/
def GA (c : Ctx) (bs : List Block) : Sep.Assn :=
  fun e le hp => ∃ os op r0 r1 r2,
    LocalSt (E4 f_do_SOCKS5.fn_vars bs)
      [(i "cf", vp c.cfB), (i "sx", vp c.sxB), (i "data", vp c.dB), (i "socksreq", vp c.bB)]
      (Cells .Freeable (csA c (vi 4) os op r0 r1 r2) ∗ Case3C.Locs [(bs[0]!, 8), (bs[1]!, 46), (bs[2]!, 4), (bs[3]!, 16)])
      e le hp

set_option profiler true in
set_option maxHeartbeats 40000000 in
theorem body_a_u0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XA ge c) (os op r0 r1 r2 : Val) (b1 b2 b3 b4 : Block)
    (hpw : (Lof ge.genv_cenv f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).Pairwise (fun a b => a.1 ≠ b.1)) :
    Triple ge (FunctionEntry2 ge) f_do_SOCKS5
      (LocalSt (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]) (l0 c)
        (Cells .Freeable (csA c (vi 1) os op r0 r1 r2) ∗ Case3C.Locs (Lof ge.genv_cenv f_do_SOCKS5.fn_vars [b1, b2, b3, b4])))
      f_do_SOCKS5.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postA c,
        goto := fun l => if l = _CONNECT_SOCKS_READ_INIT then GA c [b1, b2, b3, b4] else Sep.Assn.no } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u0
  have hdns : (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).get _dns = some (b1, tptr (Ty.Tstruct _Curl_dns_entry noattr)) := by
    rw [show f_do_SOCKS5.fn_vars = [(_dns, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
              (_dest, (tarray tschar 46)), (_ip4, (tarray tuchar 4)), (_ip6, (tarray tschar 16))] from rfl]
    simp only [E4, List.zip, List.zipWith, List.foldl]
    rw [PTree.gso _ _ _ _ (by decide +kernel), PTree.gso _ _ _ _ (by decide +kernel), PTree.gso _ _ _ _ (by decide +kernel), PTree.gss]
  xrun
  -- hostname_len = strlen(sx->hostname);
  apply simple_then
  · exact callV0 X.len () rfl _ _ _ _ _ [vp c.hnB] (.Vlong c.n) rfl (e4_none _ _ _ (by decide +kernel)) (fun le m hT => by xargs)
      (fun _ h => h) (fun _ _ h => h)
  apply wp_of
  xrun
  -- dns = NULL;
  rw [lof_u0]
  apply simple_then
  · exact dns_null _ _ _ b1 _ _ _ hdns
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
  trace_state
  sorry

end DebBookworm2023_38545C
