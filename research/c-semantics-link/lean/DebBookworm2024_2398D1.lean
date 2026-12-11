/-
CVE-2024-2398 bookworm: Debian の修正後（D1、curl-7_88_1 に series をこのパッチまで）の `on_header`。
P1（cases/bookworm/CVE-2024-2398.md）: 打ち切るとき、積んであった文字列をすべて free に渡す。
経路は修正前（D0）と同じで、打ち切りの文だけが違う（`abort1`、`free_push_headers` は `fph_sat` で証明した仕様を使う）。
-/
import DebBookworm2024_2398After
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK assign_cellK
  ev_lit nul)
open DebBookworm2024_2398_d1

set_option maxRecDepth 20000

namespace DebBookworm2024_2398C

set_option maxHeartbeats 40000000 in
set_option hygiene false in
theorem body_d1 (ge : CGenv) (c : Ctx) (bb : Block) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c)
    (P : FphAt ge f_free_push_headers) :
    Triple ge (FunctionEntry2 ge) f_on_header
      (LocalSt (E bb) (l0 c) (preH c (hdD c) ∗ KL bb)) f_on_header.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postFixed c (hdD c) } := by
  have L : Lay ge.genv_cenv (i "HTTP") (i "_107") := hc ▸ lay_d1
  obtain ⟨l2, hl2⟩ := X.lit2
  obtain ⟨l4, hl4⟩ := X.lit4
  have hn0 : 0 < c.n := by have := ns.big; omega
  have hn64 : c.n < 18446744073709551616 := by have := ns.fit; omega
  have e0 : (preH c (hdD c) ∗ KL bb) = Hs c (hdD c) (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb := by
    simp only [preH, Hs]; ac_rfl
  rw [e0]
  repeat ystep
  -- nghttp2_session_get_stream_user_data
  apply simple_then
  · exact callR X.get rfl _ _ _ _ _ _ rfl (fun le m hT =>
      EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil))
  apply wp_of
  repeat ystep
  -- if(!data_s)
  apply if_F
  · intro le m hp hT hH hag
    exact ⟨_, EvalExpr.Eunop _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget)))
      (Deb2026_8927.notbool_vptr (wvo hH hag (by ymem) (by decide))), bool_ofBool false m⟩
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
    exact ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) (EvalExpr.Econst_int _ _)
      rfl, bool_ofBool true m⟩
  repeat ystep
  -- strcmp(":authority", name)
  apply simple_then
  · exact callR X.cmp rfl _ _ _ _ _ [.Vptr l2 Integers.Ptrofs.zero, .Vptr c.nmB c.nmO] rfl (fun le m hT =>
      EvalExprlist.cons _ _ _ _ _ _ _ (ev_lit rfl hl2) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _
          (EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl) rfl EvalExprlist.nil))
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
  · exact callR_none X.fail rfl _ (E bb) _ _ [.Vptr c.dB c.dO, .Vptr l4 Integers.Ptrofs.zero] rfl (fun le m hT =>
      EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_lit rfl hl4) rfl EvalExprlist.nil))
  apply wp_of
  exact abort1 ge f_on_header f_free_push_headers _ _ (hdD c) c L X ns P rfl
    (fun vs => fph_sat ge f_free_push_headers _ _ c L X ns (by first | rfl | with_unfolding_all rfl) rfl (by decide +kernel) (by decide +kernel)
      ⟨_, rfl, by
        intro q hq
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
        subst hq
        with_unfolding_all rfl⟩ vs)
    bb _ (by xget) (E_none _ _ (by decide +kernel)) rfl _ (fun _ h => h)

theorem d1_wf : listDisjoint (varNames f_on_header.fn_params) (varNames f_on_header.fn_temps) := by
  decide +kernel

/-- **P1（D1）**: 修正後の `on_header` は、場面 S で -521 を返し、戻ったとき `push_headers` は NULL、`used` は 0、
    `n > 1000` 個の文字列の記録のセルと配列の記録のセルはすべて 0（すべて `free` に渡した）。 -/
theorem P1_D1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c)
    (P : FphAt ge f_free_push_headers) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_on_header) (ohSpec c (hdD c) (postFixed c (hdD c))) vs :=
  entry ge f_on_header c (hdD c) _ rfl (by decide +kernel)
    ⟨_, rfl, by
      intro q hq
      simp only [l0, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl⟩
    d1_wf (by rw [hc]; decide) (fun b => body_d1 ge c b hc ns X P) vs

end DebBookworm2024_2398C
