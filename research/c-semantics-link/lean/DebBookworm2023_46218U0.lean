/-
CVE-2023-46218 bookworm: 上流の修正前（U0、curl 006977859d）の `Curl_cookie_add`。P0（cases/bookworm/CVE-2023-46218.md）。
-/
import DebBookworm2023_46218Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_38545C (ExtF callX callX_none callV callV0 callN0 if_T if_F nop_then tri_rw set_norm e4_none
  E4 Lof call_cell ldO ld_tail cells_cons assign_idx ev_glob_arr)
open CC.HProp (sep_mono)
open DebBookworm2023_46218_u0

set_option maxRecDepth 20000

namespace DebBookworm2023_46218C

theorem lof_u0 (ce : CompositeEnv) (b1 b2 : Block) :
    Lof ce f_Curl_cookie_add.fn_vars [b1, b2] = [(b1, 128), (b2, 8)] := rfl

set_option hygiene false in
macro_rules
  | `(tactic| ycallN "time") => `(tactic| ycall X.time)
  | `(tactic| ycallN "calloc") => `(tactic| ycall X.calloc)
  | `(tactic| ycallN "strcspn") => `(tactic| ycall Y.cspn)
  | `(tactic| ycallN "memchr") => `(tactic| ycall Y.mchr)
  | `(tactic| ycallN "invalid_octets") => `(tactic| ycall X.inv)
  | `(tactic| ycallN "strdup") => `(tactic| ycall X.dup)
  | `(tactic| ycallN "Curl_host_is_ipnum") => `(tactic| ycall X.ipn)
  | `(tactic| ycallN "Curl_psl_use") => `(tactic| ycall X.puse)
  | `(tactic| ycallN "Curl_psl_release") => `(tactic| ycall X.prel)
  | `(tactic| ycallN "freecookie") => `(tactic| ycall X.free)
  | `(tactic| ycallN "cookiehash") => `(tactic| ycall XH)
  | `(tactic| ycallN "psl_is_cookie_domain_acceptable") => `(tactic| (
      apply simple_then
      · exact callV0 XP () rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel)) (fun le m hT => by yargs)
          (fun _ h => ⟨rfl, h⟩) (fun _ _ h => h)
      apply wp_of))
  | `(tactic| ycallN "strstore_name") => `(tactic| (
      apply simple_then
      · apply call_cell _ _ _ _ _ 3 _ ⟨Mptr, c.coB, 8, vp c.sB⟩ _ rfl
        exact callX_none Y.store 8 rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel))
          (fun le m hT => by yargs) (fun _ hx => ⟨⟨_, _, rfl⟩, _, hx⟩) (fun _ _ hx => hx)
      apply wp_of
      dsimp only [List.set]))
  | `(tactic| ycallN "strstore_value") => `(tactic| (
      apply simple_then
      · apply call_cell _ _ _ _ _ 4 _ ⟨Mptr, c.coB, 16, vp c.sB⟩ _ rfl
        exact callX_none Y.store 16 rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel))
          (fun le m hT => by yargs) (fun _ hx => ⟨⟨_, _, rfl⟩, _, hx⟩) (fun _ _ hx => hx)
      apply wp_of
      dsimp only [List.set]))
  | `(tactic| ycallN "strlen") => `(tactic| (
      apply simple_then
      · exact callV0 X.len _ rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel)) (fun le m hT => by yargs)
          (fun _ h => ⟨rfl, h⟩) (fun _ _ h => h)
      apply wp_of
      first
        | refine set_norm (v' := vl 3) (congrArg Val.Vlong sc.sl_l) ?_
        | refine set_norm (v' := .Vlong c.dl) (congrArg Val.Vlong sc.sl_m) ?_
        | refine set_norm (v' := .Vlong c.cl) (congrArg Val.Vlong sc.sl_k) ?_))

attribute [local irreducible] identOfString in
set_option maxHeartbeats 40000000 in
theorem body_p0_u0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XC ge c) (Y : XU ge c)
    (XP : ExtF ge "psl_is_cookie_domain_acceptable" (tyF [tPsl, tStr, tStr] tint) (fun _ : Unit => pslSpec0 c))
    (XH : ExtF ge "cookiehash" (tyF [tStr] tulong) (fun _ : Unit => retSpec [tStr] tulong (vl 0)))
    (b1 b2 : Block)
    (hpw : (Lof ge.genv_cenv f_Curl_cookie_add.fn_vars [b1, b2]).Pairwise (fun a b => a.1 ≠ b.1)) :
    Triple ge (FunctionEntry2 ge) f_Curl_cookie_add
      (LocalSt (E4 f_Curl_cookie_add.fn_vars [b1, b2]) (l0 c)
        (Cells .Freeable (cells0 ckU c) ∗ Case3C.Locs (Lof ge.genv_cenv f_Curl_cookie_add.fn_vars [b1, b2])))
      f_Curl_cookie_add.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := fun v _ => v = vp c.coB } := by
  have L : Lay ge.genv_cenv ckU := hc ▸ lay_u0
  obtain ⟨_, hs9⟩ := Y.lit3
  obtain ⟨_, hs10⟩ := Y.lit10
  have hs256 : sizeof ge.genv_cenv (tarray tschar 256) = 256 := rfl
  rw [lof_u0] at hpw ⊢
  unfold f_Curl_cookie_add
  dsimp only [cells0, ckU]
  ygo
  -- c->cookies[myhash] = co;
  apply simple_then
  · apply assign_idx _ _ _ _ _ _ _ 14 _ _ _ _ _ rfl rfl
    case hlv =>
      intro le m hT
      apply EvalLvalue.Ederef
      yev
    case hofs => rfl
    case hrv =>
      intro le m hT
      apply Exists.intro
      constructor
      · yev
      · rfl
  apply wp_of
  dsimp only [List.set]
  ygo
  -- return co;
  exact retL f_Curl_cookie_add.fn_vars [b1, b2] (by with_unfolding_all rfl) (by rw [lof_u0]; exact hpw) _ _ _ _ _ _
    (fun le m hT => EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (fun _ => rfl) (fun _ _ => rfl)

theorem u0_wf : listDisjoint (varNames f_Curl_cookie_add.fn_params) (varNames f_Curl_cookie_add.fn_temps) := by
  decide +kernel

/-- **P0（U0）**: 場面 S で `cookiehash` が 0 を返し `c->cookies[0]` が NULL、`psl_is_cookie_domain_acceptable` の仕様の
    事前条件を「引数が元の `domain`・`co->domain` のポインタそのもの」として 1 を返すとき、修正前の `Curl_cookie_add` は
    仕様を満たし、`co` を返す（Cookie を受け入れる）。 -/
theorem P0_U0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XC ge c) (Y : XU ge c)
    (XP : ExtF ge "psl_is_cookie_domain_acceptable" (tyF [tPsl, tStr, tStr] tint) (fun _ : Unit => pslSpec0 c))
    (XH : ExtF ge "cookiehash" (tyF [tStr] tulong) (fun _ : Unit => retSpec [tStr] tulong (vl 0)))
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_Curl_cookie_add)
      (caSpec (args c) (Cells .Freeable (cells0 ckU c)) (fun v _ => v = vp c.coB)) vs := by
  by_cases hvs : vs = args c
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  refine satisfies_internal ge _ f_Curl_cookie_add _ _ _
    (hentry ge f_Curl_cookie_add _ _ _ (args c) (l0 c) rfl u0_wf (by decide +kernel) (by decide +kernel)
      (by intro v hv; rw [hc]; simp only [f_Curl_cookie_add, List.mem_cons, List.not_mem_nil, or_false] at hv
          rcases hv with rfl | rfl <;> decide)
      (fun bs hl => match bs, hl with
        | [_, _], _ => rfl) ?_)
    (pb_split (fun bs hlen hpw => ?_))
  · refine ⟨_, rfl, ?_⟩
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl
  · match bs, hlen with
    | [b1, b2], _ => exact body_p0_u0 ge c hc sc X Y XP XH b1 b2 hpw

end DebBookworm2023_46218C
