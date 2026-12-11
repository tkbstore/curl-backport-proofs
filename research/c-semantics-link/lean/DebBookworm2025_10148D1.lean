/-
CVE-2025-10148 bookworm: Debian のバックポート（D1: curl 7.88.1 に CVE-2025-10148.patch まで当てたもの）の `ws_packethead`。

証明すること（`P1_D1`）: `Curl_rand(data, ws->ws.mask, 4)` が `ws->ws.mask` に4バイト `rb` を書いて CURLE_OK を返すか、失敗のコードを返す
という仕様（`randSpecB`、`rb` は任意）のもとで、`upload_buffer_size` が `len + 10` 以上なら、関数は 0 を返す（`Curl_rand` が失敗したとき）か、
ある `k ∈ {2, 4, 10}` について `k + 4` を返し、戻った時点で `out[k .. k+4)` と `ws->ws.mask` がどちらも `rb`（`postD1`）。

本体の 0〜8 番目の文は `DebBookworm2025_10148DC.lean`、10〜14 番目の文は `DebBookworm2025_10148Tail.lean`。
ここでは 9 番目の文（パッチが足した `Curl_rand` の呼び出しと `if(result) return 0;`）と、関数の仕様を示す。
-/
import DebBookworm2025_10148Tail
open CC CC.Sep CC.HProp
open DebBookworm2025_10148_d1
open Case5C (RR boolVal_ofBool_tint return_const)
open Deb2026_3805C (call2 set2 heap_eq heap_imp triple_lift once_loop ex_map int_eq_false)
open Deb2025_10148C (AB sp hdS chain bytes_anyB sep_imp_l if_val skip_to post_to pure_l)

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

namespace DebBookworm2025_10148C

abbrev FD1 : Function := DebBookworm2025_10148_d1.f_ws_packethead

/-- `Curl_rand(data, (unsigned char *)&ws->ws.mask, sizeof(ws->ws.mask))`: 失敗のコードか、CURLE_OK を返して `ws->ws.mask` に4バイト `rb` を書く。 -/
def randSpecB (wsB : Block) (rb : List MemVal) : FunSpec where
  tyargs := [tptr easyT, tptr tuchar, tulong]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => (∃ a o, Integers.Ptrofs.unsigned o = 1
      ∧ vargs = [a, .Vptr wsB o, .Vlong (Integers.Int64.repr 4)]) ∧ AB wsB 1 4 hp
  post := fun v hp => ∃ r, v = .Vint r
    ∧ ((r = Integers.Int.zero ∧ mkC wsB rb hp) ∨ (r ≠ Integers.Int.zero ∧ AB wsB 1 4 hp))
  measure := fun _ => 0

/-- `Curl_rand` の戻り値 `r` に応じたマスクの4バイト。 -/
def mkRB (wsB : Block) (rb : List MemVal) (r : Integers.Int) : HProp := fun hp =>
  (r = Integers.Int.zero ∧ mkC wsB rb hp) ∨ (r ≠ Integers.Int.zero ∧ AB wsB 1 4 hp)

/-- 呼ばれる側の関数（D1）: `Curl_rand` と `memcpy`。 -/
structure ExtD1 (ge : CGenv) (wsB : Block) (rb : List MemVal) : Prop where
  rand : ∃ b fd, Genv.findSymbol ge.genv_genv _Curl_rand = some b ∧ FuncPtr ge b fd
    ∧ typeOfFundef fd = .Tfunction [tptr easyT, tptr tuchar, tulong] tint cc_default
    ∧ ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fd (randSpecB wsB rb) vs
  cpy : ExtCpy ge

/-- 関数の仕様。前提: 引数がこの値で、入口の所有（`preD`）を持つ。 -/
def specD (c : Ctx) (post : Val → HProp) : FunSpec where
  tyargs := [tptr easyT, tulong, tuint]
  tyres := tulong
  cc := cc_default
  pre := fun vargs hp => vargs = [pz c.dB, .Vlong c.len, .Vint c.fl] ∧ preD c hp
  post := post
  measure := fun _ => 0

/-- 事後条件（D1、P1）: 0 を返す（`Curl_rand` の失敗）か、`k + 4` を返して `out[k .. k+4)` とマスクがどちらも `rb`。 -/
def postD1 (c : Ctx) (rb : List MemVal) : Val → HProp := fun v hp =>
  v = .Vlong (Integers.Int64.repr 0)
  ∨ ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10) ∧ v = .Vlong (Integers.Int64.repr ((k : Z) + 4))
    ∧ (bytesPtsTo c.outB .Freeable k rb ∗ (bytesPtsTo c.wsB .Freeable 1 rb ∗ (fun _ => True))) hp

section
variable (ge : CGenv) (c : Ctx)

/-- 本体の 9 番目の文: `{ CURLcode result = Curl_rand(...); if(result) return 0; }`。 -/
theorem s9 (hcenv : ge.genv_cenv = prog.prog_comp_env) (rb : List MemVal) (X : ExtD1 ge c.wsB rb)
    (hm0 : c.m0.length = 4) :
    Triple ge (FunctionEntry2 ge) FD1 (S7 c) (hdS (sp 9 BD1)) (RR (postD1 c rb) (T9 c rb)) := by
  obtain ⟨bR, fdR, hsR, hfR, htR, hR⟩ := X.rand
  unf
  unfold S7
  refine lift_k ge _ _ _ _ _ (fun k hk => ?_)
  refine heap_imp ge _ _ _ _ _ (AB c.wsB 1 4 ∗ R9 c) _ _ (fun hp h => ?_) ?_
  · have e : H5 c = mkC c.wsB c.m0 ∗ R9 c := by acxT
    rw [e] at h
    exact sep_imp_l (fun _ y => bytes_anyB hm0 y) h
  refine triple_seq_fwd ge _ _ _ (fun e le hp => ∃ r, LocalSt emptyEnv
    ((_result, .Vint r) :: (_t'1, .Vint r) :: L6 c k) (mkRB c.wsB rb r ∗ R9 c) e le hp) _ _ _ ?_ ?_
  · refine triple_seq_fwd ge _ _ _ (fun e le hp => ∃ v, LocalSt emptyEnv ((_t'1, v) :: L6 c k)
      ((randSpecB c.wsB rb).post v ∗ R9 c) e le hp) _ _ _ ?_ ?_
    · refine call2 ge _ _ (randSpecB c.wsB rb) _t'1 _ _ _ _ (AB c.wsB 1 4) (R9 c)
        [pz c.dB, .Vptr c.wsB (wsO 1), .Vlong (Integers.Int64.repr 4)] bR fdR hR hfR htR ?hcl (by lfT)
        ?hc ?ha ?hp
      case hcl => rfl
      case hc => exact fun _ _ _ => eval_callee_global rfl hsR rfl
      case ha =>
        intro le m hT
        exact EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by lmT))) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Ecast _ _ _ _
            (EvalExpr.Eaddrof _ _ _ _ (lv_wsf hcenv (hT.get (by lmT)) off_mask)) rfl) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Esizeof _ _) rfl EvalExprlist.nil))
      case hp => exact fun h hh => ⟨⟨pz c.dB, _, rfl, rfl⟩, hh⟩
    · refine triple_lift ge _ _ (fun x : Val × Integers.Int => fun e le hp => x.1 = .Vint x.2
        ∧ LocalSt emptyEnv ((_t'1, x.1) :: L6 c k) (mkRB c.wsB rb x.2 ∗ R9 c) e le hp)
        _ _ _ ?_ (fun ⟨v, r⟩ => ?_)
      · intro e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨r, hv, hor⟩, hk⟩
        exact ⟨(v, r), hv, he, hT, h1, h2, hd, heq, hor, hk⟩
      refine pure_l ge _ _ _ _ _ _ (fun hv => ?_)
      dsimp only at hv
      subst hv
      exact triple_conseq ge _ _ (set2 ge _ _ _ _ _ _result _ (.Vint r) (by lfT)
          (fun le m hp hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get (by lmT))))
        (fun _ _ _ x => x) (fun e le hp h => ⟨r, h⟩)
        (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)
  · refine triple_lift ge _ _ (fun r => LocalSt emptyEnv ((_result, .Vint r) :: (_t'1, .Vint r) :: L6 c k)
      (mkRB c.wsB rb r ∗ R9 c)) _ _ _ (fun e le hp h => h) (fun r => ?_)
    by_cases hr : r = Integers.Int.zero
    · subst hr
      refine if_val ge _ _ _ _ _ _ false _ _ _ (.Vint Integers.Int.zero)
        (fun le m hp hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get (by lmT))) (fun m => rfl) ?_
      refine skip_to ge _ _ _ _ _ (fun e le hp ⟨he, hT, hH⟩ =>
        ⟨k, hk, he, TempsHold_mono (by lsT) hT, sep_imp_l (fun _ y => ?_) hH⟩)
      rcases y with ⟨_, yb⟩ | ⟨yn, _⟩
      · exact yb
      · exact absurd rfl yn
    · refine if_val ge _ _ _ _ _ _ true _ _ _ (.Vint r)
        (fun le m hp hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get (by lmT)))
        (fun m => by show some (!Integers.Int.eq r Integers.Int.zero) = _; rw [int_eq_false hr]; rfl) ?_
      exact return_const ge _ _ _ _ _ _ _ (.Vlong (Integers.Int64.repr 0)) (fun _ => rfl) (fun _ _ => Or.inl rfl)

end

/-! ## 本体と、関数の仕様（D1） -/

theorem body_d1 (ge : CGenv) (hcenv : ge.genv_cenv = prog.prog_comp_env) (c : Ctx) (rb : List MemVal)
    (X : ExtD1 ge c.wsB rb) (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one) (hm0 : c.m0.length = 4)
    (hub : Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
      (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))) = false) :
    Triple ge (FunctionEntry2 ge) FD1 (S0 c) FD1.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postD1 c rb } := by
  show Triple _ _ _ _ (sp 0 BD1) (RR (postD1 c rb) Sep.Assn.no)
  refine chain ge _ _ BD1 0 _ _ _ _ rfl (s0 ge _ _ c _ hcenv) ?_
  refine chain ge _ _ BD1 1 _ _ _ _ rfl (by
    rw [show hdS (sp 1 BD1) = stmt1 _t'5 from rfl]
    exact s1 ge _ _ c _ hcenv _t'5 (by lf) (by decide)) ?_
  refine chain ge _ _ BD1 2 _ _ _ _ rfl (s2 ge _ _ c _) ?_
  refine chain ge _ _ BD1 3 _ _ _ _ rfl (s3 ge _ _ c _) ?_
  refine chain ge _ _ BD1 4 _ _ _ _ rfl (by
    rw [show hdS (sp 4 BD1) = stmt4 _t'4 _t'3 from rfl]
    exact s4 ge _ _ c _ hcenv hcf _t'4 _t'3 (fun _ _ => by lf) (fun _ _ => by lf)) ?_
  refine chain ge _ _ BD1 5 _ _ _ _ rfl (s5 ge _ _ c _) ?_
  refine chain ge _ _ BD1 6 _ _ _ _ rfl (s6 ge _ _ c _) ?_
  refine chain ge _ _ BD1 7 _ _ _ _ rfl (s7 ge _ _ c _) ?_
  refine chain ge _ _ BD1 8 _ _ _ _ rfl (s8 ge _ _ c _) ?_
  refine chain ge _ _ BD1 9 _ _ _ _ rfl (s9 ge c hcenv rb X hm0) ?_
  refine chain ge _ _ BD1 10 _ _ _ _ rfl (t10 ge FD1 c _ rb hcenv X.cpy) ?_
  refine chain ge _ _ BD1 11 _ _ _ _ rfl (by
    rw [show hdS (sp 11 BD1) = stmt11 _t'2 from rfl]
    exact t11 ge FD1 c _ rb hcenv hub _t'2 (fun _ => by lfT)) ?_
  refine chain ge _ _ BD1 12 _ _ _ _ rfl (t12 ge FD1 c _ rb) ?_
  refine chain ge _ _ BD1 13 _ _ _ _ rfl (t13 ge FD1 c _ rb hcenv) ?_
  exact t14 ge FD1 c _ rb rfl (fun k hp hk h => Or.inr ⟨k, hk, rfl, h⟩)

theorem d1_entry_wf :
    listNorepet (varNames FD1.fn_vars) ∧ listNorepet (varNames FD1.fn_params)
    ∧ listDisjoint (varNames FD1.fn_params) (varNames FD1.fn_temps) := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- **P1（D1）: Debian のバックポートの `ws_packethead`**。`Curl_rand` が `ws->ws.mask` に `rb` を書くとき（`rb` は任意）、
    `upload_buffer_size` が `len + 10` 以上なら、関数は 0 を返す（`Curl_rand` の失敗）か、`k + 4` を返して
    ヘッダのマスクの位置 `out[k .. k+4)` と `ws->ws.mask` がどちらも `rb`。 -/
theorem P1_D1 (ge : CGenv) (hcenv : ge.genv_cenv = DebBookworm2025_10148_d1.prog.prog_comp_env)
    (c : Ctx) (rb : List MemVal) (X : ExtD1 ge c.wsB rb)
    (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one) (hm0 : c.m0.length = 4)
    (hub : Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
      (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))) = false)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal FD1) (specD c (postD1 c rb)) vs := by
  by_cases hvs : vs = [pz c.dB, .Vlong c.len, .Vint c.fl]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  obtain ⟨hnv, hnp, hdisj⟩ := d1_entry_wf
  refine satisfies_internal_noVars ge (FunctionEntry2 ge) FD1 _ _ (S0 c) (fun m => ?_)
    (body_d1 ge hcenv c rb X hcf hm0 hub)
  refine ⟨PTree.set _flags (.Vint c.fl) (PTree.set _len (.Vlong c.len) (PTree.set _data (pz c.dB)
      (createUndefTemps FD1.fn_temps))),
    FunctionEntry2.intro hnv hnp hdisj (AllocVariables.nil _ _) rfl, fun hp hpre => ⟨rfl, ?_, hpre.2⟩⟩
  intro q hq
  simp only [Lk, List.mem_cons, List.mem_nil_iff, or_false] at hq
  rcases hq with rfl | rfl | rfl <;> rfl

end DebBookworm2025_10148C
