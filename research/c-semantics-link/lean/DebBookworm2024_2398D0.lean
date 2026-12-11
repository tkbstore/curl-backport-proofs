/-
CVE-2024-2398 bookworm: Debian の修正前（D0、curl-7_88_1 に series をこのパッチの直前まで）の `on_header`。
P0（cases/bookworm/CVE-2024-2398.md）: 打ち切るとき配列だけを free に渡し、文字列はどれも渡さない。
-/
import DebBookworm2024_2398Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK assign_cellK
  ev_lit nul)
open DebBookworm2024_2398_d0

set_option maxRecDepth 20000

namespace DebBookworm2024_2398C

set_option hygiene false in
/-- 修正前の打ち切り（`failf` の後の `Curl_safefree(stream->push_headers); return -521;`）。 -/
theorem abort0 (ge : CGenv) (f : Function) (sid pid t : Ident) (hd : List Cell) (c : Ctx) (L : Lay ge.genv_cenv sid pid)
    (X : XS ge c) (bb : Block) (l : List (Ident × Val)) (hs : (i "stream", .Vptr c.sB c.sO) ∈ l) (htn : i "stream" ≠ t)
    (hloc : (E bb).get (i "Curl_cfree") = none) (hfr : f.fn_return = tint) (R : Sep.ExitConds)
    (hR : ∀ hp, postLeak c hd ret521 hp → R.ret ret521 hp) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l (Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb))
      (.Ssequence
        (.Sloop
          (.Ssequence
            (.Ssequence
              (.Sset t (.Efield (.Ederef (.Etempvar (i "stream") (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr))
                (i "push_headers") (tptr (tptr tschar))))
              (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar t (tptr (tptr tschar))]))
            (.Sassign (.Efield (.Ederef (.Etempvar (i "stream") (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr))
                (i "push_headers") (tptr (tptr tschar)))
              (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid))))
          .Sbreak)
        (.Sreturn (some (.Eunop .Oneg (.Econst_int (Integers.Int.repr 521) tint) tint)))) R := by
  let Rest : HProp := Cells .Freeable ((List.range c.n).map (fun k => mk c (c.p k) one))
  let l1 := setLocal l t (aptr c)
  -- stream->push_headers を読む
  have s1 : Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l (Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb))
      (.Sset t (.Efield (.Ederef (.Etempvar (i "stream") (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr))
        (i "push_headers") (tptr (tptr tschar))))
      (.only (LocalSt (E bb) l1 (Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb))) :=
    triple_set_local_fwd ge _ _ _ _ _ _ _ (aptr c)
      (fun le m hp hT hH hag => ev_f1z (hT.get hs) L.s_ph rfl (by
        unfold Hs at hH
        exact ldK hH hag (List.mem_append_right _ List.mem_cons_self)))
  -- free(A): 配列の記録のセルに 0
  let K1 : HProp := Cells .Freeable (base c hd (aptr c) (vn c.n) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗ (Rest ∗ KL bb))
  have e1 : Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb = (cellP .Freeable (mk c c.aB one) ∗ K1) := by
    simp only [Hs, K1, Rest, marks_split]; ac_rfl
  have s2 : Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l1 (Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb))
      (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar t (tptr (tptr tschar))])
      (.only (LocalSt (E bb) l1 (cellP .Freeable (mk c c.aB zero) ∗ K1))) := by
    rw [e1]
    exact callX_none X.free c.aB rfl _ (E bb) l1 _ K1 _ [aptr c] rfl hloc
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil)
      (fun h hh => ⟨rfl, _, hh⟩) (fun _ h hh => hh)
  -- stream->push_headers = NULL
  let K2 : HProp := cellP .Freeable (mk c c.aB zero) ∗ (Cells .Freeable (arr c) ∗ (Rest ∗ KL bb))
  have s3 : Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l1 (cellP .Freeable (mk c c.aB zero) ∗ K1))
      (.Sassign (.Efield (.Ederef (.Etempvar (i "stream") (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr))
          (i "push_headers") (tptr (tptr tschar)))
        (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
      (.only (LocalSt (E bb) l1 (Cells .Freeable (base c hd nul (vn c.n) (vn c.n)) ∗ K2))) := by
    have e2 : (cellP .Freeable (mk c c.aB zero) ∗ K1) = (Cells .Freeable (base c hd (aptr c) (vn c.n) (vn c.n)) ∗ K2) := by
      simp only [K1, K2]; ac_rfl
    rw [e2]
    obtain ⟨co, hco, hf⟩ := L.s_ph
    exact assign_cellK ge _ _ (E bb) l1 K2 _ _ (frCells c ++ hd) _ _ _ _ _ nul rfl rfl rfl
      (by rw [ptrofs_add_zero]; unfold u; rfl)
      (fun le m hT => Deb2026_8927.lv_f1 (hT.get (CC.Sep.mem_setLocal_of_mem' hs htn)) hco hf)
      (fun le m hT => ⟨_, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl, rfl⟩)
  have body : Triple ge (FunctionEntry2 ge) f
      (LocalSt (E bb) l (Hs c hd (aptr c) (vn c.n) (vn c.n) (fun _ => one) one bb))
      (.Ssequence
        (.Ssequence
          (.Sset t (.Efield (.Ederef (.Etempvar (i "stream") (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr))
            (i "push_headers") (tptr (tptr tschar))))
          (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar t (tptr (tptr tschar))]))
        (.Sassign (.Efield (.Ederef (.Etempvar (i "stream") (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr))
            (i "push_headers") (tptr (tptr tschar)))
          (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid))))
      (.only (LocalSt (E bb) l1 (Cells .Freeable (base c hd nul (vn c.n) (vn c.n)) ∗ K2))) :=
    triple_seq_fwd ge _ _ _ _ _ _ _ (triple_seq_fwd ge _ _ _ _ _ _ _ s1 s2) s3
  refine seq_cps (simple_then (Deb2026_8927.triple_once ge _ _ _ _ _ body) (wp_of ?_))
  refine Deb2026_3805C.heap_imp ge _ _ (E bb) l1 _
    ((Cells .Freeable (base c hd nul (vn c.n) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗
      Cells .Freeable (marks c (fun _ => one) zero))) ∗ KL bb) _ _ ?_
    (retNeg bb l1 _ (Integers.Int.repr 521) R (fun _ => by rw [hfr]; rfl) (fun hp hh => hR hp ⟨rfl, hh⟩))
  intro hp hh
  have e3 : (Cells .Freeable (base c hd nul (vn c.n) (vn c.n)) ∗ K2) =
      ((Cells .Freeable (base c hd nul (vn c.n) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗
        Cells .Freeable (marks c (fun _ => one) zero))) ∗ KL bb) := by
    simp only [K2, Rest, marks_split]; ac_rfl
  rw [← e3]; exact hh

set_option maxHeartbeats 40000000 in
set_option hygiene false in
theorem body_d0 (ge : CGenv) (c : Ctx) (bb : Block) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c) :
    Triple ge (FunctionEntry2 ge) f_on_header
      (LocalSt (E bb) (l0 c) (preH c (hdD c) ∗ KL bb)) f_on_header.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := postLeak c (hdD c) } := by
  have L : Lay ge.genv_cenv (i "HTTP") (i "_107") := hc ▸ lay_d0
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
  exact abort0 ge f_on_header _ _ _ (hdD c) c L X bb _ (by xget) (by decide) rfl rfl _ (fun _ h => h)

theorem d0_wf : listDisjoint (varNames f_on_header.fn_params) (varNames f_on_header.fn_temps) := by
  decide +kernel

/-- **P0（D0）**: 修正前の Debian の `on_header` は、場面 S で -521 を返し、戻ったとき `push_headers` は NULL、
    配列の記録のセルは 0（`free` に渡した）、`n > 1000` 個の文字列の記録のセルはすべて 1 のまま（どれも `free` に渡していない）。 -/
theorem P0_D0 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (ns : NS c) (X : XS ge c)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_on_header) (ohSpec c (hdD c) (postLeak c (hdD c))) vs :=
  entry ge f_on_header c (hdD c) _ rfl (by decide +kernel)
    ⟨_, rfl, by
      intro q hq
      simp only [l0, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl⟩
    d0_wf (by rw [hc]; decide) (fun b => body_d0 ge c b hc ns X) vs

end DebBookworm2024_2398C
