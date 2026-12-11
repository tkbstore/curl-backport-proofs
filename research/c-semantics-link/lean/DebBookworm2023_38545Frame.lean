/-
CVE-2023-38545 bookworm: 関数の入口（引数3つ、局所変数4つの割り当て）と `return`（局所変数の解放）。
`DebBookworm2023_28320Common.entry`・`retE` を、局所変数4つに一般にしたもの。
-/
import DebBookworm2023_38545Common
open CC CC.Sep CC.HProp

set_option maxRecDepth 20000

namespace DebBookworm2023_38545C

/-- 関数の仕様。事前条件は引数 `(cf, sx, data)` と所有 `Pre`。 -/
def s5Spec (c : Ctx) (Pre : HProp) (Post : Val → HProp) : FunSpec where
  tyargs := [tCf, tSx, tEasy]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [vp c.cfB, vp c.sxB, vp c.dB] ∧ Pre hp
  post := Post
  measure := fun _ => 0

abbrev l0 (c : Ctx) : List (Ident × Val) :=
  [(i "cf", vp c.cfB), (i "sx", vp c.sxB), (i "data", vp c.dB)]

/-- 局所変数の環境（`fn_vars` の順に割り当てたもの）。 -/
def E4 (x : List (Ident × Ty)) (bs : List Block) : Env :=
  (List.zip x bs).foldl (fun e p => e.set p.1.1 (p.2, p.1.2)) emptyEnv

def Lof (ce : CompositeEnv) (x : List (Ident × Ty)) (bs : List Block) : List (Block × Nat) :=
  (List.zip x bs).map (fun p => (p.2, (sizeof ce p.1.2).toNat))

theorem locs_pairwise : ∀ {L : List (Block × Nat)} {h : Heap}, Case3C.Locs L h → (∀ x ∈ L, 0 < x.2) →
    L.Pairwise (fun a b => a.1 ≠ b.1)
  | [], _, _, _ => List.Pairwise.nil
  | (b, n) :: r, h, hL, hp => by
    obtain ⟨h1, h2, hd, rfl, ha, hr⟩ := hL
    refine List.Pairwise.cons ?_ (locs_pairwise hr (fun x hx => hp x (List.mem_cons_of_mem _ hx)))
    intro y hy
    obtain ⟨hb, hs, hab⟩ := Case3C.locs_piece hr hy
    exact Case3C.anyBytes_ne ha hab (Case1C.disjoint_sub hs (Heap.disjoint_comm hd) |> Heap.disjoint_comm)
      (hp _ List.mem_cons_self) (hp _ (List.mem_cons_of_mem _ hy))

/-- 本体の前条件: 局所変数のブロック `bs`（互いに異なる）と、`Pre` に局所変数の所有を足したもの。 -/
def PB (ce : CompositeEnv) (c : Ctx) (x : List (Ident × Ty)) (Pre : HProp) : Sep.Assn := fun e le hp =>
  ∃ bs : List Block, bs.length = x.length ∧ (Lof ce x bs).Pairwise (fun a b => a.1 ≠ b.1) ∧
    LocalSt (E4 x bs) (l0 c) (Pre ∗ Case3C.Locs (Lof ce x bs)) e le hp

/-- 入口: 局所変数4つを割り当て、引数を一時変数に入れる。 -/
theorem hentry4 (ge : CGenv) (f : Function) (c : Ctx) (Pre : HProp) (Post : Val → HProp)
    (x1 x2 x3 x4 : Ident × Ty)
    (hvars : f.fn_vars = [x1, x2, x3, x4])
    (hparams : f.fn_params = [(i "cf", tCf), (i "sx", tSx), (i "data", tEasy)])
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hnv : listNorepet (varNames [x1, x2, x3, x4]))
    (hpos : ∀ v ∈ [x1, x2, x3, x4], 0 < sizeof ge.genv_cenv v.2)
    (hlocs : ∀ b1 b2 b3 b4 : Block, Case3C.locsOf ge.genv_cenv (E4 [x1, x2, x3, x4] [b1, b2, b3, b4]) [x1, x2, x3, x4]
      = Lof ge.genv_cenv [x1, x2, x3, x4] [b1, b2, b3, b4]) :
    ∀ (m : Mem) (hp hf : Heap), (s5Spec c Pre Post).pre [vp c.cfB, vp c.sxB, vp c.dB] hp → Heap.disjoint hp hf →
        Heap.Agrees (Heap.union hp hf) m →
        ∃ (e : Env) (le : TempEnv) (m1 : Mem) (hl : Heap),
          FunctionEntry2 ge f [vp c.cfB, vp c.sxB, vp c.dB] m e le m1
          ∧ Heap.disjoint (Heap.union hp hl) hf
          ∧ Heap.Agrees (Heap.union (Heap.union hp hl) hf) m1
          ∧ PB ge.genv_cenv c [x1, x2, x3, x4] Pre e le (Heap.union hp hl) := by
  intro m hp hf hpre hd hag
  have hnv' : listNorepet (varNames f.fn_vars) := by rw [hvars]; exact hnv
  have hnp : listNorepet (varNames f.fn_params) := by rw [hparams]; decide +kernel
  let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv x1.2)
  let a2 := Mem.alloc a1.1 0 (sizeof ge.genv_cenv x2.2)
  let a3 := Mem.alloc a2.1 0 (sizeof ge.genv_cenv x3.2)
  let a4 := Mem.alloc a3.1 0 (sizeof ge.genv_cenv x4.2)
  let bs := [a1.2, a2.2, a3.2, a4.2]
  have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (E4 [x1, x2, x3, x4] bs) a4.1 := by
    rw [hvars]
    exact .cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl
      (.cons _ _ _ _ _ _ _ _ _ rfl (.nil _ _))))
  obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv'
    (by intro v hv; rw [hvars] at hv; exact Int.le_of_lt (hpos v hv)) (Heap.union hp hf) hag
  have hL : Case3C.Locs (Lof ge.genv_cenv [x1, x2, x3, x4] bs) hl := by
    have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
    rw [hvars] at this
    rw [hlocs] at this
    exact this
  obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
  refine ⟨E4 [x1, x2, x3, x4] bs, PTree.set (i "data") (vp c.dB) (PTree.set (i "sx") (vp c.sxB)
      (PTree.set (i "cf") (vp c.cfB) (createUndefTemps f.fn_temps))),
    a4.1, hl, FunctionEntry2.intro hnv' hnp hdisj hav (by rw [hparams]; rfl),
    Heap.disjoint_union_left.mpr ⟨hd, Heap.disjoint_comm dfh⟩, ?_, ?_⟩
  · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
    exact hagl
  · refine ⟨bs, rfl, locs_pairwise hL ?_, rfl, ?_, ⟨hp, hl, dph, rfl, hpre.2, hL⟩⟩
    · intro y hy
      obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hy
      have := hpos q.1 (List.of_mem_zip hq).1
      show 0 < (sizeof ge.genv_cenv q.1.2).toNat
      exact Int.lt_toNat.mpr this
    · intro p hp
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl <;>
        (dsimp only; repeat (first | exact PTree.gss _ _ _ | (rw [PTree.gso _ _ _ _ (by decide)])))

/-- `return a;`（局所変数のブロックを解放する）。 -/
theorem ret4 {ge fe f} (c : Ctx) (x : List (Ident × Ty)) (bs : List Block)
    (hblk : blocksOfEnv ge.genv_cenv (E4 x bs) = (Lof ge.genv_cenv x bs).map (fun p => (p.1, 0, (p.2 : _root_.Int))))
    (hpw : (Lof ge.genv_cenv x bs).Pairwise (fun a b => a.1 ≠ b.1))
    (l : List (Ident × Val)) (Hk : HProp) (a : Expr) (v : Val) (R : Sep.ExitConds)
    (hev : ∀ le m, TempsHold l le → EvalExpr ge (E4 x bs) le m a v)
    (hcast : ∀ m, Cop.semCast v (typeof a) f.fn_return m = some v)
    (hret : ∀ hp, Hk hp → R.ret v hp) :
    Triple ge fe f (LocalSt (E4 x bs) l (Hk ∗ Case3C.Locs (Lof ge.genv_cenv x bs))) (.Sreturn (some a)) R := by
  refine triple_conseq ge fe f
    (Case3C.ret_locs ge fe f (E4 x bs) l Hk _ a v v (R.ret)
      (fun le m _ hT _ _ => hev le m hT) hcast ?_ ?_ hret)
    (fun _ _ _ x => x)
    (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
  · rw [hblk]
    intro y hy
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hy
    exact ⟨p.1, p.2, rfl, hp⟩
  · rw [hblk, List.pairwise_map]
    exact hpw

end DebBookworm2023_38545C
