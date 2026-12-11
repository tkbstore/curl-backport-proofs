/-
CVE-2023-46218 bookworm: 上流の修正後（U1、curl 2b0994c29a）の `Curl_cookie_add`。P1（cases/bookworm/CVE-2023-46218.md）。
-/
import DebBookworm2023_46218Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_38545C (ExtF callX callX_none callV callV0 callN0 if_T if_F nop_then tri_rw set_norm e4_none
  E4 Lof call_cell ldO ld_tail cells_cons assign_idx ev_glob_arr)
open CC.HProp (sep_mono)
open DebBookworm2023_46218_u1

set_option maxRecDepth 20000

namespace DebBookworm2023_46218C

section rot
variable (C A1 A2 A3 A4 X Y R : HProp)
theorem rotA : (C ∗ (A1 ∗ (A2 ∗ (A3 ∗ (A4 ∗ emp))))) = (A3 ∗ (C ∗ (A1 ∗ (A2 ∗ (A4 ∗ emp))))) := by ac_rfl
theorem rotB1 : (X ∗ (C ∗ (A1 ∗ (A2 ∗ (A4 ∗ emp))))) = (C ∗ (X ∗ (A1 ∗ (A2 ∗ (A4 ∗ emp))))) := by ac_rfl
theorem rotB2 : (C ∗ (X ∗ (A1 ∗ (A2 ∗ (A4 ∗ emp))))) = (A4 ∗ (C ∗ (X ∗ (A1 ∗ (A2 ∗ emp))))) := by ac_rfl
theorem rotC1 : (Y ∗ (C ∗ (X ∗ R))) = (C ∗ (Y ∗ (X ∗ R))) := by ac_rfl
theorem rotC2 : (C ∗ (Y ∗ (X ∗ R))) = ((X ∗ Y) ∗ (C ∗ R)) := by ac_rfl
theorem rotD : ((X ∗ Y) ∗ (C ∗ R)) = (C ∗ ((X ∗ Y) ∗ R)) := by ac_rfl
end rot

theorem fin_w (Lw : Block → Val → HProp) (hLw : ∀ b s h, Lw b s h → anyBytes .Freeable b 0 256 h)
    (C : HProp) (b1 b2 b3 b4 : Block) (s3 s4 : Val) :
    ∀ h, (C ∗ ((Lw b3 s3 ∗ Lw b4 s4) ∗ (anyBytes .Freeable b1 0 128 ∗ (anyBytes .Freeable b2 0 8 ∗ emp)))) h →
      (C ∗ Case3C.Locs [(b1, 128), (b2, 8), (b3, 256), (b4, 256)]) h := by
  intro h hh
  have e : Case3C.Locs [(b1, 128), (b2, 8), (b3, 256), (b4, 256)] =
      ((anyBytes .Freeable b3 0 256 ∗ anyBytes .Freeable b4 0 256) ∗
        (anyBytes .Freeable b1 0 128 ∗ (anyBytes .Freeable b2 0 8 ∗ emp))) := by
    show (anyBytes .Freeable b1 0 128 ∗ (anyBytes .Freeable b2 0 8 ∗ (anyBytes .Freeable b3 0 256 ∗
      (anyBytes .Freeable b4 0 256 ∗ emp)))) = _
    ac_rfl
  rw [e]
  exact sep_mono (fun _ x => x) (sep_mono (sep_mono (hLw b3 s3) (hLw b4 s4)) (fun _ x => x)) h hh

theorem lof_u1 (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    Lof ce f_Curl_cookie_add.fn_vars [b1, b2, b3, b4] = [(b1, 128), (b2, 8), (b3, 256), (b4, 256)] := rfl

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
theorem body_p1_u1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (Lw : Block → Val → HProp) (hLw : ∀ b s h, Lw b s h → anyBytes .Freeable b 0 256 h) (X : XC ge c) (Y : XU ge c)
    (XL : ExtF ge "Curl_strntolower" (tyF [tStr, tStr, tulong] tvoid) (lowerSpec Lw))
    (XP : ExtF ge "psl_is_cookie_domain_acceptable" (tyF [tPsl, tStr, tStr] tint) (pslSpec1 c Lw))
    (b1 b2 b3 b4 : Block)
    (hpw : (Lof ge.genv_cenv f_Curl_cookie_add.fn_vars [b1, b2, b3, b4]).Pairwise (fun a b => a.1 ≠ b.1)) :
    Triple ge (FunctionEntry2 ge) f_Curl_cookie_add
      (LocalSt (E4 f_Curl_cookie_add.fn_vars [b1, b2, b3, b4]) (l0 c)
        (Cells .Freeable (cells0 ckU c) ∗ Case3C.Locs (Lof ge.genv_cenv f_Curl_cookie_add.fn_vars [b1, b2, b3, b4])))
      f_Curl_cookie_add.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := fun v _ => v = nul } := by
  have L : Lay ge.genv_cenv ckU := hc ▸ lay_u1
  obtain ⟨_, hs9⟩ := Y.lit3
  obtain ⟨_, hs10⟩ := Y.lit10
  rw [lof_u1] at hpw ⊢
  unfold f_Curl_cookie_add
  dsimp only [cells0, ckU]
  have hs256 : sizeof ge.genv_cenv (tarray tschar 256) = 256 := rfl
  ygon 3000
  -- Curl_strntolower(lcase, domain, dlen + 1)
  rw [show Case3C.Locs [(b1, 128), (b2, 8), (b3, 256), (b4, 256)] = (anyBytes .Freeable b1 0 128 ∗
    (anyBytes .Freeable b2 0 8 ∗ (anyBytes .Freeable b3 0 256 ∗ (anyBytes .Freeable b4 0 256 ∗ emp)))) from rfl, rotA]
  apply simple_then
  · exact callX_none XL (b3, vp c.mB) rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel))
      (fun le m hT => by yargs) (fun _ hx => ⟨⟨_, rfl⟩, hx⟩) (fun _ _ hx => hx)
  apply wp_of
  rw [rotB1]
  ygo
  rw [rotB2]
  -- Curl_strntolower(lcookie, co->domain, clen + 1)
  apply simple_then
  · exact callX_none XL (b4, vp c.kB) rfl _ _ _ _ _ _ _ rfl (e4_none _ _ _ (by decide +kernel))
      (fun le m hT => by yargs) (fun _ hx => ⟨⟨_, rfl⟩, hx⟩) (fun _ _ hx => hx)
  apply wp_of
  rw [rotC1]
  ygo
  rw [rotC2]
  -- acceptable = psl_is_cookie_domain_acceptable(psl, lcase, lcookie)
  apply simple_then
  · exact callV XP (b3, b4) rfl _ _ _ _ _ _ _ _ (vi 0) rfl (e4_none _ _ _ (by decide +kernel))
      (fun le m hT => by yargs) (fun _ hx => ⟨rfl, hx⟩) (fun _ _ hx => hx)
  apply wp_of
  rw [rotD]
  ygo
  -- return NULL;
  refine tri_weak (fin_w Lw hLw _ b1 b2 b3 b4 _ _) ?_
  exact retL f_Curl_cookie_add.fn_vars [b1, b2, b3, b4] (by with_unfolding_all rfl) (by rw [lof_u1]; exact hpw) _ _ _ _ _ _
    (fun le m hT => EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl) (fun _ => rfl) (fun _ _ => rfl)

theorem u1_wf : listDisjoint (varNames f_Curl_cookie_add.fn_params) (varNames f_Curl_cookie_add.fn_temps) := by
  decide +kernel

/-- **P1（U1）**: 場面 S で、`Curl_strntolower` の仕様を「`dst` の 256 バイトに `Lw dst src` が成り立つ中身を書く」とし、
    `psl_is_cookie_domain_acceptable` の仕様の事前条件を「2つ目・3つ目の引数が `Lw lcase domain`・`Lw lcookie co->domain` の
    成り立つ局所の配列」として 0 を返すとき、修正後の `Curl_cookie_add` は仕様を満たし、NULL を返す。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (Lw : Block → Val → HProp) (hLw : ∀ b s h, Lw b s h → anyBytes .Freeable b 0 256 h)
    (X : XC ge c) (Y : XU ge c)
    (XL : ExtF ge "Curl_strntolower" (tyF [tStr, tStr, tulong] tvoid) (lowerSpec Lw))
    (XP : ExtF ge "psl_is_cookie_domain_acceptable" (tyF [tPsl, tStr, tStr] tint) (pslSpec1 c Lw))
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_Curl_cookie_add)
      (caSpec (args c) (Cells .Freeable (cells0 ckU c)) (fun v _ => v = nul)) vs := by
  by_cases hvs : vs = args c
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  refine satisfies_internal ge _ f_Curl_cookie_add _ _ _
    (hentry ge f_Curl_cookie_add _ _ _ (args c) (l0 c) rfl u1_wf (by decide +kernel) (by decide +kernel)
      (by intro v hv; rw [hc]; simp only [f_Curl_cookie_add, List.mem_cons, List.not_mem_nil, or_false] at hv
          rcases hv with rfl | rfl | rfl | rfl <;> decide)
      (fun bs hl => match bs, hl with
        | [_, _, _, _], _ => rfl) ?_)
    (pb_split (fun bs hlen hpw => ?_))
  · refine ⟨_, rfl, ?_⟩
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl
  · match bs, hlen with
    | [b1, b2, b3, b4], _ => exact body_p1_u1 ge c hc sc Lw hLw X Y XL XP b1 b2 b3 b4 hpw

end DebBookworm2023_46218C

