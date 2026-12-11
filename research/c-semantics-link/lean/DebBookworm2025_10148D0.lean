/-
CVE-2025-10148 bookworm: パッチの直前まで当てたもの（D0: curl 7.88.1）の `ws_packethead`。

証明すること（`P0_D0`）: `Curl_rand` の仕様を仮定に置かずに（D0 は呼ばない）、`upload_buffer_size` が `len + 10` 以上なら、
関数はある `k ∈ {2, 4, 10}` について `k + 4` を返し（フレームを送る）、戻った時点で `out[k .. k+4)` と `ws->ws.mask` がどちらも
入口のマスク `m0`（`postD0`）。

D0 の本体は、D1 の本体から 9 番目の文（`Curl_rand` の呼び出し）を除いたものと字句が同じ。0〜8 番目の文は `prefix_same`、
9〜13 番目の文は D1 の 10〜14 番目の文と `tail_same`（どちらも `rfl`）で、`DebBookworm2025_10148DC.lean`・`DebBookworm2025_10148Tail.lean` の
補題をそのまま使う。D1 では `Curl_rand` が書いた `rb` だったマスクが、ここでは入口の `m0` のままになる。
-/
import DebBookworm2025_10148D1
open CC CC.Sep CC.HProp
open Case5C (RR)
open Deb2025_10148C (sp hdS chain)

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

namespace DebBookworm2025_10148C

abbrev FD0 : Function := DebBookworm2025_10148_d0.f_ws_packethead
abbrev BD0 : Stmt := FD0.fn_body

theorem cenv_d0_same : DebBookworm2025_10148_d0.prog.prog_comp_env
    = DebBookworm2025_10148_d1.prog.prog_comp_env := rfl

theorem sym_d0_same : DebBookworm2025_10148_d0._memcpy = DebBookworm2025_10148_d1._memcpy := rfl

/-- 0〜8 番目の文は D1 と同じ。ただし 1・4 番目は一時変数の番号が D1 と違うので、名前を引数にした文で比べる。 -/
theorem prefix_same :
    hdS (sp 0 BD0) = hdS (sp 0 BD1) ∧ hdS (sp 1 BD0) = stmt1 DebBookworm2025_10148_d0._t'4
    ∧ hdS (sp 2 BD0) = hdS (sp 2 BD1)
    ∧ hdS (sp 3 BD0) = hdS (sp 3 BD1)
    ∧ hdS (sp 4 BD0) = stmt4 DebBookworm2025_10148_d0._t'3 DebBookworm2025_10148_d0._t'2
    ∧ hdS (sp 5 BD0) = hdS (sp 5 BD1)
    ∧ hdS (sp 6 BD0) = hdS (sp 6 BD1) ∧ hdS (sp 7 BD0) = hdS (sp 7 BD1) ∧ hdS (sp 8 BD0) = hdS (sp 8 BD1) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- 9〜13 番目の文は D1 の 10〜14 番目の文と同じ（D1 の 9 番目の文が `Curl_rand` の呼び出し）。10 番目は一時変数の番号が違う。 -/
theorem tail_same :
    hdS (sp 9 BD0) = hdS (sp 10 BD1) ∧ hdS (sp 10 BD0) = stmt11 DebBookworm2025_10148_d0._t'1
    ∧ hdS (sp 11 BD0) = hdS (sp 12 BD1)
    ∧ hdS (sp 12 BD0) = hdS (sp 13 BD1) ∧ sp 13 BD0 = sp 14 BD1 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- 事後条件（D0、P0）: `k + 4` を返し、`out[k .. k+4)` とマスクがどちらも入口の `m0`。 -/
def postD0 (c : Ctx) : Val → HProp := fun v hp =>
  ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10) ∧ v = .Vlong (Integers.Int64.repr ((k : Z) + 4))
    ∧ (bytesPtsTo c.outB .Freeable k c.m0 ∗ (bytesPtsTo c.wsB .Freeable 1 c.m0 ∗ (fun _ => True))) hp

theorem body_d0 (ge : CGenv) (hcenv : ge.genv_cenv = DebBookworm2025_10148_d0.prog.prog_comp_env) (c : Ctx)
    (X : ExtCpy ge) (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one)
    (hub : Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
      (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))) = false) :
    Triple ge (FunctionEntry2 ge) FD0 (S0 c) FD0.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postD0 c } := by
  have hc := hcenv.trans cenv_d0_same
  obtain ⟨p0, p1, p2, p3, p4, p5, p6, p7, p8⟩ := prefix_same
  obtain ⟨q9, q10, q11, q12, q13⟩ := tail_same
  have h5 : H5 c = mkC c.wsB c.m0 ∗ R9 c := by acxT
  show Triple _ _ _ _ (sp 0 BD0) (RR (postD0 c) Sep.Assn.no)
  refine chain ge _ _ BD0 0 _ _ _ _ rfl (by rw [p0]; exact s0 ge _ _ c _ hc) ?_
  refine chain ge _ _ BD0 1 _ _ _ _ rfl (by rw [p1]; exact s1 ge _ _ c _ hc _ (by lf) (by decide)) ?_
  refine chain ge _ _ BD0 2 _ _ _ _ rfl (by rw [p2]; exact s2 ge _ _ c _) ?_
  refine chain ge _ _ BD0 3 _ _ _ _ rfl (by rw [p3]; exact s3 ge _ _ c _) ?_
  refine chain ge _ _ BD0 4 _ _ _ _ rfl (by rw [p4]; exact s4 ge _ _ c _ hc hcf _ _ (fun _ _ => by lf) (fun _ _ => by lf)) ?_
  refine chain ge _ _ BD0 5 _ _ _ _ rfl (by rw [p5]; exact s5 ge _ _ c _) ?_
  refine chain ge _ _ BD0 6 _ _ _ _ rfl (by rw [p6]; exact s6 ge _ _ c _) ?_
  refine chain ge _ _ BD0 7 _ _ _ _ rfl (by rw [p7]; exact s7 ge _ _ c _) ?_
  refine chain ge _ _ BD0 8 _ _ _ _ rfl (by rw [p8]; exact s8 ge _ _ c _) ?_
  refine chain ge _ _ BD0 9 _ _ _ _ rfl (by
    rw [q9]
    exact triple_conseq ge _ _ (t10 ge FD0 c _ c.m0 hc X)
      (fun e le hp ⟨k, hk, he, hT, hH⟩ => ⟨k, hk, he, hT, by rw [h5] at hH; exact hH⟩)
      (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)) ?_
  refine chain ge _ _ BD0 10 _ _ _ _ rfl (by rw [q10]; exact t11 ge FD0 c _ c.m0 hc hub _ (fun _ => by lfT)) ?_
  refine chain ge _ _ BD0 11 _ _ _ _ rfl (by rw [q11]; exact t12 ge FD0 c _ c.m0) ?_
  refine chain ge _ _ BD0 12 _ _ _ _ rfl (by rw [q12]; exact t13 ge FD0 c _ c.m0 hc) ?_
  rw [q13]
  exact t14 ge FD0 c _ c.m0 rfl (fun k hp hk h => ⟨k, hk, rfl, h⟩)

theorem d0_entry_wf :
    listNorepet (varNames FD0.fn_vars) ∧ listNorepet (varNames FD0.fn_params)
    ∧ listDisjoint (varNames FD0.fn_params) (varNames FD0.fn_temps) := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- **P0（D0）: パッチの直前の `ws_packethead`**。`Curl_rand` の仕様を置かずに（呼ばない）、`upload_buffer_size` が
    `len + 10` 以上なら、関数は `k + 4` を返し（フレームを送る）、ヘッダのマスクの位置 `out[k .. k+4)` と `ws->ws.mask` は
    どちらも入口のマスク `m0` のまま。 -/
theorem P0_D0 (ge : CGenv) (hcenv : ge.genv_cenv = DebBookworm2025_10148_d0.prog.prog_comp_env)
    (c : Ctx) (X : ExtCpy ge) (hcf : c.cf = Integers.Int.zero ∨ c.cf = Integers.Int.one)
    (hub : Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
      (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))) = false)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal FD0) (specD c (postD0 c)) vs := by
  by_cases hvs : vs = [pz c.dB, .Vlong c.len, .Vint c.fl]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  obtain ⟨hnv, hnp, hdisj⟩ := d0_entry_wf
  refine satisfies_internal_noVars ge (FunctionEntry2 ge) FD0 _ _ (S0 c) (fun m => ?_)
    (body_d0 ge hcenv c X hcf hub)
  refine ⟨PTree.set DebBookworm2025_10148_d0._flags (.Vint c.fl)
      (PTree.set DebBookworm2025_10148_d0._len (.Vlong c.len)
        (PTree.set DebBookworm2025_10148_d0._data (pz c.dB) (createUndefTemps FD0.fn_temps))),
    FunctionEntry2.intro hnv hnp hdisj (AllocVariables.nil _ _) rfl, fun hp hpre => ⟨rfl, ?_, hpre.2⟩⟩
  intro q hq
  simp only [Lk, List.mem_cons, List.mem_nil_iff, or_false] at hq
  rcases hq with rfl | rfl | rfl <;> rfl

end DebBookworm2025_10148C
