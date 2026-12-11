/-
CVE-2023-38545 bookworm: curl-7_88_1 に Debian の series を CVE-2023-38545.patch まで当てたもの（D1）の `do_SOCKS5`。P1（cases/bookworm/CVE-2023-38545.md）。
-/
import DebBookworm2023_38545Rules
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP retSpec)
open Deb2026_1965C (WP wp_of wp_triple seq_cps simple_then skip_then)
open DebBookworm2023_38545_d1

set_option maxRecDepth 20000

namespace DebBookworm2023_38545C


/-- P1 の外部関数: `strlen`（`n` を返す）と `Curl_failf2`（何もしない）、文字列定数の記号。 -/
structure XP1D1 (ge : CGenv) (c : Ctx) : Prop where
  len : ExtF ge "strlen" tStrlen (fun _ : Unit => lenSpec c.n)
  fail : ExtF ge "Curl_failf2" tFail2 (fun _ : Unit => failSpec)
  lit : ∃ b, Genv.findSymbol ge.genv_genv (i "__stringlit_23") = some b

/-- P1 の事後条件: 戻り値は `CURLPX_LONG_HOSTNAME`（9）、所有は入口と同じ（`sx->state` は `CONNECT_SOCKS_INIT` のまま）。 -/
def postP1D (c : Ctx) (os op : Val) : Val → HProp := fun v hp =>
  v = vi 9 ∧ Cells .Freeable (fixed c (vi 1) os op) hp

theorem lof_d (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    Lof ce f_do_SOCKS5.fn_vars [b1, b2, b3, b4] = [(b1, 256), (b2, 8), (b3, 4), (b4, 16)] := rfl

/-- `dest[k] = v;`（D の関数の頭の `char dest[256] = "unknown";` の初期化。局所変数 `dest` の窓の1バイトに書き、中身を問わない所有に戻す）。 -/
theorem dest_store {ge fe f} (E0 : Env) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (b1 b2 b3 b4 : Block)
    (k : Nat) (hk : k < 256) (a1 a2 : Expr) (ofs : DebBookworm2023_38545C.P)
    (hacc : accessMode (typeof a1) = .By_value .Mint8signed)
    (ho : Integers.Ptrofs.unsigned ofs = 0 + k)
    (hlv : ∀ le m, TempsHold l le → EvalLvalue ge E0 le m a1 b1 ofs .Full)
    (hev : ∀ le m, TempsHold l le →
      ∃ v2 vnew, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) (typeof a1) m = some vnew) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)]))
      (.Sassign a1 a2)
      (.only (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)]))) := by
  have e : (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)])
      = (anyBytes .Freeable b1 (0 + k) (sizeChunkNat .Mint8signed) ∗ ((anyBytes .Freeable b1 0 k ∗
          anyBytes .Freeable b1 (0 + k + 1) (255 - k)) ∗ (Cells .Freeable cs ∗ Case3C.Locs [(b2, 8), (b3, 4), (b4, 16)]))) := by
    have h256 : (256 : Nat) = k + (1 + (255 - k)) := by omega
    show (Cells .Freeable cs ∗ (anyBytes .Freeable b1 0 256 ∗ Case3C.Locs [(b2, 8), (b3, 4), (b4, 16)])) = _
    rw [h256, Deb2025_10148C.any3]
    show _ = (anyBytes .Freeable b1 (0 + k) 1 ∗ _)
    ac_rfl
  rw [e]
  exact Deb2025_10148C.store_any ge fe f E0 l _ a1 a2 .Mint8signed b1 ofs (0 + k) hacc ho (by simp [alignChunk])
    hlv hev

/-- 文の並び `s₁; (s₂; (…; r))`。 -/
def seqs : List Stmt → Stmt → Stmt
  | [], r => r
  | s :: ss, r => .Ssequence s (seqs ss r)

/-- 並びのどの文も前条件 `P` を保つなら、並びの後に `r` を走らせられる。 -/
theorem tri_seqs {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds} :
    ∀ (ss : List Stmt) (r : Stmt), (∀ s ∈ ss, Triple ge fe f P s (.only P)) → Triple ge fe f P r R →
      Triple ge fe f P (seqs ss r) R
  | [], _, _, hr => hr
  | s :: ss, r, hs, hr => triple_seq ge fe f P P R s _ (by
      refine triple_conseq ge fe f (hs s List.mem_cons_self) (fun _ _ _ x => x) (fun _ _ _ x => x)
        (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x.elim))
      (tri_seqs ss r (fun s' h => hs s' (List.mem_cons_of_mem _ h)) hr)

/-- `char dest[256] = "unknown";` を clightgen が展開した 256 個の代入。 -/
def initVals : List Z := [117, 110, 107, 110, 111, 119, 110] ++ List.replicate 249 0
def stK (k : Nat) (v : Z) : Stmt :=
  .Sassign (.Ederef (.Ebinop .Oadd (.Evar _dest (tarray tschar 256)) (.Econst_int (Integers.Int.repr (k : Z)) tint)
    (tptr tschar)) tschar) (.Econst_int (Integers.Int.repr v) tint)
def initL : List Stmt := ((List.range 256).zip initVals).map (fun p => stK p.1 p.2)

theorem ofsk : ∀ k : Fin 256, Integers.Ptrofs.unsigned (Integers.Ptrofs.add Integers.Ptrofs.zero
    (Integers.Ptrofs.mul (Integers.Ptrofs.repr 1) (Integers.Ptrofs.of_ints (Integers.Int.repr k.val)))) = 0 + k.val := by
  decide +kernel

/-- 256 個の代入は、局所変数 `dest` の所有（中身を問わない）を保つ。 -/
theorem init_ok {ge fe f} (E0 : Env) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (b1 b2 b3 b4 : Block)
    (hdest : E0.get _dest = some (b1, tarray tschar 256)) :
    ∀ s ∈ initL, Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)]))
      s (.only (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)]))) := by
  intro s hs
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hs
  have hk : p.1 < 256 := List.mem_range.mp (List.of_mem_zip hp).1
  exact dest_store E0 l cs b1 b2 b3 b4 p.1 hk _ _ _ rfl (ofsk ⟨p.1, hk⟩)
    (fun le m hT => EvalLvalue.Ederef _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _
      (EvalExpr.Elvalue _ _ _ .Full _ (eval_var_local hdest) (DerefLoc.reference rfl)) (EvalExpr.Econst_int _ _) rfl))
    (fun le m hT => ⟨_, _, EvalExpr.Econst_int _ _, rfl⟩)

theorem blk_d (ce : CompositeEnv) (b1 b2 b3 b4 : Block) :
    blocksOfEnv ce (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]) = [(b2, 0, 8), (b1, 0, 256), (b3, 0, 4), (b4, 0, 16)] := by
  with_unfolding_all rfl

/-- `return a;`（D の局所変数の並び。`blocksOfEnv` の順は `dns`・`dest`・`ip4`・`ip6`）。 -/
theorem ret_d {ge fe f} (c : Ctx) (b1 b2 b3 b4 : Block)
    (hpw : [(b1, 256), (b2, 8), (b3, 4), (b4, 16)].Pairwise (fun a b : Block × Nat => a.1 ≠ b.1))
    (l : List (Ident × Val)) (Hk : HProp) (a : Expr) (v : Val) (R : Sep.ExitConds)
    (hev : ∀ le m, TempsHold l le → EvalExpr ge (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]) le m a v)
    (hcast : ∀ m, Cop.semCast v (typeof a) f.fn_return m = some v)
    (hret : ∀ hp, Hk hp → R.ret v hp) :
    Triple ge fe f (LocalSt (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]) l
      (Hk ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)])) (.Sreturn (some a)) R := by
  rw [List.pairwise_cons] at hpw; obtain ⟨p1, hpw⟩ := hpw
  rw [List.pairwise_cons] at hpw; obtain ⟨p2, hpw⟩ := hpw
  rw [List.pairwise_cons] at hpw; obtain ⟨p3, _⟩ := hpw
  have h12 : b1 ≠ b2 := p1 (b2, 8) (by simp)
  have h13 : b1 ≠ b3 := p1 (b3, 4) (by simp)
  have h14 : b1 ≠ b4 := p1 (b4, 16) (by simp)
  have h23 : b2 ≠ b3 := p2 (b3, 4) (by simp)
  have h24 : b2 ≠ b4 := p2 (b4, 16) (by simp)
  have h34 : b3 ≠ b4 := p3 (b4, 16) (by simp)
  refine triple_conseq ge fe f
    (Case3C.ret_locs ge fe f _ l Hk _ a v v (R.ret)
      (fun le m _ hT _ _ => hev le m hT) hcast ?_ ?_ hret)
    (fun _ _ _ x => x)
    (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
  · rw [blk_d]
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact ⟨b2, 8, rfl, by simp⟩
    · exact ⟨b1, 256, rfl, by simp⟩
    · exact ⟨b3, 4, rfl, by simp⟩
    · exact ⟨b4, 16, rfl, by simp⟩
  · rw [blk_d]
    refine List.Pairwise.cons ?_ (List.Pairwise.cons ?_ (List.Pairwise.cons ?_ (List.Pairwise.cons ?_ List.Pairwise.nil)))
    all_goals
      intro y hy
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    · rcases hy with rfl | rfl | rfl
      · exact Ne.symm h12
      · exact h23
      · exact h24
    · rcases hy with rfl | rfl
      · exact h13
      · exact h14
    · rcases hy with rfl
      exact h34

/-- `dns = NULL;`（D の局所変数の並び。`dns` は2番目）。 -/
theorem dns_null_d {ge fe f} (E0 : Env) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (b1 b2 b3 b4 : Block)
    (hget : E0.get _dns = some (b2, tptr (Ty.Tstruct _Curl_dns_entry noattr))) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)]))
      (.Sassign (.Evar _dns (tptr (Ty.Tstruct _Curl_dns_entry noattr))) (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
      (.only (LocalSt E0 l (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)]))) := by
  have eq : (Cells .Freeable cs ∗ Case3C.Locs [(b1, 256), (b2, 8), (b3, 4), (b4, 16)])
      = (Cells .Freeable cs ∗ Case3C.Locs [(b2, 8), (b1, 256), (b3, 4), (b4, 16)]) := by
    simp only [Case3C.Locs]; ac_rfl
  rw [eq]
  exact dns_null _ _ _ b2 _ _ _ hget

set_option maxHeartbeats 20000000 in
theorem body_p1_d1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XP1D1 ge c) (os op : Val) (b1 b2 b3 b4 : Block)
    (hpw : (Lof ge.genv_cenv f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).Pairwise (fun a b => a.1 ≠ b.1)) :
    Triple ge (FunctionEntry2 ge) f_do_SOCKS5
      (LocalSt (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]) (l0 c)
        (Cells .Freeable (fixed c (vi 1) os op) ∗ Case3C.Locs (Lof ge.genv_cenv f_do_SOCKS5.fn_vars [b1, b2, b3, b4])))
      f_do_SOCKS5.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postP1D c os op } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_d1
  have hpw0 := hpw
  have hdest : (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).get _dest = some (b1, tarray tschar 256) := by
    rw [show f_do_SOCKS5.fn_vars = [(_dest, (tarray tschar 256)), (_dns, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
              (_ip4, (tarray tuchar 4)), (_ip6, (tarray tschar 16))] from rfl]
    simp only [E4, List.zip, List.zipWith, List.foldl]
    rw [PTree.gso _ _ _ _ (by decide +kernel), PTree.gso _ _ _ _ (by decide +kernel), PTree.gso _ _ _ _ (by decide +kernel), PTree.gss]
  have hdns : (E4 f_do_SOCKS5.fn_vars [b1, b2, b3, b4]).get _dns = some (b2, tptr (Ty.Tstruct _Curl_dns_entry noattr)) := by
    rw [show f_do_SOCKS5.fn_vars = [(_dest, (tarray tschar 256)), (_dns, (tptr (Ty.Tstruct _Curl_dns_entry noattr))),
              (_ip4, (tarray tuchar 4)), (_ip6, (tarray tschar 16))] from rfl]
    simp only [E4, List.zip, List.zipWith, List.foldl]
    rw [PTree.gso _ _ _ _ (by decide +kernel), PTree.gso _ _ _ _ (by decide +kernel), PTree.gss]
  rw [lof_d] at hpw ⊢
  -- conn = cf->conn; socksreq = data->state.buffer; char dest[256] = "unknown";
  xstep; xstep; xstep; xstep
  show Sep.Triple _ _ _ _ (seqs initL _) _
  refine tri_seqs initL _ (init_ok _ _ _ b1 b2 b3 b4 hdest) ?_
  xrun
  -- hostname_len = strlen(sx->hostname);
  apply simple_then
  · exact callV0 X.len () rfl _ _ _ _ _ [vp c.hnB] (.Vlong c.n) rfl (e4_none _ _ _ (by decide +kernel)) (fun le m hT => by xargs)
      (fun _ h => h) (fun _ _ h => h)
  apply wp_of
  xrun
  -- dns = NULL;
  apply simple_then
  · exact dns_null_d _ _ _ b1 b2 b3 b4 hdns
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
  · exact callN0 X.fail () rfl _ _ _ _ [vp c.dB, .Vptr sb z0] rfl (e4_none _ _ _ (by decide +kernel))
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_glob_arr (e4_none _ _ _ (by decide +kernel)) hsb) rfl EvalExprlist.nil))
      (fun _ h => h) (fun _ _ h => h.2)
  apply wp_of
  -- return CURLPX_LONG_HOSTNAME;
  exact ret_d c b1 b2 b3 b4 hpw _ _ _ (vi 9) _ (fun le m hT => EvalExpr.Econst_int _ _) (fun _ => rfl)
    (fun hp hh => ⟨rfl, hh⟩)

theorem d1_wf : listDisjoint (varNames f_do_SOCKS5.fn_params) (varNames f_do_SOCKS5.fn_temps) := by
  decide

/-- **P1（D1）**: 修正後の `do_SOCKS5` は、場面 S（`socks5h`、`strlen(sx->hostname)` が 255 より大きい）で `sx->state` が
    `CONNECT_SOCKS_INIT` のとき、`strlen` と `Curl_failf2` の仕様だけのもとで仕様を満たし、`CURLPX_LONG_HOSTNAME`（9）を返す。
    戻ったとき所有するメモリはすべて入口と同じ（`sx->state` は 1 のまま、`sx->outstanding`・`sx->outp` も変えない）。 -/
theorem P1_D1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (sc : Sc c)
    (X : XP1D1 ge c) (os op : Val) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_do_SOCKS5)
      (s5Spec c (Cells .Freeable (fixed c (vi 1) os op)) (postP1D c os op)) vs := by
  by_cases hvs : vs = [vp c.cfB, vp c.sxB, vp c.dB]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  exact satisfies_internal ge _ f_do_SOCKS5 _ _ _
    (hentry4 ge f_do_SOCKS5 c _ _ _ _ _ _ rfl rfl d1_wf (by decide)
      (by intro v hv; rw [hc]; simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
          rcases hv with rfl | rfl | rfl | rfl <;> decide)
      (fun _ _ _ _ => rfl))
    (pb_split rfl (fun b1 b2 b3 b4 hpw => body_p1_d1 ge c hc sc X os op b1 b2 b3 b4 hpw))

end DebBookworm2023_38545C
