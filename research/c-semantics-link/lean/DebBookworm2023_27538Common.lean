/-
CVE-2023-27538 bookworm: 4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2023-27538.md`（証明の前にコミットした）。

- 場面 S のメモリ（セルの並び `Deb2026_8927.Cells`）と、関数の仕様 `ceSpec`
- 構造体の配置を、翻訳単位ごとに `decide` で示す形 `Lay`（修正の前後で構造体は変わらない）
- 関数の本体を1文ずつ進める規則と戦術 `xgo`。並びの途中の条件は `Deb2026_1965C.WP`（最弱の前条件）にする
-/
import GenDebBookworm2023_27538U1
import GenDebBookworm2023_27538U0
import GenDebBookworm2023_27538D1
import GenDebBookworm2023_27538D0
import Deb2026_8927Cells
import Deb2026_1965Tac
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid assign_cell retSpec)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)
open Case5C (call_fwd)

set_option maxRecDepth 20000

namespace DebBookworm2023_27538C

abbrev P := Integers.Ptrofs

def fld (o : P) (d : Z) : P := Integers.Ptrofs.add o (Integers.Ptrofs.repr d)
def u (o : P) : Z := Integers.Ptrofs.unsigned o
def vnull : Val := .Vlong (Integers.Int64.repr 0)

/-! ## 構造体の配置 -/

/-- `sid` の構造体のフィールド `f` は、オフセット `d` にある（ビットフィールドでない）。 -/
def FOff (ce : CompositeEnv) (sid f : Ident) (d : Z) : Prop :=
  ∃ co, ce.get sid = some co ∧ fieldOffset ce f co.co_members = .OK (d, .Full)

/-- ビットフィールド（32 bit の単位の `pos` ビット目、1 ビット）。 -/
def BOff (ce : CompositeEnv) (sid f : Ident) (d pos : Z) : Prop :=
  ∃ co, ce.get sid = some co ∧ fieldOffset ce f co.co_members = .OK (d, .Bits .I32 .Unsigned pos 1)

def i (s : String) : Ident := identOfString s

/-- 関数が場面の経路で触るフィールドの配置。 -/
structure Lay (ce : CompositeEnv) : Prop where
  e_multi : FOff ce (i "Curl_easy") (i "multi") 0
  e_share : FOff ce (i "Curl_easy") (i "share") 8
  e_set : FOff ce (i "Curl_easy") (i "set") 16
  e_state : FOff ce (i "Curl_easy") (i "state") 24
  ud_ipver : FOff ce (i "UserDefined") (i "ipver") 0
  us_cc : FOff ce (i "UrlState") (i "conn_cache") 0
  us_hw : FOff ce (i "UrlState") (i "httpwant") 8
  b_mu : FOff ce (i "connectbundle") (i "multiuse") 0
  b_list : FOff ce (i "connectbundle") (i "conn_list") 8
  l_head : FOff ce (i "Curl_llist") (i "head") 0
  l_size : FOff ce (i "Curl_llist") (i "size") 16
  el_ptr : FOff ce (i "Curl_llist_element") (i "ptr") 0
  el_next : FOff ce (i "Curl_llist_element") (i "next") 16
  h_proto : FOff ce (i "Curl_handler") (i "protocol") 8
  h_flags : FOff ce (i "Curl_handler") (i "flags") 12
  c_handler : FOff ce (i "connectdata") (i "handler") 0
  c_bits : FOff ce (i "connectdata") (i "bits") 8
  c_easyq : FOff ce (i "connectdata") (i "easyq") 16
  c_localdev : FOff ce (i "connectdata") (i "localdev") 40
  c_user : FOff ce (i "connectdata") (i "user") 48
  c_passwd : FOff ce (i "connectdata") (i "passwd") 56
  c_sasl : FOff ce (i "connectdata") (i "sasl_authzid") 64
  c_oauth : FOff ce (i "connectdata") (i "oauth_bearer") 72
  c_localport : FOff ce (i "connectdata") (i "localport") 194
  c_ipv : FOff ce (i "connectdata") (i "ip_version") 196
  c_httpv : FOff ce (i "connectdata") (i "httpversion") 197
  c_co : FOff ce (i "connectdata") (i "connect_only") 198
  bt_close : BOff ce (i "ConnectBits") (i "close") 0 0
  bt_cth : BOff ce (i "ConnectBits") (i "conn_to_host") 0 1
  bt_ctp : BOff ce (i "ConnectBits") (i "conn_to_port") 0 2

def coOf (ce : CompositeEnv) (id : Ident) : Composite :=
  match ce.get id with
  | some co => co
  | none => { co_su := .Struct, co_members := [], co_attr := noattr,
              co_sizeof := 0, co_alignof := 1, co_rank := 0 }

theorem foff_mk {ce : CompositeEnv} {sid f : Ident} {d : Z} (h1 : ce.get sid = some (coOf ce sid))
    (h2 : fieldOffset ce f (coOf ce sid).co_members = .OK (d, .Full)) : FOff ce sid f d := ⟨_, h1, h2⟩
theorem boff_mk {ce : CompositeEnv} {sid f : Ident} {d pos : Z} (h1 : ce.get sid = some (coOf ce sid))
    (h2 : fieldOffset ce f (coOf ce sid).co_members = .OK (d, .Bits .I32 .Unsigned pos 1)) :
    BOff ce sid f d pos := ⟨_, h1, h2⟩

macro "lay_tac" : tactic => `(tactic| (constructor <;> first
  | (apply foff_mk
     · rfl
     · decide)
  | (apply boff_mk
     · rfl
     · decide)))

set_option maxHeartbeats 2000000 in
theorem lay_u1 : Lay DebBookworm2023_27538_u1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d1 : Lay DebBookworm2023_27538_d1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_u0 : Lay DebBookworm2023_27538_u0.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d0 : Lay DebBookworm2023_27538_d0.prog.prog_comp_env := by lay_tac

/-! ## 場面 S のメモリ -/

structure Ctx where
  pm : Permission
  dB : Block    -- data
  dO : P
  nB : Block    -- needle
  nO : P
  cB : Block    -- check（bundle の一覧のただ1つの接続）
  cO : P
  bB : Block    -- bundle
  bO : P
  eB : Block    -- bundle->conn_list.head（一覧の要素）
  eO : P
  hB : Block    -- needle->handler と check->handler（同じ handler）
  hO : P
  uB : Block    -- usethis
  uO : P
  fB : Block    -- force_reuse
  fO : P
  wB : Block    -- waitpipe
  wO : P
  ccB : Block   -- data->state.conn_cache（find_bundle に渡すだけ）
  ccO : P
  mu : Integers.Int   -- bundle->multiuse
  fl : Integers.Int   -- handler->flags
  pr : Integers.Int   -- handler->protocol
  fam : Integers.Int  -- get_protocol_family の戻り値

abbrev cF (c : Ctx) (v : Val) : Deb2026_8927.Cell := ⟨.Mbool, c.fB, u c.fO, v⟩
abbrev cW (c : Ctx) (v : Val) : Deb2026_8927.Cell := ⟨.Mbool, c.wB, u c.wO, v⟩
abbrev cU (c : Ctx) (v : Val) : Deb2026_8927.Cell := ⟨Mptr, c.uB, u c.uO, v⟩

/-- 変わらないセル（4つの翻訳単位で共通）。 -/
abbrev fixed (c : Ctx) : List Deb2026_8927.Cell :=
  [ ⟨Mptr, c.dB, u (fld c.dO 8), vnull⟩,                                        -- data->share
    ⟨.Mint8unsigned, c.dB, u (fld (fld c.dO 16) 0), .Vint (Integers.Int.repr 0)⟩, -- data->set.ipver
    ⟨Mptr, c.dB, u (fld (fld c.dO 24) 0), .Vptr c.ccB c.ccO⟩,                                 -- data->state.conn_cache
    ⟨.Mint32, c.bB, u (fld c.bO 0), .Vint c.mu⟩,                                 -- bundle->multiuse
    ⟨Mptr, c.bB, u (fld (fld c.bO 8) 0), .Vptr c.eB c.eO⟩,                       -- bundle->conn_list.head
    ⟨Mptr, c.eB, u (fld c.eO 0), .Vptr c.cB c.cO⟩,                               -- e->ptr
    ⟨Mptr, c.eB, u (fld c.eO 16), vnull⟩,                                        -- e->next
    ⟨Mptr, c.cB, u (fld c.cO 0), .Vptr c.hB c.hO⟩,                               -- check->handler
    ⟨.Mint32, c.cB, u (fld (fld c.cO 8) 0), .Vint (Integers.Int.repr 0)⟩,        -- check->bits
    ⟨.Mint64, c.cB, u (fld (fld c.cO 16) 16), .Vlong (Integers.Int64.repr 0)⟩,   -- check->easyq.size
    ⟨.Mint8unsigned, c.cB, u (fld c.cO 198), .Vint (Integers.Int.repr 0)⟩,       -- check->connect_only
    ⟨.Mint8unsigned, c.cB, u (fld c.cO 197), .Vint (Integers.Int.repr 11)⟩,      -- check->httpversion
    ⟨Mptr, c.nB, u (fld c.nO 0), .Vptr c.hB c.hO⟩,                               -- needle->handler
    ⟨.Mint32, c.nB, u (fld (fld c.nO 8) 0), .Vint (Integers.Int.repr 0)⟩,        -- needle->bits
    ⟨Mptr, c.nB, u (fld c.nO 40), vnull⟩,                                        -- needle->localdev
    ⟨.Mint16unsigned, c.nB, u (fld c.nO 194), .Vint (Integers.Int.repr 0)⟩,      -- needle->localport
    ⟨.Mint32, c.hB, u (fld c.hO 12), .Vint c.fl⟩,                                -- handler->flags
    ⟨.Mint32, c.hB, u (fld c.hO 8), .Vint c.pr⟩ ]                                -- handler->protocol

/-- 資格情報の4つの欄（`needle`・`check`。値は NULL。`Curl_timestrcmp` に渡すだけ）。 -/
abbrev creds (c : Ctx) : List Deb2026_8927.Cell :=
  [ ⟨Mptr, c.nB, u (fld c.nO 48), vnull⟩, ⟨Mptr, c.cB, u (fld c.cO 48), vnull⟩,   -- user
    ⟨Mptr, c.nB, u (fld c.nO 56), vnull⟩, ⟨Mptr, c.cB, u (fld c.cO 56), vnull⟩,   -- passwd
    ⟨Mptr, c.nB, u (fld c.nO 64), vnull⟩, ⟨Mptr, c.cB, u (fld c.cO 64), vnull⟩,   -- sasl_authzid
    ⟨Mptr, c.nB, u (fld c.nO 72), vnull⟩, ⟨Mptr, c.cB, u (fld c.cO 72), vnull⟩ ]  -- oauth_bearer

/-- 所有の全体（4つの翻訳単位で同じ並び）。 -/
abbrev cells (c : Ctx) (fv wv uv : Val) : List Deb2026_8927.Cell :=
  cF c fv :: cW c wv :: cU c uv :: (fixed c ++ creds c)

def vfalse : Val := .Vint (Integers.Int.repr 0)

/-- 関数の仕様。事前条件のセルの値 `f0`・`w0`・`u0` は任意。
    戻り値 `r`、事後のセルは `*force_reuse`・`*waitpipe` が 0、`*usethis` が `uv`。 -/
def ceSpec (c : Ctx) (f0 w0 u0 : Val) (r : Val) (uv : Val) : FunSpec where
  tyargs := [tptr (Ty.Tstruct (i "Curl_easy") noattr), tptr (Ty.Tstruct (i "connectdata") noattr),
             tptr (tptr (Ty.Tstruct (i "connectdata") noattr)), tptr tbool, tptr tbool]
  tyres := tbool
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr c.dB c.dO, .Vptr c.nB c.nO, .Vptr c.uB c.uO,
      .Vptr c.fB c.fO, .Vptr c.wB c.wO] ∧ Cells c.pm (cells c f0 w0 u0) hp
  post := fun v hp => v = r ∧ Cells c.pm (cells c vfalse vfalse uv) hp
  measure := fun _ => 0

/-! ## 外部関数（任意の引数で決まった値を返し、メモリを変えない） -/

structure Ext (ge : CGenv) (name : String) (targs : List Ty) (tres : Ty) (r : Val) where
  b : Block
  fd : FunDef
  sym : Genv.findSymbol ge.genv_genv (i name) = some b
  fp : FuncPtr ge b fd
  ty : typeOfFundef fd = .Tfunction targs tres cc_default
  sat : ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) fd (retSpec targs tres r) vs

theorem call_ext {ge : CGenv} {f : Function} {name : String} {targs : List Ty} {tres : Ty} {r : Val}
    (X : Ext ge name targs tres r) (id : Ident) (al : List Expr) (l : List (Ident × Val)) (H : HProp)
    (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge emptyEnv le m al targs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt emptyEnv l H)
      (.Scall (some id) (.Evar (i name) (.Tfunction targs tres cc_default)) al)
      (.only (LocalSt emptyEnv (setLocal l id r) H)) :=
  Deb2026_8927.call_ret ge _ f targs tres r id _ al emptyEnv l H vargs X.b X.fd X.sat X.fp X.ty rfl
    (fun _ _ _ => eval_callee_global (PTree.gempty _) X.sym rfl) hargs

theorem call_ext_none {ge : CGenv} {f : Function} {name : String} {targs : List Ty} {r : Val}
    (X : Ext ge name targs tvoid r) (al : List Expr) (l : List (Ident × Val)) (H : HProp)
    (vargs : List Val)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge emptyEnv le m al targs vargs) :
    Triple ge (FunctionEntry2 ge) f (LocalSt emptyEnv l H)
      (.Scall none (.Evar (i name) (.Tfunction targs tvoid cc_default)) al)
      (.only (LocalSt emptyEnv l H)) :=
  Case4C.call_none ge _ f (retSpec targs tvoid r) _ al emptyEnv l H vargs X.b X.fd X.sat X.fp X.ty rfl
    (fun _ _ _ => eval_callee_global (PTree.gempty _) X.sym rfl) hargs (fun _ h => h) (fun _ _ h => h.2)

/-! ## 式の評価 -/

section ev
variable {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem}

theorem ev_f1 {p sid f : Ident} {ty : Ty} {b : Block} {o : P} {d : Z} {ch : Chunk} {v : Val}
    (hle : le.get p = some (.Vptr b o)) (hoff : FOff ge.genv_cenv sid f d)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u (fld o d)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f ty) v := by
  obtain ⟨co, hco, hf⟩ := hoff
  exact Deb2026_8927.eval_lv_load (Deb2026_8927.lv_f1 hle hco hf) hacc hload

theorem ev_f2 {p sid sid1 f1 f2 : Ident} {ty : Ty} {b : Block} {o : P} {d1 d2 : Z} {ch : Chunk}
    {v : Val}
    (hle : le.get p = some (.Vptr b o)) (ho1 : FOff ge.genv_cenv sid f1 d1)
    (ho2 : FOff ge.genv_cenv sid1 f2 d2)
    (hacc : accessMode ty = .By_value ch) (hload : Mem.load ch m b (u (fld (fld o d1) d2)) = some v) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 ty) v := by
  obtain ⟨co, hco, hf⟩ := ho1
  obtain ⟨co1, hco1, hf1⟩ := ho2
  exact Deb2026_8927.eval_lv_load (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) hacc hload

theorem ev_b2 {p sid sid1 f1 f2 : Ident} {b : Block} {o : P} {d1 d2 pos : Z} {w : Integers.Int}
    (hle : le.get p = some (.Vptr b o)) (ho1 : FOff ge.genv_cenv sid f1 d1)
    (ho2 : BOff ge.genv_cenv sid1 f2 d2 pos) (hpos0 : 0 ≤ pos) (hpos : pos + 1 ≤ 32)
    (hload : Mem.load .Mint32 m b (u (fld (fld o d1) d2)) = some (Val.loadResult .Mint32 (.Vint w))) :
    EvalExpr ge e le m
      (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 tint) (.Vint (Cop.bitfieldExtract .I32 .Unsigned pos 1 w)) := by
  obtain ⟨co, hco, hf⟩ := ho1
  obtain ⟨co1, hco1, hf1⟩ := ho2
  exact Deb2026_8927.eval_lv_bit (Deb2026_8927.lv_f2 hle hco hf hco1 hf1) hpos0 hpos hload

end ev

/-- 並びの中のセルから読む。 -/
theorem ldx {pm : Permission} {cs : List Deb2026_8927.Cell} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {z : Z}
    {v : Val} (hpr : permOrder pm .Readable = true) (hH : Cells pm cs hp) (hag : Heap.Agrees hp m)
    (hmem : (⟨ch, b, z, v⟩ : Deb2026_8927.Cell) ∈ cs) : Mem.load ch m b z = some (Val.loadResult ch v) :=
  cells_load hpr hH hag hmem

theorem fld0 (o : P) : fld o 0 = o := by
  show o + (BitVec.ofInt _ 0) = o
  exact BitVec.add_zero o

/-- 番地 `o` のポインタが有効（`fld o 0` にセルがある）。 -/
theorem wv0 {pm : Permission} {cs : List Deb2026_8927.Cell} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : P}
    {v : Val} (hpn : permOrder pm .Nonempty = true) (hH : Cells pm cs hp) (hag : Heap.Agrees hp m)
    (hmem : (⟨ch, b, u (fld o 0), v⟩ : Deb2026_8927.Cell) ∈ cs) (hsz : 0 < sizeChunkNat ch) :
    Mem.weakValidPointer m b (Integers.Ptrofs.unsigned o) = true := by
  have := cells_weakValid hpn hH hag hmem hsz
  rwa [u, fld0] at this

/-! ## 文の規則 -/

/-- `do { } while(0)`（`Curl_nop_stmt`）。 -/
theorem nop_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hn : ∀ e le hp, P e le hp → R.normal e le hp) :
    Triple ge fe f P (.Sloop .Sskip .Sbreak) R :=
  triple_fallthrough ge fe f P P _ R
    (Deb2026_8927.triple_once ge fe f P P .Sskip (triple_skip ge fe f P)) hn

theorem break_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hb : ∀ e le hp, P e le hp → R.brk e le hp) : Triple ge fe f P .Sbreak R :=
  triple_conseq ge fe f (triple_break ge fe f P) (fun _ _ _ x => x) (fun _ _ _ x => x.elim) hb
    (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)

/-- `continue;`（ループの出口の条件は、追う一時変数の部分の並び `l0` を持つ）。 -/
theorem cont_sub {ge fe f} {E : Env} {l l0 : List (Ident × Val)} {H : HProp} {R : Sep.ExitConds}
    (hc : R.cont = LocalSt E l0 H) (hsub : ∀ p ∈ l0, p ∈ l) :
    Triple ge fe f (LocalSt E l H) .Scontinue R :=
  triple_conseq ge fe f (triple_continue ge fe f _) (fun _ _ _ x => x) (fun _ _ _ x => x.elim)
    (fun _ _ _ x => x.elim)
    (fun e le hp ⟨he, hT, hH⟩ => by rw [hc]; exact ⟨he, TempsHold_mono hsub hT, hH⟩)
    (fun _ _ x => x.elim)

/-- `while(c) body` を、本体を1回通って `continue` し（`J`）、2回目の条件で抜ける、または1回目で `break` する形で。 -/
theorem while_one (ge fe f) (P J : Sep.Assn) (c : Expr) (body : Stmt) (R : Sep.ExitConds)
    (h1 : Triple ge fe f P (.Ssequence (.Sifthenelse c .Sskip .Sbreak) body)
      { normal := J, brk := R.normal, cont := J, ret := R.ret, goto := R.goto })
    (h2 : Triple ge fe f J (.Ssequence (.Sifthenelse c .Sskip .Sbreak) body)
      { normal := Sep.Assn.no, brk := R.normal, cont := Sep.Assn.no, ret := R.ret, goto := R.goto }) :
    Triple ge fe f P (swhile c body) R := by
  let I : Nat → Sep.Assn := fun n => match n with
    | 0 => J
    | _ + 1 => P
  let J' : Nat → Sep.Assn := fun n => match n with
    | 0 => Sep.Assn.no
    | _ + 1 => J
  refine Sep.triple_loop ge fe f R I J' _ .Sskip (fun n => ?_) (fun n => ?_) 1
  · cases n with
    | zero => exact h2
    | succ n => exact h1
  · cases n with
    | zero => exact Sep.triple_vacuous ge fe f _ _
    | succ n =>
      exact triple_fallthrough ge fe f _ _ .Sskip _ (triple_skip ge fe f _)
        (fun e le hp x => ⟨0, Nat.succ_pos n, x⟩)


/-! ## 3つの書き込み（`*force_reuse = 0`・`*waitpipe = 0`・`*usethis = chosen`） -/

theorem asg_f {ge fe f} (c : Ctx) (fv wv uv : Val) (l : List (Ident × Val))
    (hpw : permOrder c.pm .Writable = true) (hm : (i "force_reuse", Val.Vptr c.fB c.fO) ∈ l) :
    Triple ge fe f (LocalSt emptyEnv l (Cells c.pm (cells c fv wv uv)))
      (.Sassign (.Ederef (.Etempvar (i "force_reuse") (tptr tbool)) tbool)
        (.Econst_int (Integers.Int.repr 0) tint))
      (.only (LocalSt emptyEnv l (Cells c.pm (cells c vfalse wv uv)))) :=
  assign_cell ge fe f emptyEnv l c.pm [] _ (cF c fv) _ _ c.fO vfalse hpw rfl rfl
    (fun _ _ _ hT _ _ => EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hm)))
    (fun _ _ _ _ _ _ => ⟨_, EvalExpr.Econst_int _ _, rfl⟩)

theorem asg_w {ge fe f} (c : Ctx) (fv wv uv : Val) (l : List (Ident × Val))
    (hpw : permOrder c.pm .Writable = true) (hm : (i "waitpipe", Val.Vptr c.wB c.wO) ∈ l) :
    Triple ge fe f (LocalSt emptyEnv l (Cells c.pm (cells c fv wv uv)))
      (.Sassign (.Ederef (.Etempvar (i "waitpipe") (tptr tbool)) tbool)
        (.Econst_int (Integers.Int.repr 0) tint))
      (.only (LocalSt emptyEnv l (Cells c.pm (cells c fv vfalse uv)))) :=
  assign_cell ge fe f emptyEnv l c.pm [cF c fv] _ (cW c wv) _ _ c.wO vfalse hpw rfl rfl
    (fun _ _ _ hT _ _ => EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hm)))
    (fun _ _ _ _ _ _ => ⟨_, EvalExpr.Econst_int _ _, rfl⟩)

theorem asg_u {ge fe f} (c : Ctx) (fv wv uv : Val) (l : List (Ident × Val))
    (hpw : permOrder c.pm .Writable = true) (hm : (i "usethis", Val.Vptr c.uB c.uO) ∈ l)
    (hch : (i "chosen", Val.Vptr c.cB c.cO) ∈ l) :
    Triple ge fe f (LocalSt emptyEnv l (Cells c.pm (cells c fv wv uv)))
      (.Sassign (.Ederef (.Etempvar (i "usethis") (tptr (tptr (.Tstruct (i "connectdata") noattr))))
          (tptr (.Tstruct (i "connectdata") noattr)))
        (.Etempvar (i "chosen") (tptr (.Tstruct (i "connectdata") noattr))))
      (.only (LocalSt emptyEnv l (Cells c.pm (cells c fv wv (.Vptr c.cB c.cO))))) :=
  assign_cell ge fe f emptyEnv l c.pm [cF c fv, cW c wv] _ (cU c uv) _ _ c.uO (.Vptr c.cB c.cO) hpw rfl rfl
    (fun _ _ _ hT _ _ => EvalLvalue.Ederef _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hm)))
    (fun _ _ _ hT _ _ => ⟨_, EvalExpr.Etempvar _ _ _ (hT.get hch), rfl⟩)

/-- `return n;`（`bool` を返す関数。`n` は 0 か 1）。 -/
theorem ret_b {ge fe f} {l : List (Ident × Val)} {Hh : HProp} {n : Integers.Int} {R : Sep.ExitConds}
    (hf : f.fn_return = tbool) (hn : n = Integers.Int.repr 0 ∨ n = Integers.Int.repr 1)
    (hret : ∀ hp, Hh hp → R.ret (.Vint n) hp) :
    Triple ge fe f (LocalSt emptyEnv l Hh) (.Sreturn (some (.Econst_int n tint))) R :=
  Deb2026_1965C.ret_any (.Vint n) (fun m => by rw [hf]; rcases hn with rfl | rfl <;> rfl) hret

theorem if_T {ge fe f} {E : Env} {l : List (Ident × Val)} {H : HProp} {a : Expr} {s1 s2 : Stmt}
    {R : Sep.ExitConds}
    (hev : ∀ le m hp, TempsHold l le → H hp → Heap.Agrees hp m →
      ∃ v, EvalExpr ge E le m a v ∧ Cop.boolVal v (typeof a) m = some true)
    (h : Triple ge fe f (LocalSt E l H) s1 R) :
    Triple ge fe f (LocalSt E l H) (.Sifthenelse a s1 s2) R :=
  triple_if_local ge fe f E l H a true s1 s2 R hev h

theorem if_F {ge fe f} {E : Env} {l : List (Ident × Val)} {H : HProp} {a : Expr} {s1 s2 : Stmt}
    {R : Sep.ExitConds}
    (hev : ∀ le m hp, TempsHold l le → H hp → Heap.Agrees hp m →
      ∃ v, EvalExpr ge E le m a v ∧ Cop.boolVal v (typeof a) m = some false)
    (h : Triple ge fe f (LocalSt E l H) s2 R) :
    Triple ge fe f (LocalSt E l H) (.Sifthenelse a s1 s2) R :=
  triple_if_local ge fe f E l H a false s1 s2 R hev h

/-- `PROTO_FAMILY_HTTP` の値（`(1<<0)|(1<<1)|(1<<30)|((curl_prot_t)1<<31)`。`curl_prot_t` は `unsigned int`）。 -/
def famHttp : Integers.Int := Integers.Int.repr 3221225475

/-- `PROTO_FAMILY_SSH`（`(1<<4)|(1<<5)`）を Clight が計算する形。 -/
abbrev famSsh : Integers.Int :=
  Integers.Int.or (Integers.Int.shl (Integers.Int.repr 1) (Integers.Int.repr 4))
    (Integers.Int.shl (Integers.Int.repr 1) (Integers.Int.repr 5))

/-- SCP（16）・SFTP（32）は `PROTO_FAMILY_SSH` と共通のビットを持つ（修正後の条件が真）。 -/
theorem fam_and {x : Integers.Int} (h : x = Integers.Int.repr 16 ∨ x = Integers.Int.repr 32) :
    Integers.Int.eq (Integers.Int.and x famSsh) Integers.Int.zero = false := by
  rcases h with rfl | rfl <;> decide

/-- SCP（16）・SFTP（32）は `PROTO_FAMILY_SSH`（48）と等しくない（修正前の条件が偽）。 -/
theorem fam_eq {x : Integers.Int} (h : x = Integers.Int.repr 16 ∨ x = Integers.Int.repr 32) :
    Integers.Int.eq x famSsh = false := by
  rcases h with rfl | rfl <;> decide

theorem int_eq_mi (a b : Integers.Int) : Integers.Int.eq a b = Integers.MI.eq a b := rfl

theorem mi_eq_self {w : Nat} (x : BitVec w) : Integers.MI.eq x x = true := by
  simp [Integers.MI.eq]

theorem int_eq_self (x : Integers.Int) : Integers.Int.eq x x = true := mi_eq_self x

theorem boolVal_vint (x : Integers.Int) (t : Ty) (m : Mem) (ht : t = tuint ∨ t = tint) :
    Cop.boolVal (.Vint x) t m = some (!Integers.Int.eq x Integers.Int.zero) := by
  rcases ht with rfl | rfl <;> rfl

attribute [irreducible] fld u

/-! ## 戦術（衛生を切り、文脈の名前 `L`・`hpr`・`hpn`・`hpw`・`X*`、評価の段の `hT`・`hH`・`hag` を使う） -/

/-- 一時変数の値を読む（`(id, v) ∈ l`）。 -/
macro "xget" : tactic => `(tactic| focus
  repeat (first
    | exact CC.Sep.mem_setLocal_head _ _ _
    | (apply CC.Sep.mem_setLocal_of_mem'; rotate_left; decide +kernel)
    | exact List.mem_cons_self
    | apply List.mem_cons_of_mem
    | fail "xget")
  done)

/-- セルの並びの要素（後戻りして探す）。 -/
syntax "xmem" : tactic
macro_rules
  | `(tactic| xmem) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; xmem)
    | (apply List.mem_append_left; xmem)
    | (apply List.mem_append_right; xmem))

set_option hygiene false in
macro "xoff" : tactic => `(tactic| first
  | exact L.e_multi | exact L.e_share | exact L.e_set | exact L.e_state | exact L.ud_ipver
  | exact L.us_cc | exact L.us_hw | exact L.b_mu | exact L.b_list | exact L.l_head | exact L.l_size
  | exact L.el_ptr | exact L.el_next | exact L.h_proto | exact L.h_flags | exact L.c_handler
  | exact L.c_bits | exact L.c_easyq | exact L.c_localdev | exact L.c_localport | exact L.c_ipv
  | exact L.c_httpv | exact L.c_co | exact L.c_user | exact L.c_passwd | exact L.c_sasl | exact L.c_oauth
  | exact L.bt_close | exact L.bt_cth | exact L.bt_ctp)

set_option hygiene false in
syntax "xev" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xev) => `(tactic| first
    | exact EvalExpr.Econst_int _ _
    | exact EvalExpr.Econst_long _ _
    | (apply EvalExpr.Etempvar; apply hT.get; xget)
    | (apply ev_b2
       · apply hT.get
         xget
       · xoff
       · xoff
       · decide
       · decide
       · apply ldx hpr hH hag
         xmem)
    | (apply ev_f2
       · apply hT.get
         xget
       · xoff
       · xoff
       · rfl
       · apply ldx hpr hH hag
         xmem)
    | (apply ev_f1
       · apply hT.get
         xget
       · xoff
       · rfl
       · apply ldx hpr hH hag
         xmem)
    | (apply EvalExpr.Ecast
       · xev
       · rfl)
    | (apply EvalExpr.Ebinop
       · xev
       · xev
       · rfl)
    | (apply EvalExpr.Eunop
       · xev
       · first
         | rfl
         | (apply Deb2026_8927.notbool_vptr
            apply wv0 hpn hH hag
            · xmem
            · decide)))

/-- 引数の並び。 -/
syntax "xargs" : tactic
macro_rules
  | `(tactic| xargs) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · xev
       · rfl
       · xargs))

set_option hygiene false in
/-- 条件の真偽（`Cop.boolVal v ty m = some b`）。場面の条件 `hmu`・`hcr`・`hssl`・`hnh`・`hfa`・`hfe` を使う。 -/
macro "xbool" : tactic => `(tactic| first
  | rfl
  | (apply Deb2026_8927.boolVal_vptr
     apply wv0 hpn hH hag
     · xmem
     · decide)
  | (refine (Deb2026_8927.boolVal_ofBool _ _ _ (.inl rfl)).trans ?_
     simp [Integers.Int.cmp, Integers.MI.cmp, Integers.Int.cmpu, Integers.MI.cmpu, Cop.castIntInt, ← int_eq_mi,
       int_eq_self, hmu, hcr, hssl, hnh, hfa, hfe]
     done)
  | (refine (boolVal_vint _ _ _ (.inl rfl)).trans ?_
     show some (!Integers.Int.eq (Integers.Int.and c.pr famHttp) Integers.Int.zero) = some false
     simp [hnh])
  | (refine (boolVal_vint _ _ _ (.inl rfl)).trans ?_
     show some (!Integers.Int.eq (Integers.Int.and c.fam famSsh) Integers.Int.zero) = some true
     simp [hfa])
  | (refine (boolVal_vint _ _ _ (.inl rfl)).trans ?_
     simp [Cop.castIntInt, hcr, hssl, hnh, hfa, hfe]
     done)
  | (refine (boolVal_vint _ _ _ (.inr rfl)).trans ?_
     simp [Cop.castIntInt, hcr, hssl, hnh, hfa, hfe]
     done)
  | fail "xbool")


/-- `∀ p ∈ l0, p ∈ l`。 -/
syntax "xsub" : tactic
macro_rules
  | `(tactic| xsub) => `(tactic| first
    | (refine List.forall_mem_cons.mpr ⟨?_, ?_⟩
       · xget
       · xsub)
    | (intro _ h; cases h; done))

set_option hygiene false in
/-- 落ちていくだけの文（一時変数への代入・呼び出し・書き込み）。 -/
macro "xsimple" : tactic => `(tactic| first
  | (apply triple_set_local_fwd
     intro le m hp hT hH hag
     xev)
  | (apply call_ext XM
     intro le m hT
     xargs)
  | (apply call_ext XB
     intro le m hT
     xargs)
  | (apply call_ext XD
     intro le m hT
     xargs)
  | (apply call_ext XR
     intro le m hT
     xargs)
  | (apply call_ext XC
     intro le m hT
     xargs)
  | (apply call_ext XG
     intro le m hT
     xargs)
  | (apply call_ext XT
     intro le m hT
     xargs)
  | (apply call_ext XS
     intro le m hT
     xargs)
  | (apply call_ext_none XA
     intro le m hT
     xargs)
  | (refine asg_f c _ _ _ _ hpw ?_
     xget)
  | (refine asg_w c _ _ _ _ hpw ?_
     xget)
  | (refine asg_u c _ _ _ _ hpw ?_ ?_
     · xget
     · xget))

set_option hygiene false in
/-- 1文だけ進める。 -/
macro "xstep" : tactic => `(tactic| focus first
  | (apply triple_seq_fwd
     xsimple)
  | apply seq_cps
  | (apply if_T
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · xev
       · xbool)
  | (apply if_F
     · intro le m hp hT hH hag
       apply Exists.intro
       constructor
       · xev
       · xbool)
  | (apply simple_then
     · xsimple
     apply wp_of)
  | refine skip_then (wp_of ?_)
  | refine nop_then (wp_of ?_)
  | refine break_then (wp_of ?_)
  | (refine cont_sub rfl ?_
     xsub)
  | exact ret_b rfl (.inl rfl) (fun hp hH => ⟨rfl, hH⟩)
  | exact ret_b rfl (.inr rfl) (fun hp hH => ⟨rfl, hH⟩))

end DebBookworm2023_27538C
