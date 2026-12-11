/-
CVE-2025-14524 bookworm: 7.88.1（D1・D0）の翻訳単位で共通に使う部分。trixie の件の `Deb2025_14524DC.lean` の写しに、
7.88.1 の構造体の配置で決まるもの（`str[STRING_BEARER]` の番地、`allow_auth_to_other_hosts` の単位と `state` の番地）を足した。

7.88.1 の `enum dupstring` では `STRING_BEARER` が 64、`STRING_LAST` が 79（8.14.1 は 56・70）。そのため `struct UserDefined` の
ビットフィールドの単位は 632 番地（8.14.1 は 560）、`struct Curl_easy` の `state` は 648 番地（8.14.1 は 576）。
`Ctx`・`bearerV`・`em`・`swF`・`SW2`・`SW3` は配置によらないので trixie の件のものを使い、`outer`・`Hs`・仕様だけを
`outerB`・`HsB`・`startSpecAB`・`startSpecBB` として定義し直す（事前・事後条件の形は trixie の件と同じ）。

7.88.1 の `Curl_sasl_start` の局所変数は `resp`・`hostname`・`disp_hostname`・`port`・`nullmsg` の5つ。
P1 の経路ではどれも中身を問わないバイト列のまま持つ。
-/
import GenDebBookworm2025_14524D1
import GenDebBookworm2025_14524D0
import Deb2025_14524U0
open CC CC.Sep CC.HProp
open DebBookworm2025_14524_d1
open Deb2025_14524
open Case5C (addr)
open Case3C (CellD cellH Cells Locs)

set_option maxRecDepth 20000

namespace DebBookworm2025_14524D

theorem cenv_same : DebBookworm2025_14524_d0.prog.prog_comp_env = DebBookworm2025_14524_d1.prog.prog_comp_env := rfl

def coOf (id : Ident) : Composite :=
  match prog.prog_comp_env.get id with
  | some co => co
  | none => { co_su := .Struct, co_members := [], co_attr := noattr,
              co_sizeof := 0, co_alignof := 1, co_rank := 0 }

theorem co_easy : prog.prog_comp_env.get _Curl_easy = some (coOf _Curl_easy) := rfl
theorem co_ud : prog.prog_comp_env.get _UserDefined = some (coOf _UserDefined) := rfl
theorem co_us : prog.prog_comp_env.get _UrlState = some (coOf _UrlState) := rfl
theorem co_aptr : prog.prog_comp_env.get _dynamically_allocated_data
    = some (coOf _dynamically_allocated_data) := rfl
theorem co_sasl : prog.prog_comp_env.get _SASL = some (coOf _SASL) := rfl
theorem co_conn : prog.prog_comp_env.get _connectdata = some (coOf _connectdata) := rfl

theorem off_conn : fieldOffset prog.prog_comp_env _conn (coOf _Curl_easy).co_members
    = .OK (0, .Full) := by decide
theorem off_set : fieldOffset prog.prog_comp_env _set (coOf _Curl_easy).co_members
    = .OK (8, .Full) := by decide
theorem off_state : fieldOffset prog.prog_comp_env _state (coOf _Curl_easy).co_members
    = .OK (648, .Full) := by decide
theorem off_str : fieldOffset prog.prog_comp_env _str (coOf _UserDefined).co_members
    = .OK (0, .Full) := by decide
theorem off_allow : fieldOffset prog.prog_comp_env _allow_auth_to_other_hosts
    (coOf _UserDefined).co_members = .OK (632, .Bits .I32 .Unsigned 0 1) := by decide
theorem off_sasl_ir : fieldOffset prog.prog_comp_env _sasl_ir
    (coOf _UserDefined).co_members = .OK (632, .Bits .I32 .Unsigned 1 1) := by decide
theorem off_aptr : fieldOffset prog.prog_comp_env _aptr (coOf _UrlState).co_members
    = .OK (0, .Full) := by decide
theorem off_follow : fieldOffset prog.prog_comp_env _this_is_a_follow (coOf _UrlState).co_members
    = .OK (8, .Bits .I32 .Unsigned 0 1) := by decide
theorem off_auser : fieldOffset prog.prog_comp_env _user
    (coOf _dynamically_allocated_data).co_members = .OK (0, .Full) := by decide
theorem off_cuser : fieldOffset prog.prog_comp_env _user (coOf _connectdata).co_members
    = .OK (0, .Full) := by decide
theorem off_am : fieldOffset prog.prog_comp_env _authmechs (coOf _SASL).co_members
    = .OK (24, .Full) := by decide
theorem off_pf : fieldOffset prog.prog_comp_env _prefmech (coOf _SASL).co_members
    = .OK (26, .Full) := by decide
theorem off_au : fieldOffset prog.prog_comp_env _authused (coOf _SASL).co_members
    = .OK (28, .Full) := by decide
theorem off_fir : fieldOffset prog.prog_comp_env _force_ir (coOf _SASL).co_members
    = .OK (28, .Bits .I32 .Unsigned 18 1) := by decide


/-! ## 局所変数 -/

def envD (b1 b2 b3 b4 b5 : Block) : Env :=
  ((((emptyEnv.set _resp (b1, Ty.Tstruct _bufref noattr)).set _hostname (b2, tptr tschar)).set
    _disp_hostname (b3, tptr tschar)).set _port (b4, tint)).set _nullmsg (b5, Ty.Tstruct _bufref noattr)

abbrev LD (b1 b2 b3 b4 b5 : Block) : List (Block × Nat) := [(b1, 24), (b2, 8), (b3, 8), (b4, 4), (b5, 24)]

/-- 局所変数のブロックは互いに異なる。 -/
theorem locs_nodup : ∀ {L : List (Block × Nat)} {h : Heap}, Locs L h → (∀ x ∈ L, 0 < x.2) →
    (L.map Prod.fst).Pairwise (· ≠ ·)
  | [], _, _, _ => List.Pairwise.nil
  | (b, n) :: r, h, hL, hpos => by
      obtain ⟨h1, h2, hd, rfl, ha, hr⟩ := hL
      refine List.Pairwise.cons ?_ (locs_nodup hr (fun x hx => hpos x (List.mem_cons_of_mem _ hx)))
      intro b' hb' heq
      subst heq
      obtain ⟨⟨b'', n'⟩, hm, rfl⟩ := List.mem_map.mp hb'
      obtain ⟨hb, hs, hab⟩ := Case3C.locs_piece hr hm
      exact Case3C.anyBytes_ne ha hab (Case1C.disjoint_sub hs (Heap.disjoint_comm hd) |> Heap.disjoint_comm)
        (hpos _ (List.mem_cons_self)) (hpos _ (List.mem_cons_of_mem _ hm)) rfl

theorem pw_reorder {b1 b2 b3 b4 b5 : Block} (h : [b1, b2, b3, b4, b5].Pairwise (· ≠ ·)) :
    [(b4, (0 : Z), (4 : Z)), (b2, 0, 8), (b3, 0, 8), (b1, 0, 24), (b5, 0, 24)].Pairwise
      (fun a b => a.1 ≠ b.1) := by
  simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
    forall_eq, List.Pairwise.nil, and_true] at h ⊢
  obtain ⟨⟨h12, h13, h14, h15⟩, ⟨h23, h24, h25⟩, ⟨h34, h35⟩, h45, _⟩ := h
  exact ⟨⟨Ne.symm h24, Ne.symm h34, Ne.symm h14, h45⟩, ⟨h23, Ne.symm h12, h25⟩, ⟨Ne.symm h13, h35⟩,
    h15, fun _ h => h.elim⟩


/-! ## 7.88.1 の配置での、関数の外のセルと仕様 -/

/-- `data->set.str[STRING_BEARER]` の番地（7.88.1 では添字 64）。 -/
def strOfsB (o : Integers.Ptrofs) : Integers.Ptrofs :=
  Integers.Ptrofs.add
    (Integers.Ptrofs.add (Integers.Ptrofs.add o (Integers.Ptrofs.repr 8)) (Integers.Ptrofs.repr 0))
    (Integers.Ptrofs.mul (Integers.Ptrofs.repr 8) (Cop.ptrofsOfInt .Signed (Integers.Int.repr 64)))

/-- 値を追う、関数の外のセル（trixie の件の `outer` の番地を 7.88.1 の配置にしたもの）。 -/
abbrev outerB (c : Ctx) (prv : Integers.Int) : List CellD :=
  [(.Mint16unsigned, c.pm, c.sB, addr c.sO 24, .Vint c.am),
   (.Mint16unsigned, c.pm, c.sB, addr c.sO 26, .Vint c.pf),
   (.Mint32, c.pm, c.pB, Integers.Ptrofs.unsigned c.pO, .Vint prv),
   (Mptr, c.pm, c.dB, addr c.dO 0, .Vptr c.cB c.cO),
   (Mptr, c.pm, c.dB, Integers.Ptrofs.unsigned (strOfsB c.dO), bearerV c),
   (.Mint32, c.pm, c.dB, addr (Integers.Ptrofs.add c.dO (Integers.Ptrofs.repr 8)) 632, .Vint c.setw),
   (Mptr, c.pm, c.dB,
     addr (Integers.Ptrofs.add (Integers.Ptrofs.add c.dO (Integers.Ptrofs.repr 648))
       (Integers.Ptrofs.repr 0)) 0, .Vptr c.uB c.uO),
   (.Mint32, c.pm, c.dB, addr (Integers.Ptrofs.add c.dO (Integers.Ptrofs.repr 648)) 8, .Vint c.stw),
   (Mptr, c.pm, c.cB, addr c.cO 0, c.cuV),
   (.Mint8unsigned, c.pm, c.uB, Integers.Ptrofs.unsigned c.uO, .Vint c.uch),
   (.Mint8unsigned, c.pm, c.bB, Integers.Ptrofs.unsigned c.bO, .Vint c.bch)]

/-- 入口で所有するもの: `sasl` の 28 番地の単位と、関数の外のセル。 -/
def HsB (c : Ctx) : HProp :=
  mapsto .Mint32 c.pm c.sB (addr c.sO 28) (.Vint c.sw) ∗ Cells (outerB c c.prv)

/-- P1 の仕様（trixie の件の `startSpecA` と同じ形）: 戻り値は CURLE_OK。`*progress` は 0、`authused` は 0。 -/
def startSpecAB (c : Ctx) (fir : Bool) : FunSpec where
  tyargs := [tptr (Ty.Tstruct _SASL noattr), tptr (Ty.Tstruct _Curl_easy noattr), tbool, tptr tint]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = Deb2025_14524U.argsS c fir ∧ HsB c hp
  post := fun v hp => v = .Vint (Integers.Int.repr 0) ∧
    (Cells (outerB c (Integers.Int.repr 0)) ∗ SW2 c fir (Integers.Int.repr 0)) hp
  measure := fun _ => 0

/-- P0 の仕様（trixie の件の `startSpecB` と同じ形）: 戻り値は `r`。 -/
def startSpecBB (c : Ctx) (r : Integers.Int) : FunSpec where
  tyargs := [tptr (Ty.Tstruct _SASL noattr), tptr (Ty.Tstruct _Curl_easy noattr), tbool, tptr tint]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = Deb2025_14524U.argsS c true ∧ HsB c hp
  post := fun v hp => v = .Vint r ∧
    (Cells (outerB c (Integers.Int.repr 0)) ∗ Deb2025_14524U.SW3 c true) hp
  measure := fun _ => 0

end DebBookworm2025_14524D
