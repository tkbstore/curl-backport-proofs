/-
CVE-2024-2398 bookworm: 修正後（U1・D1）の `free_push_headers` の仕様と証明。
本体は U1 と D1 で同じ形（stream の構造体の名前 `sid` だけが違う）なので、`fphBody sid` として述べ、
U1・D1 のファイルで `f_free_push_headers.fn_body = fphBody _` を `rfl` で確かめる。

性質: 入口で `push_headers = A`・`used = n` なら、`k < n` の各 `A[k]` を `free` に渡し（記録のセルが 0）、
配列 A も `free` に渡し、`push_headers = NULL`・`used = 0` にして戻る。
-/
import DebBookworm2024_2398Common
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_middle cells_load)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open DebBookworm2023_28319C (FOff ExtF callX_none if_T if_F ldK assign_cellK nul)

set_option maxRecDepth 20000
attribute [local irreducible] CC.identOfString

namespace DebBookworm2024_2398C

abbrev tS (sid : Ident) : Ty := tptr (.Tstruct sid noattr)
abbrev sfld (sid : Ident) (f : String) (ty : Ty) : Expr :=
  .Efield (.Ederef (.Etempvar (i "stream") (tS sid)) (.Tstruct sid noattr)) (i f) ty

def fphBody (sid : Ident) : Stmt :=
  .Ssequence
    (.Ssequence
      (.Sset (i "i") (.Ecast (.Econst_int (Integers.Int.repr 0) tint) tulong))
      (.Sloop
        (.Ssequence
          (.Ssequence
            (.Sset (Positive.ofNat 131) (sfld sid "push_headers_used" tulong))
            (.Sifthenelse (.Ebinop .Olt (.Etempvar (i "i") tulong) (.Etempvar (Positive.ofNat 131) tulong) tint) .Sskip .Sbreak))
          (.Ssequence
            (.Sset (Positive.ofNat 129) (sfld sid "push_headers" (tptr (tptr tschar))))
            (.Ssequence
              (.Sset (Positive.ofNat 130) (.Ederef (.Ebinop .Oadd (.Etempvar (Positive.ofNat 129) (tptr (tptr tschar)))
                (.Etempvar (i "i") tulong) (tptr (tptr tschar))) (tptr tschar)))
              (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 130) (tptr tschar)]))))
        (.Sset (i "i") (.Ebinop .Oadd (.Etempvar (i "i") tulong) (.Econst_int (Integers.Int.repr 1) tint) tulong))))
    (.Ssequence
      (.Sloop
        (.Ssequence
          (.Ssequence
            (.Sset (Positive.ofNat 128) (sfld sid "push_headers" (tptr (tptr tschar))))
            (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 128) (tptr (tptr tschar))]))
          (.Sassign (sfld sid "push_headers" (tptr (tptr tschar)))
            (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid))))
        .Sbreak)
      (.Sassign (sfld sid "push_headers_used" tulong) (.Econst_int (Integers.Int.repr 0) tint)))

/-! ## 記録のセルの並び（j 個目までが 0、残りが 1） -/

def zs (c : Ctx) (j : Nat) : List Cell := (List.range j).map (fun k => mk c (c.p k) zero)
def os (c : Ctx) (j m : Nat) : List Cell := (List.range' j m).map (fun k => mk c (c.p k) one)
def marks2 (c : Ctx) (j : Nat) (ga : Integers.Int) : List Cell := zs c j ++ (os c j (c.n - j) ++ [mk c c.aB ga])

theorem marks2_zero (c : Ctx) (ga : Integers.Int) : marks2 c 0 ga = marks c (fun _ => one) ga := by
  simp [marks2, marks, zs, os, List.range_eq_range']

theorem marks2_n (c : Ctx) (ga : Integers.Int) : marks2 c c.n ga = marks c (fun _ => zero) ga := by
  simp [marks2, marks, zs, os]

/-- j 個目の文字列の記録のセルを取り出す（`j < n`）。 -/
theorem marks2_split (c : Ctx) (j : Nat) (hj : j < c.n) (ga : Integers.Int) :
    ∃ R : HProp, Cells .Freeable (marks2 c j ga) = (cellP .Freeable (mk c (c.p j) one) ∗ R)
      ∧ Cells .Freeable (marks2 c (j + 1) ga) = (cellP .Freeable (mk c (c.p j) zero) ∗ R) := by
  obtain ⟨m, hm⟩ : ∃ m, c.n - j = m + 1 := ⟨c.n - j - 1, by omega⟩
  have hm2 : c.n - (j + 1) = m := by omega
  refine ⟨Cells .Freeable (zs c j ++ (os c (j + 1) m ++ [mk c c.aB ga])), ?_, ?_⟩
  · have e : marks2 c j ga = zs c j ++ mk c (c.p j) one :: (os c (j + 1) m ++ [mk c c.aB ga]) := by
      simp only [marks2, hm, os, List.range'_succ, List.map_cons, List.cons_append]
    rw [e, cells_middle]
  · have e : marks2 c (j + 1) ga = zs c j ++ mk c (c.p j) zero :: (os c (j + 1) m ++ [mk c c.aB ga]) := by
      simp only [marks2, hm2, zs, List.range_succ, List.map_append, List.map_cons, List.map_nil,
        List.append_assoc, List.singleton_append]
    rw [e, cells_middle]

/-- 配列の記録のセルを取り出す。 -/
theorem marks2_last (c : Ctx) (j : Nat) (ga : Integers.Int) :
    Cells .Freeable (marks2 c j ga) =
      (cellP .Freeable (mk c c.aB ga) ∗ Cells .Freeable (zs c j ++ os c j (c.n - j))) := by
  have e : marks2 c j ga = (zs c j ++ os c j (c.n - j)) ++ mk c c.aB ga :: [] := by
    simp [marks2]
  rw [e, cells_middle, List.append_nil]

/-! ## 値の計算 -/

theorem lt_ulong (a b : Nat) (ha : a < 18446744073709551616) (hb : b < 18446744073709551616) (ce : CompositeEnv)
    (m : Mem) :
    Cop.semBinaryOperation ce .Olt (vn a) tulong (vn b) tulong m = some (Val.ofBool (decide (a < b))) := by
  have h : Cop.semBinaryOperation ce .Olt (vn a) tulong (vn b) tulong m
      = some (Val.ofBool (Integers.Int64.cmpu .Clt (Integers.Int64.repr (a : _root_.Int))
          (Integers.Int64.repr (b : _root_.Int)))) := rfl
  rw [h, cmpu_lt_nat a b ha hb]

theorem idx8 (k : Nat) (hk : 8 * k < 18446744073709551616) :
    Integers.Ptrofs.unsigned (Integers.Ptrofs.add Integers.Ptrofs.zero
      (Integers.Ptrofs.mul (Integers.Ptrofs.repr 8) (Integers.Ptrofs.of_int64 (Integers.Int64.repr (k : _root_.Int)))))
      = 8 * (k : _root_.Int) := by
  have h1 := u64_unsigned k (by omega)
  simp only [Integers.Ptrofs.of_int64]
  show ((((0 : BitVec 64) + (BitVec.ofInt 64 8) * (BitVec.ofInt 64
    (Integers.Int64.unsigned (Integers.Int64.repr (k : _root_.Int)))))).toNat : _root_.Int) = 8 * k
  rw [h1]
  simp
  omega

theorem vn_succ (k : Nat) :
    Integers.Int64.add (Integers.Int64.repr (k : _root_.Int)) (Cop.castIntLong .Signed (Integers.Int.repr 1))
      = Integers.Int64.repr ((k + 1 : Nat) : _root_.Int) := by
  have : Cop.castIntLong .Signed (Integers.Int.repr 1) = Integers.Int64.repr ((1 : Nat) : _root_.Int) := by decide
  rw [this, u64_add]

/-! ## 関数の仕様 -/

/-- stream の欄・配列 A・記録のセル。 -/
abbrev Hf (c : Ctx) (ph us : Val) (ms : List Cell) : HProp :=
  Cells .Freeable (stCells c ph us (vn c.n)) ∗ (Cells .Freeable (arr c) ∗ Cells .Freeable ms)

def fphSpec (sid : Ident) (c : Ctx) : FunSpec where
  tyargs := [tS sid]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr c.sB c.sO] ∧ Hf c (aptr c) (vn c.n) (marks c (fun _ => one) one) hp
  post := fun _ hp => Hf c nul (vn 0) (marks c (fun _ => zero) zero) hp
  measure := fun _ => 0

/-- 戻り値の無い関数（局所変数なし）が本体の最後まで落ちて戻る場合も含めて、仕様を満たす。 -/
theorem satisfies_void (ge fe f) (S : FunSpec) (vargs : List Val) (le : TempEnv) (Pbody : Sep.Assn)
    (hent : ∀ m, fe f vargs m emptyEnv le m)
    (himp : ∀ hp, S.pre vargs hp → Pbody emptyEnv le hp)
    (body : Triple ge fe f Pbody f.fn_body
      { normal := fun e _ hp => e = emptyEnv ∧ S.post .Vundef hp, brk := Sep.Assn.no, cont := Sep.Assn.no,
        ret := S.post }) :
    SatisfiesAt ge fe (.Internal f) S vargs := by
  intro k m hp hf hk hpre hd hag
  obtain ⟨o, hp', hs, hd', hag', hR⟩ := body k emptyEnv le hp hf m hd hag (himp hp hpre)
  cases o with
  | Normal e' le' m' =>
      obtain ⟨he, hpost⟩ := hR
      subst he
      refine ⟨.Vundef, m', hp', ?_, hpost, hd', hag'⟩
      have hs' : Steps (SStep ge fe) (.State f f.fn_body k emptyEnv le m) (.State f .Sskip k emptyEnv le' m') := hs
      exact Steps.step _ _ _ (Step.internal_function f vargs k m emptyEnv le m (hent m))
        (Steps.trans hs' (Steps.step _ _ _ (Step.skip_call f k emptyEnv le' m' m' hk (freeList_emptyEnv _ _))
          (Steps.refl _)))
  | Break _ _ _ => exact False.elim hR
  | Continue _ _ _ => exact False.elim hR
  | Goto _ _ _ _ => exact False.elim hR
  | Return v m' =>
      refine ⟨v, m', hp', ?_, hR, hd', hag'⟩
      have hs' : Steps (SStep ge fe) (.State f f.fn_body k emptyEnv le m)
                   (.Returnstate v (callCont k) m') := hs
      rw [callCont_of_isCallCont hk] at hs'
      exact Steps.step _ _ _ (Step.internal_function f vargs k m emptyEnv le m (hent m)) hs'

/-! ## 本体 -/

abbrev ls (c : Ctx) : List (Ident × Val) := [(i "stream", .Vptr c.sB c.sO)]

/-- ループの1回分（`j` 個目）。 -/
theorem iter_ok (ge : CGenv) (f : Function) (sid pid : Ident) (c : Ctx) (L : Lay ge.genv_cenv sid pid) (X : XS ge c)
    (ns : NS c) (j : Nat) (hj : j ≤ c.n) (Q : Sep.Assn)
    (hQ : ∀ e le hp, LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks2 c c.n one)) e le hp → Q e le hp)
    (J : Sep.Assn)
    (hJ : j < c.n → ∀ e le hp,
      LocalSt emptyEnv ((i "i", vn j) :: ls c) (Hf c (aptr c) (vn c.n) (marks2 c (j + 1) one)) e le hp → J e le hp) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv ((i "i", vn j) :: ls c) (Hf c (aptr c) (vn c.n) (marks2 c j one)))
      (.Ssequence
        (.Ssequence
          (.Sset (Positive.ofNat 131) (sfld sid "push_headers_used" tulong))
          (.Sifthenelse (.Ebinop .Olt (.Etempvar (i "i") tulong) (.Etempvar (Positive.ofNat 131) tulong) tint) .Sskip .Sbreak))
        (.Ssequence
          (.Sset (Positive.ofNat 129) (sfld sid "push_headers" (tptr (tptr tschar))))
          (.Ssequence
            (.Sset (Positive.ofNat 130) (.Ederef (.Ebinop .Oadd (.Etempvar (Positive.ofNat 129) (tptr (tptr tschar)))
              (.Etempvar (i "i") tulong) (tptr (tptr tschar))) (tptr tschar)))
            (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 130) (tptr tschar)]))))
      { normal := J, brk := Q, cont := J, ret := fun _ _ => False, goto := fun _ => Sep.Assn.no } := by
  have hn64 : c.n < 18446744073709551616 := by have := ns.fit; omega
  have hj64 : j < 18446744073709551616 := by omega
  let H := Hf c (aptr c) (vn c.n) (marks2 c j one)
  let l1 := setLocal ((i "i", vn j) :: ls c) (Positive.ofNat 131) (vn c.n)
  apply seq_cps
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (vn c.n)
    (fun le m hp hT hH hag => ev_f1 (hT.get (by xget)) L.s_used rfl
      (ldK (ch := .Mint64) (b := c.sB) (o := u (fld c.sO 8)) (v := vn c.n) hH hag (by ymem)))) ?_
  by_cases hjn : j < c.n
  · apply if_T
    · intro le m hp hT hH hag
      refine ⟨Val.ofBool true, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (vn j) (hT.get (by xget)))
        (EvalExpr.Etempvar _ _ (vn c.n) (hT.get (by xget))) ?_, bool_ofBool true m⟩
      exact (lt_ulong j c.n hj64 hn64 _ m).trans (by simp [hjn])
    refine skip_then (wp_of ?_)
    let l2 := setLocal l1 (Positive.ofNat 129) (aptr c)
    refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ (aptr c)
      (fun le m hp hT hH hag => ev_f1z (hT.get (by xget)) L.s_ph rfl
        (ldK (ch := Mptr) (b := c.sB) (o := u c.sO) (v := aptr c) hH hag (by ymem)))) ?_
    let pv : Val := .Vptr (c.p j) Integers.Ptrofs.zero
    let l3 := setLocal l2 (Positive.ofNat 130) pv
    refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ _ _ pv
      (fun le m hp hT hH hag => ?_)) ?_
    · have hv : Cop.semBinaryOperation ge.genv_cenv .Oadd (aptr c) (tptr (tptr tschar)) (vn j) tulong m
          = some (.Vptr c.aB (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.mul (Integers.Ptrofs.repr 8)
              (Integers.Ptrofs.of_int64 (Integers.Int64.repr (j : _root_.Int)))))) := rfl
      refine EvalExpr.Elvalue _ c.aB _ .Full _ (EvalLvalue.Ederef _ _ c.aB _
        (EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (aptr c) (hT.get (by xget)))
          (EvalExpr.Etempvar _ _ (vn j) (hT.get (by xget))) hv))
        (DerefLoc.value Mptr pv rfl ?_)
      have h8 : 8 * j < 18446744073709551616 := by have := ns.fit; omega
      show Mem.load Mptr m c.aB (Integers.Ptrofs.unsigned _) = some pv
      rw [idx8 j h8]
      exact ld2 hH hag (arr_mem c j hjn)
    -- free(A[j])
    obtain ⟨R, eR1, eR2⟩ := marks2_split c j hjn one
    let K : HProp := Cells .Freeable (stCells c (aptr c) (vn c.n) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗ R)
    have e1 : H = (cellP .Freeable (mk c (c.p j) one) ∗ K) := by
      simp only [H, K, Hf, eR1]; ac_rfl
    have e2 : (cellP .Freeable (mk c (c.p j) zero) ∗ K) = Hf c (aptr c) (vn c.n) (marks2 c (j + 1) one) := by
      simp only [K, Hf, eR2]; ac_rfl
    have hcall := callX_none (f := f) X.free (c.p j) rfl [.Etempvar (Positive.ofNat 130) (tptr tschar)] emptyEnv l3
      (cellP .Freeable (mk c (c.p j) one)) K (cellP .Freeable (mk c (c.p j) zero)) [pv] rfl (CC.PTree.gempty _)
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ pv (hT.get (by xget))) rfl
        EvalExprlist.nil)
      (fun h hh => ⟨rfl, _, hh⟩) (fun _ h hh => hh)
    rw [← e1, e2] at hcall
    refine simple_then hcall ?_
    intro e le hp ⟨he, hT, hH⟩
    exact hJ hjn e le hp ⟨he, TempsHold_mono (by
      intro q hq
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl <;> xget) hT, hH⟩
  · have hjn' : j = c.n := by omega
    apply if_F
    · intro le m hp hT hH hag
      refine ⟨Val.ofBool false, EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (vn j) (hT.get (by xget)))
        (EvalExpr.Etempvar _ _ (vn c.n) (hT.get (by xget))) ?_, bool_ofBool false m⟩
      exact (lt_ulong j c.n hj64 hn64 _ m).trans (by simp [hjn])
    refine triple_conseq ge _ _ (triple_break ge _ _ _) (fun _ _ _ x => x) (fun _ _ _ x => x.elim) ?_
      (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)
    intro e le hp ⟨he, hT, hH⟩
    subst hjn'
    exact hQ e le hp ⟨he, TempsHold_mono (by
      intro q hq
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl
      xget) hT, hH⟩


abbrev loopBody (sid : Ident) : Stmt :=
  .Ssequence
    (.Ssequence
      (.Sset (Positive.ofNat 131) (sfld sid "push_headers_used" tulong))
      (.Sifthenelse (.Ebinop .Olt (.Etempvar (i "i") tulong) (.Etempvar (Positive.ofNat 131) tulong) tint) .Sskip .Sbreak))
    (.Ssequence
      (.Sset (Positive.ofNat 129) (sfld sid "push_headers" (tptr (tptr tschar))))
      (.Ssequence
        (.Sset (Positive.ofNat 130) (.Ederef (.Ebinop .Oadd (.Etempvar (Positive.ofNat 129) (tptr (tptr tschar)))
          (.Etempvar (i "i") tulong) (tptr (tptr tschar))) (tptr tschar)))
        (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 130) (tptr tschar)])))

abbrev loopIncr : Stmt :=
  .Sset (i "i") (.Ebinop .Oadd (.Etempvar (i "i") tulong) (.Econst_int (Integers.Int.repr 1) tint) tulong)

theorem incr_ok (ge : CGenv) (f : Function) (c : Ctx) (H : Nat → HProp) (j : Nat) (hj : j < 18446744073709551615) :
    Triple ge (FunctionEntry2 ge) f (LocalSt emptyEnv ((i "i", vn j) :: ls c) (H (j + 1))) loopIncr
      (.only (LocalSt emptyEnv ((i "i", vn (j + 1)) :: ls c) (H (j + 1)))) := by
  refine triple_conseq ge _ _ (triple_set_local_fwd ge _ _ emptyEnv _ (H (j + 1)) (i "i") _ (vn (j + 1))
    (fun le m hp hT hH hag => EvalExpr.Ebinop _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (vn j) (hT.get (by xget)))
      (EvalExpr.Econst_int _ _) ?_)) (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  · have h : Cop.semBinaryOperation ge.genv_cenv .Oadd (vn j) tulong (.Vint (Integers.Int.repr 1)) tint m
        = some (.Vlong (Integers.Int64.add (Integers.Int64.repr (j : _root_.Int))
            (Cop.castIntLong .Signed (Integers.Int.repr 1)))) := rfl
    exact h.trans (by rw [vn_succ]; rfl)
  · intro e le hp ⟨he, hT, hH⟩
    refine ⟨he, TempsHold_mono ?_ hT, hH⟩
    intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    · exact CC.Sep.mem_setLocal_head _ _ _
    · xget

theorem loop_ok (ge : CGenv) (f : Function) (sid pid : Ident) (c : Ctx) (L : Lay ge.genv_cenv sid pid) (X : XS ge c)
    (ns : NS c) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv ((i "i", vn 0) :: ls c) (Hf c (aptr c) (vn c.n) (marks2 c 0 one)))
      (.Sloop (loopBody sid) loopIncr)
      (.only (LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks2 c c.n one)))) := by
  let Q := LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks2 c c.n one))
  let I : Nat → Sep.Assn := fun d e le hp =>
    ∃ j, j + d = c.n ∧ LocalSt emptyEnv ((i "i", vn j) :: ls c) (Hf c (aptr c) (vn c.n) (marks2 c j one)) e le hp
  let J : Nat → Sep.Assn := fun d e le hp =>
    ∃ j, j + d = c.n ∧ j < c.n ∧
      LocalSt emptyEnv ((i "i", vn j) :: ls c) (Hf c (aptr c) (vn c.n) (marks2 c (j + 1) one)) e le hp
  have hl := Sep.triple_loop ge (FunctionEntry2 ge) f (.only Q) I J (loopBody sid) loopIncr ?hb ?hi c.n
  · exact triple_conseq ge _ _ hl (fun e le hp h => ⟨0, by omega, h⟩) (fun _ _ _ x => x)
      (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  case hb =>
    intro d k0 e le hp hf m hdj hag ⟨j, hj, hL⟩
    have h := iter_ok ge f sid pid c L X ns j (by omega) Q (fun _ _ _ x => x) (J d)
      (fun hjn e le hp h => ⟨j, hj, hjn, h⟩)
    exact h k0 e le hp hf m hdj hag hL
  case hi =>
    intro d k0 e le hp hf m hdj hag ⟨j, hj, hjn, hL⟩
    have h64 : j < 18446744073709551615 := by have := ns.fit; omega
    have h := triple_conseq ge _ _ (incr_ok ge f c (fun k => Hf c (aptr c) (vn c.n) (marks2 c k one)) j h64)
      (fun _ _ _ x => x)
      (R' := { normal := fun e le hp => ∃ d', d' < d ∧ I d' e le hp, brk := Q, cont := Sep.Assn.no,
               ret := fun _ _ => False, goto := (Sep.ExitConds.only Q).goto })
      (fun e le hp h => ⟨d - 1, by omega, j + 1, by omega, h⟩)
      (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
    exact h k0 e le hp hf m hdj hag hL

/-- ループの後: `Curl_safefree(stream->push_headers); stream->push_headers_used = 0;` -/
theorem tail_ok (ge : CGenv) (f : Function) (sid pid : Ident) (c : Ctx) (L : Lay ge.genv_cenv sid pid) (X : XS ge c)
    (R : Sep.ExitConds)
    (hR : ∀ e le hp, LocalSt emptyEnv (ls c) (Hf c nul (vn 0) (marks c (fun _ => zero) zero)) e le hp → R.normal e le hp) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks2 c c.n one)))
      (.Ssequence
        (.Sloop
          (.Ssequence
            (.Ssequence
              (.Sset (Positive.ofNat 128) (sfld sid "push_headers" (tptr (tptr tschar))))
              (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 128) (tptr (tptr tschar))]))
            (.Sassign (sfld sid "push_headers" (tptr (tptr tschar)))
              (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid))))
          .Sbreak)
        (.Sassign (sfld sid "push_headers_used" tulong) (.Econst_int (Integers.Int.repr 0) tint))) R := by
  let Rest : HProp := Cells .Freeable (zs c c.n ++ os c c.n (c.n - c.n))
  let l1 := setLocal (ls c) (Positive.ofNat 128) (aptr c)
  have s1 : Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks2 c c.n one)))
      (.Sset (Positive.ofNat 128) (sfld sid "push_headers" (tptr (tptr tschar))))
      (.only (LocalSt emptyEnv l1 (Hf c (aptr c) (vn c.n) (marks2 c c.n one)))) :=
    triple_set_local_fwd ge _ _ _ _ _ _ _ (aptr c)
      (fun le m hp hT hH hag => ev_f1z (hT.get (by xget)) L.s_ph rfl
        (ldK (ch := Mptr) (b := c.sB) (o := u c.sO) (v := aptr c) hH hag (by ymem)))
  let K1 : HProp := Cells .Freeable (stCells c (aptr c) (vn c.n) (vn c.n)) ∗ (Cells .Freeable (arr c) ∗ Rest)
  have e1 : Hf c (aptr c) (vn c.n) (marks2 c c.n one) = (cellP .Freeable (mk c c.aB one) ∗ K1) := by
    simp only [Hf, K1, Rest, marks2_last]; ac_rfl
  have s2 : Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv l1 (Hf c (aptr c) (vn c.n) (marks2 c c.n one)))
      (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 128) (tptr (tptr tschar))])
      (.only (LocalSt emptyEnv l1 (cellP .Freeable (mk c c.aB zero) ∗ K1))) := by
    rw [e1]
    exact callX_none X.free c.aB rfl _ emptyEnv l1 _ K1 _ [aptr c] rfl (CC.PTree.gempty _)
      (fun le m hT => EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ (aptr c) (hT.get (by xget))) rfl
        EvalExprlist.nil)
      (fun h hh => ⟨rfl, _, hh⟩) (fun _ h hh => hh)
  let K2 : HProp := cellP .Freeable (mk c c.aB zero) ∗ (Cells .Freeable (arr c) ∗ Rest)
  obtain ⟨co, hco, hf1⟩ := L.s_ph
  have s3 : Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv l1 (cellP .Freeable (mk c c.aB zero) ∗ K1))
      (.Sassign (sfld sid "push_headers" (tptr (tptr tschar)))
        (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
      (.only (LocalSt emptyEnv l1 (Cells .Freeable (stCells c nul (vn c.n) (vn c.n)) ∗ K2))) := by
    have e2 : (cellP .Freeable (mk c c.aB zero) ∗ K1) = (Cells .Freeable (stCells c (aptr c) (vn c.n) (vn c.n)) ∗ K2) := by
      simp only [K1, K2]; ac_rfl
    rw [e2]
    exact assign_cellK ge _ _ emptyEnv l1 K2 _ _ [] _ _ _ _ _ nul rfl rfl rfl
      (by rw [ptrofs_add_zero]; unfold u; rfl)
      (fun le m hT => Deb2026_8927.lv_f1 (hT.get (by xget)) hco hf1)
      (fun le m hT => ⟨_, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl, rfl⟩)
  have once : Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks2 c c.n one)))
      (.Sloop
        (.Ssequence
          (.Ssequence
            (.Sset (Positive.ofNat 128) (sfld sid "push_headers" (tptr (tptr tschar))))
            (.Scall none (.Evar (i "Curl_cfree") tFree) [.Etempvar (Positive.ofNat 128) (tptr (tptr tschar))]))
          (.Sassign (sfld sid "push_headers" (tptr (tptr tschar)))
            (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid))))
        .Sbreak)
      (.only (LocalSt emptyEnv l1 (Cells .Freeable (stCells c nul (vn c.n) (vn c.n)) ∗ K2))) :=
    Deb2026_8927.triple_once ge _ _ _ _ _
      (triple_seq_fwd ge _ _ _ _ _ _ _ (triple_seq_fwd ge _ _ _ _ _ _ _ s1 s2) s3)
  refine seq_cps (simple_then once (wp_of ?_))
  obtain ⟨co2, hco2, hf2⟩ := L.s_used
  refine simple_then (assign_cellK ge _ _ emptyEnv l1 K2 _ (stCells c nul (vn 0) (vn c.n)) [⟨Mptr, c.sB, u c.sO, nul⟩]
    [⟨.Mint64, c.sB, u (fld c.sO 16), vn c.n⟩] ⟨.Mint64, c.sB, u (fld c.sO 8), vn c.n⟩ _ _ _ (vn 0) rfl rfl rfl
    (by unfold u fld; rfl)
    (fun le m hT => Deb2026_8927.lv_f1 (hT.get (by xget)) hco2 hf2)
    (fun le m hT => ⟨_, EvalExpr.Econst_int _ _, rfl⟩)) ?_
  intro e le hp ⟨he, hT, hH⟩
  refine hR e le hp ⟨he, TempsHold_mono (by
    intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl
    xget) hT, ?_⟩
  have e3 : (Cells .Freeable (stCells c nul (vn 0) (vn c.n)) ∗ K2) = Hf c nul (vn 0) (marks c (fun _ => zero) zero) := by
    simp only [K2, Rest, Hf, ← marks2_n, marks2_last]; ac_rfl
  rw [← e3]; exact hH

/-- `free_push_headers` の本体。 -/
theorem fph_body (ge : CGenv) (f : Function) (sid pid : Ident) (c : Ctx) (L : Lay ge.genv_cenv sid pid) (X : XS ge c)
    (ns : NS c) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks c (fun _ => one) one))) (fphBody sid)
      { normal := fun e _ hp => e = emptyEnv ∧ (fphSpec sid c).post .Vundef hp, brk := Sep.Assn.no,
        cont := Sep.Assn.no, ret := (fphSpec sid c).post } := by
  rw [← marks2_zero]
  apply seq_cps
  refine triple_seq_fwd ge _ _ _ _ _ _ _ (triple_set_local_fwd ge _ _ _ _ _ (i "i") _ (vn 0)
    (fun le m hp hT hH hag => EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl)) ?_
  refine simple_then (Deb2026_3805C.temps_weak ge _ _ emptyEnv _ ((i "i", vn 0) :: ls c) _ _ _ ?_
    (loop_ok ge f sid pid c L X ns)) (wp_of ?_)
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    · exact CC.Sep.mem_setLocal_head _ _ _
    · xget
  exact tail_ok ge f sid pid c L X _ (fun e le hp h => ⟨h.1, h.2.2⟩)

/-- **`free_push_headers` は仕様 `fphSpec` を満たす**（U1・D1 で、本体が `fphBody sid` のとき）。 -/
theorem fph_sat (ge : CGenv) (f : Function) (sid pid : Ident) (c : Ctx) (L : Lay ge.genv_cenv sid pid) (X : XS ge c)
    (ns : NS c) (hbody : f.fn_body = fphBody sid) (hvars : f.fn_vars = [])
    (hnp : listNorepet (varNames f.fn_params))
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hbind : ∃ le, bindParameterTemps f.fn_params [.Vptr c.sB c.sO] (createUndefTemps f.fn_temps) = some le ∧
      TempsHold (ls c) le)
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f) (fphSpec sid c) vs := by
  by_cases hvs : vs = [.Vptr c.sB c.sO]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  obtain ⟨le, hle, hT⟩ := hbind
  have hnv : listNorepet (varNames f.fn_vars) := by rw [hvars]; decide +kernel
  refine satisfies_void ge _ f _ _ le (LocalSt emptyEnv (ls c) (Hf c (aptr c) (vn c.n) (marks c (fun _ => one) one)))
    (fun m => FunctionEntry2.intro hnv hnp hdisj (by rw [hvars]; exact AllocVariables.nil _ _) hle)
    (fun hp h => ⟨rfl, hT, h.2⟩) ?_
  rw [hbody]
  exact fph_body ge f sid pid c L X ns

end DebBookworm2024_2398C
