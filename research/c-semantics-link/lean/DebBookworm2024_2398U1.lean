/-
CVE-2024-2398 bookworm: 上流の修正後（U1、curl deca803999）の `on_header`。
P1（cases/bookworm/CVE-2024-2398.md）: 打ち切るとき、積んであった文字列をすべて free に渡す。
経路は修正前（U0）と同じで、打ち切りの文だけが違う（`abort1`、`free_push_headers` は `fph_sat` で証明した仕様を使う）。
-/
import DebBookworm2024_2398After
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK assign_cellK
  ev_lit nul)
open DebBookworm2024_2398_u1

set_option maxRecDepth 20000
attribute [local irreducible] CC.identOfString

namespace DebBookworm2024_2398C

set_option maxHeartbeats 20000000 in
set_option hygiene false in
theorem body_u1 (ge : CGenv) (c : Ctx) (bb : Block) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c)
    (P : FphAt ge f_free_push_headers) :
    Triple ge (FunctionEntry2 ge) f_on_header
      (LocalSt (E bb) (l0 c) (preH c (hdU c) ∗ KL bb)) f_on_header.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postFixed c (hdU c) } := by
  have L : Lay ge.genv_cenv (i "h2_stream_ctx") (i "_108") := hc ▸ lay_u1
  have LH : LayH ge.genv_cenv := hc ▸ layh_u1
  obtain ⟨l2, hl2⟩ := X.lit2
  obtain ⟨l4, hl4⟩ := X.lit4
  have hn0 : 0 < c.n := by have := ns.big; omega
  have hn64 : c.n < 18446744073709551616 := by have := ns.fit; omega
  have e0 : (preH c (hdU c) ∗ KL bb) = Hs c (hdU c) (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb := by
    simp only [preH, Hs]; ac_rfl
  rw [e0]
  repeat ystep
  -- nghttp2_session_get_stream_user_data
  apply simple_then
  · exact callR X.get rfl _ _ _ _ _ [.Vptr c.sesB c.sesO, Val.loadResult .Mint32 (.Vint c.sid)] (E_none _ _ (by decide +kernel)) (fun le m hT =>
      EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.sesB c.sesO) (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _
          (EvalExpr.Etempvar _ _ (Val.loadResult .Mint32 (.Vint c.sid)) (hT.get (by xget))) rfl EvalExprlist.nil))
  apply wp_of
  repeat ystep
  -- if(!data_s)
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (Deb2026_8927.notbool_vptr (wvo hH hag (by ymem) (by decide))), bool_ofBool false m⟩
  repeat ystep
  -- H2_STREAM_CTX(data_s): data_s は NULL でない
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), Deb2026_8927.boolVal_vptr (wvo (ch := Mptr) (v := .Vptr c.hB c.hO) hH hag (by ymem) (by decide))⟩
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr c.hB c.hO)
    (fun le m hp hT hH hag => ev_f3z (hT.get (by xget)) L.e_req L.r_p L.p_http rfl
      (ldK (ch := Mptr) (b := c.dB) (o := u c.dO) (v := .Vptr c.hB c.hO) hH hag (by ymem)))) ?_
  refine simple_then (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vint Integers.Int.one)
    (fun le m hp hT hH hag => EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (cast_ptr_bool (wvo (ch := Mptr) (v := .Vptr c.sB c.sO) hH hag (by ymem) (by decide))))) (wp_of ?_)
  -- data_s->req.p.http は NULL でない
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨.Vint Integers.Int.one, EvalExpr.Etempvar _ _ _ (hT.get (by xget)), rfl⟩
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr c.hB c.hO)
    (fun le m hp hT hH hag => ev_f3z (hT.get (by xget)) L.e_req L.r_p L.p_http rfl
      (ldK (ch := Mptr) (b := c.dB) (o := u c.dO) (v := .Vptr c.hB c.hO) hH hag (by ymem)))) ?_
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr c.sB c.sO)
    (fun le m hp hT hH hag => ev_fcz (hT.get (by xget)) LH rfl
      (ldK (ch := Mptr) (b := c.hB) (o := u c.hO) (v := .Vptr c.sB c.sO) hH hag (by ymem)))) ?_
  refine simple_then (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr c.sB c.sO)
    (fun le m hp hT hH hag => EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl)) (wp_of ?_)
  refine simple_then (triple_set_local_fwd ge _ _ _ _ _ _ _ (.Vptr c.sB c.sO)
    (fun le m hp hT hH hag => EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl)) (wp_of ?_)
  repeat ystep
  -- if(!stream)
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (Deb2026_8927.notbool_vptr (wvo hH hag (by ymem) (by decide))), bool_ofBool false m⟩
  repeat ystep
  -- if(frame->hd.type == NGHTTP2_PUSH_PROMISE)
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨Val.ofBool true, EvalExpr.Ebinop _ _ _ _ _ _ _
      (EvalExpr.Etempvar _ _ (Val.loadResult .Mint8unsigned (.Vint (Integers.Int.repr 5))) (hT.get (by xget)))
      (EvalExpr.Econst_int _ _) rfl, bool_ofBool true m⟩
  refine Deb2026_3805C.temps_weak ge _ _ (E bb) _
    [(i "stream", .Vptr c.sB c.sO), (i "data_s", .Vptr c.dB c.dO), (i "name", .Vptr c.nmB c.nmO)] _ _ _
    (by
      intro q hq
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl <;> xget) ?_
  repeat ystep
  -- strcmp(":authority", name)
  apply simple_then
  · exact callR X.cmp rfl _ _ _ _ _ [.Vptr l2 Integers.Ptrofs.zero, .Vptr c.nmB c.nmO] (E_none _ _ (by decide +kernel)) (fun le m hT =>
      EvalExprlist.cons _ _ _ _ _ _ _ (ev_lit (E_none _ _ (by decide +kernel)) hl2) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _
          (EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.nmB c.nmO) (hT.get (by xget))) rfl) rfl
          EvalExprlist.nil))
  apply wp_of
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (notbool_int X.hr m),
      bool_ofBool false m⟩
  repeat ystep
  -- if(!stream->push_headers)
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (Deb2026_8927.notbool_vptr (wv_arr0 hn0 hH hag)), bool_ofBool false m⟩
  repeat ystep
  -- if(push_headers_used == push_headers_alloc)
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (eq_ulong_self _ _ _), bool_ofBool true m⟩
  repeat ystep
  -- if(push_headers_alloc > 1000)
  apply if_T
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (EvalExpr.Econst_int _ _)
      (gt_1000 c.n ns.big hn64 _ _), bool_ofBool true m⟩
  repeat ystep
  -- failf(data_s, "Too many PUSH_PROMISE headers")
  apply simple_then
  · exact callR_none X.fail rfl _ (E bb) _ _ [.Vptr c.dB c.dO, .Vptr l4 Integers.Ptrofs.zero] (E_none _ _ (by decide +kernel)) (fun le m hT =>
      EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (.Vptr c.dB c.dO) (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_lit (E_none _ _ (by decide +kernel)) hl4) rfl EvalExprlist.nil))
  apply wp_of
  exact abort1 ge f_on_header f_free_push_headers _ _ (hdU c) c L X ns P rfl
    (fun vs => fph_sat ge f_free_push_headers _ _ c L X ns (by first | rfl | with_unfolding_all rfl) rfl (by decide +kernel) (by decide +kernel)
      ⟨_, rfl, by
        intro q hq
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
        subst hq
        with_unfolding_all rfl⟩ vs)
    bb _ (by xget) (E_none _ _ (by decide +kernel)) rfl _ (fun _ h => h)

theorem u1_wf : listDisjoint (varNames f_on_header.fn_params) (varNames f_on_header.fn_temps) := by
  decide +kernel

/-- **P1（U1）**: 修正後の `on_header` は、場面 S で -521 を返し、戻ったとき `push_headers` は NULL、`used` は 0、
    `n > 1000` 個の文字列の記録のセルと配列の記録のセルはすべて 0（すべて `free` に渡した）。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c)
    (P : FphAt ge f_free_push_headers) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_on_header) (ohSpec c (hdU c) (postFixed c (hdU c))) vs :=
  entry ge f_on_header c (hdU c) _ rfl (by decide +kernel)
    ⟨_, rfl, by
      intro q hq
      simp only [l0, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl⟩
    u1_wf (by rw [hc]; decide) (fun b => body_u1 ge c b hc ns X P) vs

end DebBookworm2024_2398C
