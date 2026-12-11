/-
CVE-2025-0167 bookworm: 上流の修正後（U1、0e120c5b92）の `parsenetrc`。
P1（cases/bookworm/CVE-2025-0167.md）: 場面 S（中身が `default\n`、`store->loaded` は 1）で 1（見つからない） を返し、`*loginp`・`*passwordp` は NULL。
-/
import DebBookworm2025_0167UC
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (ExtF callX callX_none callR callR_none if_T if_F nop_then ldK wvK assign_cellK nul)
open DebBookworm2025_0167T (loop_unroll brk_then cont_then switch_then)
open DebBookworm2025_0167C (i vi callP ev_byte ev_inc ev_derefp ev_sizeof cast_ptr_bool bv_byte)
open DebBookworm2025_0167_u1

set_option maxRecDepth 20000

namespace DebBookworm2025_0167U

/-- `&token` だけを引数にとる呼び出しの引数。 -/
theorem tok_args {ge : CGenv} {tk sv : Block} {l : List (Ident × Val)} :
    ∀ le m, TempsHold l le → EvalExprlist ge (E tk sv) le m [.Eaddrof (.Evar (i "token") tTok) tDyn] [tDyn]
      [.Vptr tk Integers.Ptrofs.zero] :=
  fun _ _ _ => EvalExprlist.cons _ _ _ _ _ _ _ ev_tok rfl EvalExprlist.nil

set_option maxHeartbeats 400000000 in
set_option hygiene false in
theorem body_u1 (ge : CGenv) (c : Ctx) (tk sv : Block) (hne : tk ≠ sv) (hc : ge.genv_cenv = prog.prog_comp_env)
    (X : XU ge c) :
    Triple ge (FunctionEntry2 ge) f_parsenetrc
      (LocalSt (E tk sv) (l0 c) (preH c ∗ KL tk sv)) f_parsenetrc.fn_body
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := post c 1 } := by
  have L : Lay ge.genv_cenv := hc ▸ lay_u1
  obtain ⟨l4, hl4, hc4⟩ := X.lit4
  obtain ⟨l5, hl5, hc5⟩ := X.lit5
  obtain ⟨l6, hl6, hc6⟩ := X.lit6
  obtain ⟨tb, to, htb⟩ := X.hptr (.Vptr tk Integers.Ptrofs.zero)
  have hloc : ∀ s : String, i s ≠ i "token" → i s ≠ i "s" → (E tk sv).get (i s) = none :=
    fun s h1 h2 => E_none tk sv (i s) h1 h2
  show Triple ge (FunctionEntry2 ge) f_parsenetrc
      (LocalSt (E tk sv) (l0 c) (Cells .Freeable (base c) ∗ KL tk sv)) f_parsenetrc.fn_body _
  repeat zstep
  -- filebuf = &store->filebuf
  apply simple_then (triple_set_local_fwd ge _ _ _ _ _ _ _ _ (fun le m hp hT _ _ => ev_fb L (hT.get (by xget))))
  apply wp_of
  repeat zstep
  -- Curl_dyn_init(&token, MAX_NETRC_TOKEN)
  apply simple_then (callR_none X.init rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ ev_tok rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl EvalExprlist.nil)))
  apply wp_of
  repeat zstep
  -- if(!store->loaded)
  apply simple_then (triple_set_local_fwd ge _ _ _ _ _ _ _ _
    (fun le m hp hT hH hag => ev_ld L _ (hT.get (by xget)) (ldK hH hag (by zmem))))
  apply wp_of
  repeat zstep
  -- netrcbuffer = Curl_dyn_ptr(filebuf)
  apply simple_then (callP X.ptr (fbp c) _ _ _ _ _ [fbp c] (.Vptr c.cB (Integers.Ptrofs.repr 0)) rfl
    (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil)
    (fun _ hh => ⟨rfl, hh⟩) (fun _ _ hh => ⟨hh.1.trans X.hfb, hh.2⟩))
  apply wp_of
  repeat zstep
  -- Curl_dyn_reset(&token)
  apply simple_then (callR_none X.reset rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel)) tok_args)
  apply wp_of
  repeat zstep
  -- Curl_dyn_addn(&token, tok, len)
  apply simple_then (callR X.addn rfl _ _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ ev_tok rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil))))
  apply wp_of
  repeat zstep
  -- tok = Curl_dyn_ptr(&token)
  apply simple_then (callP X.ptr (.Vptr tk Integers.Ptrofs.zero) _ _ _ _ _ _ (.Vptr tb to) rfl
    (hloc _ (by decide +kernel) (by decide +kernel)) tok_args
    (fun _ hh => ⟨rfl, hh⟩) (fun _ _ hh => ⟨hh.1.trans htb, hh.2⟩))
  apply wp_of
  repeat zstep
  -- switch(state): NOTHING
  apply switch_then 0 (fun e le hp m hP _ => ⟨_, EvalExpr.Etempvar _ _ _ (hP.2.1.get (by xget)), rfl⟩)
  repeat zstep
  apply simple_then (call_cmp c X _ _ hc6 _ _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _
      (DebBookworm2023_28319C.ev_lit (hloc _ (by decide +kernel) (by decide +kernel)) hl6) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil)) ⟨_, rfl⟩)
  apply wp_of
  repeat zstep
  apply simple_then (call_cmp c X _ _ hc4 _ _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _
      (DebBookworm2023_28319C.ev_lit (hloc _ (by decide +kernel) (by decide +kernel)) hl4) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil)) ⟨_, rfl⟩)
  apply wp_of
  repeat zstep
  apply simple_then (call_cmp c X _ _ hc5 _ _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _
      (DebBookworm2023_28319C.ev_lit (hloc _ (by decide +kernel) (by decide +kernel)) hl5) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil)) ⟨_, rfl⟩)
  apply wp_of
  repeat zstep
  -- 2つ目の字句の前の Curl_dyn_reset(&token)
  apply simple_then (callR_none X.reset rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel)) tok_args)
  apply wp_of
  repeat zstep
  -- nl = strchr(tok, '\n')
  apply simple_then (callP (α := Unit) X.chr () _ _ _ _ _ [.Vptr c.cB (Integers.Ptrofs.repr 8), vi 10] nul rfl
    (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl EvalExprlist.nil))
    (fun _ hh => ⟨rfl, hh⟩) (fun _ _ hh => hh))
  apply wp_of
  repeat zstep
  -- out: Curl_dyn_free(&token)
  apply simple_then (callR_none X.dfree rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel)) tok_args)
  apply wp_of
  repeat zstep
  -- 修正後: retcode = 1。Curl_dyn_free(filebuf); free(login); free(password);
  apply simple_then (callR_none X.dfree rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil))
  apply wp_of
  repeat zstep
  apply simple_then (callR_none X.free rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil))
  apply wp_of
  repeat zstep
  apply simple_then (callR_none X.free rfl _ _ _ _ _ (hloc _ (by decide +kernel) (by decide +kernel))
    (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by xget))) rfl EvalExprlist.nil))
  apply wp_of
  repeat zstep
  exact ret_u c tk sv hne _ 1 (hc ▸ blocks_E1 tk sv) (by xget) rfl

theorem u1_wf : listDisjoint (varNames f_parsenetrc.fn_params) (varNames f_parsenetrc.fn_temps) := by
  decide +kernel

/-- **P1（U1）**: 修正後の上流の `parsenetrc` は、場面 S（中身が `default\n`、`*loginp` は NULL）で 1（`NETRC_FILE_MISSING`）を返し、戻ったとき `*loginp`・`*passwordp` は NULL のまま。 -/
theorem P1_U1 (ge : CGenv) (c : Ctx) (hc : ge.genv_cenv = prog.prog_comp_env) (X : XU ge c) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f_parsenetrc) (pnSpec c (post c 1)) vs :=
  entry ge f_parsenetrc c _ rfl (by decide +kernel)
    ⟨_, rfl, by
      intro q hq
      simp only [l0, List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl | rfl | rfl | rfl <;> with_unfolding_all rfl⟩
    u1_wf (by rw [hc]; rfl) (by rw [hc]; rfl) (fun tk sv hne => body_u1 ge c tk sv hne hc X) vs

end DebBookworm2025_0167U
