/-
CVE-2023-28319 bookworm: 上流の修正前（U0、curl 5d36bdf490）の `ssh_check_fingerprint`。P0（cases/bookworm/CVE-2023-28319.md）。
-/
import DebBookworm2023_28319U1
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_3805C (strAt ownStr Tail)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_28319_u0

set_option maxRecDepth 20000

namespace DebBookworm2023_28319C

/-- 記録のセル: `F`（最後に free に渡したポインタ）と `G`（failf を呼んだ印）。関数は触らない。 -/
def G0 (fB gB : Block) (fv gv : Val) : HProp :=
  mapsto Mptr .Freeable fB 0 fv ∗ mapsto .Mint32 .Freeable gB 0 gv

/-- P0 の外部関数（場面 S の4つに、記録する `Curl_cfree`・`Curl_failf4` と文字列定数の記号を足したもの）。 -/
structure XP0 (ge : CGenv) (c : Ctx) (fB gB : Block) (r : Integers.Int) : Prop extends XS ge c r where
  free : ExtF ge "Curl_cfree" (.Tfunction [tptr tvoid] tvoid cc_default) (fun v : Val => freeLogSpec fB v)
  fail : ExtF ge "Curl_failf4" tFail4 (fun x : Val => failLogSpec fB gB x)
  lit3 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_3") = some b
  hr : Integers.Int.eq r Integers.Int.zero = false

/-- P0 の事後条件: 戻り値は CURLE_PEER_FAILED_VERIFICATION（60）、`G` は 1（failf が呼ばれた）、`F` はあるブロックの先頭
    （failf の呼び出しの前提から、そのとき failf の3つ目の引数は `F` の値、すなわち既に free に渡したポインタ）。 -/
def post0 (c : Ctx) (fB gB : Block) : Val → HProp := fun v hp =>
  v = .Vint (Integers.Int.repr 60) ∧ ∃ b, (Cells .Freeable (base c (Integers.Int.repr 60)) ∗
    (strAt c.pkB c.pf c.pn ∗ G0 fB gB (.Vptr b Integers.Ptrofs.zero) (.Vint (Integers.Int.repr 1)))) hp

/-- 照合が合わないときの文（修正前: free の後で failf）。 -/
abbrev mis0 : Stmt :=
  .Ssequence (.Ssequence (.Sset _t'29 (.Evar _fingerprint_b64 (tptr tschar)))
      (.Scall none (.Evar _Curl_cfree (.Tfunction [tptr tvoid] tvoid cc_default)) [.Etempvar _t'29 (tptr tschar)]))
    (.Ssequence (.Ssequence (.Sset _t'28 (.Evar _fingerprint_b64 (tptr tschar)))
        (.Scall none (.Evar _Curl_failf4 tFail4)
          [.Etempvar _data tEasy, .Evar ___stringlit_3 (tarray tschar 91), .Etempvar _t'28 (tptr tschar),
           .Etempvar _pubkey_sha256 (tptr tschar)]))
      (.Ssequence (.Scall none (.Evar _state (.Tfunction [tEasy, tint] tvoid cc_default))
          [.Etempvar _data tEasy, .Econst_int (Integers.Int.repr 58) tint])
        (.Ssequence (.Sassign (.Efield (.Ederef (.Etempvar _sshc (tptr (.Tstruct _ssh_conn noattr)))
              (.Tstruct _ssh_conn noattr)) _actualcode tint) (.Econst_int (Integers.Int.repr 60) tint))
          (.Ssequence (.Sset _t'27 (.Efield (.Ederef (.Etempvar _sshc (tptr (.Tstruct _ssh_conn noattr)))
              (.Tstruct _ssh_conn noattr)) _actualcode tint))
            (.Sreturn (some (.Etempvar _t'27 tint)))))))

set_option maxHeartbeats 20000000 in
theorem mis0_ok (ge : CGenv) (c : Ctx) (fB gB : Block) (hc : ge.genv_cenv = DebBookworm2023_28319_u1.prog.prog_comp_env)
    (hd : Dist c) (r : Integers.Int) (X : XP0 ge c fB gB r) (x : Block × (Nat → Integers.Int) × Nat) :
    Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint
      (LocalSt (E c) (lM c) (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
        (strAt c.pkB c.pf c.pn ∗ (strAt x.1 x.2.1 x.2.2 ∗ Kb c (G0 fB gB nul (.Vint (Integers.Int.repr 0)))))))
      mis0 { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post0 c fB gB } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u1
  obtain ⟨lb, hlb⟩ := X.lit3
  let xv : Val := .Vptr x.1 Integers.Ptrofs.zero
  let cs := vcell c xv :: base c c.ac
  let Rk : HProp := Cells .Freeable cs ∗ (strAt c.pkB c.pf c.pn ∗
    (anyBytes .Freeable c.lB 0 8 ∗ (KL c ∗ mapsto .Mint32 .Freeable gB 0 (.Vint (Integers.Int.repr 0)))))
  let H0 : HProp := Cells .Freeable cs ∗
      (strAt c.pkB c.pf c.pn ∗ (strAt x.1 x.2.1 x.2.2 ∗ Kb c (G0 fB gB nul (.Vint (Integers.Int.repr 0)))))
  have e1 : H0 = (((fun h => ∃ o, mapsto Mptr .Freeable fB 0 o h) ∗ ownStr xv) ∗ Rk) ∨ True := by
    exact Or.inr trivial
  have e1' : ∀ hp, H0 hp → ((((fun h => ∃ o, mapsto Mptr .Freeable fB 0 o h) ∗ ownStr xv) ∗ Rk) hp) := by
    intro hp hh
    have e : H0 = ((mapsto Mptr .Freeable fB 0 nul ∗ strAt x.1 x.2.1 x.2.2) ∗ Rk) := by
      simp only [H0, Rk, Kb, G0]; ac_rfl
    rw [e] at hh
    obtain ⟨h1, h2, hd12, rfl, ⟨h3, h4, hd34, rfl, hF, hS⟩, hR⟩ := hh
    exact ⟨_, _, hd12, rfl, ⟨_, _, hd34, rfl, ⟨nul, hF⟩, Or.inr ⟨x.1, x.2.1, x.2.2, rfl, hS⟩⟩, hR⟩
  let l29 := setLocal (lM c) _t'29 xv
  have s29 : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) (lM c) H0)
      (.Sset _t'29 (.Evar _fingerprint_b64 (tptr tschar))) (.only (LocalSt (E c) l29 H0)) :=
    triple_set_local_fwd ge _ _ _ _ _ _ _ xv
      (fun le m hp hT hH hag => ev_var rfl rfl (ldK hH hag List.mem_cons_self))
  -- free(t'29): F に記録する
  let H1 : HProp := mapsto Mptr .Freeable fB 0 xv ∗ Rk
  have sfree : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) l29 H0)
      (.Scall none (.Evar _Curl_cfree (.Tfunction [tptr tvoid] tvoid cc_default)) [.Etempvar _t'29 (tptr tschar)])
      (.only (LocalSt (E c) l29 H1)) := by
    refine Deb2026_3805C.heap_imp ge _ _ (E c) l29 H0 _ _ _ e1'
      (callX_none (f := f_ssh_check_fingerprint) X.free xv rfl _ (E c) l29 _ Rk (mapsto Mptr .Freeable fB 0 xv)
        [xv] rfl rfl
        (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _t'29 (tptr tschar) _ (hT.get (by xget))) rfl
          EvalExprlist.nil)
        (fun h hh => ⟨rfl, hh⟩) (fun _ _ hh => hh))
  let l28 := setLocal l29 _t'28 xv
  have s28 : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) l29 H1)
      (.Sset _t'28 (.Evar _fingerprint_b64 (tptr tschar))) (.only (LocalSt (E c) l28 H1)) :=
    triple_set_local_fwd ge _ _ _ _ _ _ _ xv
      (fun le m hp hT hH hag => ev_var rfl rfl (by
        have e : H1 = (Cells .Freeable cs ∗ (mapsto Mptr .Freeable fB 0 xv ∗ (strAt c.pkB c.pf c.pn ∗
            (anyBytes .Freeable c.lB 0 8 ∗ (KL c ∗ mapsto .Mint32 .Freeable gB 0 (.Vint (Integers.Int.repr 0))))))) := by
          simp only [H1, Rk]; ac_rfl
        rw [e] at hH
        exact ldK hH hag List.mem_cons_self))
  -- failf(data, ..., t'28, ...): 3つ目の引数は F の値（最後に free に渡したポインタ）
  let Rk2 : HProp := Cells .Freeable cs ∗ (strAt c.pkB c.pf c.pn ∗ (anyBytes .Freeable c.lB 0 8 ∗ KL c))
  let H2 : HProp := Cells .Freeable cs ∗ (strAt c.pkB c.pf c.pn ∗
    Kb c (G0 fB gB xv (.Vint (Integers.Int.repr 1))))
  have sfail : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) l28 H1)
      (.Scall none (.Evar _Curl_failf4 tFail4)
        [.Etempvar _data tEasy, .Evar ___stringlit_3 (tarray tschar 91), .Etempvar _t'28 (tptr tschar),
         .Etempvar _pubkey_sha256 (tptr tschar)]) (.only (LocalSt (E c) l28 H2)) := by
    have e2 : H1 = ((mapsto Mptr .Freeable fB 0 xv ∗ (fun h => ∃ g, mapsto .Mint32 .Freeable gB 0 g h)) ∗ Rk2) ∨ True :=
      Or.inr trivial
    have i2 : ∀ hp, H1 hp → ((mapsto Mptr .Freeable fB 0 xv ∗ (fun h => ∃ g, mapsto .Mint32 .Freeable gB 0 g h)) ∗ Rk2) hp := by
      intro hp hh
      have e : H1 = ((mapsto Mptr .Freeable fB 0 xv ∗ mapsto .Mint32 .Freeable gB 0 (.Vint (Integers.Int.repr 0))) ∗ Rk2) := by
        simp only [H1, Rk, Rk2]; ac_rfl
      rw [e] at hh
      obtain ⟨h1, h2, hd12, rfl, ⟨h3, h4, hd34, rfl, hF, hG⟩, hR⟩ := hh
      exact ⟨_, _, hd12, rfl, ⟨_, _, hd34, rfl, hF, ⟨_, hG⟩⟩, hR⟩
    refine Deb2026_3805C.heap_imp ge _ _ (E c) l28 H1 _ _ _ i2 ?_
    have h := callX_none (f := f_ssh_check_fingerprint) X.fail xv rfl
      [.Etempvar _data tEasy, .Evar ___stringlit_3 (tarray tschar 91), .Etempvar _t'28 (tptr tschar),
       .Etempvar _pubkey_sha256 (tptr tschar)] (E c) l28 _ Rk2
      (mapsto Mptr .Freeable fB 0 xv ∗ mapsto .Mint32 .Freeable gB 0 (.Vint (Integers.Int.repr 1)))
      [.Vptr c.dB c.dO, .Vptr lb Integers.Ptrofs.zero, xv, .Vptr c.pkB Integers.Ptrofs.zero] rfl rfl
      (fun le m hT => by
        refine EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _data tEasy _ (hT.get (by xget))) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (ev_lit rfl hlb) rfl
            (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _t'28 (tptr tschar) _ (hT.get (by xget))) rfl
              (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _pubkey_sha256 (tptr tschar) _ (hT.get (by xget))) rfl
                EvalExprlist.nil))))
      (fun h hh => ⟨⟨_, _, _, rfl⟩, hh⟩) (fun _ _ hh => hh)
    have e3 : ((mapsto Mptr .Freeable fB 0 xv ∗ mapsto .Mint32 .Freeable gB 0 (.Vint (Integers.Int.repr 1))) ∗ Rk2) = H2 := by
      simp only [H2, Rk2, Kb, G0]; ac_rfl
    rw [e3] at h
    exact h
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_seq_fwd ge _ _ _ _ _ _ _ s29 sfree) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_seq_fwd ge _ _ _ _ _ _ _ s28 sfail) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (callR_none X.st rfl _ (E c) l28 H2 [.Vptr c.dB c.dO, .Vint (Integers.Int.repr 58)] rfl
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl EvalExprlist.nil))) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (asg_ac L c l28 _ c.ac _ (by xget)) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vint (Integers.Int.repr 60))
    (fun le m hp hT hH hag => ev_f1 (hT.get (by xget)) L.s_ac rfl
      (ldK (ch := .Mint32) (b := c.cB) (o := u (fld (scO c) 8)) (v := .Vint (Integers.Int.repr 60)) hH hag (by xmem)))) ?_
  exact retE hc c hd _ _ _ (strAt c.pkB c.pf c.pn) _ _ (.Vint (Integers.Int.repr 60)) _
    (fun le m hT => EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (fun _ => rfl) (fun hp hh => ⟨rfl, x.1, hh⟩)

set_option maxHeartbeats 20000000 in
theorem body_u0 (ge : CGenv) (c : Ctx) (fB gB : Block) (hc : ge.genv_cenv = DebBookworm2023_28319_u1.prog.prog_comp_env) (hd : Dist c)
    (r : Integers.Int) (X : XP0 ge c fB gB r) (hpk : Tail c.pf 0 c.pn) :
    Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint
      (LocalSt (E c) [(i "data", .Vptr c.dB c.dO)] (Cells .Freeable (base c c.ac) ∗ KA c (G0 fB gB nul (.Vint (Integers.Int.repr 0)))))
      f_ssh_check_fingerprint.fn_body { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post0 c fB gB } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u1
  repeat xstep
  apply simple_then
  · unfold KA
    exact assign_init2 ge _ _ c _ _ _ _
  apply wp_of
  repeat xstep
  apply simple_then
  · exact callR X.hash rfl _ _ _ _ _ _ rfl (fun le m hT => by xargs)
  apply wp_of
  repeat xstep
  apply simple_then
  · exact call_b64 c X.b64 _ _ _ _ _ _ (by xget) (fun _ => rfl)
  apply wp_of
  apply Sep.triple_exists
  intro x
  repeat xstep
  apply lift_tail2
  intro ht2
  apply simple_then
  · refine Deb2026_3805C.temps_weak ge _ _ (E c) _ ((i "pub_pos", vk 0) :: l1 c) _ _ _ ?sub1
      (loop1 ge _ _ (E c) (l1 c) _ (i "pubkey_sha256") (i "pub_pos") _t'35 _t'36 _t'3
        c.pkB c.pf c.pn hpk (strIn1 _ _ _ _ _) ?hp1 ?hnl1 (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))
    case sub1 =>
      intro q hq
      simp only [l1, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> xget
    case hp1 =>
      exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ List.mem_cons_self))
    case hnl1 =>
      intro q hq
      simp only [l1, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl <;> (refine ⟨?_, ?_, ?_, ?_⟩ <;> (dsimp only; decide +kernel))
  apply wp_of
  apply Sep.triple_exists
  intro k1
  apply lift_pure2
  intro hk1
  repeat xstep
  apply simple_then
  · refine Deb2026_3805C.temps_weak ge _ _ (E c) _ ((i "b64_pos", vk 0) :: l2 c k1) _ _ _ ?sub2
      (loop2 ge _ _ (E c) (l2 c k1) _ (i "b64_pos") _t'31 _t'32 _t'33 _t'34 _t'4
        x.1 x.2.1 x.2.2 ht2 (strIn2 _ _ _ _ _ _ _ _) (varIn_v ge c _ _ _) ?hnl2 (by decide +kernel))
    case sub2 =>
      intro q hq
      simp only [l2, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> xget
    case hnl2 =>
      intro q hq
      simp only [l2, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl <;>
        (refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (dsimp only; decide +kernel))
  apply wp_of
  apply Sep.triple_exists
  intro k2
  apply lift_pure2
  intro hk2
  -- 照合の後の経路は2つ: 合わない（failf → free → return）と、合う（free の後、関数の末尾の return 0）。
  have hmis := mis0_ok ge c fB gB hc hd r X x
  have hr := X.hr
  repeat xstep
  cases heq : Integers.Int64.eq (Integers.Int64.repr (k1 : _root_.Int)) (Integers.Int64.repr (k2 : _root_.Int))
  · -- pub_pos != b64_pos
    apply if_T
    · intro le m hp hT hH hag
      exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
        (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl, bool_ne64 _ _ false heq m⟩
    apply simple_then
    · apply triple_set_local_fwd
      intro le m hp hT hH hag
      exact EvalExpr.Econst_int _ _
    apply wp_of
    apply if_T
    · intro le m hp hT hH hag
      exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
    refine Deb2026_3805C.temps_weak ge _ _ (E c) _ (lM c) _ _ _ ?subA
      (triple_conseq ge _ _ hmis (fun _ _ _ x => x) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim)
        (fun _ _ _ x => x.elim) (fun _ _ x => x))
    intro q hq
    simp only [lM, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl | rfl <;> xget
  · -- pub_pos == b64_pos: strncmp は 0 でない（文字列が合わない）
    apply if_F
    · intro le m hp hT hH hag
      exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
        (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl, bool_ne64 _ _ true heq m⟩
    repeat xstep
    apply simple_then
    · exact callR X.ncmp rfl _ _ _ _ _ _ rfl (fun le m hT => by xargs)
    apply wp_of
    repeat xstep
    apply if_T
    · intro le m hp hT hH hag
      exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), bool_castb' r false hr m⟩
    refine Deb2026_3805C.temps_weak ge _ _ (E c) _ (lM c) _ _ _ ?subB
      (triple_conseq ge _ _ hmis (fun _ _ _ x => x) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim)
        (fun _ _ _ x => x.elim) (fun _ _ x => x))
    intro q hq
    simp only [lM, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl | rfl <;> xget

theorem u0_wf : listDisjoint (varNames f_ssh_check_fingerprint.fn_params) (varNames f_ssh_check_fingerprint.fn_temps) := by
  decide +kernel

/-- **P0（U0）**: 修正前の `ssh_check_fingerprint` は、場面 S で `strncmp` が 0 でない値を返すとき（照合が合わない）、
    記録する `Curl_cfree`・`Curl_failf4` の仕様のもとで仕様を満たし、戻ったとき `G` は 1、`F` はブロックの先頭を指す。
    `Curl_failf4` の前提「3つ目の引数は `F` の値」から、failf は既に free に渡したポインタ（`fingerprint_b64`）を受け取った。 -/
theorem P0_U0 (ge : CGenv) (c : Ctx) (fB gB : Block) (hc : ge.genv_cenv = prog.prog_comp_env) (r : Integers.Int)
    (X : XP0 ge c fB gB r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_ssh_check_fingerprint)
      (scfSpec c (G0 fB gB nul (.Vint (Integers.Int.repr 0))) (post0 c fB gB)) vs :=
  entry ge f_ssh_check_fingerprint c _ (post0 c fB gB) hc rfl rfl u0_wf
    (fun b1 b2 b3 b4 b5 hd ht => body_u0 ge (withV c b1 b2 b3 b4 b5) fB gB hc hd r
      { hash := X.hash, b64 := X.b64, ncmp := X.ncmp, st := X.st, free := X.free, fail := X.fail,
        lit3 := X.lit3, hr := X.hr } ht) vs

end DebBookworm2023_28319C
