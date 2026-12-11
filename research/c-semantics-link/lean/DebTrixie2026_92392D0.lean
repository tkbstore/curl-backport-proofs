/-
CVE-2026-92392 trixie: curl-8_14_1 に series をこのパッチの直前まで当てたもの（D0）の `multi_done` の上の P0。
-/
import DebTrixie2026_92392D1
open CC CC.Sep CC.HProp
open DebTrixie2026_92392_d0
open Case4C (IsPtr cast_ptr)
open Case5C (bitOf cast_ofBool_bool)

set_option maxRecDepth 20000

namespace DebTrixie2026_92392C

set_option maxHeartbeats 4000000 in
theorem bodyD0 (ge : CGenv) (L : Layout ge.genv_cenv) (LD : LayoutD ge.genv_cenv) (c : Ctx)
    (X : XD ge c isZero (reqSpec0 c))
    (prem : Bool) (w0 : Integers.Int) (nu0 lo0 r0 : Val)
    (hw0 : bitOf w0 0 = false) (hnu : IsPtr nu0) (hlo : IsPtr lo0) (mb : Block) :
    Triple ge (FunctionEntry2 ge) f_multi_done
      (LocalSt (envM mb) (L0 c (Integers.Int.repr 0) prem) (HS (KD c) c w0 nu0 lo0 r0 ∗ mdAny mb))
      f_multi_done.fn_body (Case5C.RR (PostRefData (KD c) c) Sep.Assn.no) := by
  have pD : IsPtr (.Vptr c.dB c.dO) := Or.inl ⟨_, _, rfl⟩
  have pN : IsPtr nullV := Or.inr ⟨_, rfl⟩
  obtain ⟨co1, hco1, hf1⟩ := LD.conn
  obtain ⟨co2, hco2, hf2⟩ := LD.handler
  conv => arg 5; dsimp only [f_multi_done]
  -- conn = data->conn;
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_dfld L (hT.get (by tget)) L.off_conn rfl (HS_loads hnu hlo hH hag).1.conn
  -- memset(&mdctx, 0, sizeof(mdctx));
  apply triple_seq_fwd
  · exact call_memset (X.memset mb) _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Eaddrof _ _ _ _ (EvalLvalue.Evar_local _ _ _ (envM_get mb)))
        (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl
          (.cons _ _ _ _ _ _ _ (EvalExpr.Esizeof _ _) rfl .nil)))
  -- CURL_TRC_M
  apply triple_seq_fwd
  · exact Case5C.triple_nop_loop _ _ _ _
  -- if(data->state.done) return CURLE_OK;
  apply Deb2026_1965C.seq_cps
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_done L (hT.get (by tget)) (HS_loads hnu hlo hH hag).1.done
  apply triple_if_local _ _ _ _ _ _ _ false
  · intro le m hp hT _ _
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)),
      (Deb2026_1965C.boolVal_bit w0 0 m).trans (by rw [hw0])⟩
  apply Deb2026_1965C.skip_then
  apply Deb2026_1965C.wp_of
  -- Curl_async_shutdown(data);
  apply triple_seq_fwd
  · exact call_any_none X.async _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m) .nil)
  -- Curl_safefree(data->req.newurl); Curl_safefree(data->req.location);
  apply triple_seq_fwd
  · exact safefree_new L X.free _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ hnu hlo _ (by decide) (by tget)
  apply triple_seq_fwd
  · exact safefree_loc L X.free _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ pN hlo _ (by decide) (by tget)
  -- switch(status)
  apply seq_exq (Q := fun _ => True)
  · refine only_mono (switch_prem _ _ _ _ _ _ (Integers.Int.repr 0) prem (by tget) (by tget)) ?_
    intro e le hp ⟨b, h⟩
    exact ⟨b, trivial, h⟩
  intro pm _
  -- if(conn->handler->done && ...) result = ...; else result = status;
  apply Deb2026_1965C.seq_cps
  apply Deb2026_1965C.seq_cps
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ev_pfld0 (hT.get (by tget)) hco1 hf1 rfl (KD_loads hK hagk).handler
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ev_pfld0 (hT.get (by tget)) hco2 hf2 rfl (KD_loads hK hagk).done
  apply triple_if_local _ _ _ _ _ _ _ false
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ nullV (hT.get (by tget)), rfl⟩
  apply Deb2026_1965C.simple_then
  · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)
  apply Deb2026_1965C.wp_of
  apply triple_if_local _ _ _ _ _ _ _ false
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), rfl⟩
  apply Deb2026_1965C.simple_then
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
  apply Deb2026_1965C.wp_of
  -- 合流の形に減らす
  refine pre_mono (P := LocalSt (envM mb) (LCD c pm (Integers.Int.repr 0))
    (HS (KD c) c w0 nullV nullV r0 ∗ mdInt mb (Integers.Int.repr 0))) ?_ ?_
  rotate_left
  · intro e le hp ⟨he, hT, hH⟩
    exact ⟨he, by thold, hH⟩
  -- if(CURLE_ABORTED_BY_CALLBACK != result) { rc = Curl_pgrsDone(data); if(!result && rc) result = ...; }
  apply seq_exq (Q := fun res => res = Integers.Int.repr 0) (A := fun res => LocalSt (envM mb) (LCD c pm res)
    (HS (KD c) c w0 nullV nullV r0 ∗ mdInt mb (Integers.Int.repr 0)))
  · rcases h42 : Integers.Int.cmp .Cne (Integers.Int.repr 42) (Integers.Int.repr 0) with _ | _
    · apply triple_if_local _ _ _ _ _ _ _ false
      · intro le m hp hT hH hag
        have e1 : Cop.semBinaryOperation ge.genv_cenv .One (.Vint (Integers.Int.repr 42)) tint (.Vint (Integers.Int.repr 0)) tint m
            = some (Val.ofBool (Integers.Int.cmp .Cne (Integers.Int.repr 42) (Integers.Int.repr 0))) := rfl
        rw [h42] at e1
        exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _)
          (EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget))) e1, Case5C.boolVal_ofBool_tint false m⟩
      apply Deb2026_1965C.skip_then
      intro e le hp ⟨he, hT, hH⟩
      exact ⟨Integers.Int.repr 0, rfl, he, by thold, hH⟩
    · apply triple_if_local _ _ _ _ _ _ _ true
      · intro le m hp hT hH hag
        have e1 : Cop.semBinaryOperation ge.genv_cenv .One (.Vint (Integers.Int.repr 42)) tint (.Vint (Integers.Int.repr 0)) tint m
            = some (Val.ofBool (Integers.Int.cmp .Cne (Integers.Int.repr 42) (Integers.Int.repr 0))) := rfl
        rw [h42] at e1
        exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _)
          (EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget))) e1, Case5C.boolVal_ofBool_tint true m⟩
      apply Deb2026_1965C.seq_cps
      apply seq_exq
      · exact call_any_some X.pgrs _ _ _ (envM_none mb _ (by decide)) _ _ _
          (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m) .nil)
      rintro _ rfl
      apply Deb2026_1965C.simple_then
      · apply triple_set_local_fwd
        intro le m hp hT hH hag
        exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
      apply Deb2026_1965C.wp_of
      apply Deb2026_1965C.seq_cps
      rcases hz : Integers.Int.eq (Integers.Int.repr 0) Integers.Int.zero with _ | _
      · apply triple_if_local _ _ _ _ _ _ _ false
        · intro le m hp hT hH hag
          have e1 : Cop.semUnaryOperation .Onotbool (.Vint (Integers.Int.repr 0)) tint m
              = some (Val.ofBool (!!Integers.Int.eq (Integers.Int.repr 0) Integers.Int.zero)) := rfl
          rw [hz] at e1
          exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget))) e1,
            Case5C.boolVal_ofBool_tint false m⟩
        apply Deb2026_1965C.simple_then
        · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)
        apply Deb2026_1965C.wp_of
        apply triple_if_local _ _ _ _ _ _ _ false
        · intro le m hp hT hH hag
          exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), rfl⟩
        apply Deb2026_1965C.skip_then
        intro e le hp ⟨he, hT, hH⟩
        exact ⟨Integers.Int.repr 0, rfl, he, by thold, hH⟩
      · apply triple_if_local _ _ _ _ _ _ _ true
        · intro le m hp hT hH hag
          have e1 : Cop.semUnaryOperation .Onotbool (.Vint (Integers.Int.repr 0)) tint m
              = some (Val.ofBool (!!Integers.Int.eq (Integers.Int.repr 0) Integers.Int.zero)) := rfl
          rw [hz] at e1
          exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget))) e1,
            Case5C.boolVal_ofBool_tint true m⟩
        rcases hr : Integers.Int.eq (Integers.Int.repr 0) Integers.Int.zero with _ | _
        · exact absurd hr (by decide)
        · apply Deb2026_1965C.simple_then
          · apply triple_set_local_fwd (v := Val.ofBool false)
            intro le m hp hT hH hag
            exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget)))
              ((Case5C.cast_int_bool (Integers.Int.repr 0) m).trans (by rw [hr]; rfl))
          apply Deb2026_1965C.wp_of
          apply triple_if_local _ _ _ _ _ _ _ false
          · intro le m hp hT hH hag
            exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), Case5C.boolVal_ofBool_tint false m⟩
          apply Deb2026_1965C.skip_then
          intro e le hp ⟨he, hT, hH⟩
          exact ⟨Integers.Int.repr 0, rfl, he, by thold, hH⟩
  intro res hres
  subst hres
  -- r2 = Curl_xfer_write_done(data, premature); if(r2 && !result) result = r2;
  apply Deb2026_1965C.seq_cps
  apply seq_exq
  · exact call_any_some X.xwd _ _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (Val.ofBool pm) (hT.get (by tget))) (cast_ofBool_bool pm m) .nil))
  rintro _ rfl
  apply Deb2026_1965C.simple_then
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
  apply Deb2026_1965C.wp_of
  apply seq_exq (Q := fun res => res = Integers.Int.repr 0) (A := fun res => LocalSt (envM mb) (LCD c pm res)
    (HS (KD c) c w0 nullV nullV r0 ∗ mdInt mb (Integers.Int.repr 0)))
  · apply Deb2026_1965C.seq_cps
    rcases hr2 : Integers.Int.eq (Integers.Int.repr 0) Integers.Int.zero with _ | _
    · exact absurd hr2 (by decide)
    · apply triple_if_local _ _ _ _ _ _ _ false
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget)),
          (Deb2026_1965C.boolVal_int (Integers.Int.repr 0) m).trans (by rw [hr2]; rfl)⟩
      apply Deb2026_1965C.simple_then
      · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)
      apply Deb2026_1965C.wp_of
      apply triple_if_local _ _ _ _ _ _ _ false
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), rfl⟩
      apply Deb2026_1965C.skip_then
      intro e le hp ⟨he, hT, hH⟩
      exact ⟨Integers.Int.repr 0, rfl, he, by thold, hH⟩
  intro res1 hres1
  subst hres1
  -- Curl_conn_ev_data_done(data, premature);
  apply triple_seq_fwd
  · exact call_ev X.ev _ _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (Val.ofBool pm) (hT.get (by tget))) (cast_ofBool_bool pm m) .nil))
  -- process_pending_handles(data->multi);
  apply Deb2026_1965C.seq_cps
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_dfld L (hT.get (by tget)) L.off_multi rfl (HS_loads pN pN hH hag).1.multi
  apply Deb2026_1965C.simple_then
  · exact call_any_none X.pph _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.muB c.muO) (hT.get (by tget)))
        (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m) .nil)
  apply Deb2026_1965C.wp_of
  -- if(!result) result = Curl_req_done(&data->req, data, premature);
  apply Deb2026_1965C.seq_cps
  apply triple_if_local _ _ _ _ _ _ _ true
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint (Integers.Int.repr 0)) (hT.get (by tget))) rfl,
      Case5C.boolVal_ofBool_tint true m⟩
  apply triple_seq_fwd
  · exact call_req0 X.req _ _ _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (ev_addr_req L (hT.get (by tget))) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
          (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (Val.ofBool pm) (hT.get (by tget))) (cast_ofBool_bool pm m) .nil)))
  apply Deb2026_1965C.simple_then
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
  apply Deb2026_1965C.wp_of
  -- mdctx.premature = premature; Curl_cpool_do_locked(data, data->conn, multi_done_locked, &mdctx);
  apply triple_seq_fwd
  · exact assign_prem L _ mb (envM_get mb) _ _ _ pm (by tget)
  apply Deb2026_1965C.seq_cps
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_dfld L (hT.get (by tget)) L.off_conn rfl (HS_loads pN pN hH hag).1.conn
  apply Deb2026_1965C.simple_then
  · exact call_cpool (X.cpool mb) _ _ (envM_none mb _ (by decide)) _ _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.cB c.cO) (hT.get (by tget))) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
          (.cons _ _ _ _ _ _ _ (eval_callee_global (envM_none mb _ (by decide)) X.locked rfl) rfl
            (.cons _ _ _ _ _ _ _ (EvalExpr.Eaddrof _ _ _ _ (EvalLvalue.Evar_local _ _ _ (envM_get mb)))
              (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m) .nil))))
  apply Deb2026_1965C.wp_of
  -- Curl_netrc_cleanup(&data->state.netrc); return result;
  apply triple_seq_fwd
  · exact call_any_none X.netrc _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (ev_addr_netrc L (hT.get (by tget))) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m) .nil)
  exact ret_result _ _ _ mb (size4 L) _ _ (Integers.Int.repr 0) _ (by tget) rfl (fun hp hH => ⟨rfl, _, _, _, hH⟩)

theorem bindD0 (v1 v2 v3 : Val) : ∃ le, bindParameterTemps f_multi_done.fn_params [v1, v2, v3]
    (createUndefTemps f_multi_done.fn_temps) = some le
    ∧ le.get iD = some v1 ∧ le.get iS = some v2 ∧ le.get iP = some v3 :=
  ⟨_, rfl, rfl, rfl, rfl⟩

/-- P0（D0）: パッチを当てる前の `multi_done` は、`status` が CURLE_OK で、`Curl_req_done` がフィルタに `data` を指し直させるとき、
返る時点で ref が `data` の番地で、0 を返す。`P0_U0` と同じ形。 -/
theorem P0_D0 (ge : CGenv) (hcenv : ge.genv_cenv = prog.prog_comp_env) (c : Ctx)
    (X : XD ge c isZero (reqSpec0 c))
    (prem : Bool) (w0 : Integers.Int) (nu0 lo0 r0 : Val)
    (hw0 : bitOf w0 0 = false) (hnu : IsPtr nu0) (hlo : IsPtr lo0) :
    ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_multi_done)
      (mdSpec c (KD c) (Integers.Int.repr 0) prem w0 nu0 lo0 r0 (PostRefData (KD c) c)) vs := by
  have L : Layout ge.genv_cenv := hcenv ▸ layout_d0
  have LD : LayoutD ge.genv_cenv := hcenv ▸ layoutD_d0
  exact entry ge f_multi_done c (KD c) _ prem w0 nu0 lo0 r0 _ (size4 L) rfl (by decide) (by decide)
    bindD0 (bodyD0 ge L LD c X prem w0 nu0 lo0 r0 hw0 hnu hlo)

end DebTrixie2026_92392C
