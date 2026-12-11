/-
CVE-2023-28319 bookworm: 上流の修正後（U1、curl 8e21b1a05f）の `ssh_check_fingerprint`。P1（cases/bookworm/CVE-2023-28319.md）。
-/
import DebBookworm2023_28319Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_3805C (strAt ownStr Tail)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_28319_u1

set_option maxRecDepth 20000

namespace DebBookworm2023_28319C

abbrev tNcmp : Ty := .Tfunction [tptr tschar, tptr tschar, tulong] tint cc_default
abbrev tFail4 : Ty := .Tfunction [tEasy, tptr tschar, tptr tschar, tptr tschar] tvoid cc_default

/-- 場面 S の外部関数（P1・P0 で共通の4つ）。 -/
structure XS (ge : CGenv) (c : Ctx) (r : Integers.Int) : Prop where
  hash : ExtF ge "libssh2_hostkey_hash" (.Tfunction [tSess, tint] (tptr tschar) cc_default)
    (fun _ : Unit => retSpec [tSess, tint] (tptr tschar) (.Vptr c.hB c.hO))
  b64 : ExtF ge "Curl_base64_encode" tB64 (fun vl : Block × Block => b64Spec vl.1 vl.2)
  ncmp : ExtF ge "strncmp" tNcmp (fun _ : Unit => retSpec [tptr tschar, tptr tschar, tulong] tint (.Vint r))
  st : ExtF ge "state" (.Tfunction [tEasy, tint] tvoid cc_default) (fun _ : Unit => retSpec [tEasy, tint] tvoid .Vundef)

/-- ループの前に追う一時変数。 -/
abbrev l1 (c : Ctx) : List (Ident × Val) :=
  [(i "data", .Vptr c.dB c.dO), (i "sshc", .Vptr c.cB (fld (fld c.cO 0) 0)), (i "pubkey_md5", nul),
   (i "pubkey_sha256", .Vptr c.pkB Integers.Ptrofs.zero), (i "b64_pos", vk 0)]

/-- 2つ目のループの前に追う一時変数。 -/
abbrev l2 (c : Ctx) (k1 : Nat) : List (Ident × Val) :=
  [(i "pub_pos", vk k1), (i "data", .Vptr c.dB c.dO), (i "sshc", .Vptr c.cB (fld (fld c.cO 0) 0)),
   (i "pubkey_md5", nul), (i "pubkey_sha256", .Vptr c.pkB Integers.Ptrofs.zero)]

/-- P1 の外部関数（場面 S の4つに、`Curl_cfree`・`Curl_failf4`、文字列定数の記号を足したもの）。 -/
structure XP1 (ge : CGenv) (c : Ctx) (r : Integers.Int) : Prop extends XS ge c r where
  free : ExtF ge "Curl_cfree" (.Tfunction [tptr tvoid] tvoid cc_default) (fun _ : Unit => Deb2026_3805C.freeSpec)
  fail : ExtF ge "Curl_failf4" tFail4 (fun x : Block × (Nat → Integers.Int) × Nat => failOwnSpec x.1 x.2.1 x.2.2)
  lit3 : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_3") = some b

/-- P1 の事後条件: 戻り値は任意、所有は入口と同じ（`actualcode` は任意）。`fingerprint_b64` の文字列は手放している。 -/
def post1 (c : Ctx) (G : HProp) : Val → HProp := fun _ hp =>
  ∃ a, (Cells .Freeable (base c a) ∗ (strAt c.pkB c.pf c.pn ∗ G)) hp

/-- 照合が合わないときの文（修正後: failf の後で free）。 -/
abbrev mis1 : Stmt :=
  .Ssequence (.Ssequence (.Sset _t'29 (.Evar _fingerprint_b64 (tptr tschar)))
      (.Scall none (.Evar _Curl_failf4 tFail4)
        [.Etempvar _data tEasy, .Evar ___stringlit_3 (tarray tschar 91), .Etempvar _t'29 (tptr tschar),
         .Etempvar _pubkey_sha256 (tptr tschar)]))
    (.Ssequence (.Ssequence (.Sset _t'28 (.Evar _fingerprint_b64 (tptr tschar)))
        (.Scall none (.Evar _Curl_cfree (.Tfunction [tptr tvoid] tvoid cc_default)) [.Etempvar _t'28 (tptr tschar)]))
      (.Ssequence (.Scall none (.Evar _state (.Tfunction [tEasy, tint] tvoid cc_default))
          [.Etempvar _data tEasy, .Econst_int (Integers.Int.repr 58) tint])
        (.Ssequence (.Sassign (.Efield (.Ederef (.Etempvar _sshc (tptr (.Tstruct _ssh_conn noattr)))
              (.Tstruct _ssh_conn noattr)) _actualcode tint) (.Econst_int (Integers.Int.repr 60) tint))
          (.Ssequence (.Sset _t'27 (.Efield (.Ederef (.Etempvar _sshc (tptr (.Tstruct _ssh_conn noattr)))
              (.Tstruct _ssh_conn noattr)) _actualcode tint))
            (.Sreturn (some (.Etempvar _t'27 tint)))))))

/-- 照合の後に追う一時変数。 -/
abbrev lM (c : Ctx) : List (Ident × Val) :=
  [(i "data", .Vptr c.dB c.dO), (i "sshc", .Vptr c.cB (fld (fld c.cO 0) 0)), (i "pubkey_md5", nul),
   (i "pubkey_sha256", .Vptr c.pkB Integers.Ptrofs.zero)]

set_option maxHeartbeats 20000000 in
theorem mis1_ok (ge : CGenv) (c : Ctx) (G : HProp) (hc : ge.genv_cenv = prog.prog_comp_env) (hd : Dist c)
    (r : Integers.Int) (X : XP1 ge c r) (x : Block × (Nat → Integers.Int) × Nat) :
    Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint
      (LocalSt (E c) (lM c) (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
        (strAt c.pkB c.pf c.pn ∗ (strAt x.1 x.2.1 x.2.2 ∗ Kb c G)))) mis1
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post1 c G } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u1
  obtain ⟨lb, hlb⟩ := X.lit3
  let Hk : HProp := Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
    (strAt c.pkB c.pf c.pn ∗ Kb c G)
  have e1 : (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
      (strAt c.pkB c.pf c.pn ∗ (strAt x.1 x.2.1 x.2.2 ∗ Kb c G))) = (strAt x.1 x.2.1 x.2.2 ∗ Hk) := by
    simp only [Hk]; ac_rfl
  let H0 : HProp := Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
      (strAt c.pkB c.pf c.pn ∗ (strAt x.1 x.2.1 x.2.2 ∗ Kb c G))
  let l29 := setLocal (lM c) _t'29 (.Vptr x.1 Integers.Ptrofs.zero)
  have s29 : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) (lM c) H0)
      (.Sset _t'29 (.Evar _fingerprint_b64 (tptr tschar))) (.only (LocalSt (E c) l29 H0)) :=
    triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr x.1 Integers.Ptrofs.zero)
      (fun le m hp hT hH hag => ev_var rfl rfl (ldK hH hag List.mem_cons_self))
  have sfail : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) l29 H0)
      (.Scall none (.Evar _Curl_failf4 tFail4)
        [.Etempvar _data tEasy, .Evar ___stringlit_3 (tarray tschar 91), .Etempvar _t'29 (tptr tschar),
         .Etempvar _pubkey_sha256 (tptr tschar)]) (.only (LocalSt (E c) l29 (strAt x.1 x.2.1 x.2.2 ∗ Hk))) := by
    rw [show H0 = (strAt x.1 x.2.1 x.2.2 ∗ Hk) from e1]
    exact callX_none X.fail x rfl _ (E c) _ _ Hk _
      [.Vptr c.dB c.dO, .Vptr lb Integers.Ptrofs.zero, .Vptr x.1 Integers.Ptrofs.zero,
       .Vptr c.pkB Integers.Ptrofs.zero] rfl rfl
      (fun le m hT => by
        refine EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (ev_lit rfl hlb) rfl
            (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
              (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
                EvalExprlist.nil))))
      (fun h hh => ⟨⟨_, _, _, rfl⟩, hh⟩) (fun _ _ hh => hh)
  let l28 := setLocal l29 _t'28 (.Vptr x.1 Integers.Ptrofs.zero)
  have s28 : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) l29 (strAt x.1 x.2.1 x.2.2 ∗ Hk))
      (.Sset _t'28 (.Evar _fingerprint_b64 (tptr tschar))) (.only (LocalSt (E c) l28 (strAt x.1 x.2.1 x.2.2 ∗ Hk))) :=
    triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr x.1 Integers.Ptrofs.zero)
      (fun le m hp hT hH hag => ev_var rfl rfl (by
        have hH' : (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
            (strAt x.1 x.2.1 x.2.2 ∗ (strAt c.pkB c.pf c.pn ∗ Kb c G))) hp := by
          have : (strAt x.1 x.2.1 x.2.2 ∗ Hk) = (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: base c c.ac) ∗
            (strAt x.1 x.2.1 x.2.2 ∗ (strAt c.pkB c.pf c.pn ∗ Kb c G))) := by simp only [Hk]; ac_rfl
          rw [← this]; exact hH
        exact ldK hH' hag List.mem_cons_self))
  have sfree : Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint (LocalSt (E c) l28 (strAt x.1 x.2.1 x.2.2 ∗ Hk))
      (.Scall none (.Evar _Curl_cfree (.Tfunction [tptr tvoid] tvoid cc_default)) [.Etempvar _t'28 (tptr tschar)])
      (.only (LocalSt (E c) l28 Hk)) := by
    have h := callX_none (f := f_ssh_check_fingerprint) X.free () rfl _ (E c) l28 (strAt x.1 x.2.1 x.2.2) Hk emp [.Vptr x.1 Integers.Ptrofs.zero]
      rfl rfl
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _t'28 (tptr tschar) _ (hT.get (by xget))) rfl
        EvalExprlist.nil)
      (fun h hh => ⟨_, rfl, Or.inr ⟨x.1, x.2.1, x.2.2, rfl, hh⟩⟩) (fun _ _ hh => hh)
    rw [emp_sep_eq] at h
    exact h
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_seq_fwd ge _ _ _ _ _ _ _ s29 sfail) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_seq_fwd ge _ _ _ _ _ _ _ s28 sfree) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (callR_none X.st rfl _ (E c) l28 Hk [.Vptr c.dB c.dO, .Vint (Integers.Int.repr 58)] rfl
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl EvalExprlist.nil))) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (asg_ac L c l28 _ c.ac _ (by xget)) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vint (Integers.Int.repr 60))
    (fun le m hp hT hH hag => ev_f1 (hT.get (by xget)) L.s_ac rfl
      (ldK (ch := .Mint32) (b := c.cB) (o := u (fld (scO c) 8)) (v := .Vint (Integers.Int.repr 60)) hH hag (by xmem)))) ?_
  exact retE hc c hd _ _ _ (strAt c.pkB c.pf c.pn) G _ (.Vint (Integers.Int.repr 60)) _
    (fun le m hT => EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (fun _ => rfl) (fun hp hh => ⟨_, hh⟩)

/-- 合ったとき: `free(fingerprint_b64)`。 -/
theorem free_own (ge : CGenv) (c : Ctx) (r : Integers.Int) (X : XP1 ge c r) (x : Block × (Nat → Integers.Int) × Nat)
    (tid : Ident) (l : List (Ident × Val)) (hm : (tid, .Vptr x.1 Integers.Ptrofs.zero) ∈ l)
    (cs : List Deb2026_8927.Cell) (A K : HProp) :
    Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint
      (LocalSt (E c) l (Cells .Freeable cs ∗ (A ∗ (strAt x.1 x.2.1 x.2.2 ∗ K))))
      (.Scall none (.Evar _Curl_cfree (.Tfunction [tptr tvoid] tvoid cc_default)) [.Etempvar tid (tptr tschar)])
      (.only (LocalSt (E c) l (Cells .Freeable cs ∗ (A ∗ K)))) := by
  have e : (Cells .Freeable cs ∗ (A ∗ (strAt x.1 x.2.1 x.2.2 ∗ K))) = (strAt x.1 x.2.1 x.2.2 ∗ (Cells .Freeable cs ∗ (A ∗ K))) := by
    ac_rfl
  rw [e]
  have h := callX_none (f := f_ssh_check_fingerprint) X.free () rfl _ (E c) l (strAt x.1 x.2.1 x.2.2)
    (Cells .Freeable cs ∗ (A ∗ K)) emp [.Vptr x.1 Integers.Ptrofs.zero] rfl rfl
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar tid (tptr tschar) _ (hT.get hm)) rfl
      EvalExprlist.nil)
    (fun h hh => ⟨_, rfl, Or.inr ⟨x.1, x.2.1, x.2.2, rfl, hh⟩⟩) (fun _ _ hh => hh)
  rw [emp_sep_eq] at h
  exact h

theorem bool_castb' (x : Integers.Int) (b : Bool) (hx : Integers.Int.eq x Integers.Int.zero = b) (m : Mem) :
    Cop.boolVal (.Vint (if Integers.Int.eq x Integers.Int.zero then Integers.Int.zero else Integers.Int.one)) tint m
      = some (!b) := by
  rw [bool_castb, hx]

theorem bool_ne64 (a b : Integers.Int64) (bb : Bool) (h : Integers.Int64.eq a b = bb) (m : Mem) :
    Cop.boolVal (Val.ofBool (!Integers.Int64.eq a b)) tint m = some (!bb) := by
  rw [bool_ofBool, h]

set_option maxHeartbeats 20000000 in
theorem body_u1 (ge : CGenv) (c : Ctx) (G : HProp) (hc : ge.genv_cenv = prog.prog_comp_env) (hd : Dist c)
    (r : Integers.Int) (X : XP1 ge c r) (hpk : Tail c.pf 0 c.pn) :
    Triple ge (FunctionEntry2 ge) f_ssh_check_fingerprint
      (LocalSt (E c) [(i "data", .Vptr c.dB c.dO)] (Cells .Freeable (base c c.ac) ∗ KA c G))
      f_ssh_check_fingerprint.fn_body { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post1 c G } := by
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
  have hmis := mis1_ok ge c G hc hd r X x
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
  · -- pub_pos == b64_pos: strncmp
    apply if_F
    · intro le m hp hT hH hag
      exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
        (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl, bool_ne64 _ _ true heq m⟩
    repeat xstep
    apply simple_then
    · exact callR X.ncmp rfl _ _ _ _ _ _ rfl (fun le m hT => by xargs)
    apply wp_of
    repeat xstep
    cases hr : Integers.Int.eq r Integers.Int.zero
    · apply if_T
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
      refine Deb2026_3805C.temps_weak ge _ _ (E c) _ (lM c) _ _ _ ?subB
        (triple_conseq ge _ _ hmis (fun _ _ _ x => x) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim)
          (fun _ _ _ x => x.elim) (fun _ _ x => x))
      intro q hq
      simp only [lM, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl <;> xget
    · apply if_F
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
      refine skip_then (wp_of ?_)
      refine Deb2026_3805C.temps_weak ge _ _ (E c) _ (lM c) _ _ _ ?subC ?mt
      case subC =>
        intro q hq
        simp only [lM, List.mem_cons, List.not_mem_nil, or_false] at hq
        rcases hq with rfl | rfl | rfl | rfl <;> xget
      case mt =>
        repeat xstep
        apply simple_then
        · exact free_own ge c r X x _ _ (by xget) _ _ _
        apply wp_of
        repeat xstep
        exact retE hc c hd _ _ _ (strAt c.pkB c.pf c.pn) G _ (.Vint (Integers.Int.repr 0)) _
          (fun le m hT => EvalExpr.Econst_int _ _) (fun _ => rfl) (fun hp hh => ⟨_, hh⟩)
theorem u1_wf : listDisjoint (varNames f_ssh_check_fingerprint.fn_params) (varNames f_ssh_check_fingerprint.fn_temps) := by
  decide +kernel

/-- **P1（U1）**: 修正後の `ssh_check_fingerprint` は、場面 S で、`Curl_failf4` が3つ目の引数の文字列の所有を求める仕様のもとで、
    仕様を満たす（`failf` に渡す `fingerprint_b64` は解放されていない）。戻ったとき、入口の所有が残り、`fingerprint_b64` は手放している。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (r : Integers.Int)
    (X : XP1 ge c r) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_ssh_check_fingerprint) (scfSpec c emp (post1 c emp)) vs :=
  entry ge f_ssh_check_fingerprint c emp (post1 c emp) hc rfl rfl u1_wf
    (fun b1 b2 b3 b4 b5 hd ht => body_u1 ge (withV c b1 b2 b3 b4 b5) emp hc hd r
      { hash := X.hash, b64 := X.b64, ncmp := X.ncmp, st := X.st, free := X.free, fail := X.fail, lit3 := X.lit3 } ht) vs

end DebBookworm2023_28319C
