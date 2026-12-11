/-
CVE-2023-28320 bookworm: 上流の修正前（U0、curl 91b53efa4b）の `Curl_resolv_timeout`。P0（cases/bookworm/CVE-2023-28320.md）。
-/
import DebBookworm2023_28320U1
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_28320_u0

set_option maxRecDepth 20000

namespace DebBookworm2023_28320C

theorem cenv_u0 : DebBookworm2023_28320_u0.prog.prog_comp_env = DebBookworm2023_28320_u1.prog.prog_comp_env := rfl

/-- P0 の外部関数。`__sigsetjmp` は錠を持っていないこと（`H ↦ 0`）を前提にし、印のセル `G` に 1 を書く。
    `sigaction`・`alarm` は錠を問わない（`W` = emp）。錠を取る・放す関数は修正前の翻訳単位に無い。 -/
structure XP0 (ge : CGenv) (c : Ctx) (hB gB jB aB : Block) (r t : Integers.Int) : Prop
    extends XC ge c emp r t where
  sj : ExtF ge "__sigsetjmp" tSj (fun _ : Unit => sjSpec jB (cellH hB 0 ∗ anyH gB) (cellH hB 0 ∗ cellH gB 1))
  g : Glob ge jB aB

/-- P0 の事後条件: 戻り値は `Curl_resolv` の戻り値、`*entry` は任意、`H ↦ 0`、`G ↦ 1`（錠を持たずに `sigsetjmp` を呼んだ）。 -/
def post0 (c : Ctx) (hB gB : Block) (r : Integers.Int) : Val → HProp := fun v hp =>
  v = .Vint r ∧ ∃ x, (Cells .Freeable (base c x) ∗ (cellH hB 0 ∗ cellH gB 1)) hp

set_option maxHeartbeats 20000000 in
theorem body_u0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (hd : c.kB ≠ c.sB) (sc : Sc c)
    (hB gB jB aB : Block) (r t : Integers.Int) (X : XP0 ge c hB gB jB aB r t) :
    Triple ge (FunctionEntry2 ge) f_Curl_resolv_timeout
      (LocalSt (E c) (l0 c) ((Cells .Freeable (base c c.ev) ∗ (cellH hB 0 ∗ cellH gB 0)) ∗ Case3C.Locs (Lall c)))
      f_Curl_resolv_timeout.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post0 c hB gB r } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u0
  apply tri_rw (B := Cells .Freeable (base c c.ev) ∗ ((cellH hB 0 ∗ cellH gB 0) ∗ (anyBytes .Freeable c.kB 0 16 ∗
    anyBytes .Freeable c.sB 0 16)))
  · simp only [Case3C.Locs, sep_emp_eq]; ac_rfl
  -- keep_copysig = FALSE; prev_alarm = 0;
  repeat xstep
  -- *entry = NULL;
  apply simple_then
  · refine assign_cellK ge _ _ (E c) _ _ (base c c.ev) (base c nul) [⟨.Mint32, c.dB, u (nsO c), .Vint c.w⟩] []
      ⟨Mptr, c.eB, u c.eO, c.ev⟩ _ _ c.eO nul rfl rfl rfl (u_eq _) ?_ ?_
    · intro le m hT
      exact EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
    · intro le m hT
      exact ⟨_, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl, rfl⟩
  apply wp_of
  -- if(timeoutms < 0)
  apply seq_cps
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨Val.ofBool (Integers.Int64.lt c.tms (Integers.Int64.repr 0)),
      EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (EvalExpr.Econst_int _ _) rfl,
      by rw [lt0_false _ sc.tms]; rfl⟩
  refine skip_then (wp_of ?_)
  -- if(data->set.no_signal) ... else timeout = ...
  apply seq_cps
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_nosig L (hT.get (by xget)) (ldK hH hag (by xmem))
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), by show Cop.boolVal _ tint m = _; rw [bool_int, sc.ns]; rfl⟩
  apply seq_cps
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨Val.ofBool (Integers.Int64.lt (Integers.Int64.repr 9223372036854775807) c.tms),
      EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (EvalExpr.Econst_long _ _) rfl,
      by rw [gtmax_false]; rfl⟩
  repeat xstep
  -- if(!timeout)
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨Val.ofBool (Integers.Int64.eq c.tms Integers.Int64.zero),
      EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) Deb2026_8927.notbool_long,
      by rw [eq0_false _ sc.tms]; rfl⟩
  refine skip_then (wp_of ?_)
  -- if(timeout < 1000)
  apply seq_cps
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨Val.ofBool (Integers.Int64.lt c.tms (Integers.Int64.repr 1000)),
      EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (EvalExpr.Econst_int _ _) rfl,
      by rw [lt1000_false _ sc.tms]; rfl⟩
  refine skip_then (wp_of ?_)
  -- if(sigsetjmp(curl_jmpenv, 1))
  apply seq_cps
  apply seq_cps
  apply simple_then
  · apply tri_rw (B := (cellH hB 0 ∗ cellH gB 0) ∗ (Cells .Freeable (base c nul) ∗ (anyBytes .Freeable c.kB 0 16 ∗
      anyBytes .Freeable c.sB 0 16))) (by ac_rfl)
    exact callV X.sj () rfl _ _ (E c) _ (cellH hB 0 ∗ cellH gB 0) _ (cellH hB 0 ∗ cellH gB 1)
      [.Vptr jB Integers.Ptrofs.zero, vi 1] (vi 0) rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (eval_callee_global rfl X.g.jmp rfl) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl EvalExprlist.nil))
      (fun h hh => by
        obtain ⟨h1, h2, hd, heq, a, b⟩ := hh
        exact ⟨rfl, h1, h2, hd, heq, a, _, b⟩) (fun _ _ hh => hh)
  apply wp_of
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
  -- sigaction(SIGALRM, NULL, &sigact);
  apply seq_cps
  apply simple_then
  · apply tri_rw (B := anyBytes .Freeable c.sB 0 16 ∗ (Cells .Freeable (base c nul) ∗
      (anyBytes .Freeable c.kB 0 16 ∗ (cellH hB 0 ∗ cellH gB 1)))) (by ac_rfl)
    exact callX_none X.sa (true, c.sB) rfl _ (E c) _ _ _ (sigOut c.sB)
      [vi 14, nul, .Vptr c.sB Integers.Ptrofs.zero] rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (ev_addr_var rfl) rfl EvalExprlist.nil)))
      (fun h hh => ⟨rfl, by rw [emp_sep_eq]; exact hh⟩) (fun _ h hh => by have := hh.2; rwa [emp_sep_eq] at this)
  apply wp_of
  apply open_sig
  intro hv fl
  -- keep_sigact = sigact;
  apply seq_cps
  apply simple_then
  · exact copy_ok L c _ hv fl _ _
  apply wp_of
  -- keep_copysig = TRUE;
  repeat xstep
  -- sigact.sa_handler = alarmfunc;
  apply simple_then
  · refine assign_cellK ge _ _ (E c) _ _ (sigC c hv fl ++ base c nul) (sigC c (.Vptr aB Integers.Ptrofs.zero) fl ++ base c nul)
      [] (⟨.Mint32, c.sB, 8, .Vint fl⟩ :: base c nul) ⟨Mptr, c.sB, 0, hv⟩ _ _ _ (.Vptr aB Integers.Ptrofs.zero)
      rfl rfl rfl rfl (fun le m hT => lv_sa c L.sa_h) ?_
    intro le m hT
    exact ⟨_, eval_callee_global rfl X.g.af rfl, rfl⟩
  apply wp_of
  -- sigact.sa_flags &= ~SA_RESTART;
  apply seq_cps
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_saf L c (ldK (ch := .Mint32) (b := c.sB) (o := 8) (v := .Vint fl) hH hag (by xmem))
  apply simple_then
  · refine assign_cellK ge _ _ (E c) _ _ (sigC c (.Vptr aB Integers.Ptrofs.zero) fl ++ base c nul)
      (sigC c (.Vptr aB Integers.Ptrofs.zero) (Integers.Int.and fl (Integers.Int.not (Integers.Int.repr 268435456)))
        ++ base c nul)
      [⟨Mptr, c.sB, 0, .Vptr aB Integers.Ptrofs.zero⟩] (base c nul) ⟨.Mint32, c.sB, 8, .Vint fl⟩ _ _ _
      (.Vint (Integers.Int.and fl (Integers.Int.not (Integers.Int.repr 268435456))))
      rfl rfl rfl rfl (fun le m hT => lv_sa c L.sa_f) ?_
    intro le m hT
    exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl) rfl, rfl⟩
  apply wp_of
  -- sigaction(SIGALRM, &sigact, NULL);
  apply seq_cps
  apply close_sig
  apply simple_then
  · exact callX_none X.sa (false, c.sB) rfl _ (E c) _ _ _ (anyBytes .Freeable c.sB 0 16)
      [vi 14, .Vptr c.sB Integers.Ptrofs.zero, nul] rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_addr_var rfl) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl) rfl
            EvalExprlist.nil)))
      (fun h hh => ⟨rfl, by rw [emp_sep_eq]; exact hh⟩) (fun _ h hh => by have := hh.2; rwa [emp_sep_eq] at this)
  apply wp_of
  -- prev_alarm = alarm(curlx_sltoui(timeout/1000L));
  apply seq_cps
  apply seq_cps
  apply simple_then
  · exact callR X.sl rfl _ _ (E c) _ _ [.Vlong (Integers.Int64.divs c.tms (Integers.Int64.repr 1000))] rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _
        (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (EvalExpr.Econst_long _ _)
          (div_ok _ _ _)) rfl EvalExprlist.nil)
  apply wp_of
  apply simple_then
  · apply tri_rw (B := emp ∗ (anyBytes .Freeable c.sB 0 16 ∗ (Cells .Freeable (base c nul) ∗
      (anyBytes .Freeable c.kB 0 16 ∗ (cellH hB 0 ∗ cellH gB 1))))) (by rw [emp_sep_eq])
    exact callV X.al () rfl _ _ (E c) _ emp _ emp [.Vint t] (vi 0) rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
        EvalExprlist.nil)
      (fun h hh => ⟨⟨_, rfl⟩, hh⟩) (fun _ _ hh => hh)
  apply wp_of
  repeat xstep
  -- rc = Curl_resolv(data, hostname, port, TRUE, entry);
  apply simple_then
  · apply tri_rw (B := mapsto Mptr .Freeable c.eB (u c.eO) nul ∗ (mapsto .Mint32 .Freeable c.dB (u (nsO c)) (.Vint c.w) ∗
      ((cellH hB 0 ∗ cellH gB 1) ∗ (anyBytes .Freeable c.sB 0 16 ∗ anyBytes .Freeable c.kB 0 16))))
      (by rw [cells_base, sep_emp_eq, emp_sep_eq]; ac_rfl)
    exact callV X.res () rfl _ _ (E c) _ _ _ (fun hp => ∃ x, mapsto Mptr .Freeable c.eB (u c.eO) x hp)
      [.Vptr c.dB c.dO, .Vptr c.hnB c.hnO, .Vint c.port, vi 1, .Vptr c.eB c.eO] (.Vint r) rfl rfl
      (fun le m hT => by xargs)
      (fun h hh => ⟨rfl, _, hh⟩) (fun _ _ hh => hh)
  apply wp_of
  apply open_ent
  intro x
  repeat xstep
  -- clean_up: if(!prev_alarm) alarm(0);
  apply triple_label
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl, rfl⟩
  apply simple_then
  · apply tri_rw (B := emp ∗ (Cells .Freeable (base c x) ∗ ((cellH hB 0 ∗ cellH gB 1) ∗ (anyBytes .Freeable c.sB 0 16 ∗
      anyBytes .Freeable c.kB 0 16)))) (by rw [emp_sep_eq])
    exact callX_none X.al () rfl _ (E c) _ emp _ emp [vi 0] rfl rfl
      (fun le m hT => by xargs) (fun h hh => ⟨⟨_, rfl⟩, hh⟩) (fun _ _ hh => hh.2)
  apply wp_of
  -- if(keep_copysig) sigaction(SIGALRM, &keep_sigact, NULL);
  apply seq_cps
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
  apply simple_then
  · apply tri_rw (B := anyBytes .Freeable c.kB 0 16 ∗ (Cells .Freeable (base c x) ∗
      ((cellH hB 0 ∗ cellH gB 1) ∗ anyBytes .Freeable c.sB 0 16))) (by rw [emp_sep_eq]; ac_rfl)
    exact callX_none X.sa (false, c.kB) rfl _ (E c) _ _ _ (anyBytes .Freeable c.kB 0 16)
      [vi 14, .Vptr c.kB Integers.Ptrofs.zero, nul] rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_addr_var rfl) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl) rfl
            EvalExprlist.nil)))
      (fun h hh => ⟨rfl, by rw [emp_sep_eq]; exact hh⟩) (fun _ h hh => by have := hh.2; rwa [emp_sep_eq] at this)
  apply wp_of
  -- if(prev_alarm) { ... }
  apply seq_cps
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
  refine skip_then (wp_of ?_)
  -- return rc;
  apply tri_rw (B := (Cells .Freeable (base c x) ∗ (cellH hB 0 ∗ cellH gB 1)) ∗ Case3C.Locs (Lall c))
    (by simp only [Case3C.Locs, sep_emp_eq]; ac_rfl)
  exact retE (hc.trans cenv_u0) c hd _ _ _ (.Vint r) _ (fun le m hT => EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
    (fun _ => rfl) (fun hp hh => ⟨rfl, x, hh⟩)

theorem u0_wf : listDisjoint (varNames f_Curl_resolv_timeout.fn_params) (varNames f_Curl_resolv_timeout.fn_temps) := by
  decide +kernel

/-- **P0（U0）**: 修正前の `Curl_resolv_timeout` は、場面 S で、`__sigsetjmp` が「錠を持っていない（`H ↦ 0`）ことを前提に印のセル `G` に 1 を書く」
    仕様のもとで、仕様を満たし、戻ったとき `G ↦ 1`。つまり `sigsetjmp` は呼ばれ、そのとき錠を持っていなかった。 -/
theorem P0_U0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (hB gB jB aB : Block) (r t : Integers.Int) (X : XP0 ge c hB gB jB aB r t) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_Curl_resolv_timeout)
      (rtSpec c (cellH hB 0 ∗ cellH gB 0) (post0 c hB gB r)) vs :=
  entry ge f_Curl_resolv_timeout c (cellH hB 0 ∗ cellH gB 0) (post0 c hB gB r) (hc.trans cenv_u0) rfl rfl u0_wf
    (fun b1 b2 hne => body_u0 ge (withV c b1 b2) hc hne ⟨sc.tms, sc.ns⟩ hB gB jB aB r t
      { sa := X.sa, al := X.al, sl := X.sl, res := X.res, sj := X.sj, g := X.g }) vs

end DebBookworm2023_28320C
