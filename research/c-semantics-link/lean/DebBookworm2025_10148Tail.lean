/-
CVE-2025-10148 bookworm: D1・D0 の `ws_packethead` の後半（`memcpy(&out[outi], &ws->ws.mask, 4)` から `return outi` まで）。

D1 では本体の 10〜14 番目の文、D0 では 9〜13 番目の文で、字句が同じ（`DebBookworm2025_10148D0.lean` の `tail_same`、`rfl`）。
ここでは D1 の文について、関数 `f`（戻り値の型が `size_t`）、マスクの4バイト `mb`、事後条件 `Ret` を任意にして1度だけ示す。
D1 は `mb` に `Curl_rand` が書いた `rb`、D0 は入口の `m0` を入れる。
-/
import DebBookworm2025_10148DC
open CC CC.Sep CC.HProp
open DebBookworm2025_10148_d1
open Case5C (RR boolVal_ofBool_tint)
open Case4debC (cast_ptr)
open Deb2026_3805C (call2 set2 heap_eq heap_imp triple_lift once_loop ex_map)
open Deb2025_10148C (AB sp hdS chain mapsto_anyB bytes_anyB sep_imp_l any3 store_any if_val
  skip_to post_to pure_l cell_ld conv1 head_split hn_le call_none_ex)

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

namespace DebBookworm2025_10148C

/-- `memcpy(&out[k], &ws->ws.mask, 4)`: マスクの4バイト `mb` を `out` の `k` から写す。 -/
def cpySpecB (outB : Block) (k : Nat) (wsB : Block) (mb : List MemVal) : FunSpec where
  tyargs := [tptr tvoid, tptr tvoid, tulong]
  tyres := tptr tvoid
  cc := cc_default
  pre := fun vargs hp => (∃ o1 o2, Integers.Ptrofs.unsigned o1 = k ∧ Integers.Ptrofs.unsigned o2 = 1
      ∧ vargs = [.Vptr outB o1, .Vptr wsB o2, .Vlong (Integers.Int64.repr 4)])
    ∧ (AB outB k 4 ∗ mkC wsB mb) hp
  post := fun _ hp => (bytesPtsTo outB .Freeable k mb ∗ mkC wsB mb) hp
  measure := fun _ => 0

/-- `memcpy` の記号・型・仕様。 -/
def ExtCpy (ge : CGenv) : Prop :=
  ∃ b fd, Genv.findSymbol ge.genv_genv _memcpy = some b ∧ FuncPtr ge b fd
    ∧ typeOfFundef fd = .Tfunction [tptr tvoid, tptr tvoid, tulong] (tptr tvoid) cc_default
    ∧ ∀ outB k wsB mb vs, SatisfiesAt ge (FunctionEntry2 ge) fd (cpySpecB outB k wsB mb) vs

/-- マスクを書いたあと（`mask` は `mb`）、`memcpy` の前の所有のうちマスク以外。 -/
abbrev R9 (c : Ctx) : HProp := AB c.outB 0 14 ∗ (AB c.wsB 0 1 ∗ (DCl c ∗ AB c.wsB 8 4))

/-- `memcpy` のあとの所有のうち、ヘッダのマスクの位置とマスク以外。 -/
abbrev K10 (c : Ctx) (k : Nat) : HProp :=
  AB c.outB 0 k ∗ (AB c.outB ((k : Z) + 4) (10 - k) ∗ (AB c.wsB 0 1 ∗ (DCl c ∗ AB c.wsB 8 4)))

macro "acxT" : tactic => `(tactic| (
  (try simp only [DebBookworm2025_10148C.preD, DebBookworm2025_10148C.H5, DebBookworm2025_10148C.DCl,
    DebBookworm2025_10148C.cfC, DebBookworm2025_10148C.mkC, DebBookworm2025_10148C.R9,
    DebBookworm2025_10148C.K10]) <;> ac_rfl))

abbrev L12 (c : Ctx) (k : Nat) : List (Ident × Val) :=
  (_outi, .Vint (Integers.Int.add (Integers.Int.repr k) (Integers.Int.repr 4))) :: Lw c

macro "lmT" : tactic => `(tactic| (
  try dsimp only [DebBookworm2025_10148C.Lk, DebBookworm2025_10148C.Lw, DebBookworm2025_10148C.L6,
    DebBookworm2025_10148C.L12]
  repeat (first | exact List.mem_cons_self .. | apply List.mem_cons_of_mem)))

macro "lfT" : tactic => `(tactic| (
  try dsimp only [DebBookworm2025_10148C.Lk, DebBookworm2025_10148C.Lw, DebBookworm2025_10148C.L6,
    DebBookworm2025_10148C.L12]
  repeat' (first | exact fun _ h => absurd h List.not_mem_nil | refine List.forall_mem_cons.mpr ⟨?_, ?_⟩)
  all_goals (try dsimp only)
  all_goals decide))

macro "lsT" : tactic => `(tactic| (
  try dsimp only [DebBookworm2025_10148C.Lk, DebBookworm2025_10148C.Lw, DebBookworm2025_10148C.L6,
    DebBookworm2025_10148C.L12]
  repeat' (first | exact fun _ h => absurd h List.not_mem_nil | refine List.forall_mem_cons.mpr ⟨?_, ?_⟩)
  all_goals lmT))

theorem lift_k (ge : CGenv) (fe : EntryRel) (f : Function) (P : Nat → Sep.Assn) (s : Stmt) (R : Sep.ExitConds)
    (h : ∀ k, (k = 2 ∨ k = 4 ∨ k = 10) → Triple ge fe f (P k) s R) :
    Triple ge fe f (fun e le hp => ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10) ∧ P k e le hp) s R := by
  intro kk e le hp hf m hd hag ⟨k, hk, hP⟩
  exact h k hk kk e le hp hf m hd hag hP

theorem tail_true {A B K : HProp} {hp : Heap} (h : (A ∗ (B ∗ K)) hp) : (A ∗ (B ∗ (fun _ => True))) hp := by
  obtain ⟨h1, h2, d, e, a, h2'⟩ := h
  obtain ⟨h3, h4, d', e', b, _⟩ := h2'
  exact ⟨h1, h2, d, e, a, h3, h4, d', e', b, trivial⟩

/-- 11 番目の文（D1）。`upload_buffer_size` を読む一時変数は D1 が `t'2`、D0 が `t'1`。 -/
def stmt11 (t2 : Ident) : Stmt :=
  (Stmt.Ssequence
                            (Stmt.Sset t2
                              (Expr.Efield
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                    (Ty.Tstruct _Curl_easy noattr)) _set
                                  (Ty.Tstruct _UserDefined noattr))
                                _upload_buffer_size tuint))
                            (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                                (Expr.Etempvar t2 tuint)
                                                (Expr.Ebinop Binop.Oadd
                                                  (Expr.Etempvar _len tulong)
                                                  (Expr.Econst_int (Integers.Int.repr 10) tint)
                                                  tulong) tint)
                              (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))
                              Stmt.Sskip))

section
variable (ge : CGenv) (f : Function) (c : Ctx) (Ret : Val → HProp) (mb : List MemVal)

/-- `memcpy` の前: ヘッダの長さ `k` と、マスク `mb`。 -/
def T9 : Sep.Assn := fun e le hp => ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10)
  ∧ LocalSt emptyEnv (L6 c k) (mkC c.wsB mb ∗ R9 c) e le hp

/-- `memcpy` のあと: `out[k .. k+4)` とマスクがどちらも `mb`。 -/
def T10 : Sep.Assn := fun e le hp => ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10)
  ∧ LocalSt emptyEnv (L6 c k) ((bytesPtsTo c.outB .Freeable k mb ∗ mkC c.wsB mb) ∗ K10 c k) e le hp

def T12 : Sep.Assn := fun e le hp => ∃ k : Nat, (k = 2 ∨ k = 4 ∨ k = 10)
  ∧ LocalSt emptyEnv (L12 c k) ((bytesPtsTo c.outB .Freeable k mb ∗ mkC c.wsB mb) ∗ K10 c k) e le hp

theorem t10 (hcenv : ge.genv_cenv = prog.prog_comp_env) (X : ExtCpy ge) :
    Triple ge (FunctionEntry2 ge) f (T9 c mb) (hdS (sp 10 BD1)) (RR Ret (T10 c mb)) := by
  obtain ⟨bC, fdC, hsC, hfC, htC, hC⟩ := X
  unf
  refine lift_k ge _ _ _ _ _ (fun k hk => ?_)
  refine post_to ge _ _ _ (Q := fun e le hp => ∃ v, LocalSt emptyEnv (L6 c k)
    ((cpySpecB c.outB k c.wsB mb).post v ∗ K10 c k) e le hp) ?_ (fun e le hp ⟨_, h⟩ => ⟨k, hk, h⟩)
  have hq : mkC c.wsB mb ∗ R9 c = (AB c.outB k 4 ∗ mkC c.wsB mb) ∗ K10 c k := by
    simp only [R9, K10]; rw [head_split c.outB k (hn_le hk)]; acxT
  rw [hq]
  refine call_none_ex ge _ _ (cpySpecB c.outB k c.wsB mb) _ _ _ _ _ _ bC fdC (hC c.outB k c.wsB mb) hfC htC rfl
    (fun _ _ _ => eval_callee_global rfl hsC rfl) (fun le m hT => ?_)
  rcases hk with rfl | rfl | rfl <;>
  · refine ⟨_, EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Ebinop _ _ _ _ _ _ _
        (EvalExpr.Etempvar _ _ _ (hT.get (by lmT))) (EvalExpr.Etempvar _ _ _ (hT.get (by lmT)))
        (semAdd_ptr_int _ _ _ _ _ rfl)) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ _)
      (EvalExprlist.cons _ _ _ _ _ _ _
        (EvalExpr.Eaddrof _ _ _ _ (lv_wsf hcenv (hT.get (by lmT)) off_mask)) (cast_ptr (Or.inl ⟨_, _, rfl⟩) _ _ _)
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl EvalExprlist.nil)), ?_⟩
    exact fun h hh => ⟨⟨_, _, rfl, rfl, rfl⟩, hh⟩

/-- `if(data->set.upload_buffer_size < (len + 10)) return 0;` は、`hub` のもとで抜けない。 -/
theorem t11 (hcenv : ge.genv_cenv = prog.prog_comp_env)
    (hub : Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
      (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))) = false)
    (t2 : Ident) (hf : ∀ k, ∀ q ∈ L6 c k, q.1 ≠ t2) :
    Triple ge (FunctionEntry2 ge) f (T10 c mb) (stmt11 t2) (RR Ret (T10 c mb)) := by
  unfold stmt11
  refine lift_k ge _ _ _ _ _ (fun k hk => ?_)
  have e : (bytesPtsTo c.outB .Freeable k mb ∗ mkC c.wsB mb) ∗ K10 c k = DCl c ∗ (bytesPtsTo c.outB .Freeable k mb
      ∗ mkC c.wsB mb ∗ AB c.outB 0 k ∗ AB c.outB ((k : Z) + 4) (10 - k) ∗ AB c.wsB 0 1 ∗ AB c.wsB 8 4) := by acxT
  refine triple_seq_fwd ge _ _ _ (LocalSt emptyEnv ((t2, .Vint c.ub) :: L6 c k)
    ((bytesPtsTo c.outB .Freeable k mb ∗ mkC c.wsB mb) ∗ K10 c k)) _ _ _ ?_ ?_
  · refine set2 ge _ _ _ _ _ t2 _ _ (hf k) (fun le m hp hT hH hag => ?_)
    refine EvalExpr.Elvalue _ _ _ .Full _
      (lv_fs (lv_fs (lv_data (hT.get (by lmT))) rfl (hcenv ▸ co_easy) (hcenv ▸ off_set)) rfl
        (hcenv ▸ co_ud) (hcenv ▸ off_ub))
      (DerefLoc.value .Mint32 _ rfl ?_)
    show Mem.load .Mint32 m c.dB 8 = _
    rw [e] at hH
    exact ld_ub hH hag
  · refine if_val ge _ _ _ _ _ _ false _ _ _ (Val.ofBool false) (fun le m hp hT _ _ => ?_)
      (fun m => boolVal_ofBool_tint _ m) ?_
    · refine EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by lmT)))
        (EvalExpr.Ebinop _ _ _ _ _ _ (.Vlong (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))))
          (EvalExpr.Etempvar _ _ _ (hT.get (by lmT))) (EvalExpr.Econst_int _ _) rfl) ?_
      show some (Val.ofBool (Integers.Int64.cmpu .Clt (Cop.castIntLong .Unsigned c.ub)
        (Integers.Int64.add c.len (Cop.castIntLong .Signed (Integers.Int.repr 10))))) = _
      rw [hub]
    · exact skip_to ge _ _ _ _ _ (fun e le hp ⟨he, hT, hH⟩ => ⟨k, hk, he, TempsHold_mono (by lsT) hT, hH⟩)

theorem t12 :
    Triple ge (FunctionEntry2 ge) f (T10 c mb) (hdS (sp 12 BD1)) (RR Ret (T12 c mb)) := by
  unf
  refine lift_k ge _ _ _ _ _ (fun k hk => ?_)
  exact post_to ge _ _ _ (triple_set_local ge _ _ _ (L6 c k) (Lw c) _ _outi _
    (.Vint (Integers.Int.add (Integers.Int.repr k) (Integers.Int.repr 4))) (by lsT) (by lfT)
    (fun le m hp hT _ _ => EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (by lmT)))
      (EvalExpr.Econst_int _ _) rfl)) (fun e le hp h => ⟨k, hk, h⟩)

theorem t13 (hcenv : ge.genv_cenv = prog.prog_comp_env) :
    Triple ge (FunctionEntry2 ge) f (T12 c mb) (hdS (sp 13 BD1)) (RR Ret (T12 c mb)) := by
  unf
  refine lift_k ge _ _ _ _ _ (fun k hk => ?_)
  refine post_to ge _ _ _ ?_ (fun e le hp h => ⟨k, hk, h⟩)
  have e : (bytesPtsTo c.outB .Freeable k mb ∗ mkC c.wsB mb) ∗ K10 c k = AB c.wsB 8 4 ∗ (bytesPtsTo c.outB .Freeable k mb
      ∗ mkC c.wsB mb ∗ AB c.outB 0 k ∗ AB c.outB ((k : Z) + 4) (10 - k) ∗ AB c.wsB 0 1 ∗ DCl c) := by acxT
  rw [e]
  exact store_any ge _ _ _ _ _ _ _ .Mint32 c.wsB (wsO 8) 8 rfl rfl rfl
    (fun le m hT => lv_wsf hcenv (hT.get (by lmT)) off_xori)
    (fun le m hT => ⟨_, _, EvalExpr.Econst_int _ _, rfl⟩)

/-- `return outi;`（`outi` は `k + 4`）。 -/
theorem t14 (hfr : f.fn_return = tulong)
    (hR : ∀ (k : Nat) hp, (k = 2 ∨ k = 4 ∨ k = 10) →
      (bytesPtsTo c.outB .Freeable k mb ∗ (mkC c.wsB mb ∗ (fun _ => True))) hp →
      Ret (.Vlong (Integers.Int64.repr ((k : Z) + 4))) hp) :
    Triple ge (FunctionEntry2 ge) f (T12 c mb) (sp 14 BD1) (RR Ret Sep.Assn.no) := by
  unf
  refine lift_k ge _ _ _ _ _ (fun k hk => ?_)
  refine retE ge _ f _ _ _ (.Vint (Integers.Int.add (Integers.Int.repr k) (Integers.Int.repr 4)))
    (.Vlong (Integers.Int64.repr ((k : Z) + 4))) _ _
    (fun le m hT => EvalExpr.Etempvar _ _ _ (hT.get (by lmT))) (fun m => ?_) (fun hp h => ?_)
  · rw [hfr]
    rcases hk with rfl | rfl | rfl <;> rfl
  · rw [sep_assoc_eq] at h
    exact hR k hp hk (tail_true h)

end

end DebBookworm2025_10148C
