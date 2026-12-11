/-
CVE-2026-92392 trixie: 上流の修正後（U1、curl 8b0744af5b）の `multi_done` の上の P1。
-/
import DebTrixie2026_92392Common
open CC CC.Sep CC.HProp
open DebTrixie2026_92392_u1
open Case4C (IsPtr cast_ptr)
open Case5C (bitOf cast_ofBool_bool)

set_option maxRecDepth 20000

namespace DebTrixie2026_92392C

abbrev tTime : Ty := tptr (Ty.Tstruct (identOfString "curltime") noattr)
abbrev tMulti : Ty := tptr (Ty.Tstruct (identOfString "Curl_multi") noattr)
abbrev tConn : Ty := tptr (Ty.Tstruct (identOfString "connectdata") noattr)
abbrev tNetrc : Ty := tptr (Ty.Tstruct (identOfString "store_netrc") noattr)
abbrev iR : Ident := identOfString "result"
abbrev iC : Ident := identOfString "conn"
abbrev iN : Ident := identOfString "pnow"

/-- 合流点で残す一時変数。 -/
abbrev LC (c : Ctx) (pn : Val) (b : Bool) (res : Integers.Int) : List (Ident × Val) :=
  [(iR, .Vint res), (iD, .Vptr c.dB c.dO), (iC, .Vptr c.cB c.cO), (iN, pn), (iP, Val.ofBool b)]

abbrev tLockedU : Ty := tptr (Ty.Tfunction [tEasy, tConn, tptr tvoid, tTime] tint cc_default)

/-- U（U1・U0）の外部関数の仮定。`Qi` は int を返す3つの関数の戻り値、`Req` は `Curl_req_done` の仕様。 -/
structure XU (ge : CGenv) (c : Ctx) (Qi : Val → Prop) (Req : FunSpec) where
  now : Ext ge (identOfString "Curl_pgrs_now") (anySpec [tEasy] tTime IsPtr)
  rsa : Ext ge (identOfString "Curl_resolv_shutdown_all") (anySpec [tEasy] tvoid anyV)
  free : Ext ge (identOfString "free") (anySpec [tptr tvoid] tvoid anyV)
  pgrs : Ext ge (identOfString "Curl_pgrsDone") (anySpec [tEasy, tTime] tint Qi)
  xwd : Ext ge (identOfString "Curl_xfer_write_done") (anySpec [tEasy, tbool] tint Qi)
  fatal : Ext ge (identOfString "Curl_1st_fatal") (anySpec [tint, tint] tint Qi)
  ev : Ext ge (identOfString "Curl_conn_ev_data_done") (evSpec c)
  sched : Ext ge (identOfString "multi_schedule_pending") (anySpec [tMulti] tvoid anyV)
  req : Ext ge (identOfString "Curl_req_done") Req
  detach : Ext ge (identOfString "Curl_detach_connection") (anySpec [tEasy] tvoid anyV)
  prune : Ext ge (identOfString "Curl_dnscache_prune") (anySpec [tEasy, tTime] tvoid anyV)
  memset : ∀ mb, Ext ge (identOfString "memset") (memsetSpec mb)
  cpool : ∀ mb, Ext ge (identOfString "Curl_cpool_return") (cpoolSpec [tEasy, tConn, tLockedU, tptr tvoid, tTime] mb)
  netrc : Ext ge (identOfString "Curl_netrc_cleanup") (anySpec [tNetrc] tvoid anyV)
  lockedB : Block
  locked : Genv.findSymbol ge.genv_genv (identOfString "multi_done_locked") = some lockedB

set_option maxHeartbeats 4000000 in
theorem bodyU1 (ge : CGenv) (L : Layout ge.genv_cenv) (LU : LayoutU ge.genv_cenv) (c : Ctx) (X : XU ge c anyInt (reqSpec1 c))
    (status : Integers.Int) (prem : Bool) (w0 : Integers.Int) (nu0 lo0 r0 : Val)
    (hw0 : bitOf w0 0 = false) (hnu : IsPtr nu0) (hlo : IsPtr lo0) (mb : Block) :
    Triple ge (FunctionEntry2 ge) f_multi_done
      (LocalSt (envM mb) (L0 c status prem) (HS (KU c) c w0 nu0 lo0 r0 ∗ mdAny mb))
      f_multi_done.fn_body (Case5C.RR (PostRef0 (KU c) c) Sep.Assn.no) := by
  have pD : IsPtr (.Vptr c.dB c.dO) := Or.inl ⟨_, _, rfl⟩
  have pN : IsPtr nullV := Or.inr ⟨_, rfl⟩
  conv => arg 5; dsimp only [f_multi_done]
  -- conn = data->conn;
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_dfld L (hT.get (by tget)) L.off_conn rfl (HS_loads hnu hlo hH hag).1.conn
  -- pnow = Curl_pgrs_now(data);
  apply Deb2026_1965C.seq_cps
  apply seq_exq
  · exact call_any_some X.now _ _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m) .nil)
  intro pn hpn
  apply Deb2026_1965C.simple_then
  · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun le m hp hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get (by tget)))
  apply Deb2026_1965C.wp_of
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
  -- data->state.done = TRUE;
  apply triple_seq_fwd
  · exact assign_done L _ _ _ _ _ _ _ _ (by tget)
  -- Curl_resolv_shutdown_all(data);
  apply triple_seq_fwd
  · exact call_any_none X.rsa _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m) .nil)
  -- curlx_safefree(data->req.newurl); curlx_safefree(data->req.location);
  apply triple_seq_fwd
  · exact safefree_new L X.free _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ hnu hlo _ (by decide) (by tget)
  apply triple_seq_fwd
  · exact safefree_loc L X.free _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ pN hlo _ (by decide) (by tget)
  -- switch(status)
  apply seq_exq (Q := fun _ => True)
  · refine only_mono (switch_prem _ _ _ _ _ _ status prem (by tget) (by tget)) ?_
    intro e le hp ⟨b, h⟩
    exact ⟨b, trivial, h⟩
  intro pm _
  -- if(conn && conn->scheme->run->done && ...) result = ...; else result = status;
  apply Deb2026_1965C.seq_cps
  apply Deb2026_1965C.seq_cps
  apply Deb2026_1965C.seq_cps
  apply triple_if_local _ _ _ _ _ _ _ true
  · intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), boolVal_vptr _ (KU_loads hK hagk).conn⟩
  obtain ⟨co1, hco1, hf1⟩ := LU.conn
  obtain ⟨co2, hco2, hf2⟩ := LU.scheme
  obtain ⟨co3, hco3, hf3⟩ := LU.proto
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ev_pfld0 (hT.get (by tget)) hco1 hf1 rfl (KU_loads hK hagk).scheme
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ev_pfld0 (hT.get (by tget)) hco2 hf2 rfl (KU_loads hK hagk).run
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ev_pfld0 (hT.get (by tget)) hco3 hf3 rfl (KU_loads hK hagk).done
  apply Deb2026_1965C.simple_then
  · apply triple_set_local_fwd (v := Val.ofBool false)
    intro le m hp hT hH hag
    exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) rfl
  apply Deb2026_1965C.wp_of
  apply triple_if_local _ _ _ _ _ _ _ false
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), Case5C.boolVal_ofBool_tint false m⟩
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
  refine pre_mono (P := LocalSt (envM mb) (LC c pn pm status)
    (HS (KU c) c (setBit0 w0 (Integers.Int.repr 1)) nullV nullV r0 ∗ mdAny mb)) ?_ ?_
  rotate_left
  · intro e le hp ⟨he, hT, hH⟩
    exact ⟨he, by thold, hH⟩
  -- if(data->mstate > MSTATE_CONNECTING && result != CURLE_ABORTED_BY_CALLBACK) { ... }
  apply seq_exq (Q := fun _ => True) (A := fun res => LocalSt (envM mb) (LC c pn pm res)
    (HS (KU c) c (setBit0 w0 (Integers.Int.repr 1)) nullV nullV r0 ∗ mdAny mb))
  · apply Deb2026_1965C.seq_cps
    apply triple_seq_fwd
    · apply triple_set_local_fwd
      intro le m hp hT hH hag
      exact ev_dfld L (hT.get (by tget)) L.off_mstate rfl (HS_loads pN pN hH hag).1.ms
    rcases hgt : Integers.Int.cmp .Cgt c.ms (Integers.Int.repr 5) with _ | _
    · apply triple_if_local _ _ _ _ _ _ _ false
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget)))
          (EvalExpr.Econst_int _ _) rfl,
          (Case5C.boolVal_ofBool_tint _ m).trans (congrArg some ((rfl : _ = Integers.Int.cmp .Cgt c.ms _).trans hgt))⟩
      apply Deb2026_1965C.simple_then
      · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)
      apply Deb2026_1965C.wp_of
      apply triple_if_local _ _ _ _ _ _ _ false
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), rfl⟩
      apply Deb2026_1965C.skip_then
      intro e le hp ⟨he, hT, hH⟩
      exact ⟨status, trivial, he, by thold, hH⟩
    · apply triple_if_local _ _ _ _ _ _ _ true
      · intro le m hp hT hH hag
        exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget)))
          (EvalExpr.Econst_int _ _) rfl,
          (Case5C.boolVal_ofBool_tint _ m).trans (congrArg some ((rfl : _ = Integers.Int.cmp .Cgt c.ms _).trans hgt))⟩
      rcases h42 : Integers.Int.cmp .Cne status (Integers.Int.repr 42) with _ | _
      · apply Deb2026_1965C.simple_then
        · apply triple_set_local_fwd (v := Val.ofBool false)
          intro le m hp hT hH hag
          have e1 : Cop.semBinaryOperation ge.genv_cenv .One (.Vint status) tint (.Vint (Integers.Int.repr 42)) tint m
              = some (Val.ofBool (Integers.Int.cmp .Cne status (Integers.Int.repr 42))) := rfl
          rw [h42] at e1
          exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint status) (hT.get (by tget)))
            (EvalExpr.Econst_int _ _) e1) rfl
        apply Deb2026_1965C.wp_of
        apply triple_if_local _ _ _ _ _ _ _ false
        · intro le m hp hT hH hag
          exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), Case5C.boolVal_ofBool_tint false m⟩
        apply Deb2026_1965C.skip_then
        intro e le hp ⟨he, hT, hH⟩
        exact ⟨status, trivial, he, by thold, hH⟩
      · apply Deb2026_1965C.simple_then
        · apply triple_set_local_fwd (v := Val.ofBool true)
          intro le m hp hT hH hag
          have e1 : Cop.semBinaryOperation ge.genv_cenv .One (.Vint status) tint (.Vint (Integers.Int.repr 42)) tint m
              = some (Val.ofBool (Integers.Int.cmp .Cne status (Integers.Int.repr 42))) := rfl
          rw [h42] at e1
          exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint status) (hT.get (by tget)))
            (EvalExpr.Econst_int _ _) e1) rfl
        apply Deb2026_1965C.wp_of
        apply triple_if_local _ _ _ _ _ _ _ true
        · intro le m hp hT hH hag
          exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), Case5C.boolVal_ofBool_tint true m⟩
        -- rc = Curl_pgrsDone(data, pnow); if(!result && rc) result = CURLE_ABORTED_BY_CALLBACK;
        apply Deb2026_1965C.seq_cps
        apply seq_exq
        · exact call_any_some X.pgrs _ _ _ (envM_none mb _ (by decide)) _ _ _
            (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
              (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr hpn _ _ m) .nil))
        rintro _ ⟨rc, rfl⟩
        apply Deb2026_1965C.simple_then
        · apply triple_set_local_fwd
          intro le m hp hT hH hag
          exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
        apply Deb2026_1965C.wp_of
        apply Deb2026_1965C.seq_cps
        rcases hz : Integers.Int.eq status Integers.Int.zero with _ | _
        · apply triple_if_local _ _ _ _ _ _ _ false
          · intro le m hp hT hH hag
            have e1 : Cop.semUnaryOperation .Onotbool (.Vint status) tint m
                = some (Val.ofBool (!!Integers.Int.eq status Integers.Int.zero)) := rfl
            rw [hz] at e1
            exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint status) (hT.get (by tget))) e1,
              Case5C.boolVal_ofBool_tint false m⟩
          apply Deb2026_1965C.simple_then
          · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)
          apply Deb2026_1965C.wp_of
          apply triple_if_local _ _ _ _ _ _ _ false
          · intro le m hp hT hH hag
            exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), rfl⟩
          apply Deb2026_1965C.skip_then
          intro e le hp ⟨he, hT, hH⟩
          exact ⟨status, trivial, he, by thold, hH⟩
        · apply triple_if_local _ _ _ _ _ _ _ true
          · intro le m hp hT hH hag
            have e1 : Cop.semUnaryOperation .Onotbool (.Vint status) tint m
                = some (Val.ofBool (!!Integers.Int.eq status Integers.Int.zero)) := rfl
            rw [hz] at e1
            exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint status) (hT.get (by tget))) e1,
              Case5C.boolVal_ofBool_tint true m⟩
          rcases hr : Integers.Int.eq rc Integers.Int.zero with _ | _
          · apply Deb2026_1965C.simple_then
            · apply triple_set_local_fwd (v := Val.ofBool true)
              intro le m hp hT hH hag
              exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint rc) (hT.get (by tget)))
                ((Case5C.cast_int_bool rc m).trans (by rw [hr]; rfl))
            apply Deb2026_1965C.wp_of
            apply triple_if_local _ _ _ _ _ _ _ true
            · intro le m hp hT hH hag
              exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), Case5C.boolVal_ofBool_tint true m⟩
            apply Deb2026_1965C.simple_then
            · exact triple_set_local_fwd _ _ _ _ _ _ _ _ _ (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)
            intro e le hp ⟨he, hT, hH⟩
            exact ⟨Integers.Int.repr 42, trivial, he, by thold, hH⟩
          · apply Deb2026_1965C.simple_then
            · apply triple_set_local_fwd (v := Val.ofBool false)
              intro le m hp hT hH hag
              exact EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint rc) (hT.get (by tget)))
                ((Case5C.cast_int_bool rc m).trans (by rw [hr]; rfl))
            apply Deb2026_1965C.wp_of
            apply triple_if_local _ _ _ _ _ _ _ false
            · intro le m hp hT hH hag
              exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), Case5C.boolVal_ofBool_tint false m⟩
            apply Deb2026_1965C.skip_then
            intro e le hp ⟨he, hT, hH⟩
            exact ⟨status, trivial, he, by thold, hH⟩
  intro res _
  -- result = Curl_1st_fatal(result, Curl_xfer_write_done(data, premature));
  apply Deb2026_1965C.seq_cps
  apply Deb2026_1965C.seq_cps
  apply seq_exq
  · exact call_any_some X.xwd _ _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (Val.ofBool pm) (hT.get (by tget))) (cast_ofBool_bool pm m) .nil))
  rintro _ ⟨n8, rfl⟩
  apply Deb2026_1965C.simple_then
  · exact call_any_some X.fatal _ _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint res) (hT.get (by tget))) rfl
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint n8) (hT.get (by tget))) rfl .nil))
  rintro e le hp ⟨_, ⟨n9, rfl⟩, hA⟩
  refine Deb2026_1965C.wp_of ?_ e le hp hA
  apply Deb2026_1965C.simple_then
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
  apply Deb2026_1965C.wp_of
  -- if(!result) result = Curl_req_done(&data->req, data, premature);
  apply seq_exq (Q := fun _ => True) (A := fun (x : Integers.Int × Val) => LocalSt (envM mb) (LC c pn pm x.1)
    (HS (KU c) c (setBit0 w0 (Integers.Int.repr 1)) nullV nullV x.2 ∗ mdAny mb))
  · rcases hz : Integers.Int.eq n9 Integers.Int.zero with _ | _
    · apply triple_if_local _ _ _ _ _ _ _ false
      · intro le m hp hT hH hag
        have e1 : Cop.semUnaryOperation .Onotbool (.Vint n9) tint m
            = some (Val.ofBool (!!Integers.Int.eq n9 Integers.Int.zero)) := rfl
        rw [hz] at e1
        exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint n9) (hT.get (by tget))) e1,
          Case5C.boolVal_ofBool_tint false m⟩
      apply Deb2026_1965C.skip_then
      intro e le hp ⟨he, hT, hH⟩
      exact ⟨(n9, r0), trivial, he, by thold, hH⟩
    · apply triple_if_local _ _ _ _ _ _ _ true
      · intro le m hp hT hH hag
        have e1 : Cop.semUnaryOperation .Onotbool (.Vint n9) tint m
            = some (Val.ofBool (!!Integers.Int.eq n9 Integers.Int.zero)) := rfl
        rw [hz] at e1
        exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vint n9) (hT.get (by tget))) e1,
          Case5C.boolVal_ofBool_tint true m⟩
      apply seq_exq
      · exact call_req1 X.req _ _ _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ _
          (fun le m hT => .cons _ _ _ _ _ _ _ (ev_addr_req L (hT.get (by tget))) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
            (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
              (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (Val.ofBool pm) (hT.get (by tget))) (cast_ofBool_bool pm m) .nil)))
      rintro _ ⟨n10, rfl⟩
      apply Sep.triple_exists
      intro r'
      apply Deb2026_1965C.simple_then
      · apply triple_set_local_fwd
        intro le m hp hT hH hag
        exact EvalExpr.Etempvar _ _ _ (hT.get (by tget))
      intro e le hp ⟨he, hT, hH⟩
      exact ⟨(n10, r'), trivial, he, by thold, hH⟩
  rintro ⟨res2, r2⟩ _
  -- if(conn) { Curl_conn_ev_data_done(data, premature); ... }
  apply Deb2026_1965C.seq_cps
  apply triple_if_local _ _ _ _ _ _ _ true
  · intro le m hp hT hH hag
    obtain ⟨_, hk, hK, hagk⟩ := HS_loads pN pN hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), boolVal_vptr _ (KU_loads hK hagk).conn⟩
  apply triple_seq_fwd
  · exact call_ev X.ev _ _ (envM_none mb _ (by decide)) _ _ _ _ _ _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (Val.ofBool pm) (hT.get (by tget))) (cast_ofBool_bool pm m) .nil))
  apply triple_seq_fwd
  · exact call_any_none X.detach _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m) .nil)
  apply triple_seq_fwd
  · exact call_any_none X.prune _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr hpn _ _ m) .nil))
  apply triple_seq_fwd
  · exact call_memset (X.memset mb) _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Eaddrof _ _ _ _ (EvalLvalue.Evar_local _ _ _ (envM_get mb)))
        (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl
          (.cons _ _ _ _ _ _ _ (EvalExpr.Esizeof _ _) rfl .nil)))
  apply triple_seq_fwd
  · exact assign_prem L _ mb (envM_get mb) _ _ _ pm (by tget)
  apply triple_seq_fwd
  · exact call_cpool (X.cpool mb) _ _ (envM_none mb _ (by decide)) _ _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr pD _ _ m)
        (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.cB c.cO) (hT.get (by tget))) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
          (.cons _ _ _ _ _ _ _ (eval_callee_global (envM_none mb _ (by decide)) X.locked rfl) rfl
            (.cons _ _ _ _ _ _ _ (EvalExpr.Eaddrof _ _ _ _ (EvalLvalue.Evar_local _ _ _ (envM_get mb)))
              (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m)
              (.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by tget))) (cast_ptr hpn _ _ m) .nil)))))
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_dfld L (hT.get (by tget)) L.off_multi rfl (HS_loads pN pN hH hag).1.multi
  apply triple_if_local _ _ _ _ _ _ _ true
  · intro le m hp hT hH hag
    have hv := (HS_loads pN pN hH hag).1.muv
    rw [add0] at hv
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by tget)), boolVal_vptr _ hv⟩
  apply triple_seq_fwd
  · apply triple_set_local_fwd
    intro le m hp hT hH hag
    exact ev_dfld L (hT.get (by tget)) L.off_multi rfl (HS_loads pN pN hH hag).1.multi
  apply Deb2026_1965C.simple_then
  · exact call_any_none X.sched _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.muB c.muO) (hT.get (by tget)))
        (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m) .nil)
  apply Deb2026_1965C.wp_of
  -- Curl_netrc_cleanup(&data->state.netrc); return result;
  apply triple_seq_fwd
  · exact call_any_none X.netrc _ _ (envM_none mb _ (by decide)) _ _ _
      (fun le m hT => .cons _ _ _ _ _ _ _ (ev_addr_netrc L (hT.get (by tget))) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ m) .nil)
  exact ret_result _ _ _ mb (size4 L) _ _ res2 _ (by tget) rfl (fun hp hH => ⟨⟨res2, rfl⟩, _, _, _, hH⟩)

theorem bindU1 (v1 v2 v3 : Val) : ∃ le, bindParameterTemps f_multi_done.fn_params [v1, v2, v3]
    (createUndefTemps f_multi_done.fn_temps) = some le
    ∧ le.get iD = some v1 ∧ le.get iS = some v2 ∧ le.get iP = some v3 :=
  ⟨_, rfl, rfl, rfl, rfl⟩

/-- P1（U1）: 修正後の `multi_done` は、場面の任意の入力で返り、そのとき ref は NULL（フィルタは `data` を指していない）。 -/
theorem P1_U1 (ge : CGenv) (hcenv : ge.genv_cenv = prog.prog_comp_env) (c : Ctx)
    (X : XU ge c anyInt (reqSpec1 c))
    (status : Integers.Int) (prem : Bool) (w0 : Integers.Int) (nu0 lo0 r0 : Val)
    (hw0 : bitOf w0 0 = false) (hnu : IsPtr nu0) (hlo : IsPtr lo0) :
    ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_multi_done)
      (mdSpec c (KU c) status prem w0 nu0 lo0 r0 (PostRef0 (KU c) c)) vs := by
  have L : Layout ge.genv_cenv := hcenv ▸ layout_u1
  have LU : LayoutU ge.genv_cenv := hcenv ▸ layoutU_u1
  exact entry ge f_multi_done c (KU c) status prem w0 nu0 lo0 r0 _ (size4 L) rfl (by decide) (by decide)
    bindU1 (bodyU1 ge L LU c X status prem w0 nu0 lo0 r0 hw0 hnu hlo)

end DebTrixie2026_92392C
