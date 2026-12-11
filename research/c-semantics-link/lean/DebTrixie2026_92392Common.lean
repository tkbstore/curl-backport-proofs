/-
CVE-2026-92392 trixie: `multi_done` の4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/trixie/CVE-2026-92392.md`（証明の前にコミットした）。

- `Layout`: 証明が使う構造体のレイアウト（翻訳単位ごとに `decide` で確かめる）
- `Ctx`・`HU`・`HD`: 関数が読み書きするメモリと、フィルタの参照のセル `ref`
- 外部関数の仕様（`anySpec`・`evSpec`・`reqSpec1`・`reqSpec0`・`memsetSpec`・`cpoolSpec`）と、それを仮定として束ねる `Ext`
- 呼び出し・読み出し・書き込みの補題
-/
import GenDebTrixie2026_92392U1
import GenDebTrixie2026_92392U0
import GenDebTrixie2026_92392D1
import GenDebTrixie2026_92392D0
import Case2Common
import Case3Common
import Case5Config
import Deb2026_3805Common
import Deb2026_1965Tac
open CC CC.Sep CC.HProp
open Case5C (addr sep_l sep_r eval_field eval_bitfield bitOf cast_int_bool cast_ofBool_bool)
open Case4C (IsPtr loadResult_ptr cast_ptr eval_deref_temp lv_field mapsto_weakValid)
open Case3C (Locs)

set_option maxRecDepth 20000

namespace DebTrixie2026_92392C

abbrev P := Integers.Ptrofs

/-- C の NULL（64ビット）。 -/
abbrev nullV : Val := .Vlong Integers.Int64.zero

def easyMembers : List Member :=
  [Member.Member_plain (identOfString "conn") (tptr (Ty.Tstruct (identOfString "connectdata") noattr)),
   Member.Member_plain (identOfString "state") (Ty.Tstruct (identOfString "UrlState") noattr),
   Member.Member_plain (identOfString "req") (Ty.Tstruct (identOfString "SingleRequest") noattr),
   Member.Member_plain (identOfString "mstate") tint,
   Member.Member_plain (identOfString "multi") (tptr (Ty.Tstruct (identOfString "Curl_multi") noattr))]

def stateMembers : List Member :=
  [Member.Member_bitfield (identOfString "done") IntSize.I32 Signedness.Unsigned noattr 1 false,
   Member.Member_plain (identOfString "netrc") (Ty.Tstruct (identOfString "store_netrc") noattr)]

def reqMembers : List Member :=
  [Member.Member_plain (identOfString "newurl") (tptr tschar),
   Member.Member_plain (identOfString "location") (tptr tschar)]

def ctxMembers : List Member :=
  [Member.Member_bitfield (identOfString "premature") IntSize.I32 Signedness.Unsigned noattr 1 false]

/-- 証明が使うレイアウトの事実（U と D で同じ形。`connectdata` の中身だけが違い、それは `LayoutU`・`LayoutD`）。 -/
structure Layout (env : CompositeEnv) : Prop where
  co_easy : ∃ co, env.get (identOfString "Curl_easy") = some co ∧ co.co_members = easyMembers
  co_state : ∃ co, env.get (identOfString "UrlState") = some co ∧ co.co_members = stateMembers
  co_req : ∃ co, env.get (identOfString "SingleRequest") = some co ∧ co.co_members = reqMembers
  co_ctx : ∃ co, env.get (identOfString "multi_done_ctx") = some co ∧ co.co_members = ctxMembers
    ∧ co.co_sizeof = 4
  off_conn : fieldOffset env (identOfString "conn") easyMembers = .OK (0, .Full)
  off_state : fieldOffset env (identOfString "state") easyMembers = .OK (8, .Full)
  off_req : fieldOffset env (identOfString "req") easyMembers = .OK (24, .Full)
  off_mstate : fieldOffset env (identOfString "mstate") easyMembers = .OK (40, .Full)
  off_multi : fieldOffset env (identOfString "multi") easyMembers = .OK (48, .Full)
  off_done : fieldOffset env (identOfString "done") stateMembers = .OK (0, .Bits .I32 .Unsigned 0 1)
  off_netrc : fieldOffset env (identOfString "netrc") stateMembers = .OK (8, .Full)
  off_newurl : fieldOffset env (identOfString "newurl") reqMembers = .OK (0, .Full)
  off_location : fieldOffset env (identOfString "location") reqMembers = .OK (8, .Full)
  off_prem : fieldOffset env (identOfString "premature") ctxMembers = .OK (0, .Bits .I32 .Unsigned 0 1)

theorem layout_u1 : Layout DebTrixie2026_92392_u1.prog.prog_comp_env := by
  refine ⟨⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    <;> decide
theorem layout_u0 : Layout DebTrixie2026_92392_u0.prog.prog_comp_env := by
  refine ⟨⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    <;> decide
theorem layout_d1 : Layout DebTrixie2026_92392_d1.prog.prog_comp_env := by
  refine ⟨⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    <;> decide
theorem layout_d0 : Layout DebTrixie2026_92392_d0.prog.prog_comp_env := by
  refine ⟨⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl⟩, ⟨_, rfl, rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    <;> decide

/-! ## 読み書きするメモリ -/

/-- 関数の引数・場面のメモリの番地と値。 -/
structure Ctx where
  dB : Block               -- data
  dO : P
  cB : Block               -- data->conn
  cO : P
  sB : Block               -- conn->scheme（U）／conn->handler（D）
  sO : P
  pB : Block               -- scheme->run（U だけ）
  pO : P
  muB : Block              -- data->multi
  muO : P
  muv : Val                -- data->multi の指す1バイト
  ms : Integers.Int        -- data->mstate
  rB : Block               -- フィルタの参照のセル ref
  rO : P

def F (ch : Chunk) (b : Block) (o : P) (v : Val) : HProp :=
  mapsto ch .Freeable b (Integers.Ptrofs.unsigned o) v

def oState (c : Ctx) : P := Integers.Ptrofs.add c.dO (Integers.Ptrofs.repr 8)
def oReq (c : Ctx) : P := Integers.Ptrofs.add c.dO (Integers.Ptrofs.repr 24)
def oDone (c : Ctx) : P := Integers.Ptrofs.add (oState c) (Integers.Ptrofs.repr 0)
def oNew (c : Ctx) : P := Integers.Ptrofs.add (oReq c) (Integers.Ptrofs.repr 0)
def oLoc (c : Ctx) : P := Integers.Ptrofs.add (oReq c) (Integers.Ptrofs.repr 8)
def oAt (o : P) (d : Z) : P := Integers.Ptrofs.add o (Integers.Ptrofs.repr d)

/-- フィルタが持つ `data` への参照のセル。 -/
def refCell (c : Ctx) (v : Val) : HProp := F Mptr c.rB c.rO v

/-- 読むだけのセル（`data` の3つと multi の1バイト）と、接続の部分 `K`。 -/
def RO (K : HProp) (c : Ctx) : HProp :=
  F Mptr c.dB (oAt c.dO 0) (.Vptr c.cB c.cO) ∗
  (F .Mint32 c.dB (oAt c.dO 40) (.Vint c.ms) ∗
  (F Mptr c.dB (oAt c.dO 48) (.Vptr c.muB c.muO) ∗
  (F .Mint8unsigned c.muB (oAt c.muO 0) c.muv ∗ K)))

/-- U の接続の部分: `conn->scheme->run->done` は NULL。 -/
def KU (c : Ctx) : HProp :=
  F Mptr c.cB (oAt c.cO 0) (.Vptr c.sB c.sO) ∗
  (F Mptr c.sB (oAt c.sO 0) (.Vptr c.pB c.pO) ∗
   F Mptr c.pB (oAt c.pO 0) nullV)

/-- D の接続の部分: `conn->handler->done` は NULL。 -/
def KD (c : Ctx) : HProp :=
  F Mptr c.cB (oAt c.cO 0) (.Vptr c.sB c.sO) ∗
   F Mptr c.sB (oAt c.sO 0) nullV

/-- 関数の所有するメモリ（局所変数を除く）。`w` は `state` のビットの単位、`nu`・`lo` は `req.newurl`・`req.location`、`r` は ref。 -/
def HS (K : HProp) (c : Ctx) (w : Integers.Int) (nu lo r : Val) : HProp :=
  refCell c r ∗
  (F Mptr c.dB (oNew c) nu ∗
  (F Mptr c.dB (oLoc c) lo ∗
  (F .Mint32 c.dB (oDone c) (.Vint w) ∗ RO K c)))

/-! ## 関数の仕様 -/

def tEasy : Ty := tptr (Ty.Tstruct (identOfString "Curl_easy") noattr)

/-- `multi_done(data, status, premature)` の仕様。`Post` は戻り値と、局所変数を除くメモリについての事後条件。 -/
def mdSpec (c : Ctx) (K : HProp) (status : Integers.Int) (prem : Bool) (w0 : Integers.Int)
    (nu0 lo0 r0 : Val) (Post : Val → HProp) : FunSpec where
  tyargs := [tEasy, tint, tbool]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr c.dB c.dO, .Vint status, Val.ofBool prem] ∧ HS K c w0 nu0 lo0 r0 hp
  post := Post
  measure := fun _ => 0

/-- P1 の事後条件: 戻り値は int、ref は NULL、ほかのセルは任意の値。 -/
def PostRef0 (K : HProp) (c : Ctx) : Val → HProp :=
  fun v hp => (∃ n, v = .Vint n) ∧ ∃ w nu lo, HS K c w nu lo nullV hp

/-- P0 の事後条件: 戻り値は 0、ref は data の番地、ほかのセルは任意の値。 -/
def PostRefData (K : HProp) (c : Ctx) : Val → HProp :=
  fun v hp => v = .Vint (Integers.Int.repr 0) ∧ ∃ w nu lo, HS K c w nu lo (.Vptr c.dB c.dO) hp


/-! ## 読み出し -/

structure LoadsS (c : Ctx) (w : Integers.Int) (nu lo : Val) (m : Mem) : Prop where
  conn : Mem.load Mptr m c.dB (Integers.Ptrofs.unsigned (oAt c.dO 0)) = some (.Vptr c.cB c.cO)
  ms : Mem.load .Mint32 m c.dB (Integers.Ptrofs.unsigned (oAt c.dO 40)) = some (.Vint c.ms)
  multi : Mem.load Mptr m c.dB (Integers.Ptrofs.unsigned (oAt c.dO 48)) = some (.Vptr c.muB c.muO)
  new : Mem.load Mptr m c.dB (Integers.Ptrofs.unsigned (oNew c)) = some nu
  loc : Mem.load Mptr m c.dB (Integers.Ptrofs.unsigned (oLoc c)) = some lo
  done : Mem.load .Mint32 m c.dB (Integers.Ptrofs.unsigned (oDone c)) = some (.Vint w)
  muv : Mem.weakValidPointer m c.muB (Integers.Ptrofs.unsigned (oAt c.muO 0)) = true

theorem HS_loads {K M : HProp} {c : Ctx} {w : Integers.Int} {nu lo r : Val} {hp : Heap} {m : Mem}
    (hnu : IsPtr nu) (hlo : IsPtr lo)
    (hH : (HS K c w nu lo r ∗ M) hp) (hag : Heap.Agrees hp m) :
    LoadsS c w nu lo m ∧ ∃ hk, K hk ∧ Heap.Agrees hk m := by
  obtain ⟨h0, a0, b0⟩ := sep_l hH hag
  obtain ⟨r1, d1, b1⟩ := sep_r a0 b0
  obtain ⟨h2, c2, a2⟩ := sep_l d1 b1
  obtain ⟨r2, d2, b2⟩ := sep_r d1 b1
  obtain ⟨h3, c3, a3⟩ := sep_l d2 b2
  obtain ⟨r3, d3, b3⟩ := sep_r d2 b2
  obtain ⟨h4, c4, a4⟩ := sep_l d3 b3
  obtain ⟨r4, d4, b4⟩ := sep_r d3 b3
  obtain ⟨h5, c5, a5⟩ := sep_l d4 b4
  obtain ⟨r5, d5, b5⟩ := sep_r d4 b4
  obtain ⟨h6, c6, a6⟩ := sep_l d5 b5
  obtain ⟨r6, d6, b6⟩ := sep_r d5 b5
  obtain ⟨h7, c7, a7⟩ := sep_l d6 b6
  obtain ⟨r7, d7, b7⟩ := sep_r d6 b6
  obtain ⟨h8, c8, a8⟩ := sep_l d7 b7
  obtain ⟨r8, d8, b8⟩ := sep_r d7 b7
  refine ⟨⟨?_, mapsto_load rfl c6 a6, ?_, ?_, ?_, mapsto_load rfl c4 a4,
    mapsto_weakValid rfl c8 a8 (by decide)⟩, r8, d8, b8⟩
  · rw [mapsto_load rfl c5 a5]; rfl
  · rw [mapsto_load rfl c7 a7]; rfl
  · rw [mapsto_load rfl c2 a2, loadResult_ptr hnu]
  · rw [mapsto_load rfl c3 a3, loadResult_ptr hlo]

structure LoadsKU (c : Ctx) (m : Mem) : Prop where
  scheme : Mem.load Mptr m c.cB (Integers.Ptrofs.unsigned (oAt c.cO 0)) = some (.Vptr c.sB c.sO)
  run : Mem.load Mptr m c.sB (Integers.Ptrofs.unsigned (oAt c.sO 0)) = some (.Vptr c.pB c.pO)
  done : Mem.load Mptr m c.pB (Integers.Ptrofs.unsigned (oAt c.pO 0)) = some nullV
  conn : Mem.weakValidPointer m c.cB (Integers.Ptrofs.unsigned c.cO) = true

theorem add0 (o : P) : Integers.Ptrofs.unsigned (oAt o 0) = Integers.Ptrofs.unsigned o := by
  unfold oAt
  rw [ptrofs_add_zero]

theorem KU_loads {c : Ctx} {hk : Heap} {m : Mem} (hK : KU c hk) (hag : Heap.Agrees hk m) :
    LoadsKU c m := by
  obtain ⟨h1, c1, a1⟩ := sep_l hK hag
  obtain ⟨r1, d1, b1⟩ := sep_r hK hag
  obtain ⟨h2, c2, a2⟩ := sep_l d1 b1
  obtain ⟨h3, c3, a3⟩ := sep_r d1 b1
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [mapsto_load rfl c1 a1]; rfl
  · rw [mapsto_load rfl c2 a2]; rfl
  · rw [mapsto_load rfl c3 a3]; rfl
  · have := mapsto_weakValid rfl c1 a1 (by decide)
    rwa [add0] at this

structure LoadsKD (c : Ctx) (m : Mem) : Prop where
  handler : Mem.load Mptr m c.cB (Integers.Ptrofs.unsigned (oAt c.cO 0)) = some (.Vptr c.sB c.sO)
  done : Mem.load Mptr m c.sB (Integers.Ptrofs.unsigned (oAt c.sO 0)) = some nullV

theorem KD_loads {c : Ctx} {hk : Heap} {m : Mem} (hK : KD c hk) (hag : Heap.Agrees hk m) :
    LoadsKD c m := by
  obtain ⟨h1, c1, a1⟩ := sep_l hK hag
  obtain ⟨h2, c2, a2⟩ := sep_r hK hag
  refine ⟨?_, ?_⟩
  · rw [mapsto_load rfl c1 a1]; rfl
  · rw [mapsto_load rfl c2 a2]; rfl

/-! ## 外部関数の仕様 -/

/-- 所有するメモリは空で、戻り値は `Q` を満たす。 -/
def anySpec (targs : List Ty) (tres : Ty) (Q : Val → Prop) : FunSpec where
  tyargs := targs
  tyres := tres
  cc := cc_default
  pre := fun _ hp => emp hp
  post := fun v hp => Q v ∧ emp hp
  measure := fun _ => 0

def anyInt : Val → Prop := fun v => ∃ n, v = .Vint n
def isZero : Val → Prop := fun v => v = .Vint (Integers.Int.repr 0)
def anyV : Val → Prop := fun _ => True

/-- `Curl_conn_ev_data_done(data, premature)`: フィルタは `data` への参照を手放す（ref を NULL にする）。 -/
def evSpec (c : Ctx) : FunSpec where
  tyargs := [tEasy, tbool]
  tyres := tvoid
  cc := cc_default
  pre := fun _ hp => ∃ v, refCell c v hp
  post := fun _ hp => refCell c nullV hp
  measure := fun _ => 0

def tReq : Ty := tptr (Ty.Tstruct (identOfString "SingleRequest") noattr)

/-- `Curl_req_done(&data->req, data, premature)`（P1）: ref を任意の値にし、任意の CURLcode を返す。 -/
def reqSpec1 (c : Ctx) : FunSpec where
  tyargs := [tReq, tEasy, tbool]
  tyres := tint
  cc := cc_default
  pre := fun _ hp => ∃ v, refCell c v hp
  post := fun v hp => anyInt v ∧ ∃ r, refCell c r hp
  measure := fun _ => 0

/-- `Curl_req_done(&data->req, data, premature)`（P0）: フィルタが `data` を指し直し（ref を data の番地にし）、0 を返す。 -/
def reqSpec0 (c : Ctx) : FunSpec where
  tyargs := [tReq, tEasy, tbool]
  tyres := tint
  cc := cc_default
  pre := fun _ hp => ∃ v, refCell c v hp
  post := fun v hp => isZero v ∧ refCell c (.Vptr c.dB c.dO) hp
  measure := fun _ => 0

/-- 局所変数 `mdctx` の4バイト。 -/
def mdAny (mb : Block) : HProp := Locs [(mb, 4)]
def mdInt (mb : Block) (n : Integers.Int) : HProp :=
  F .Mint32 mb (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.repr 0)) (.Vint n)

/-- `memset(&mdctx, 0, sizeof(mdctx))`: `mdctx` の4バイトを 0 にする。 -/
def memsetSpec (mb : Block) : FunSpec where
  tyargs := [tptr tvoid, tint, tulong]
  tyres := tptr tvoid
  cc := cc_default
  pre := fun _ hp => mdAny mb hp
  post := fun _ hp => mdInt mb (Integers.Int.repr 0) hp
  measure := fun _ => 0

/-- `Curl_cpool_return(...)`（U）・`Curl_cpool_do_locked(...)`（D）: `mdctx` を受け取り、中身を問わずに返す。 -/
def cpoolSpec (targs : List Ty) (mb : Block) : FunSpec where
  tyargs := targs
  tyres := tvoid
  cc := cc_default
  pre := fun _ hp => ∃ n, mdInt mb n hp
  post := fun _ hp => mdAny mb hp
  measure := fun _ => 0

/-- 外部関数 `id` が仕様 `S` を満たす（仮定）。 -/
structure Ext (ge : CGenv) (id : Ident) (S : FunSpec) where
  b : Block
  fd : FunDef
  sym : Genv.findSymbol ge.genv_genv id = some b
  fp : FuncPtr ge b fd
  ty : typeOfFundef fd = .Tfunction S.tyargs S.tyres S.cc
  sat : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fd S vs


/-! ## 式の値 -/

abbrev iD : Ident := identOfString "data"
abbrev tsE : Ty := Ty.Tstruct (identOfString "Curl_easy") noattr

/-- `*data` -/
abbrev dEx : Expr := .Ederef (.Etempvar iD tEasy) tsE

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

theorem ev_dEx {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalExpr ge e le m dEx (.Vptr c.dB c.dO) :=
  EvalExpr.Elvalue _ _ _ .Full _ (EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ hle)) (DerefLoc.copy rfl)

/-- `data->fld`（読む）。 -/
theorem ev_dfld (L : Layout ge.genv_cenv) {c : Ctx} {fld : Ident} {ty : Ty} {chunk : Chunk}
    {δ : Z} {v : Val} (hle : le.get iD = some (.Vptr c.dB c.dO))
    (hoff : fieldOffset ge.genv_cenv fld easyMembers = .OK (δ, .Full))
    (hacc : accessMode ty = .By_value chunk)
    (hload : Mem.load chunk m c.dB (Integers.Ptrofs.unsigned (oAt c.dO δ)) = some v) :
    EvalExpr ge e le m (.Efield dEx fld ty) v := by
  obtain ⟨co, hco, hm⟩ := L.co_easy
  exact EvalExpr.Elvalue _ _ _ .Full v
    (EvalLvalue.Efield_struct _ fld ty _ _ _ co noattr δ .Full (ev_dEx hle) rfl hco (hm ▸ hoff))
    (DerefLoc.value chunk v hacc hload)

/-- `data->state` -/
theorem ev_dstate (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalExpr ge e le m (.Efield dEx (identOfString "state") (Ty.Tstruct (identOfString "UrlState") noattr))
      (.Vptr c.dB (oState c)) := by
  obtain ⟨co, hco, hm⟩ := L.co_easy
  exact EvalExpr.Elvalue _ _ _ .Full _
    (EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 8 .Full (ev_dEx hle) rfl hco (hm ▸ L.off_state))
    (DerefLoc.copy rfl)

/-- `data->req` -/
theorem ev_dreq (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalExpr ge e le m (.Efield dEx (identOfString "req") (Ty.Tstruct (identOfString "SingleRequest") noattr))
      (.Vptr c.dB (oReq c)) := by
  obtain ⟨co, hco, hm⟩ := L.co_easy
  exact EvalExpr.Elvalue _ _ _ .Full _
    (EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 24 .Full (ev_dEx hle) rfl hco (hm ▸ L.off_req))
    (DerefLoc.copy rfl)

/-- `&data->req` -/
theorem ev_addr_req (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalExpr ge e le m (.Eaddrof (.Efield dEx (identOfString "req")
      (Ty.Tstruct (identOfString "SingleRequest") noattr)) tReq) (.Vptr c.dB (oReq c)) := by
  obtain ⟨co, hco, hm⟩ := L.co_easy
  exact EvalExpr.Eaddrof _ _ _ _
    (EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 24 .Full (ev_dEx hle) rfl hco (hm ▸ L.off_req))

/-- `&data->state.netrc` -/
theorem ev_addr_netrc (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalExpr ge e le m (.Eaddrof (.Efield (.Efield dEx (identOfString "state")
      (Ty.Tstruct (identOfString "UrlState") noattr)) (identOfString "netrc")
      (Ty.Tstruct (identOfString "store_netrc") noattr))
      (tptr (Ty.Tstruct (identOfString "store_netrc") noattr))) (.Vptr c.dB (oAt (oState c) 8)) := by
  obtain ⟨co, hco, hm⟩ := L.co_state
  exact EvalExpr.Eaddrof _ _ _ _
    (EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 8 .Full (ev_dstate L hle) rfl hco (hm ▸ L.off_netrc))

/-- `data->req.newurl`・`data->req.location` の左辺値。 -/
theorem lv_new (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalLvalue ge e le m (.Efield (.Efield dEx (identOfString "req")
      (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "newurl") (tptr tschar))
      c.dB (oNew c) .Full := by
  obtain ⟨co, hco, hm⟩ := L.co_req
  exact EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 0 .Full (ev_dreq L hle) rfl hco (hm ▸ L.off_newurl)

theorem lv_loc (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalLvalue ge e le m (.Efield (.Efield dEx (identOfString "req")
      (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "location") (tptr tschar))
      c.dB (oLoc c) .Full := by
  obtain ⟨co, hco, hm⟩ := L.co_req
  exact EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 8 .Full (ev_dreq L hle) rfl hco (hm ▸ L.off_location)

theorem lv_done (L : Layout ge.genv_cenv) {c : Ctx} (hle : le.get iD = some (.Vptr c.dB c.dO)) :
    EvalLvalue ge e le m (.Efield (.Efield dEx (identOfString "state")
      (Ty.Tstruct (identOfString "UrlState") noattr)) (identOfString "done") tint)
      c.dB (oDone c) (.Bits .I32 .Unsigned 0 1) := by
  obtain ⟨co, hco, hm⟩ := L.co_state
  exact EvalLvalue.Efield_struct _ _ _ _ _ _ co noattr 0 _ (ev_dstate L hle) rfl hco (hm ▸ L.off_done)

theorem ev_new (L : Layout ge.genv_cenv) {c : Ctx} {v : Val} (hle : le.get iD = some (.Vptr c.dB c.dO))
    (hload : Mem.load Mptr m c.dB (Integers.Ptrofs.unsigned (oNew c)) = some v) :
    EvalExpr ge e le m (.Efield (.Efield dEx (identOfString "req")
      (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "newurl") (tptr tschar)) v :=
  EvalExpr.Elvalue _ _ _ _ _ (lv_new L hle) (DerefLoc.value Mptr v rfl hload)

theorem ev_loc (L : Layout ge.genv_cenv) {c : Ctx} {v : Val} (hle : le.get iD = some (.Vptr c.dB c.dO))
    (hload : Mem.load Mptr m c.dB (Integers.Ptrofs.unsigned (oLoc c)) = some v) :
    EvalExpr ge e le m (.Efield (.Efield dEx (identOfString "req")
      (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "location") (tptr tschar)) v :=
  EvalExpr.Elvalue _ _ _ _ _ (lv_loc L hle) (DerefLoc.value Mptr v rfl hload)

theorem ev_done (L : Layout ge.genv_cenv) {c : Ctx} {w : Integers.Int} (hle : le.get iD = some (.Vptr c.dB c.dO))
    (hload : Mem.load .Mint32 m c.dB (Integers.Ptrofs.unsigned (oDone c)) = some (.Vint w)) :
    EvalExpr ge e le m (.Efield (.Efield dEx (identOfString "state")
      (Ty.Tstruct (identOfString "UrlState") noattr)) (identOfString "done") tint)
      (.Vint (Cop.bitfieldExtract .I32 .Unsigned 0 1 w)) :=
  EvalExpr.Elvalue _ _ _ _ _ (lv_done L hle)
    (DerefLoc.bitfield .I32 .Unsigned 0 1 _
      (Cop.LoadBitfield.intro .I32 .Signed noattr .Unsigned 0 1 m _ w (by decide) (by decide)
        (by decide) (by decide) (by decide) hload))

/-- `p->fld`（`p` は一時変数、構造体 `sid` の1つ目のフィールド、オフセット 0）。 -/
theorem ev_pfld0 {p sid fld : Ident} {ty : Ty} {chunk : Chunk} {co : Composite}
    {b : Block} {o : P} {v : Val} (hle : le.get p = some (.Vptr b o))
    (hco : ge.genv_cenv.get sid = some co)
    (hfld : fieldOffset ge.genv_cenv fld co.co_members = .OK (0, .Full))
    (hacc : accessMode ty = .By_value chunk)
    (hload : Mem.load chunk m b (Integers.Ptrofs.unsigned (oAt o 0)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) fld ty) v :=
  eval_field hle hco hfld hacc hload

end ev

/-! ## 呼び出し -/

theorem call_ext_some {ge : CGenv} {f : Function} {id : Ident} {S : FunSpec} (X : Ext ge id S)
    (tid : Ident) (al : List Expr) (E : Env) (hE : E.get id = none)
    (l : List (Ident × Val)) (Hpre Hkeep : HProp) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al S.tyargs vargs)
    (hpre : ∀ h, Hpre h → S.pre vargs h) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (Hpre ∗ Hkeep))
      (.Scall (some tid) (.Evar id (.Tfunction S.tyargs S.tyres S.cc)) al)
      (.only (fun e le hp => ∃ v, LocalSt E (setLocal l tid v) (S.post v ∗ Hkeep) e le hp)) :=
  Deb2026_3805C.call_some ge _ f S tid _ al E l Hpre Hkeep vargs X.b X.fd S.post X.sat X.fp X.ty rfl
    (fun _ _ _ => eval_callee_global hE X.sym rfl) hargs hpre (fun _ _ h => h)

theorem call_ext_none {ge : CGenv} {f : Function} {id : Ident} {S : FunSpec} (X : Ext ge id S)
    (al : List Expr) (E : Env) (hE : E.get id = none)
    (l : List (Ident × Val)) (Hpre Hkeep : HProp) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al S.tyargs vargs)
    (hpre : ∀ h, Hpre h → S.pre vargs h) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (Hpre ∗ Hkeep))
      (.Scall none (.Evar id (.Tfunction S.tyargs S.tyres S.cc)) al)
      (.only (fun e le hp => ∃ v, LocalSt E l (S.post v ∗ Hkeep) e le hp)) := by
  refine triple_call ge _ f S none _ al _ _ X.b X.fd X.sat X.fp X.ty rfl
    (fun e le hp m hP _ => ?_)
  obtain ⟨he, hT, h1, h2, hd, heq, hH1, hH2⟩ := hP
  subst he
  exact ⟨vargs, h1, h2, hd, heq, eval_callee_global hE X.sym rfl, hargs le m hT, hpre h1 hH1,
    fun v h1' hS hd' => ⟨v, rfl, hT, h1', h2, hd', rfl, hS, hH2⟩⟩


/-! ## 規則 -/

theorem only_mono {ge fe f} {P Q Q' : Sep.Assn} {s : Stmt}
    (h : Triple ge fe f P s (.only Q)) (hq : ∀ e le hp, Q e le hp → Q' e le hp) :
    Triple ge fe f P s (.only Q') :=
  triple_conseq ge fe f h (fun _ _ _ x => x) hq (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)

theorem pre_mono {ge fe f} {P P' : Sep.Assn} {s : Stmt} {R : Sep.ExitConds}
    (h : Triple ge fe f P s R) (hp : ∀ e le hp, P' e le hp → P e le hp) :
    Triple ge fe f P' s R :=
  triple_conseq ge fe f h hp (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)

/-- 呼び出しの結果（存在と純粋な事実）を取り出して続ける。 -/
theorem seq_exq {ge fe f} {α : Sort _} {P : Sep.Assn} {Q : α → Prop} {A : α → Sep.Assn}
    {s1 s2 : Stmt} {R : Sep.ExitConds}
    (h1 : Triple ge fe f P s1 (.only (fun e le hp => ∃ x, Q x ∧ A x e le hp)))
    (h2 : ∀ x, Q x → Triple ge fe f (A x) s2 R) :
    Triple ge fe f P (.Ssequence s1 s2) R :=
  triple_seq_fwd ge fe f P _ R s1 s2 h1
    (triple_exists ge fe f _ s2 R (fun x => Case1C.triple_pure ge fe f (Q x) (A x) s2 R (h2 x)))

/-- 所有が空の外部関数の呼び出し（戻り値を一時変数に入れる）。 -/
theorem call_any_some {ge : CGenv} {f : Function} {id : Ident} {targs : List Ty} {tres : Ty}
    {Q : Val → Prop} (X : Ext ge id (anySpec targs tres Q))
    (tid : Ident) (al : List Expr) (E : Env) (hE : E.get id = none)
    (l : List (Ident × Val)) (Hh : HProp) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al targs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l Hh)
      (.Scall (some tid) (.Evar id (.Tfunction targs tres cc_default)) al)
      (.only (fun e le hp => ∃ v, Q v ∧ LocalSt E (setLocal l tid v) Hh e le hp)) := by
  have h := call_ext_some (f := f) X tid al E hE l emp Hh vargs hargs (fun _ h => h)
  rw [emp_sep_eq] at h
  refine only_mono h (fun e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨hq, h1e⟩, hH⟩ => ⟨v, hq, he, hT, ?_⟩)
  rw [emp] at h1e
  subst h1e heq
  rw [Heap.emp_union]
  exact hH

/-- 所有が空の外部関数の呼び出し（戻り値を捨てる）。 -/
theorem call_any_none {ge : CGenv} {f : Function} {id : Ident} {targs : List Ty} {tres : Ty}
    {Q : Val → Prop} (X : Ext ge id (anySpec targs tres Q))
    (al : List Expr) (E : Env) (hE : E.get id = none)
    (l : List (Ident × Val)) (Hh : HProp) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al targs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l Hh)
      (.Scall none (.Evar id (.Tfunction targs tres cc_default)) al)
      (.only (LocalSt E l Hh)) := by
  have h := call_ext_none (f := f) X al E hE l emp Hh vargs hargs (fun _ h => h)
  rw [emp_sep_eq] at h
  refine only_mono h (fun e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨_, h1e⟩, hH⟩ => ⟨he, hT, ?_⟩)
  rw [emp] at h1e
  subst h1e heq
  rw [Heap.emp_union]
  exact hH

theorem HS_ref {K M : HProp} {c : Ctx} {w : Integers.Int} {nu lo r : Val} :
    (HS K c w nu lo r ∗ M) = refCell c r ∗ ((F Mptr c.dB (oNew c) nu ∗
      (F Mptr c.dB (oLoc c) lo ∗ (F .Mint32 c.dB (oDone c) (.Vint w) ∗ RO K c))) ∗ M) := by
  unfold HS; rw [sep_assoc_eq]

/-- `Curl_conn_ev_data_done(data, premature)`: ref を NULL にする。 -/
theorem call_ev {ge : CGenv} {f : Function} {c : Ctx} (X : Ext ge (identOfString "Curl_conn_ev_data_done") (evSpec c))
    (al : List Expr) (E : Env) (hE : E.get (identOfString "Curl_conn_ev_data_done") = none)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al (evSpec c).tyargs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Scall none (.Evar (identOfString "Curl_conn_ev_data_done") (.Tfunction (evSpec c).tyargs (evSpec c).tyres (evSpec c).cc)) al)
      (.only (LocalSt E l (HS K c w nu lo nullV ∗ M))) := by
  rw [HS_ref]
  refine only_mono (call_ext_none X al E hE l _ _ vargs hargs (fun h hh => ⟨r, hh⟩)) ?_
  intro e le hp ⟨v, hl⟩
  rw [HS_ref]
  exact hl

/-- `Curl_req_done(...)`（P1 の仕様）。 -/
theorem call_req1 {ge : CGenv} {f : Function} {c : Ctx} (X : Ext ge (identOfString "Curl_req_done") (reqSpec1 c))
    (tid : Ident) (al : List Expr) (E : Env) (hE : E.get (identOfString "Curl_req_done") = none)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al (reqSpec1 c).tyargs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Scall (some tid) (.Evar (identOfString "Curl_req_done") (.Tfunction (reqSpec1 c).tyargs (reqSpec1 c).tyres (reqSpec1 c).cc)) al)
      (.only (fun e le hp => ∃ v, anyInt v ∧ ∃ r', LocalSt E (setLocal l tid v) (HS K c w nu lo r' ∗ M) e le hp)) := by
  rw [HS_ref]
  refine only_mono (call_ext_some X tid al E hE l _ _ vargs hargs (fun h hh => ⟨r, hh⟩)) ?_
  intro e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨hv, r', hr⟩, hk⟩
  refine ⟨v, hv, r', he, hT, ?_⟩
  rw [HS_ref]
  exact ⟨h1, h2, hd, heq, hr, hk⟩

/-- `Curl_req_done(...)`（P0 の仕様）。 -/
theorem call_req0 {ge : CGenv} {f : Function} {c : Ctx} (X : Ext ge (identOfString "Curl_req_done") (reqSpec0 c))
    (tid : Ident) (al : List Expr) (E : Env) (hE : E.get (identOfString "Curl_req_done") = none)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al (reqSpec0 c).tyargs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Scall (some tid) (.Evar (identOfString "Curl_req_done") (.Tfunction (reqSpec0 c).tyargs (reqSpec0 c).tyres (reqSpec0 c).cc)) al)
      (.only (LocalSt E (setLocal l tid (.Vint (Integers.Int.repr 0))) (HS K c w nu lo (.Vptr c.dB c.dO) ∗ M))) := by
  rw [HS_ref]
  refine only_mono (call_ext_some X tid al E hE l _ _ vargs hargs (fun h hh => ⟨r, hh⟩)) ?_
  intro e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨hv, hr⟩, hk⟩
  rw [isZero] at hv
  subst hv
  refine ⟨he, hT, ?_⟩
  rw [HS_ref]
  exact ⟨h1, h2, hd, heq, hr, hk⟩

/-- `memset(&mdctx, 0, sizeof(mdctx))` -/
theorem call_memset {ge : CGenv} {f : Function} {mb : Block} (X : Ext ge (identOfString "memset") (memsetSpec mb))
    (al : List Expr) (E : Env) (hE : E.get (identOfString "memset") = none)
    (l : List (Ident × Val)) (Hh : HProp) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al (memsetSpec mb).tyargs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (Hh ∗ mdAny mb))
      (.Scall none (.Evar (identOfString "memset") (.Tfunction (memsetSpec mb).tyargs (memsetSpec mb).tyres (memsetSpec mb).cc)) al)
      (.only (LocalSt E l (Hh ∗ mdInt mb (Integers.Int.repr 0)))) := by
  rw [sep_comm_eq]
  refine only_mono (call_ext_none X al E hE l _ _ vargs hargs (fun h hh => hh)) ?_
  intro e le hp ⟨v, hl⟩
  rw [sep_comm_eq]
  exact hl

/-- `Curl_cpool_return(...)`・`Curl_cpool_do_locked(...)` -/
theorem call_cpool {ge : CGenv} {f : Function} {id : Ident} {targs : List Ty} {mb : Block}
    (X : Ext ge id (cpoolSpec targs mb))
    (al : List Expr) (E : Env) (hE : E.get id = none)
    (l : List (Ident × Val)) (Hh : HProp) (n : Integers.Int) (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E le m al targs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (Hh ∗ mdInt mb n))
      (.Scall none (.Evar id (.Tfunction targs tvoid cc_default)) al)
      (.only (LocalSt E l (Hh ∗ mdAny mb))) := by
  rw [sep_comm_eq]
  refine only_mono (call_ext_none X al E hE l _ _ vargs hargs (fun h hh => ⟨n, hh⟩)) ?_
  intro e le hp ⟨v, hl⟩
  rw [sep_comm_eq]
  exact hl

/-! ## 書き込み -/

theorem HS_new {K M : HProp} {c : Ctx} {w : Integers.Int} {nu lo r : Val} :
    (HS K c w nu lo r ∗ M) = F Mptr c.dB (oNew c) nu ∗ ((refCell c r ∗
      (F Mptr c.dB (oLoc c) lo ∗ (F .Mint32 c.dB (oDone c) (.Vint w) ∗ RO K c))) ∗ M) := by
  unfold HS; rw [sep_left_comm_eq (refCell c r) (F Mptr c.dB (oNew c) nu), sep_assoc_eq]

theorem HS_loc {K M : HProp} {c : Ctx} {w : Integers.Int} {nu lo r : Val} :
    (HS K c w nu lo r ∗ M) = F Mptr c.dB (oLoc c) lo ∗ ((refCell c r ∗
      (F Mptr c.dB (oNew c) nu ∗ (F .Mint32 c.dB (oDone c) (.Vint w) ∗ RO K c))) ∗ M) := by
  unfold HS; rw [sep_left_comm_eq (F Mptr c.dB (oNew c) nu) (F Mptr c.dB (oLoc c) lo), sep_left_comm_eq (refCell c r) (F Mptr c.dB (oLoc c) lo), sep_assoc_eq]

theorem HS_done {K M : HProp} {c : Ctx} {w : Integers.Int} {nu lo r : Val} :
    (HS K c w nu lo r ∗ M) = F .Mint32 c.dB (oDone c) (.Vint w) ∗ ((refCell c r ∗
      (F Mptr c.dB (oNew c) nu ∗ (F Mptr c.dB (oLoc c) lo ∗ RO K c))) ∗ M) := by
  unfold HS
  rw [sep_left_comm_eq (F Mptr c.dB (oLoc c) lo) (F .Mint32 c.dB (oDone c) (.Vint w)), sep_left_comm_eq (F Mptr c.dB (oNew c) nu) (F .Mint32 c.dB (oDone c) (.Vint w)), sep_left_comm_eq (refCell c r) (F .Mint32 c.dB (oDone c) (.Vint w)), sep_assoc_eq]

abbrev nullE : Expr := .Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)

theorem ev_null {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem} :
    ∃ v2, EvalExpr ge e le m nullE v2 ∧ Cop.semCast v2 (tptr tvoid) (tptr tschar) m = some nullV :=
  ⟨nullV, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl, rfl⟩

/-- `data->req.newurl = NULL;` -/
theorem assign_new {ge : CGenv} {f : Function} (L : Layout ge.genv_cenv) {c : Ctx} (E : Env)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val)
    (hd : (iD, Val.Vptr c.dB c.dO) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Sassign (.Efield (.Efield dEx (identOfString "req")
        (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "newurl") (tptr tschar)) nullE)
      (.only (LocalSt E l (HS K c w nullV lo r ∗ M))) := by
  rw [HS_new, HS_new]
  exact Deb2026_3805C.assign_cell ge _ f E l _ _ _ Mptr c.dB (oNew c) _ nu nullV rfl rfl
    (fun le m hT => lv_new L (hT.get hd)) (fun _ _ _ => ev_null)

/-- `data->req.location = NULL;` -/
theorem assign_loc {ge : CGenv} {f : Function} (L : Layout ge.genv_cenv) {c : Ctx} (E : Env)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val)
    (hd : (iD, Val.Vptr c.dB c.dO) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Sassign (.Efield (.Efield dEx (identOfString "req")
        (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "location") (tptr tschar)) nullE)
      (.only (LocalSt E l (HS K c w nu nullV r ∗ M))) := by
  rw [HS_loc, HS_loc]
  exact Deb2026_3805C.assign_cell ge _ f E l _ _ _ Mptr c.dB (oLoc c) _ lo nullV rfl rfl
    (fun le m hT => lv_loc L (hT.get hd)) (fun _ _ _ => ev_null)

def setBit0 (w n : Integers.Int) : Integers.Int :=
  Integers.Int.bitfield_insert (Cop.firstBit .I32 0 1).toNat 1 w n

/-- `data->state.done = TRUE;`（U） -/
theorem assign_done {ge : CGenv} {f : Function} (L : Layout ge.genv_cenv) {c : Ctx} (E : Env)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val)
    (hd : (iD, Val.Vptr c.dB c.dO) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Sassign (.Efield (.Efield dEx (identOfString "state")
        (Ty.Tstruct (identOfString "UrlState") noattr)) (identOfString "done") tint)
        (.Econst_int (Integers.Int.repr 1) tint))
      (.only (LocalSt E l (HS K c (setBit0 w (Integers.Int.repr 1)) nu lo r ∗ M))) := by
  rw [HS_done, HS_done]
  refine Case2C.triple_assign_bitfield ge _ f _ _ _ _ .Freeable c.dB (oDone c) 0 rfl rfl rfl
    (by decide) (by decide) (fun e le hp m hP _ => ?_)
  obtain ⟨he, hT, h1, h2, hd12, heq, hm, hr⟩ := hP
  subst he
  exact ⟨w, Integers.Int.repr 1, h1, h2, hd12, heq, hm, lv_done L (hT.get hd),
    ⟨_, EvalExpr.Econst_int _ _, rfl⟩, fun h1' hm' hd' => ⟨rfl, hT, h1', h2, hd', rfl, hm', hr⟩⟩

abbrev iM : Ident := identOfString "mdctx"
abbrev tsM : Ty := Ty.Tstruct (identOfString "multi_done_ctx") noattr

/-- `mdctx.premature = premature;` -/
theorem assign_prem {ge : CGenv} {f : Function} (L : Layout ge.genv_cenv) (E : Env) (mb : Block)
    (hE : E.get iM = some (mb, tsM))
    (l : List (Ident × Val)) (Hh : HProp) (n : Integers.Int) (b : Bool)
    (hpv : (identOfString "premature", Val.ofBool b) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (Hh ∗ mdInt mb n))
      (.Sassign (.Efield (.Evar iM tsM) (identOfString "premature") tint)
        (.Etempvar (identOfString "premature") tbool))
      (.only (LocalSt E l (Hh ∗ mdInt mb (setBit0 n (Integers.Int.repr (if b then 1 else 0)))))) := by
  rw [sep_comm_eq, sep_comm_eq Hh]
  obtain ⟨co, hco, hm, _⟩ := L.co_ctx
  refine Case2C.triple_assign_bitfield ge _ f _ _ _ _ .Freeable mb
    (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.repr 0)) 0 rfl rfl rfl
    (by decide) (by decide) (fun e le hp m hP _ => ?_)
  obtain ⟨he, hT, h1, h2, hd12, heq, hmi, hr⟩ := hP
  subst he
  refine ⟨n, Integers.Int.repr (if b then 1 else 0), h1, h2, hd12, heq, hmi,
    EvalLvalue.Efield_struct _ _ _ mb Integers.Ptrofs.zero _ co noattr 0 _
      (EvalExpr.Elvalue _ _ _ .Full _ (EvalLvalue.Evar_local _ _ _ hE) (DerefLoc.copy rfl))
      rfl hco (hm ▸ L.off_prem),
    ⟨_, EvalExpr.Etempvar _ _ _ (hT.get hpv), ?_⟩, fun h1' hm' hd' => ⟨rfl, hT, h1', h2, hd', rfl, hm', hr⟩⟩
  cases b <;> rfl

/-! ## 入口と出口 -/

/-- 局所変数 `mdctx` だけを持つ環境。 -/
def envM (mb : Block) : Env := emptyEnv.set iM (mb, tsM)

theorem envM_get (mb : Block) : (envM mb).get iM = some (mb, tsM) := PTree.gss _ _ _

/-- 局所変数でない名前は環境に無い。 -/
theorem envM_none (mb : Block) (id : Ident) (h : id ≠ iM) : (envM mb).get id = none := by
  unfold envM
  rw [PTree.gso _ _ _ _ (Ne.symm h)]
  exact PTree.gempty _

abbrev iS : Ident := identOfString "status"
abbrev iP : Ident := identOfString "premature"

abbrev L0 (c : Ctx) (status : Integers.Int) (prem : Bool) : List (Ident × Val) :=
  [(iD, .Vptr c.dB c.dO), (iS, .Vint status), (iP, Val.ofBool prem)]

theorem blocks_envM (ce : CompositeEnv) (mb : Block) (h4 : sizeof ce tsM = 4) :
    blocksOfEnv ce (envM mb) = [(mb, 0, 4)] := by
  show [(mb, 0, sizeof ce tsM)] = _
  rw [h4]

/-- 局所変数を解放する `return result;`。 -/
theorem ret_result (ge fe f) (mb : Block) (h4 : sizeof ge.genv_cenv tsM = 4)
    (l : List (Ident × Val)) (Hk : HProp) (n : Integers.Int) (Ret : Val → HProp)
    (hl : (identOfString "result", .Vint n) ∈ l) (hf : f.fn_return = tint)
    (hret : ∀ hp, Hk hp → Ret (.Vint n) hp) :
    Triple ge fe f (LocalSt (envM mb) l (Hk ∗ mdAny mb))
      (.Sreturn (some (.Etempvar (identOfString "result") tint)))
      { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Ret } := by
  refine Case3C.ret_locs ge _ _ (envM mb) _ Hk [(mb, 4)] _ (.Vint n) (.Vint n) _
    (fun le _ _ hT _ _ => EvalExpr.Etempvar _ _ _ (hT.get hl)) (fun m => ?_) ?_ ?_ hret
  · rw [hf]; rfl
  · rw [blocks_envM _ mb h4]
    intro x hx
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    subst hx
    exact ⟨mb, 4, rfl, by simp⟩
  · rw [blocks_envM _ mb h4]
    simp

/-- 関数の入口（局所変数 `mdctx` を割り当てる）。 -/
theorem entry (ge : CGenv) (f : Function) (c : Ctx) (K : HProp) (status : Integers.Int) (prem : Bool)
    (w0 : Integers.Int) (nu0 lo0 r0 : Val) (Post : Val → HProp)
    (h4 : sizeof ge.genv_cenv tsM = 4)
    (hvars : f.fn_vars = [(iM, tsM)])
    (hnp : listNorepet (varNames f.fn_params))
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (hbind : ∀ v1 v2 v3, ∃ le, bindParameterTemps f.fn_params [v1, v2, v3] (createUndefTemps f.fn_temps) = some le
      ∧ le.get iD = some v1 ∧ le.get iS = some v2 ∧ le.get iP = some v3)
    (body : ∀ mb, Triple ge (FunctionEntry2 ge) f
      (LocalSt (envM mb) (L0 c status prem) (HS K c w0 nu0 lo0 r0 ∗ mdAny mb))
      f.fn_body (Case5C.RR Post Sep.Assn.no)) (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f) (mdSpec c K status prem w0 nu0 lo0 r0 Post) vs := by
  by_cases hvs : vs = [.Vptr c.dB c.dO, .Vint status, Val.ofBool prem]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  have hnv : listNorepet (varNames f.fn_vars) := by rw [hvars]; decide
  let Pb : Sep.Assn := fun e le hp => ∃ mb : Block,
    LocalSt (envM mb) (L0 c status prem) (HS K c w0 nu0 lo0 r0 ∗ mdAny mb) e le hp
  refine satisfies_internal ge (FunctionEntry2 ge) f _ _ Pb
    (fun m hp hf hpre hd hag => ?_) ?_
  · let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv tsM)
    have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (envM a1.2) a1.1 := by
      rw [hvars]
      exact .cons _ _ _ _ _ _ _ _ _ rfl (.nil _ _)
    obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv
      (by
        intro v hv
        rw [hvars] at hv
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
        subst hv
        rw [h4]; decide)
      (Heap.union hp hf) hag
    have hL : mdAny a1.2 hl := by
      have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
      rw [hvars] at this
      simp only [Case3C.locsOf, envM_get] at this
      rw [h4] at this
      exact this
    obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
    obtain ⟨le, hb, g1, g2, g3⟩ := hbind (.Vptr c.dB c.dO) (.Vint status) (Val.ofBool prem)
    refine ⟨envM a1.2, le, a1.1, hl, FunctionEntry2.intro hnv hnp hdisj hav hb,
      Heap.disjoint_union_left.mpr ⟨hd, Heap.disjoint_comm dfh⟩, ?_, ?_⟩
    · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
      exact hagl
    · refine ⟨a1.2, rfl, ?_, ⟨hp, hl, dph, rfl, hpre.2, hL⟩⟩
      exact TempsHold_cons g1 (TempsHold_cons g2 (TempsHold_cons g3 (TempsHold_nil _)))
  · refine Sep.triple_exists ge _ _ _ _ _ (fun mb => ?_)
    exact body mb

/-! ## `switch(status)`（4つの翻訳単位で同じ形） -/

abbrev SL : LStmts :=
  .LScons (some 42) .Sskip
    (.LScons (some 26) .Sskip
      (.LScons (some 23)
        (.Ssequence (.Sset iP (.Ecast (.Econst_int (Integers.Int.repr 1) tint) tbool))
          (.Sloop .Sskip .Sbreak))
        (.LScons none .Sbreak .LSnil)))

theorem setLocal_same {l : List (Ident × Val)} {id : Ident} {v : Val} {le : TempEnv}
    (hT : TempsHold l le) (hm : (id, v) ∈ l) : TempsHold (setLocal l id v) le :=
  TempsHold_cons (hT.get hm) (TempsHold_mono (fun _ hq => (mem_dropId hq).1) hT)

theorem switch_prem (ge fe f) (E : Env) (l : List (Ident × Val)) (H : HProp)
    (status : Integers.Int) (prem : Bool)
    (hs : (iS, Val.Vint status) ∈ l) (hpm : (iP, Val.ofBool prem) ∈ l) :
    Triple ge fe f (LocalSt E l H) (.Sswitch (.Etempvar iS tint) SL)
      (.only (fun e le hp => ∃ b, LocalSt E (setLocal l iP (Val.ofBool b)) H e le hp)) := by
  let Q : Sep.Assn := fun e le hp => ∃ b, LocalSt E (setLocal l iP (Val.ofBool b)) H e le hp
  let X : Sep.ExitConds := { normal := Q, brk := Q, cont := Sep.Assn.no, ret := fun _ _ => False }
  have hbrk : ∀ P : Sep.Assn, (∀ e le hp, P e le hp → Q e le hp) →
      Triple ge fe f P (.Ssequence .Sbreak .Sskip) X :=
    fun P hPQ => Sep.triple_seq ge fe f P Sep.Assn.no X _ _
      (Sep.triple_conseq ge fe f (Sep.triple_break ge fe f P) (fun _ _ _ x => x)
        (fun _ _ _ x => x) (fun _ _ _ x => hPQ _ _ _ x) (fun _ _ _ x => x) (fun _ _ x => x))
      (Sep.triple_vacuous ge fe f _ _)
  have hskip : ∀ (P : Sep.Assn) (s : Stmt), Triple ge fe f P s X → Triple ge fe f P (.Ssequence .Sskip s) X :=
    fun P s h => Sep.triple_seq ge fe f P P X _ _ (triple_weaken_only ge fe f (Sep.triple_skip ge fe f P)) h
  have hdef : ∀ e le hp, LocalSt E l H e le hp → Q e le hp :=
    fun e le hp ⟨he, hT, hH⟩ => ⟨prem, he, setLocal_same hT hpm, hH⟩
  have h23 : Triple ge fe f (LocalSt E l H)
      (seqOfLabeledStatement (.LScons (some 23)
        (.Ssequence (.Sset iP (.Ecast (.Econst_int (Integers.Int.repr 1) tint) tbool))
          (.Sloop .Sskip .Sbreak))
        (.LScons none .Sbreak .LSnil))) X := by
    refine Sep.triple_seq ge fe f _ (LocalSt E (setLocal l iP (Val.ofBool true)) H) X _ _ ?_ ?_
    · refine triple_weaken_only ge fe f (triple_seq_fwd ge fe f _ _ _ _ _
        (triple_set_local_fwd ge fe f E l H iP _ (Val.ofBool true)
          (fun _ _ _ _ _ _ => EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl))
        (Case5C.triple_nop_loop ge fe f _))
    · exact hbrk _ (fun e le hp h => ⟨true, h⟩)
  refine triple_switch_const ge fe f _ _ _ _ (Integers.Int.unsigned status) ?_
    (fun e le hp' m hP _ => ⟨_, EvalExpr.Etempvar _ _ _ (hP.2.1.get hs), rfl⟩)
  generalize Integers.Int.unsigned status = n
  by_cases h42 : (42 : Z) = n
  · simp only [selectSwitch, selectSwitchCase, h42, if_true]
    exact hskip _ _ (hskip _ _ h23)
  by_cases h26 : (26 : Z) = n
  · simp only [selectSwitch, selectSwitchCase, h42, h26, if_true, if_false]
    exact hskip _ _ h23
  by_cases h23' : (23 : Z) = n
  · simp only [selectSwitch, selectSwitchCase, h42, h26, h23', if_true, if_false]
    exact h23
  · simp only [selectSwitch, selectSwitchCase, selectSwitchDefault, h42, h26, h23', if_false,
      seqOfLabeledStatement]
    exact hbrk _ hdef

/-! ## 接続の部分のレイアウト -/

structure LayoutU (env : CompositeEnv) : Prop where
  conn : ∃ co, env.get (identOfString "connectdata") = some co
    ∧ fieldOffset env (identOfString "scheme") co.co_members = .OK (0, .Full)
  scheme : ∃ co, env.get (identOfString "Curl_scheme") = some co
    ∧ fieldOffset env (identOfString "run") co.co_members = .OK (0, .Full)
  proto : ∃ co, env.get (identOfString "Curl_protocol") = some co
    ∧ fieldOffset env (identOfString "done") co.co_members = .OK (0, .Full)

structure LayoutD (env : CompositeEnv) : Prop where
  conn : ∃ co, env.get (identOfString "connectdata") = some co
    ∧ fieldOffset env (identOfString "handler") co.co_members = .OK (0, .Full)
  handler : ∃ co, env.get (identOfString "Curl_handler") = some co
    ∧ fieldOffset env (identOfString "done") co.co_members = .OK (0, .Full)

theorem layoutU_u1 : LayoutU DebTrixie2026_92392_u1.prog.prog_comp_env :=
  ⟨⟨_, rfl, by decide⟩, ⟨_, rfl, by decide⟩, ⟨_, rfl, by decide⟩⟩
theorem layoutU_u0 : LayoutU DebTrixie2026_92392_u0.prog.prog_comp_env :=
  ⟨⟨_, rfl, by decide⟩, ⟨_, rfl, by decide⟩, ⟨_, rfl, by decide⟩⟩
theorem layoutD_d1 : LayoutD DebTrixie2026_92392_d1.prog.prog_comp_env :=
  ⟨⟨_, rfl, by decide⟩, ⟨_, rfl, by decide⟩⟩
theorem layoutD_d0 : LayoutD DebTrixie2026_92392_d0.prog.prog_comp_env :=
  ⟨⟨_, rfl, by decide⟩, ⟨_, rfl, by decide⟩⟩

theorem sizeM_u1 : sizeof DebTrixie2026_92392_u1.prog.prog_comp_env tsM = 4 := by decide
theorem sizeM_u0 : sizeof DebTrixie2026_92392_u0.prog.prog_comp_env tsM = 4 := by decide
theorem sizeM_d1 : sizeof DebTrixie2026_92392_d1.prog.prog_comp_env tsM = 4 := by decide
theorem sizeM_d0 : sizeof DebTrixie2026_92392_d0.prog.prog_comp_env tsM = 4 := by decide

/-! ## `Curl_safefree(data->req.newurl)`・`Curl_safefree(data->req.location)` -/

abbrev newE : Expr := .Efield (.Efield dEx (identOfString "req")
  (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "newurl") (tptr tschar)
abbrev locE : Expr := .Efield (.Efield dEx (identOfString "req")
  (Ty.Tstruct (identOfString "SingleRequest") noattr)) (identOfString "location") (tptr tschar)
abbrev freeE : Expr := .Evar (identOfString "free") (.Tfunction [tptr tvoid] tvoid cc_default)

theorem safefree_new {ge : CGenv} {f : Function} (L : Layout ge.genv_cenv) {c : Ctx}
    (X : Ext ge (identOfString "free") (anySpec [tptr tvoid] tvoid anyV))
    (E : Env) (hE : E.get (identOfString "free") = none)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val)
    (hnu : IsPtr nu) (hlo : IsPtr lo) (t : Ident) (htd : iD ≠ t)
    (hd : (iD, Val.Vptr c.dB c.dO) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Sloop (.Ssequence (.Ssequence (.Sset t newE) (.Scall none freeE [.Etempvar t (tptr tschar)]))
        (.Sassign newE nullE)) .Sbreak)
      (.only (LocalSt E (setLocal l t nu) (HS K c w nullV lo r ∗ M))) := by
  have hd' : (iD, Val.Vptr c.dB c.dO) ∈ setLocal l t nu := mem_setLocal_of_mem' hd htd
  refine Deb2026_3805C.once_loop _ _ _ _ _ _
    (triple_seq_fwd _ _ _ _ _ _ _ _
      (triple_seq_fwd _ _ _ _ _ _ _ _
        (triple_set_local_fwd _ _ _ E l (HS K c w nu lo r ∗ M) t _ nu (fun le m hp hT hH hag =>
          ev_new L (hT.get hd) (HS_loads hnu hlo hH hag).1.new))
        (call_any_none X _ E hE _ _ [nu]
          (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (mem_setLocal_head _ _ _)))
            (cast_ptr hnu _ _ m) .nil)))
      (assign_new L E _ K M w nu lo r hd'))

theorem safefree_loc {ge : CGenv} {f : Function} (L : Layout ge.genv_cenv) {c : Ctx}
    (X : Ext ge (identOfString "free") (anySpec [tptr tvoid] tvoid anyV))
    (E : Env) (hE : E.get (identOfString "free") = none)
    (l : List (Ident × Val)) (K M : HProp) (w : Integers.Int) (nu lo r : Val)
    (hnu : IsPtr nu) (hlo : IsPtr lo) (t : Ident) (htd : iD ≠ t)
    (hd : (iD, Val.Vptr c.dB c.dO) ∈ l) :
    Triple ge (FunctionEntry2 ge) f (LocalSt E l (HS K c w nu lo r ∗ M))
      (.Sloop (.Ssequence (.Ssequence (.Sset t locE) (.Scall none freeE [.Etempvar t (tptr tschar)]))
        (.Sassign locE nullE)) .Sbreak)
      (.only (LocalSt E (setLocal l t lo) (HS K c w nu nullV r ∗ M))) := by
  have hd' : (iD, Val.Vptr c.dB c.dO) ∈ setLocal l t lo := mem_setLocal_of_mem' hd htd
  refine Deb2026_3805C.once_loop _ _ _ _ _ _
    (triple_seq_fwd _ _ _ _ _ _ _ _
      (triple_seq_fwd _ _ _ _ _ _ _ _
        (triple_set_local_fwd _ _ _ E l (HS K c w nu lo r ∗ M) t _ lo (fun le m hp hT hH hag =>
          ev_loc L (hT.get hd) (HS_loads hnu hlo hH hag).1.loc))
        (call_any_none X _ E hE _ _ [lo]
          (fun le m hT => .cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get (mem_setLocal_head _ _ _)))
            (cast_ptr hlo _ _ m) .nil)))
      (assign_loc L E _ K M w nu lo r hd'))

theorem size4 {ge : CGenv} (L : Layout ge.genv_cenv) : sizeof ge.genv_cenv tsM = 4 := by
  obtain ⟨co, hco, _, hs⟩ := L.co_ctx
  simp [sizeof, hco, hs]

theorem boolVal_vptr {b : Block} {o : P} {m : Mem} (t : Ty)
    (hv : Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true) :
    Cop.boolVal (.Vptr b o) (tptr t) m = some true := by
  simp only [Cop.boolVal, hv]
  rfl

/-- 一時変数の並びを、指定した並びに減らす（`TempsHold` の各要素を示す）。 -/
macro "thold" : tactic => `(tactic| (repeat' (first
  | exact TempsHold_nil _
  | refine TempsHold_cons (TempsHold.get (by assumption) (by tget)) ?_)))

end DebTrixie2026_92392C
