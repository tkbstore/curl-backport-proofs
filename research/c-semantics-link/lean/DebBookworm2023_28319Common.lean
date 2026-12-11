/-
CVE-2023-28319 bookworm: 4つの翻訳単位に共通の部分。
性質は `research/backport-proof-debian/cases/bookworm/CVE-2023-28319.md`（証明の前にコミットした）。

- 構造体の配置 `Lay`（4つの翻訳単位で同じ。`decide` で示す）
- 場面 S のメモリ（セルの並び `Deb2026_8927.Cells` と文字列 `Deb2026_3805C.strAt`）と局所変数の環境
- 外部関数の仕様（P1 の `failOwnSpec`・`Deb2026_3805C.freeSpec`、P0 の `failLogSpec`・`freeLogSpec`、共通の `b64Spec` ほか）
- 文の規則（所有の残り `K` を枠にしたもの）と、`=` を探す2つのループの規則
-/
import GenDebBookworm2023_28319U1
import GenDebBookworm2023_28319U0
import GenDebBookworm2023_28319D1
import GenDebBookworm2023_28319D0
import Deb2026_8927Cells
import Deb2026_3805Common
import Deb2026_1965Tac
open CC CC.Sep CC.HProp
open Deb2026_8927 (Cells cellP cells_load cells_weakValid cells_middle retSpec)
open Deb2026_3805C (Tail strAt arr chr Chars ownStr nullV strAt_arr arr_load arr_valid mapsto_any)
open Deb2026_1965C (WP wp_triple wp_of seq_cps simple_then skip_then)

set_option maxRecDepth 20000

namespace DebBookworm2023_28319C

abbrev P := Integers.Ptrofs

abbrev i (s : String) : Ident := identOfString s

def fld (o : P) (d : Z) : P := Integers.Ptrofs.add o (Integers.Ptrofs.repr d)
def u (o : P) : Z := Integers.Ptrofs.unsigned o

/-! ## 構造体の配置 -/

def FOff (ce : CompositeEnv) (sid f : Ident) (d : Z) : Prop :=
  ∃ co, ce.get sid = some co ∧ fieldOffset ce f co.co_members = .OK (d, .Full)

structure Lay (ce : CompositeEnv) : Prop where
  e_conn : FOff ce (i "Curl_easy") (i "conn") 0
  e_set : FOff ce (i "Curl_easy") (i "set") 8
  ud_str : FOff ce (i "UserDefined") (i "str") 0
  c_proto : FOff ce (i "connectdata") (i "proto") 0
  p_sshc : FOff ce (i "_109") (i "sshc") 0
  s_sess : FOff ce (i "ssh_conn") (i "ssh_session") 0
  s_ac : FOff ce (i "ssh_conn") (i "actualcode") 8

def coOf (ce : CompositeEnv) (id : Ident) : Composite :=
  match ce.get id with
  | some co => co
  | none => { co_su := .Struct, co_members := [], co_attr := noattr,
              co_sizeof := 0, co_alignof := 1, co_rank := 0 }

theorem foff_mk {ce : CompositeEnv} {sid f : Ident} {d : Z} (h1 : ce.get sid = some (coOf ce sid))
    (h2 : fieldOffset ce f (coOf ce sid).co_members = .OK (d, .Full)) : FOff ce sid f d := ⟨_, h1, h2⟩

macro "lay_tac" : tactic => `(tactic| (constructor <;> (apply foff_mk <;> first | rfl | decide)))

set_option maxHeartbeats 2000000 in
theorem lay_u1 : Lay DebBookworm2023_28319_u1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_u0 : Lay DebBookworm2023_28319_u0.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d1 : Lay DebBookworm2023_28319_d1.prog.prog_comp_env := by lay_tac
set_option maxHeartbeats 2000000 in
theorem lay_d0 : Lay DebBookworm2023_28319_d0.prog.prog_comp_env := by lay_tac


/-! ## 場面 S のメモリ -/

structure Ctx where
  dB : Block    -- data
  dO : P
  cB : Block    -- data->conn
  cO : P
  pkB : Block   -- pubkey_sha256 の文字列
  pf : Nat → Integers.Int
  pn : Nat
  sB : Block    -- sshc->ssh_session（関数は libssh2_hostkey_hash に渡すだけ）
  sO : P
  hB : Block    -- libssh2_hostkey_hash の戻り値の番地（1バイトを所有する）
  hO : P
  hv : Integers.Int
  ac : Integers.Int   -- 入口の sshc->actualcode
  vB : Block    -- 局所変数 fingerprint_b64
  lB : Block    -- 局所変数 fingerprint_b64_len
  mB : Block    -- 局所変数 md5buffer
  kB : Block    -- 局所変数 keylen
  tB : Block    -- 局所変数 sshkeytype

def nul : Val := .Vlong (Integers.Int64.repr 0)

/-- `data->set.str[k]` の番地（左辺値の評価が出す形）。 -/
def strO (o : P) (k : Integers.Int) : P :=
  Integers.Ptrofs.add (Integers.Ptrofs.add (Integers.Ptrofs.add o (Integers.Ptrofs.repr 8)) (Integers.Ptrofs.repr 0))
    (Integers.Ptrofs.mul (Integers.Ptrofs.repr 8) (Cop.ptrofsOfInt .Signed k))

/-- `sshc`（`&conn->proto.sshc`）。 -/
def scO (c : Ctx) : P := fld (fld c.cO 0) 0

/-- 構造体の欄と、ハッシュの戻り値の1バイト。`ac` は `sshc->actualcode`。 -/
abbrev base (c : Ctx) (ac : Integers.Int) : List Deb2026_8927.Cell :=
  [ ⟨Mptr, c.dB, u (fld c.dO 0), .Vptr c.cB c.cO⟩,                 -- data->conn
    ⟨Mptr, c.dB, u (strO c.dO (Integers.Int.repr 0)), nul⟩,       -- data->set.str[MD5]
    ⟨Mptr, c.dB, u (strO c.dO (Integers.Int.repr 1)), .Vptr c.pkB Integers.Ptrofs.zero⟩, -- str[SHA256]
    ⟨Mptr, c.cB, u (fld (scO c) 0), .Vptr c.sB c.sO⟩,              -- sshc->ssh_session
    ⟨.Mint32, c.cB, u (fld (scO c) 8), .Vint ac⟩,                  -- sshc->actualcode
    ⟨.Mint8signed, c.hB, Integers.Ptrofs.unsigned c.hO, .Vint c.hv⟩ ]                     -- *fingerprint（ハッシュ）

/-- 局所変数 `fingerprint_b64` のセル（初期化の後）。 -/
abbrev vcell (c : Ctx) (v : Val) : Deb2026_8927.Cell := ⟨Mptr, c.vB, 0, v⟩

/-- 残りの局所変数（関数は触らない）。 -/
def KL (c : Ctx) : HProp := Case3C.Locs [(c.mB, 33), (c.kB, 8), (c.tB, 4)]

/-- 局所変数の環境（`fn_vars` の順に割り当てたもの）。 -/
def E (c : Ctx) : Env :=
  ((((emptyEnv.set (i "fingerprint_b64") (c.vB, tptr tschar)).set (i "fingerprint_b64_len") (c.lB, tulong)).set
    (i "md5buffer") (c.mB, tarray tschar 33)).set (i "keylen") (c.kB, tulong)).set (i "sshkeytype") (c.tB, tint)

/-! ## 外部関数の仕様 -/

abbrev tEasy : Ty := tptr (Ty.Tstruct (i "Curl_easy") noattr)
abbrev tSess : Ty := tptr (Ty.Tstruct (i "_LIBSSH2_SESSION") noattr)

/-- `Curl_base64_encode(in, 32, &fingerprint_b64, &fingerprint_b64_len)`: CURLE_OK を返し、`*outptr` に新しいブロックの先頭の
    NUL 終端の文字列（中身・長さは任意）を書く。`*outlen` の8バイトは所有を返すだけ（中身は問わない）。 -/
def b64Spec (vB lB : Block) : FunSpec where
  tyargs := [tptr tschar, tulong, tptr (tptr tschar), tptr tulong]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => (∃ a0 a1, vargs = [a0, a1, .Vptr vB Integers.Ptrofs.zero, .Vptr lB Integers.Ptrofs.zero])
    ∧ ((fun h => ∃ v, mapsto Mptr .Freeable vB 0 v h) ∗ anyBytes .Freeable lB 0 8) hp
  post := fun v hp => v = .Vint (Integers.Int.repr 0) ∧
    ∃ x : Block × (Nat → Integers.Int) × Nat,
      (mapsto Mptr .Freeable vB 0 (.Vptr x.1 Integers.Ptrofs.zero) ∗ strAt x.1 x.2.1 x.2.2
        ∗ anyBytes .Freeable lB 0 8) hp
  measure := fun _ => 0

/-- P1 の `Curl_failf4(data, fmt, a, b)`: `a`（`%s` で読む）はブロック `b` の先頭の文字列で、呼ぶ側がその所有を持つ。読むだけで返す。 -/
def failOwnSpec (b : Block) (f : Nat → Integers.Int) (n : Nat) : FunSpec where
  tyargs := [tEasy, tptr tschar, tptr tschar, tptr tschar]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => (∃ a0 a1 a3, vargs = [a0, a1, .Vptr b Integers.Ptrofs.zero, a3]) ∧ strAt b f n hp
  post := fun _ hp => strAt b f n hp
  measure := fun _ => 0

/-- P0 の `Curl_cfree(p)`: 文字列の所有を受け取って手放し、`p` を記録のセル `F` に書く。 -/
def freeLogSpec (fB : Block) (v : Val) : FunSpec where
  tyargs := [tptr tvoid]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => vargs = [v] ∧ ((fun h => ∃ o, mapsto Mptr .Freeable fB 0 o h) ∗ ownStr v) hp
  post := fun _ hp => mapsto Mptr .Freeable fB 0 v hp
  measure := fun _ => 0

/-- P0 の `Curl_failf4(data, fmt, a, b)`: `a` が記録のセル `F` の値（最後に free に渡したポインタ）に等しいことを前提にし、
    印のセル `G` に 1 を書く。 -/
def failLogSpec (fB gB : Block) (x : Val) : FunSpec where
  tyargs := [tEasy, tptr tschar, tptr tschar, tptr tschar]
  tyres := tvoid
  cc := cc_default
  pre := fun vargs hp => (∃ a0 a1 a3, vargs = [a0, a1, x, a3])
    ∧ (mapsto Mptr .Freeable fB 0 x ∗ (fun h => ∃ g, mapsto .Mint32 .Freeable gB 0 g h)) hp
  post := fun _ hp => (mapsto Mptr .Freeable fB 0 x ∗ mapsto .Mint32 .Freeable gB 0 (.Vint (Integers.Int.repr 1))) hp
  measure := fun _ => 0

/-- 呼ばれる側の関数（記号・型・仕様の族）。 -/
def ExtF {α : Sort _} (ge : CGenv) (name : String) (ty : Ty) (S : α → FunSpec) : Prop :=
  ∃ b fd, Genv.findSymbol ge.genv_genv (i name) = some b ∧ FuncPtr ge b fd ∧ typeOfFundef fd = ty
    ∧ ∀ a vs, SatisfiesAt ge (FunctionEntry2 ge) fd (S a) vs


instance : Std.Associative (α := HProp) (· ∗ ·) := ⟨sep_assoc_eq⟩
instance : Std.Commutative (α := HProp) (· ∗ ·) := ⟨sep_comm_eq⟩

/-! ## 所有から読む -/

theorem cells_cons (pm : Permission) (x : Deb2026_8927.Cell) (cs : List Deb2026_8927.Cell) :
    Cells pm (x :: cs) = (cellP pm x ∗ Cells pm cs) := rfl

theorem ldK {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : Z}
    {v : Val} (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, o, v⟩ ∈ cs) :
    Mem.load ch m b o = some (Val.loadResult ch v) := by
  obtain ⟨h1, c1, a1⟩ := Case5C.sep_l hH hag
  exact cells_load (by decide) c1 a1 hmem

theorem wvK {cs : List Deb2026_8927.Cell} {K : HProp} {hp : Heap} {m : Mem} {ch : Chunk} {b : Block} {o : Z}
    {v : Val} (hH : (Cells .Freeable cs ∗ K) hp) (hag : Heap.Agrees hp m) (hmem : ⟨ch, b, o, v⟩ ∈ cs)
    (hsz : 0 < sizeChunkNat ch) : Mem.weakValidPointer m b o = true := by
  obtain ⟨h1, c1, a1⟩ := Case5C.sep_l hH hag
  exact cells_weakValid (by decide) c1 a1 hmem hsz

/-- 文字列の先頭が有効なポインタ（`K` の先頭の `strAt`）。 -/
theorem wv_str {cs : List Deb2026_8927.Cell} {b : Block} {f : Nat → Integers.Int} {n : Nat} {K : HProp}
    {hp : Heap} {m : Mem} (hH : (Cells .Freeable cs ∗ (strAt b f n ∗ K)) hp) (hag : Heap.Agrees hp m) :
    Mem.weakValidPointer m b 0 = true := by
  obtain ⟨h2, c2, a2⟩ := Case5C.sep_r hH hag
  obtain ⟨h3, c3, a3⟩ := Case5C.sep_l c2 a2
  exact arr_valid (i := 0) (strAt_arr c3).2 a3 (by omega)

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

theorem ev_sshc {p sid sid1 f1 f2 : Ident} {ty : Ty} {b : Block} {o : P} {d1 d2 : Z}
    (hle : le.get p = some (.Vptr b o)) (ho1 : FOff ge.genv_cenv sid f1 d1)
    (ho2 : FOff ge.genv_cenv sid1 f2 d2) :
    EvalExpr ge e le m
      (.Eaddrof (.Efield (.Efield (.Ederef (.Etempvar p (tptr (.Tstruct sid noattr))) (.Tstruct sid noattr)) f1
        (.Tstruct sid1 noattr)) f2 ty) (tptr ty)) (.Vptr b (fld (fld o d1) d2)) := by
  obtain ⟨co, hco, hf⟩ := ho1
  obtain ⟨co1, hco1, hf1⟩ := ho2
  exact EvalExpr.Eaddrof _ _ _ _ (Deb2026_8927.lv_f2 hle hco hf hco1 hf1)

theorem ev_str {p : Ident} {b : Block} {o : P} {k : Integers.Int} {v : Val}
    (L : Lay ge.genv_cenv) (hle : le.get p = some (.Vptr b o))
    (hload : Mem.load Mptr m b (u (strO o k)) = some v) :
    EvalExpr ge e le m
      (.Ederef
        (.Ebinop .Oadd
          (.Efield (.Efield (.Ederef (.Etempvar p tEasy) (.Tstruct (i "Curl_easy") noattr))
              (i "set") (.Tstruct (i "UserDefined") noattr)) (i "str") (tarray (tptr tschar) 2))
          (.Econst_int k tint) (tptr (tptr tschar))) (tptr tschar)) v := by
  obtain ⟨co, hco, hf⟩ := L.e_set
  obtain ⟨co1, hco1, hf1⟩ := L.ud_str
  exact Deb2026_8927.eval_lv_load (Deb2026_8927.lv_arr hle hco hf hco1 hf1 rfl) rfl hload

theorem ev_var {id : Ident} {ty : Ty} {b : Block} {ch : Chunk} {v : Val}
    (hget : e.get id = some (b, ty)) (hacc : accessMode ty = .By_value ch)
    (hload : Mem.load ch m b 0 = some v) : EvalExpr ge e le m (.Evar id ty) v :=
  EvalExpr.Elvalue _ b Integers.Ptrofs.zero .Full v (eval_var_local hget)
    (DerefLoc.value ch v hacc (by show Mem.load ch m b (Integers.Ptrofs.unsigned Integers.Ptrofs.zero) = some v; rw [ptrofs_unsigned_zero]; exact hload))

theorem ev_addr_var {id : Ident} {ty : Ty} {b : Block} (hget : e.get id = some (b, ty)) :
    EvalExpr ge e le m (.Eaddrof (.Evar id ty) (tptr ty)) (.Vptr b Integers.Ptrofs.zero) :=
  EvalExpr.Eaddrof _ _ _ _ (eval_var_local hget)

end ev

/-! ## 文の規則 -/

/-- セルへの代入（所有の残り `K` は枠）。 -/
theorem assign_cellK (ge fe f) (E0 : Env) (l : List (Ident × Val)) (K : HProp)
    (cs cs' pre post : List Deb2026_8927.Cell) (x : Deb2026_8927.Cell) (a1 a2 : Expr) (ofs : P) (vnew : Val)
    (hcs : cs = pre ++ x :: post) (hcs' : cs' = pre ++ { x with v := vnew } :: post)
    (hacc : accessMode (typeof a1) = .By_value x.chunk)
    (hofs : x.o = Integers.Ptrofs.unsigned ofs)
    (hlv : ∀ le m, TempsHold l le → EvalLvalue ge E0 le m a1 x.b ofs .Full)
    (hrv : ∀ le m, TempsHold l le →
        ∃ v2, EvalExpr ge E0 le m a2 v2 ∧ Cop.semCast v2 (typeof a2) (typeof a1) m = some vnew) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ K)) (.Sassign a1 a2)
      (.only (LocalSt E0 l (Cells .Freeable cs' ∗ K))) := by
  subst hcs hcs'
  refine triple_assign ge fe f _ _ a1 a2 x.chunk .Freeable x.b ofs (by decide) hacc
    (fun e le hp m hP hag => ?_)
  obtain ⟨he, hT, hH⟩ := hP
  subst he
  rw [cells_middle, sep_assoc_eq] at hH
  obtain ⟨h1, h2, hd, rfl, hx, hrest⟩ := hH
  refine ⟨x.v, vnew, h1, h2, hd, rfl, ?_, hlv le m hT, hrv le m hT, ?_⟩
  · rw [← hofs]; exact hx
  · intro h1' hm' hd'
    refine ⟨rfl, hT, ?_⟩
    rw [cells_middle, sep_assoc_eq]
    refine ⟨h1', h2, hd', rfl, ?_, hrest⟩
    show mapsto x.chunk .Freeable x.b x.o vnew h1'
    rw [hofs]; exact hm'

/-- `fingerprint_b64 = NULL;`（局所変数の8バイトは、まだ値の無い所有）。 -/
theorem assign_init (ge fe f) (c : Ctx) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (K : HProp) :
    Triple ge fe f (LocalSt (E c) l (Cells .Freeable cs ∗ (anyBytes .Freeable c.vB 0 8 ∗ K)))
      (.Sassign (.Evar (i "fingerprint_b64") (tptr tschar))
        (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
      (.only (LocalSt (E c) l (Cells .Freeable (vcell c nul :: cs) ∗ K))) := by
  refine triple_assign_any ge fe f _ _ _ _ Mptr .Freeable c.vB Integers.Ptrofs.zero (by decide) rfl
    (fun e le hp m hP hag => ?_)
  obtain ⟨he, hT, hH⟩ := hP
  subst he
  have hH' : (anyBytes .Freeable c.vB 0 8 ∗ (Cells .Freeable cs ∗ K)) hp := by
    have : (Cells .Freeable cs ∗ (anyBytes .Freeable c.vB 0 8 ∗ K))
        = (anyBytes .Freeable c.vB 0 8 ∗ (Cells .Freeable cs ∗ K)) := by ac_rfl
    rw [← this]; exact hH
  obtain ⟨h1, h2, hd, rfl, ha, hr⟩ := hH'
  refine ⟨nul, h1, h2, hd, rfl, by rw [ptrofs_unsigned_zero]; exact ha, by rw [ptrofs_unsigned_zero]; rfl,
    eval_var_local rfl, ⟨_, EvalExpr.Ecast _ _ _ _ (EvalExpr.Econst_int _ _) rfl, rfl⟩, ?_⟩
  intro h1' hm hd'
  refine ⟨rfl, hT, ?_⟩
  rw [cells_cons, sep_assoc_eq]
  refine ⟨h1', h2, hd', rfl, ?_, hr⟩
  show mapsto Mptr .Freeable c.vB 0 nul h1'
  rw [← ptrofs_unsigned_zero]; exact hm


theorem wv_str2 {cs : List Deb2026_8927.Cell} {b0 b : Block} {f0 f : Nat → Integers.Int} {n0 n : Nat} {K : HProp}
    {hp : Heap} {m : Mem} (hH : (Cells .Freeable cs ∗ (strAt b0 f0 n0 ∗ (strAt b f n ∗ K))) hp)
    (hag : Heap.Agrees hp m) : Mem.weakValidPointer m b 0 = true := by
  obtain ⟨h2, c2, a2⟩ := Case5C.sep_r hH hag
  obtain ⟨h3, c3, a3⟩ := Case5C.sep_r c2 a2
  obtain ⟨h4, c4, a4⟩ := Case5C.sep_l c3 a3
  exact arr_valid (i := 0) (strAt_arr c4).2 a4 (by omega)

theorem nb_ptr0 {b : Block} {t : Ty} {m : Mem} (hv : Mem.weakValidPointer m b 0 = true) :
    Cop.semUnaryOperation .Onotbool (.Vptr b Integers.Ptrofs.zero) (tptr t) m = some (Val.ofBool false) :=
  Deb2026_8927.notbool_vptr (by rw [ptrofs_unsigned_zero]; exact hv)

theorem bv_ptr0 {b : Block} {t : Ty} {m : Mem} (hv : Mem.weakValidPointer m b 0 = true) :
    Cop.boolVal (.Vptr b Integers.Ptrofs.zero) (tptr t) m = some true :=
  Deb2026_8927.boolVal_vptr (by rw [ptrofs_unsigned_zero]; exact hv)

theorem if_T {ge fe f} {E0 : Env} {l : List (Ident × Val)} {H : HProp} {a : Expr} {s1 s2 : Stmt}
    {R : Sep.ExitConds}
    (hev : ∀ le m hp, TempsHold l le → H hp → Heap.Agrees hp m →
      ∃ v, EvalExpr ge E0 le m a v ∧ Cop.boolVal v (typeof a) m = some true)
    (h : Triple ge fe f (LocalSt E0 l H) s1 R) :
    Triple ge fe f (LocalSt E0 l H) (.Sifthenelse a s1 s2) R :=
  triple_if_local ge fe f E0 l H a true s1 s2 R hev h

theorem if_F {ge fe f} {E0 : Env} {l : List (Ident × Val)} {H : HProp} {a : Expr} {s1 s2 : Stmt}
    {R : Sep.ExitConds}
    (hev : ∀ le m hp, TempsHold l le → H hp → Heap.Agrees hp m →
      ∃ v, EvalExpr ge E0 le m a v ∧ Cop.boolVal v (typeof a) m = some false)
    (h : Triple ge fe f (LocalSt E0 l H) s2 R) :
    Triple ge fe f (LocalSt E0 l H) (.Sifthenelse a s1 s2) R :=
  triple_if_local ge fe f E0 l H a false s1 s2 R hev h

theorem nop_then {ge fe f} {P : Sep.Assn} {R : Sep.ExitConds}
    (hn : ∀ e le hp, P e le hp → R.normal e le hp) :
    Triple ge fe f P (.Sloop .Sskip .Sbreak) R :=
  triple_fallthrough ge fe f P P _ R
    (Deb2026_8927.triple_once ge fe f P P .Sskip (triple_skip ge fe f P)) hn

theorem assign_init2 (ge fe f) (c : Ctx) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (A K : HProp) :
    Triple ge fe f (LocalSt (E c) l (Cells .Freeable cs ∗ (A ∗ (anyBytes .Freeable c.vB 0 8 ∗ K))))
      (.Sassign (.Evar (i "fingerprint_b64") (tptr tschar))
        (.Ecast (.Econst_int (Integers.Int.repr 0) tint) (tptr tvoid)))
      (.only (LocalSt (E c) l (Cells .Freeable (vcell c nul :: cs) ∗ (A ∗ K)))) := by
  have e : (A ∗ (anyBytes .Freeable c.vB 0 8 ∗ K)) = (anyBytes .Freeable c.vB 0 8 ∗ (A ∗ K)) := by ac_rfl
  rw [e]
  exact assign_init ge fe f c l cs (A ∗ K)

/-! ## 呼び出し -/

/-- 戻り値を一時変数に入れる呼び出し（呼ばれる側は `Hpre` だけを受け取る）。 -/
theorem callX {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (Hpre Hkeep : HProp) (vargs : List Val)
    (Q : Val → HProp) (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, Hpre h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → Q v h) :
    Triple ge fe f (LocalSt E0 l (Hpre ∗ Hkeep)) (.Scall (some id) (.Evar (i name) ty) al)
      (.only (fun e le hp => ∃ v, LocalSt E0 (setLocal l id v) (Q v ∗ Hkeep) e le hp)) := by
  subst hfe hty
  obtain ⟨b, fd, hs, hf, ht, hsat⟩ := X
  exact Deb2026_3805C.call_some ge _ f (S a) id _ al E0 l Hpre Hkeep vargs b fd Q (hsat a) hf ht rfl
    (fun _ _ _ => eval_callee_global hloc hs rfl) hargs hpre hpost

/-- 戻り値の無い呼び出し。 -/
theorem callX_none {α : Sort _} {ge fe f} {name : String} {ty : Ty} {S : α → FunSpec} (X : ExtF ge name ty S) (a : α)
    (hfe : fe = FunctionEntry2 ge)
    (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (Hpre Hkeep Hpost : HProp) (vargs : List Val)
    (hty : ty = .Tfunction (S a).tyargs (S a).tyres (S a).cc)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al (S a).tyargs vargs)
    (hpre : ∀ h, Hpre h → (S a).pre vargs h) (hpost : ∀ v h, (S a).post v h → Hpost h) :
    Triple ge fe f (LocalSt E0 l (Hpre ∗ Hkeep)) (.Scall none (.Evar (i name) ty) al)
      (.only (LocalSt E0 l (Hpost ∗ Hkeep))) := by
  subst hfe hty
  obtain ⟨b, fd, hs, hf, ht, hsat⟩ := X
  refine triple_call ge _ f (S a) none _ al _ _ b fd (hsat a) hf ht rfl (fun e le hp m hP _ => ?_)
  obtain ⟨he, hT, h1, h2, hd, heq, hH1, hH2⟩ := hP
  subst he
  refine ⟨vargs, h1, h2, hd, heq, eval_callee_global hloc hs rfl, hargs le m hT, hpre h1 hH1,
    fun v h1' hS hd' => ⟨rfl, hT, h1', h2, hd', rfl, hpost v h1' hS, hH2⟩⟩

/-- 任意の引数で決まった値 `r` を返し、メモリを変えない関数の呼び出し。 -/
theorem callR {ge fe f} {name : String} {targs : List Ty} {tres : Ty} {r : Val}
    (X : ExtF ge name (.Tfunction targs tres cc_default) (fun _ : Unit => retSpec targs tres r))
    (hfe : fe = FunctionEntry2 ge)
    (id : Ident) (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al targs vargs) :
    Triple ge fe f (LocalSt E0 l H) (.Scall (some id) (.Evar (i name) (.Tfunction targs tres cc_default)) al)
      (.only (LocalSt E0 (setLocal l id r) H)) := by
  subst hfe
  obtain ⟨b, fd, hs, hf, ht, hsat⟩ := X
  exact Deb2026_8927.call_ret ge _ f targs tres r id _ al E0 l H vargs b fd (hsat ()) hf ht rfl
    (fun _ _ _ => eval_callee_global hloc hs rfl) hargs

theorem callR_none {ge fe f} {name : String} {targs : List Ty} {r : Val}
    (X : ExtF ge name (.Tfunction targs tvoid cc_default) (fun _ : Unit => retSpec targs tvoid r))
    (hfe : fe = FunctionEntry2 ge)
    (al : List Expr) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (vargs : List Val)
    (hloc : E0.get (i name) = none)
    (hargs : ∀ le m, TempsHold l le → EvalExprlist ge E0 le m al targs vargs) :
    Triple ge fe f (LocalSt E0 l H) (.Scall none (.Evar (i name) (.Tfunction targs tvoid cc_default)) al)
      (.only (LocalSt E0 l H)) := by
  have h := callX_none (f := f) X () hfe al E0 l emp H emp vargs rfl hloc hargs (fun _ hh => hh)
    (fun _ _ hh => hh.2)
  rw [emp_sep_eq] at h
  exact h

/-! ## 局所変数と return -/

/-- 局所変数の5つのブロックは互いに異なる。 -/
structure Dist (c : Ctx) : Prop where
  vl : c.vB ≠ c.lB
  vm : c.vB ≠ c.mB
  vt : c.vB ≠ c.tB
  vk : c.vB ≠ c.kB
  lm : c.lB ≠ c.mB
  lt : c.lB ≠ c.tB
  lk : c.lB ≠ c.kB
  mt : c.mB ≠ c.tB
  mkk : c.mB ≠ c.kB
  tk : c.tB ≠ c.kB

theorem blocks_E (c : Ctx) : blocksOfEnv DebBookworm2023_28319_u1.prog.prog_comp_env (E c) =
    [(c.vB, 0, 8), (c.lB, 0, 8), (c.mB, 0, 33), (c.tB, 0, 4), (c.kB, 0, 8)] := by
  with_unfolding_all rfl

def Kb (c : Ctx) (G : HProp) : HProp := anyBytes .Freeable c.lB 0 8 ∗ (KL c ∗ G)

abbrev Lall (c : Ctx) : List (Block × Nat) := [(c.vB, 8), (c.lB, 8), (c.mB, 33), (c.kB, 8), (c.tB, 4)]

theorem ret_heap (c : Ctx) (w : Val) (cs : List Deb2026_8927.Cell) (K G : HProp) (hp : Heap)
    (h : (Cells .Freeable (vcell c w :: cs) ∗ (K ∗ Kb c G)) hp) :
    ((Cells .Freeable cs ∗ (K ∗ G)) ∗ Case3C.Locs (Lall c)) hp := by
  rw [cells_cons] at h
  have e1 : (cellP .Freeable (vcell c w) ∗ Cells .Freeable cs) ∗ (K ∗ Kb c G)
      = cellP .Freeable (vcell c w) ∗ ((Cells .Freeable cs ∗ (K ∗ G)) ∗
          (anyBytes .Freeable c.lB 0 8 ∗ KL c)) := by
    simp only [Kb]; ac_rfl
  rw [e1] at h
  obtain ⟨h1, h2, hd, rfl, hv, hr⟩ := h
  have ha : anyBytes .Freeable c.vB 0 8 h1 := mapsto_any hv
  have e2 : ((Cells .Freeable cs ∗ (K ∗ G)) ∗ Case3C.Locs (Lall c))
      = anyBytes .Freeable c.vB 0 8 ∗ ((Cells .Freeable cs ∗ (K ∗ G)) ∗
          (anyBytes .Freeable c.lB 0 8 ∗ KL c)) := by
    simp only [Case3C.Locs, KL, sep_emp_eq]; ac_rfl
  rw [e2]
  exact ⟨h1, h2, hd, rfl, ha, hr⟩

/-- `return a;`（局所変数の5つのブロックを解放する）。 -/
theorem retE {ge fe f} (hc : ge.genv_cenv = DebBookworm2023_28319_u1.prog.prog_comp_env) (c : Ctx) (hd : Dist c)
    (l : List (Ident × Val)) (w : Val) (cs : List Deb2026_8927.Cell) (K G : HProp) (a : Expr) (v : Val)
    (R : Sep.ExitConds)
    (hev : ∀ le m, TempsHold l le → EvalExpr ge (E c) le m a v)
    (hcast : ∀ m, Cop.semCast v (typeof a) f.fn_return m = some v)
    (hret : ∀ hp, (Cells .Freeable cs ∗ (K ∗ G)) hp → R.ret v hp) :
    Triple ge fe f (LocalSt (E c) l (Cells .Freeable (vcell c w :: cs) ∗ (K ∗ Kb c G))) (.Sreturn (some a)) R := by
  refine triple_conseq ge fe f
    (Case3C.ret_locs ge fe f (E c) l (Cells .Freeable cs ∗ (K ∗ G)) (Lall c) a v v (R.ret)
      (fun le m _ hT _ _ => hev le m hT) hcast ?_ ?_ hret)
    (fun e le hp ⟨he, hT, hH⟩ => ⟨he, hT, ret_heap c w cs K G hp hH⟩)
    (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x)
  · rw [hc, blocks_E]
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨c.vB, 8, rfl, by simp⟩
    · exact ⟨c.lB, 8, rfl, by simp⟩
    · exact ⟨c.mB, 33, rfl, by simp⟩
    · exact ⟨c.tB, 4, rfl, by simp⟩
    · exact ⟨c.kB, 8, rfl, by simp⟩
  · rw [hc, blocks_E]
    simp [hd.vl, hd.vm, hd.vt, hd.vk, hd.lm, hd.lt, hd.lk, hd.mt, hd.mkk, hd.tk, Ne.symm hd.tk]

/-! ## `=` を探すループ（`while((p[i] != '=') && p[i]) i++;`） -/

def vk (k : Nat) : Val := .Vlong (Integers.Int64.repr (k : _root_.Int))

theorem idx_ofs (k : Nat) (hk : k < 18446744073709551616) :
    Integers.Ptrofs.unsigned (Integers.Ptrofs.add Integers.Ptrofs.zero
      (Integers.Ptrofs.mul (Integers.Ptrofs.repr 1) (Integers.Ptrofs.of_int64 (Integers.Int64.repr (k : _root_.Int)))))
      = (k : _root_.Int) := by
  have h1 := u64_unsigned k hk
  simp only [Integers.Ptrofs.of_int64]
  show ((((0 : BitVec 64) + (BitVec.ofInt 64 1) * (BitVec.ofInt 64
    (Integers.Int64.unsigned (Integers.Int64.repr (k : _root_.Int)))))).toNat : _root_.Int) = k
  rw [h1]
  simp
  omega

theorem vk_succ (k : Nat) :
    Integers.Int64.add (Integers.Int64.repr (k : _root_.Int)) (Cop.castIntLong .Signed (Integers.Int.repr 1))
      = Integers.Int64.repr ((k + 1 : Nat) : _root_.Int) := by
  have : Cop.castIntLong .Signed (Integers.Int.repr 1) = Integers.Int64.repr ((1 : Nat) : _root_.Int) := by decide
  rw [this, u64_add]

abbrev rd (pe : Expr) (iv : Ident) : Expr :=
  .Ederef (.Ebinop .Oadd pe (.Etempvar iv tulong) (tptr tschar)) tschar

abbrev incr (iv : Ident) : Stmt :=
  .Sset iv (.Ebinop .Oadd (.Etempvar iv tulong) (.Econst_int (Integers.Int.repr 1) tint) tulong)

/-- ループの1回分の出口（`k` の位置で `break`、または `k + 1` に進む）。 -/
def stepR (E0 : Env) (l : List (Ident × Val)) (H : HProp) (iv : Ident) (n k : Nat) : Sep.ExitConds :=
  { normal := fun e le hp => k < n ∧ LocalSt E0 ((iv, vk (k + 1)) :: l) H e le hp,
    brk := LocalSt E0 ((iv, vk k) :: l) H, cont := Sep.Assn.no, ret := fun _ _ => False,
    goto := fun _ => Sep.Assn.no }

def loopOut (E0 : Env) (l : List (Ident × Val)) (H : HProp) (iv : Ident) (n : Nat) : Sep.Assn :=
  fun e le hp => ∃ k, k ≤ n ∧ LocalSt E0 ((iv, vk k) :: l) H e le hp

theorem loop_core (ge fe f) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (iv : Ident) (n : Nat) (s1 : Stmt)
    (hbody : ∀ k, k ≤ n → Triple ge fe f (LocalSt E0 ((iv, vk k) :: l) H) s1 (stepR E0 l H iv n k)) :
    Triple ge fe f (LocalSt E0 ((iv, vk 0) :: l) H) (.Sloop s1 .Sskip) (.only (loopOut E0 l H iv n)) := by
  let I : Nat → Sep.Assn := fun d e le hp => ∃ k, k + d = n ∧ LocalSt E0 ((iv, vk k) :: l) H e le hp
  let J : Nat → Sep.Assn := fun d e le hp => ∃ k, k + d = n ∧ k < n ∧ LocalSt E0 ((iv, vk (k + 1)) :: l) H e le hp
  have hl := Sep.triple_loop ge fe f (.only (loopOut E0 l H iv n)) I J s1 .Sskip ?hb ?hi n
  · exact triple_conseq ge fe f hl (fun e le hp h => ⟨0, by omega, h⟩) (fun _ _ _ x => x)
      (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  case hb =>
    intro d k0 e le hp hf m hdj hag ⟨k, hk, hL⟩
    have h := triple_conseq ge fe f (hbody k (by omega)) (fun _ _ _ x => x)
      (R' := { normal := J d, brk := loopOut E0 l H iv n, cont := J d, ret := fun _ _ => False,
               goto := (ExitConds.only (loopOut E0 l H iv n)).goto })
      (fun e le hp ⟨hlt, h⟩ => ⟨k, hk, hlt, h⟩) (fun e le hp h => ⟨k, by omega, h⟩)
      (fun _ _ _ x => x.elim) (fun _ _ x => x) (fun _ _ _ _ x => x.elim)
    exact h k0 e le hp hf m hdj hag hL
  case hi =>
    intro d
    refine triple_conseq ge fe f (triple_skip ge fe f (J d)) (fun _ _ _ x => x) ?_
      (fun _ _ _ x => x.elim) (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)
    intro e le hp ⟨k, hk, hlt, h⟩
    exact ⟨d - 1, by omega, k + 1, by omega, h⟩

theorem ev_rd {ge : CGenv} {E0 : Env} {le : TempEnv} {m : Mem} {pe : Expr} {iv : Ident} {b : Block}
    {fc : Nat → Integers.Int} {n k : Nat} {h : Heap}
    (hpe : EvalExpr ge E0 le m pe (.Vptr b Integers.Ptrofs.zero)) (hty : typeof pe = tptr tschar)
    (hi : le.get iv = some (vk k)) (hk : k ≤ n) (ht : Tail fc 0 n) (hA : arr b fc (n + 1) h)
    (hag : Heap.Agrees h m) : EvalExpr ge E0 le m (rd pe iv) (.Vint (fc k)) := by
  have hb : k < 18446744073709551616 := by have := ht.2.2.2.2; omega
  have hv : Cop.semBinaryOperation ge.genv_cenv .Oadd (.Vptr b Integers.Ptrofs.zero) (typeof pe) (vk k) tulong m
      = some (.Vptr b (Integers.Ptrofs.add Integers.Ptrofs.zero (Integers.Ptrofs.mul (Integers.Ptrofs.repr 1)
          (Integers.Ptrofs.of_int64 (Integers.Int64.repr (k : _root_.Int)))))) := by
    rw [hty]; rfl
  refine EvalExpr.Elvalue _ b _ .Full _ (EvalLvalue.Ederef _ _ b _
    (EvalExpr.Ebinop _ _ _ _ _ _ _ hpe (EvalExpr.Etempvar _ _ _ hi) hv))
    (DerefLoc.value .Mint8signed (.Vint (fc k)) rfl ?_)
  show Mem.load _ m b (Integers.Ptrofs.unsigned _) = _
  rw [idx_ofs k hb, arr_load hA hag (by omega), ht.2.2.2.1 k]

theorem bool_ofBool (x : Bool) (m : Mem) : Cop.boolVal (Val.ofBool x) tint m = some x := by
  cases x <;> rfl

theorem bool_castb (x : Integers.Int) (m : Mem) :
    Cop.boolVal (.Vint (if Integers.Int.eq x Integers.Int.zero then Integers.Int.zero else Integers.Int.one)) tint m
      = some (!Integers.Int.eq x Integers.Int.zero) := by
  cases h : Integers.Int.eq x Integers.Int.zero <;> rfl

/-- 判定の後の `if(t3) ; else break;`。 -/
theorem ifb_ok (ge fe f) (E0 : Env) (l l' : List (Ident × Val)) (H : HProp) (iv t3 : Ident) (n k : Nat)
    (x : Integers.Int)
    (hsub : ∀ q ∈ (iv, vk k) :: l, q ∈ l') (ht3 : (t3, .Vint x) ∈ l')
    (hnz : x ≠ Integers.Int.zero → k < n) :
    Triple ge fe f (LocalSt E0 l' H) (.Sifthenelse (.Etempvar t3 tint) .Sskip .Sbreak)
      { stepR E0 l H iv n k with normal := fun e le hp => k < n ∧ LocalSt E0 l' H e le hp } := by
  by_cases hz : x = Integers.Int.zero
  · refine triple_if_local ge fe f E0 l' H _ false _ _ _
      (fun le m hp hT _ _ => ⟨_, EvalExpr.Etempvar _ _ _ (hT.get ht3), by rw [hz]; rfl⟩) ?_
    exact triple_conseq ge fe f (triple_break ge fe f _) (fun _ _ _ x => x) (fun _ _ _ x => x.elim)
      (fun e le hp ⟨he, hT, hH⟩ => ⟨he, TempsHold_mono hsub hT, hH⟩) (fun _ _ _ x => x.elim) (fun _ _ x => x.elim)
  · have hxv : Integers.Int.eq x Integers.Int.zero = false := by
      cases h : Integers.Int.eq x Integers.Int.zero
      · rfl
      · exact absurd (by simpa [Integers.Int.eq, Integers.MI.eq] using h) hz
    refine triple_if_local ge fe f E0 l' H _ true _ _ _
      (fun le m hp hT _ _ => ⟨_, EvalExpr.Etempvar _ _ _ (hT.get ht3), by
        show some (!Integers.Int.eq x Integers.Int.zero) = some true
        rw [hxv]; rfl⟩) ?_
    exact triple_fallthrough ge fe f _ _ _ _ (triple_skip ge fe f _) (fun e le hp h => ⟨hnz hz, h⟩)

/-- `i++;` -/
theorem incr_ok (ge fe f) (E0 : Env) (l l' : List (Ident × Val)) (H : HProp) (iv : Ident) (n k : Nat)
    (hsub : ∀ q ∈ (iv, vk k) :: l, q ∈ l') (hne : ∀ q ∈ l, q.1 ≠ iv) :
    Triple ge fe f (fun e le hp => k < n ∧ LocalSt E0 l' H e le hp) (incr iv) (stepR E0 l H iv n k) := by
  intro k0 e le hp hf m hd hag ⟨hkn, hL⟩
  have h := Sep.triple_fallthrough ge fe f _ _ _ (stepR E0 l H iv n k)
    (triple_set_local ge fe f E0 l' l H iv
      (.Ebinop .Oadd (.Etempvar iv tulong) (.Econst_int (Integers.Int.repr 1) tint) tulong) (vk (k + 1))
      (fun q hq => hsub q (List.mem_cons_of_mem _ hq)) hne
      (fun le m' hp hT _ _ => EvalExpr.Ebinop _ _ _ _ _ _ _
        (EvalExpr.Etempvar _ _ _ (hT.get (hsub _ List.mem_cons_self)))
        (EvalExpr.Econst_int _ _) (by
          show some (Val.Vlong (Integers.Int64.add _ _)) = _
          rw [vk_succ]; rfl))) (fun e le hp h => ⟨hkn, h⟩)
  exact h k0 e le hp hf m hd hag hL

/-- `t3` の値: `p[k]` が `=` なら 0、そうでなければ `(bool)p[k]`。 -/
def tv (x : Integers.Int) : Integers.Int :=
  if Integers.Int.eq x (Integers.Int.repr 61) then Integers.Int.zero
  else if Integers.Int.eq x Integers.Int.zero then Integers.Int.zero else Integers.Int.one

theorem cmp61 (ce : CompositeEnv) (x : Integers.Int) (m : Mem) :
    Cop.semBinaryOperation ce .One (.Vint x) tschar (.Vint (Integers.Int.repr 61)) tint m
      = some (Val.ofBool (!Integers.Int.eq x (Integers.Int.repr 61))) := rfl

theorem castb (x : Integers.Int) (m : Mem) :
    Cop.semCast (.Vint x) tschar tbool m
      = some (.Vint (if Integers.Int.eq x Integers.Int.zero then Integers.Int.zero else Integers.Int.one)) := rfl

/-- 1つ目のループの判定の部分（`pubkey_sha256` は一時変数 `p`）。 -/
abbrev cond1 (p iv ta tb tc : Ident) : Stmt :=
  .Ssequence (.Sset ta (rd (.Etempvar p (tptr tschar)) iv))
    (.Sifthenelse (.Ebinop .One (.Etempvar ta tschar) (.Econst_int (Integers.Int.repr 61) tint) tint)
      (.Ssequence (.Sset tb (rd (.Etempvar p (tptr tschar)) iv)) (.Sset tc (.Ecast (.Etempvar tb tschar) tbool)))
      (.Sset tc (.Econst_int (Integers.Int.repr 0) tint)))

/-- 文字列の所有の取り出し（`H` の中の位置は呼ぶ側が示す）。 -/
def StrIn (H : HProp) (b : Block) (fc : Nat → Integers.Int) (n : Nat) : Prop :=
  ∀ hp m, H hp → Heap.Agrees hp m → ∃ h', arr b fc (n + 1) h' ∧ Heap.Agrees h' m

theorem cond1_ok (ge fe f) (E0 : Env) (L : List (Ident × Val)) (H : HProp) (p iv ta tb tc : Ident)
    (b : Block) (fc : Nat → Integers.Int) (n k : Nat) (ht : Tail fc 0 n) (hk : k ≤ n) (hs : StrIn H b fc n)
    (hp : (p, .Vptr b Integers.Ptrofs.zero) ∈ L) (hiv : (iv, vk k) ∈ L)
    (hna : ∀ q ∈ L, q.1 ≠ ta) (hnb : ∀ q ∈ L, q.1 ≠ tb ∧ q.1 ≠ tc) (hab : ta ≠ tb) (hac : ta ≠ tc) (hbc : tb ≠ tc) :
    Triple ge fe f (LocalSt E0 L H) (cond1 p iv ta tb tc)
      (.only (LocalSt E0 ((tc, .Vint (tv (fc k))) :: (ta, .Vint (fc k)) :: L) H)) := by
  have hev : ∀ le m hp', TempsHold L le → H hp' → Heap.Agrees hp' m →
      EvalExpr ge E0 le m (rd (.Etempvar p (tptr tschar)) iv) (.Vint (fc k)) := by
    intro le m hp' hT hH hag
    obtain ⟨h', hA, hag'⟩ := hs hp' m hH hag
    exact ev_rd (EvalExpr.Etempvar _ _ _ (hT.get hp)) rfl (hT.get hiv) hk ht hA hag'
  refine triple_seq_fwd ge fe f _ _ _ _ _ (triple_set_local ge fe f E0 L L H ta _ _ (fun _ h => h) hna hev) ?_
  have hL1 : ∀ q ∈ (ta, Val.Vint (fc k)) :: L, q ∈ (ta, Val.Vint (fc k)) :: L := fun _ h => h
  cases h61 : Integers.Int.eq (fc k) (Integers.Int.repr 61)
  · refine triple_if_local ge fe f E0 _ H _ true _ _ _
      (fun le m hp' hT _ _ => ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _
        (EvalExpr.Etempvar _ _ _ (hT.get List.mem_cons_self)) (EvalExpr.Econst_int _ _) (cmp61 _ _ m),
        by rw [h61]; rfl⟩) ?_
    have hnb1 : ∀ q ∈ (ta, Val.Vint (fc k)) :: L, q.1 ≠ tb := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hab
      · exact (hnb q hq).1
    refine triple_seq_fwd ge fe f _ _ _ _ _ (triple_set_local ge fe f E0 _ _ H tb _ _ hL1 hnb1
      (fun le m hp' hT hH hag => hev le m hp' (TempsHold_mono (fun q hq => List.mem_cons_of_mem _ hq) hT) hH hag)) ?_
    have hnc : ∀ q ∈ (tb, Val.Vint (fc k)) :: (ta, Val.Vint (fc k)) :: L, q.1 ≠ tc := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hbc
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hac
      · exact (hnb q hq).2
    refine triple_conseq ge fe f (triple_set_local ge fe f E0 _ _ H tc _ _ (fun _ h => h) hnc
      (fun le m hp' hT _ _ => EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get List.mem_cons_self))
        (castb _ m))) (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
    intro e le hp' ⟨he, hT, hH⟩
    refine ⟨he, ?_, hH⟩
    have hv : tv (fc k) = (if Integers.Int.eq (fc k) Integers.Int.zero then Integers.Int.zero else Integers.Int.one) := by
      simp [tv, h61]
    rw [hv]
    exact TempsHold_mono (fun q hq => by
      rcases List.mem_cons.mp hq with rfl | hq
      · exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq)) hT
  · refine triple_if_local ge fe f E0 _ H _ false _ _ _
      (fun le m hp' hT _ _ => ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _
        (EvalExpr.Etempvar _ _ _ (hT.get List.mem_cons_self)) (EvalExpr.Econst_int _ _) (cmp61 _ _ m),
        by rw [h61]; rfl⟩) ?_
    have hnc : ∀ q ∈ (ta, Val.Vint (fc k)) :: L, q.1 ≠ tc := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hac
      · exact (hnb q hq).2
    have hv : tv (fc k) = Integers.Int.zero := by simp [tv, h61]
    rw [hv]
    exact triple_set_local ge fe f E0 _ _ H tc _ _ (fun _ h => h) hnc
      (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)

theorem tv_ne (fc : Nat → Integers.Int) (n k : Nat) (ht : Tail fc 0 n) (hk : k ≤ n) :
    tv (fc k) ≠ Integers.Int.zero → k < n := by
  intro h
  rcases Nat.lt_or_ge k n with h1 | h1
  · exact h1
  · have hkn : k = n := by omega
    subst hkn
    exfalso; apply h
    unfold tv
    rw [ht.2.2.1]
    cases Integers.Int.eq Integers.Int.zero (Integers.Int.repr 61) <;> rfl

/-- 1つ目のループ（`while((pubkey_sha256[pub_pos] != '=') && pubkey_sha256[pub_pos]) pub_pos++;`）。 -/
theorem loop1 (ge fe f) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (p iv ta tb tc : Ident)
    (b : Block) (fc : Nat → Integers.Int) (n : Nat) (ht : Tail fc 0 n) (hs : StrIn H b fc n)
    (hp : (p, .Vptr b Integers.Ptrofs.zero) ∈ l)
    (hnl : ∀ q ∈ l, q.1 ≠ iv ∧ q.1 ≠ ta ∧ q.1 ≠ tb ∧ q.1 ≠ tc)
    (h1 : iv ≠ ta) (h2 : iv ≠ tb) (h3 : iv ≠ tc) (hab : ta ≠ tb) (hac : ta ≠ tc) (hbc : tb ≠ tc) :
    Triple ge fe f (LocalSt E0 ((iv, vk 0) :: l) H)
      (.Sloop (.Ssequence (.Ssequence (cond1 p iv ta tb tc) (.Sifthenelse (.Etempvar tc tint) .Sskip .Sbreak))
        (incr iv)) .Sskip)
      (.only (loopOut E0 l H iv n)) := by
  refine loop_core ge fe f E0 l H iv n _ (fun k hk => ?_)
  have hna : ∀ q ∈ (iv, vk k) :: l, q.1 ≠ ta := by
    intro q hq; rcases List.mem_cons.mp hq with rfl | hq
    · exact h1
    · exact (hnl q hq).2.1
  have hnb : ∀ q ∈ (iv, vk k) :: l, q.1 ≠ tb ∧ q.1 ≠ tc := by
    intro q hq; rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨h2, h3⟩
    · exact ⟨(hnl q hq).2.2.1, (hnl q hq).2.2.2⟩
  have hsub : ∀ q ∈ (iv, vk k) :: l, q ∈ (tc, Val.Vint (tv (fc k))) :: (ta, Val.Vint (fc k)) :: (iv, vk k) :: l :=
    fun q hq => List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq)
  refine triple_seq ge fe f _ _ _ _ _
    (triple_seq_fwd ge fe f _ _ _ _ _
      (cond1_ok ge fe f E0 _ H p iv ta tb tc b fc n k ht hk hs (List.mem_cons_of_mem _ hp) List.mem_cons_self
        hna hnb hab hac hbc)
      (ifb_ok ge fe f E0 l _ H iv tc n k _ hsub List.mem_cons_self (tv_ne fc n k ht hk)))
    (incr_ok ge fe f E0 l _ H iv n k hsub (fun q hq => (hnl q hq).1))

/-- 2つ目のループの判定の部分（`fingerprint_b64` は局所変数。読むたびに一時変数に入れる）。 -/
abbrev cond2 (iv ta tb tc td te : Ident) : Stmt :=
  .Ssequence (.Sset ta (.Evar (i "fingerprint_b64") (tptr tschar)))
    (.Ssequence (.Sset tb (rd (.Etempvar ta (tptr tschar)) iv))
      (.Sifthenelse (.Ebinop .One (.Etempvar tb tschar) (.Econst_int (Integers.Int.repr 61) tint) tint)
        (.Ssequence (.Sset tc (.Evar (i "fingerprint_b64") (tptr tschar)))
          (.Ssequence (.Sset td (rd (.Etempvar tc (tptr tschar)) iv)) (.Sset te (.Ecast (.Etempvar td tschar) tbool))))
        (.Sset te (.Econst_int (Integers.Int.repr 0) tint))))

def VarIn (ge : CGenv) (E0 : Env) (H : HProp) (b : Block) : Prop :=
  ∀ le m hp, H hp → Heap.Agrees hp m →
    EvalExpr ge E0 le m (.Evar (i "fingerprint_b64") (tptr tschar)) (.Vptr b Integers.Ptrofs.zero)


theorem cond2_ok (ge fe f) (E0 : Env) (L : List (Ident × Val)) (H : HProp) (iv ta tb tc td te : Ident)
    (b : Block) (fc : Nat → Integers.Int) (n k : Nat) (ht : Tail fc 0 n) (hk : k ≤ n) (hs : StrIn H b fc n)
    (hvar : VarIn ge E0 H b) (hiv : (iv, vk k) ∈ L)
    (hn : ∀ q ∈ L, q.1 ≠ ta ∧ q.1 ≠ tb ∧ q.1 ≠ tc ∧ q.1 ≠ td ∧ q.1 ≠ te)
    (hd : [ta, tb, tc, td, te].Nodup) :
    Triple ge fe f (LocalSt E0 L H) (cond2 iv ta tb tc td te)
      (.only (LocalSt E0 ((te, .Vint (tv (fc k))) :: (tb, .Vint (fc k)) :: (ta, .Vptr b Integers.Ptrofs.zero) :: L) H)) := by
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at hd
  obtain ⟨⟨hab, hac, had, hae⟩, ⟨hbc, hbd, hbe⟩, ⟨hcd, hce⟩, hde, -⟩ := hd
  have hev : ∀ (x : Ident) (L' : List (Ident × Val)), (x, .Vptr b Integers.Ptrofs.zero) ∈ L' → (iv, vk k) ∈ L' →
      ∀ le m hp', TempsHold L' le → H hp' → Heap.Agrees hp' m →
      EvalExpr ge E0 le m (rd (.Etempvar x (tptr tschar)) iv) (.Vint (fc k)) := by
    intro x L' hx hi le m hp' hT hH hag
    obtain ⟨h', hA, hag'⟩ := hs hp' m hH hag
    exact ev_rd (EvalExpr.Etempvar _ _ _ (hT.get hx)) rfl (hT.get hi) hk ht hA hag'
  let L1 := (ta, Val.Vptr b Integers.Ptrofs.zero) :: L
  let L2 := (tb, Val.Vint (fc k)) :: L1
  have hn1 : ∀ q ∈ L, q.1 ≠ ta := fun q hq => (hn q hq).1
  have hn2 : ∀ q ∈ L1, q.1 ≠ tb := by
    intro q hq; rcases List.mem_cons.mp hq with rfl | hq
    · exact hab
    · exact (hn q hq).2.1
  refine triple_seq_fwd ge fe f _ _ _ _ _
    (triple_set_local ge fe f E0 L L H ta _ _ (fun _ h => h) hn1 (fun le m hp' _ hH hag => hvar le m hp' hH hag)) ?_
  refine triple_seq_fwd ge fe f _ _ _ _ _
    (triple_set_local ge fe f E0 L1 L1 H tb _ _ (fun _ h => h) hn2
      (hev ta L1 List.mem_cons_self (List.mem_cons_of_mem _ hiv))) ?_
  cases h61 : Integers.Int.eq (fc k) (Integers.Int.repr 61)
  · refine triple_if_local ge fe f E0 L2 H _ true _ _ _
      (fun le m hp' hT _ _ => ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _
        (EvalExpr.Etempvar _ _ _ (hT.get List.mem_cons_self)) (EvalExpr.Econst_int _ _) (cmp61 _ _ m),
        by rw [h61]; rfl⟩) ?_
    have hn3 : ∀ q ∈ L2, q.1 ≠ tc := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hbc
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hac
      · exact (hn q hq).2.2.1
    let L3 := (tc, Val.Vptr b Integers.Ptrofs.zero) :: L2
    have hn4 : ∀ q ∈ L3, q.1 ≠ td := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hcd
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hbd
      rcases List.mem_cons.mp hq with rfl | hq
      · exact had
      · exact (hn q hq).2.2.2.1
    let L4 := (td, Val.Vint (fc k)) :: L3
    have hn5 : ∀ q ∈ L4, q.1 ≠ te := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hde
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hce
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hbe
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hae
      · exact (hn q hq).2.2.2.2
    refine triple_seq_fwd ge fe f _ _ _ _ _
      (triple_set_local ge fe f E0 L2 L2 H tc _ _ (fun _ h => h) hn3 (fun le m hp' _ hH hag => hvar le m hp' hH hag)) ?_
    refine triple_seq_fwd ge fe f _ _ _ _ _
      (triple_set_local ge fe f E0 L3 L3 H td _ _ (fun _ h => h) hn4
        (hev tc L3 List.mem_cons_self
          (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hiv))))) ?_
    refine triple_conseq ge fe f (triple_set_local ge fe f E0 L4 L4 H te _ _ (fun _ h => h) hn5
      (fun le m hp' hT _ _ => EvalExpr.Ecast _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get List.mem_cons_self))
        (castb _ m))) (fun _ _ _ x => x) ?_ (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
    intro e le hp' ⟨he, hT, hH⟩
    refine ⟨he, ?_, hH⟩
    have hv : tv (fc k) = (if Integers.Int.eq (fc k) Integers.Int.zero then Integers.Int.zero else Integers.Int.one) := by
      simp [tv, h61]
    rw [hv]
    exact TempsHold_mono (fun q hq => by
      rcases List.mem_cons.mp hq with rfl | hq
      · exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq))) hT
  · refine triple_if_local ge fe f E0 L2 H _ false _ _ _
      (fun le m hp' hT _ _ => ⟨_, EvalExpr.Ebinop _ _ _ _ _ _ _
        (EvalExpr.Etempvar _ _ _ (hT.get List.mem_cons_self)) (EvalExpr.Econst_int _ _) (cmp61 _ _ m),
        by rw [h61]; rfl⟩) ?_
    have hn5 : ∀ q ∈ L2, q.1 ≠ te := by
      intro q hq; rcases List.mem_cons.mp hq with rfl | hq
      · exact hbe
      rcases List.mem_cons.mp hq with rfl | hq
      · exact hae
      · exact (hn q hq).2.2.2.2
    have hv : tv (fc k) = Integers.Int.zero := by simp [tv, h61]
    rw [hv]
    exact triple_set_local ge fe f E0 L2 L2 H te _ _ (fun _ h => h) hn5
      (fun _ _ _ _ _ _ => EvalExpr.Econst_int _ _)

/-- 2つ目のループ（`while((fingerprint_b64[b64_pos] != '=') && fingerprint_b64[b64_pos]) b64_pos++;`）。 -/
theorem loop2 (ge fe f) (E0 : Env) (l : List (Ident × Val)) (H : HProp) (iv ta tb tc td te : Ident)
    (b : Block) (fc : Nat → Integers.Int) (n : Nat) (ht : Tail fc 0 n) (hs : StrIn H b fc n)
    (hvar : VarIn ge E0 H b)
    (hnl : ∀ q ∈ l, q.1 ≠ iv ∧ q.1 ≠ ta ∧ q.1 ≠ tb ∧ q.1 ≠ tc ∧ q.1 ≠ td ∧ q.1 ≠ te)
    (hd : [iv, ta, tb, tc, td, te].Nodup) :
    Triple ge fe f (LocalSt E0 ((iv, vk 0) :: l) H)
      (.Sloop (.Ssequence (.Ssequence (cond2 iv ta tb tc td te) (.Sifthenelse (.Etempvar te tint) .Sskip .Sbreak))
        (incr iv)) .Sskip)
      (.only (loopOut E0 l H iv n)) := by
  refine loop_core ge fe f E0 l H iv n _ (fun k hk => ?_)
  have hd' := hd
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at hd'
  obtain ⟨⟨h1, h2, h3, h4, h5⟩, -⟩ := hd'
  have hn : ∀ q ∈ (iv, vk k) :: l, q.1 ≠ ta ∧ q.1 ≠ tb ∧ q.1 ≠ tc ∧ q.1 ≠ td ∧ q.1 ≠ te := by
    intro q hq; rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨h1, h2, h3, h4, h5⟩
    · exact (hnl q hq).2
  have hsub : ∀ q ∈ (iv, vk k) :: l,
      q ∈ (te, Val.Vint (tv (fc k))) :: (tb, Val.Vint (fc k)) :: (ta, Val.Vptr b Integers.Ptrofs.zero) :: (iv, vk k) :: l :=
    fun q hq => List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq))
  refine triple_seq ge fe f _ _ _ _ _
    (triple_seq_fwd ge fe f _ _ _ _ _
      (cond2_ok ge fe f E0 _ H iv ta tb tc td te b fc n k ht hk hs hvar List.mem_cons_self hn (List.nodup_cons.mp hd).2)
      (ifb_ok ge fe f E0 l _ H iv te n k _ hsub List.mem_cons_self (tv_ne fc n k ht hk)))
    (incr_ok ge fe f E0 l _ H iv n k hsub (fun q hq => (hnl q hq).1))

/-! ## この関数の所有の形 -/

theorem strIn1 (cs : List Deb2026_8927.Cell) (b : Block) (fc : Nat → Integers.Int) (n : Nat) (K : HProp) :
    StrIn (Cells .Freeable cs ∗ (strAt b fc n ∗ K)) b fc n := by
  intro hp m hH hag
  obtain ⟨h2, c2, a2⟩ := Case5C.sep_r hH hag
  obtain ⟨h3, c3, a3⟩ := Case5C.sep_l c2 a2
  exact ⟨h3, (strAt_arr c3).2, a3⟩

theorem strIn2 (cs : List Deb2026_8927.Cell) (b0 b : Block) (f0 fc : Nat → Integers.Int) (n0 n : Nat) (K : HProp) :
    StrIn (Cells .Freeable cs ∗ (strAt b0 f0 n0 ∗ (strAt b fc n ∗ K))) b fc n := by
  intro hp m hH hag
  obtain ⟨h2, c2, a2⟩ := Case5C.sep_r hH hag
  obtain ⟨h3, c3, a3⟩ := Case5C.sep_r c2 a2
  obtain ⟨h4, c4, a4⟩ := Case5C.sep_l c3 a3
  exact ⟨h4, (strAt_arr c4).2, a4⟩

theorem varIn_v (ge : CGenv) (c : Ctx) (cs : List Deb2026_8927.Cell) (b : Block) (K : HProp) :
    VarIn ge (E c) (Cells .Freeable (vcell c (.Vptr b Integers.Ptrofs.zero) :: cs) ∗ K) b := by
  intro le m hp hH hag
  exact ev_var rfl rfl (ldK hH hag List.mem_cons_self)

theorem lift_pure2 (ge fe f) (P : Prop) (A : Sep.Assn) (s : Stmt) (R : Sep.ExitConds)
    (h : P → Triple ge fe f A s R) : Triple ge fe f (fun e le hp => P ∧ A e le hp) s R := by
  intro k e le hp hf m hd hag ⟨hP, hA⟩
  exact h hP k e le hp hf m hd hag hA

theorem lift_tail2 (ge fe f) (E0 : Env) (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (A K : HProp)
    (b : Block) (fc : Nat → Integers.Int) (n : Nat) (s : Stmt) (R : Sep.ExitConds)
    (h : Tail fc 0 n → Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ (A ∗ (strAt b fc n ∗ K)))) s R) :
    Triple ge fe f (LocalSt E0 l (Cells .Freeable cs ∗ (A ∗ (strAt b fc n ∗ K)))) s R := by
  intro k e le hp hf m hd hag hP
  have ht : Tail fc 0 n := by
    obtain ⟨_, _, hH⟩ := hP
    obtain ⟨_, h2, _, rfl, _, h3⟩ := hH
    obtain ⟨_, h4, _, rfl, _, h5⟩ := h3
    obtain ⟨_, h6, _, rfl, h7, _⟩ := h5
    exact (strAt_arr h7).1
  exact h ht k e le hp hf m hd hag hP

abbrev tB64 : Ty := .Tfunction [tptr tschar, tulong, tptr (tptr tschar), tptr tulong] tint cc_default

/-- `t'2 = Curl_base64_encode(fingerprint, 32, &fingerprint_b64, &fingerprint_b64_len);` -/
theorem call_b64 {ge : CGenv} {f : Function} (c : Ctx)
    (X : ExtF ge "Curl_base64_encode" tB64 (fun vl : Block × Block => b64Spec vl.1 vl.2))
    (l : List (Ident × Val)) (cs : List Deb2026_8927.Cell) (A K : HProp) (vfp : Val) (tid : Ident)
    (hfp : (i "fingerprint", vfp) ∈ l) (hcast : ∀ m, Cop.semCast vfp (tptr tschar) (tptr tschar) m = some vfp) :
    Triple ge (FunctionEntry2 ge) f
      (LocalSt (E c) l (Cells .Freeable (vcell c nul :: cs) ∗ (A ∗ (anyBytes .Freeable c.lB 0 8 ∗ K))))
      (.Scall (some tid) (.Evar (i "Curl_base64_encode") tB64)
        [.Etempvar (i "fingerprint") (tptr tschar), .Econst_int (Integers.Int.repr 32) tint,
         .Eaddrof (.Evar (i "fingerprint_b64") (tptr tschar)) (tptr (tptr tschar)),
         .Eaddrof (.Evar (i "fingerprint_b64_len") tulong) (tptr tulong)])
      (.only (fun e le hp => ∃ x : Block × (Nat → Integers.Int) × Nat,
        LocalSt (E c) (setLocal l tid (.Vint (Integers.Int.repr 0)))
          (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: cs) ∗
            (A ∗ (strAt x.1 x.2.1 x.2.2 ∗ (anyBytes .Freeable c.lB 0 8 ∗ K)))) e le hp)) := by
  have e1 : (Cells .Freeable (vcell c nul :: cs) ∗ (A ∗ (anyBytes .Freeable c.lB 0 8 ∗ K)))
      = ((cellP .Freeable (vcell c nul) ∗ anyBytes .Freeable c.lB 0 8) ∗ (Cells .Freeable cs ∗ (A ∗ K))) := by
    rw [cells_cons]; ac_rfl
  rw [e1]
  refine triple_conseq ge _ f
    (callX X (c.vB, c.lB) rfl tid _ (E c) l _ (Cells .Freeable cs ∗ (A ∗ K))
      [vfp, .Vlong (Integers.Int64.repr 32), .Vptr c.vB Integers.Ptrofs.zero, .Vptr c.lB Integers.Ptrofs.zero]
      (b64Spec c.vB c.lB).post rfl rfl ?args ?pre (fun _ _ h => h))
    (fun _ _ _ x => x) ?post (fun _ _ _ x => x) (fun _ _ _ x => x) (fun _ _ x => x)
  case args =>
    intro le m hT
    exact EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Etempvar _ _ _ (hT.get hfp)) (hcast m)
      (EvalExprlist.cons _ _ _ _ _ _ _ (EvalExpr.Econst_int _ _) rfl
        (EvalExprlist.cons _ _ _ _ _ _ _ (ev_addr_var rfl) rfl
          (EvalExprlist.cons _ _ _ _ _ _ _ (ev_addr_var rfl) rfl EvalExprlist.nil)))
  case pre =>
    intro h hh
    refine ⟨⟨_, _, rfl⟩, ?_⟩
    obtain ⟨h1, h2, hd, rfl, hv, hl⟩ := hh
    exact ⟨h1, h2, hd, rfl, ⟨nul, hv⟩, hl⟩
  case post =>
    intro e le hp ⟨v, he, hT, h1, h2, hd, heq, ⟨hv, x, hx⟩, hk⟩
    subst hv
    refine ⟨x, he, hT, ?_⟩
    have e2 : (Cells .Freeable (vcell c (.Vptr x.1 Integers.Ptrofs.zero) :: cs) ∗
            (A ∗ (strAt x.1 x.2.1 x.2.2 ∗ (anyBytes .Freeable c.lB 0 8 ∗ K))))
        = ((mapsto Mptr .Freeable c.vB 0 (.Vptr x.1 Integers.Ptrofs.zero) ∗ strAt x.1 x.2.1 x.2.2
            ∗ anyBytes .Freeable c.lB 0 8) ∗ (Cells .Freeable cs ∗ (A ∗ K))) := by
      rw [cells_cons]; simp only [cellP]; ac_rfl
    rw [e2]
    exact ⟨h1, h2, hd, heq, hx, hk⟩

/-- `sshc->actualcode = 60;` -/
theorem asg_ac {ge fe f} (L : Lay ge.genv_cenv) (c : Ctx) (l : List (Ident × Val)) (w : Val) (ac : Integers.Int)
    (K : HProp) (hs : (i "sshc", .Vptr c.cB (fld (fld c.cO 0) 0)) ∈ l) :
    Triple ge fe f (LocalSt (E c) l (Cells .Freeable (vcell c w :: base c ac) ∗ K))
      (.Sassign (.Efield (.Ederef (.Etempvar (i "sshc") (tptr (.Tstruct (i "ssh_conn") noattr)))
          (.Tstruct (i "ssh_conn") noattr)) (i "actualcode") tint)
        (.Econst_int (Integers.Int.repr 60) tint))
      (.only (LocalSt (E c) l (Cells .Freeable (vcell c w :: base c (Integers.Int.repr 60)) ∗ K))) := by
  obtain ⟨co, hco, hf⟩ := L.s_ac
  exact assign_cellK ge fe f (E c) l K _ _
    [vcell c w, ⟨Mptr, c.dB, u (fld c.dO 0), .Vptr c.cB c.cO⟩,
      ⟨Mptr, c.dB, u (strO c.dO (Integers.Int.repr 0)), nul⟩,
      ⟨Mptr, c.dB, u (strO c.dO (Integers.Int.repr 1)), .Vptr c.pkB Integers.Ptrofs.zero⟩,
      ⟨Mptr, c.cB, u (fld (scO c) 0), .Vptr c.sB c.sO⟩]
    [⟨.Mint8signed, c.hB, Integers.Ptrofs.unsigned c.hO, .Vint c.hv⟩]
    ⟨.Mint32, c.cB, u (fld (scO c) 8), .Vint ac⟩ _ _ (fld (scO c) 8) (.Vint (Integers.Int.repr 60)) rfl rfl rfl rfl
    (fun le m hT => by
      have := Deb2026_8927.lv_f1 (e := E c) (m := m) (ty := tint) (hT.get hs) hco hf
      exact this)
    (fun le m _ => ⟨_, EvalExpr.Econst_int _ _, rfl⟩)

/-- 大域の文字列定数（配列）の番地。 -/
theorem ev_lit {ge : CGenv} {e : Env} {le : TempEnv} {m : Mem} {id : Ident} {n : Z} {b : Block}
    (hloc : e.get id = none) (hs : Genv.findSymbol ge.genv_genv id = some b) :
    EvalExpr ge e le m (.Evar id (tarray tschar n)) (.Vptr b Integers.Ptrofs.zero) :=
  eval_callee_global hloc hs rfl

/-! ## 関数の入口（局所変数5つの割り当て） -/

def KA (c : Ctx) (G : HProp) : HProp := strAt c.pkB c.pf c.pn ∗ (anyBytes .Freeable c.vB 0 8 ∗ Kb c G)

/-- 関数の仕様。事前条件は引数 `[data]` と、場面 S の所有に `G`（P0 の記録のセル。P1 は `emp`）。 -/
def scfSpec (c : Ctx) (G : HProp) (Post : Val → HProp) : FunSpec where
  tyargs := [tEasy]
  tyres := tint
  cc := cc_default
  pre := fun vargs hp => vargs = [.Vptr c.dB c.dO] ∧ (Cells .Freeable (base c c.ac) ∗ (strAt c.pkB c.pf c.pn ∗ G)) hp
  post := Post
  measure := fun _ => 0

def withV (c : Ctx) (b1 b2 b3 b4 b5 : Block) : Ctx := { c with vB := b1, lB := b2, mB := b3, kB := b4, tB := b5 }

theorem locs_pw : ∀ (L : List (Block × Nat)) (h : Heap), Case3C.Locs L h → (∀ p ∈ L, 0 < p.2) →
    L.Pairwise (fun a b => a.1 ≠ b.1)
  | [], _, _, _ => List.Pairwise.nil
  | (b, n) :: r, h, hL, hpos => by
    obtain ⟨h1, h2, hd, rfl, ha, hr⟩ := hL
    refine List.Pairwise.cons ?_ (locs_pw r h2 hr (fun p hp => hpos p (List.mem_cons_of_mem _ hp)))
    intro q hq
    obtain ⟨hb, hs, hab⟩ := Case3C.locs_piece hr hq
    exact Case3C.anyBytes_ne ha hab (Case1C.disjoint_sub hs (Heap.disjoint_comm hd) |> Heap.disjoint_comm)
      (hpos _ List.mem_cons_self) (hpos q (List.mem_cons_of_mem _ hq))

theorem dist_of (c : Ctx) (h : Heap) (hL : Case3C.Locs [(c.vB, 8), (c.lB, 8), (c.mB, 33), (c.kB, 8), (c.tB, 4)] h) :
    Dist c := by
  have hp := locs_pw _ h hL (by
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;> (dsimp only; omega))
  simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
    List.Pairwise.nil, and_true] at hp
  obtain ⟨⟨h1, h2, h3, h4⟩, ⟨h5, h6, h7⟩, ⟨h8, h9⟩, h10, _⟩ := hp
  exact ⟨h1, h2, h4, h3, h5, h7, h6, h9, h8, Ne.symm h10⟩

theorem entry (ge : CGenv) (f : Function) (c : Ctx) (G : HProp) (Post : Val → HProp)
    (hc : ge.genv_cenv = DebBookworm2023_28319_u1.prog.prog_comp_env)
    (hvars : f.fn_vars = [(i "fingerprint_b64", tptr tschar), (i "fingerprint_b64_len", tulong),
      (i "md5buffer", tarray tschar 33), (i "keylen", tulong), (i "sshkeytype", tint)])
    (hparams : f.fn_params = [(i "data", tEasy)])
    (hdisj : listDisjoint (varNames f.fn_params) (varNames f.fn_temps))
    (body : ∀ b1 b2 b3 b4 b5, Dist (withV c b1 b2 b3 b4 b5) → Tail c.pf 0 c.pn →
      Triple ge (FunctionEntry2 ge) f
        (LocalSt (E (withV c b1 b2 b3 b4 b5)) [(i "data", .Vptr c.dB c.dO)]
          (Cells .Freeable (base c c.ac) ∗ KA (withV c b1 b2 b3 b4 b5) G))
        f.fn_body { normal := Sep.Assn.no, brk := Sep.Assn.no, cont := Sep.Assn.no, ret := Post })
    (vs : List Val) :
    SatisfiesAt ge (FunctionEntry2 ge) (.Internal f) (scfSpec c G Post) vs := by
  by_cases hvs : vs = [.Vptr c.dB c.dO]
  case neg =>
    intro k m hp hf _ hpre
    exact absurd hpre.1 hvs
  subst hvs
  have hnv : listNorepet (varNames f.fn_vars) := by rw [hvars]; decide +kernel
  have hnp : listNorepet (varNames f.fn_params) := by rw [hparams]; decide +kernel
  refine satisfies_internal ge (FunctionEntry2 ge) f _ _
    (fun e le hp => ∃ bs : Block × Block × Block × Block × Block,
      Dist (withV c bs.1 bs.2.1 bs.2.2.1 bs.2.2.2.1 bs.2.2.2.2) ∧ Tail c.pf 0 c.pn ∧
      LocalSt (E (withV c bs.1 bs.2.1 bs.2.2.1 bs.2.2.2.1 bs.2.2.2.2)) [(i "data", .Vptr c.dB c.dO)]
        (Cells .Freeable (base c c.ac) ∗ KA (withV c bs.1 bs.2.1 bs.2.2.1 bs.2.2.2.1 bs.2.2.2.2) G) e le hp)
    (fun m hp hf hpre hd hag => ?_) ?_
  rotate_left
  · apply Sep.triple_exists
    intro bs
    apply lift_pure2
    intro hdist
    apply lift_pure2
    intro htail
    exact body _ _ _ _ _ hdist htail
  let a1 := Mem.alloc m 0 (sizeof ge.genv_cenv (tptr tschar))
  let a2 := Mem.alloc a1.1 0 (sizeof ge.genv_cenv tulong)
  let a3 := Mem.alloc a2.1 0 (sizeof ge.genv_cenv (tarray tschar 33))
  let a4 := Mem.alloc a3.1 0 (sizeof ge.genv_cenv tulong)
  let a5 := Mem.alloc a4.1 0 (sizeof ge.genv_cenv tint)
  let c' := withV c a1.2 a2.2 a3.2 a4.2 a5.2
  have hav : AllocVariables ge.genv_cenv emptyEnv m f.fn_vars (E c') a5.1 := by
    rw [hvars]
    exact .cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl
      (.cons _ _ _ _ _ _ _ _ _ rfl (.cons _ _ _ _ _ _ _ _ _ rfl (.nil _ _)))))
  obtain ⟨hl, hdl, hagl, hloc⟩ := allocVariables_resources hav hnv
    (by
      intro v hv
      rw [hvars] at hv
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
      rcases hv with rfl | rfl | rfl | rfl | rfl <;> (rw [hc]; decide))
    (Heap.union hp hf) hag
  have hL : Case3C.Locs [(c'.vB, 8), (c'.lB, 8), (c'.mB, 33), (c'.kB, 8), (c'.tB, 4)] hl := by
    have := Case3C.locs_of_localsAt ge.genv_cenv _ _ hl hloc
    rw [hvars, hc] at this
    exact this
  obtain ⟨dph, dfh⟩ := Heap.disjoint_union_left.mp hdl
  have htail : Tail c.pf 0 c.pn := by
    obtain ⟨_, _, _, rfl, _, h3⟩ := hpre.2
    obtain ⟨_, _, _, rfl, h4, _⟩ := h3
    exact (strAt_arr h4).1
  refine ⟨E c', PTree.set (i "data") (.Vptr c.dB c.dO) (createUndefTemps f.fn_temps),
    a5.1, hl, FunctionEntry2.intro hnv hnp hdisj hav (by rw [hparams]; rfl),
    Heap.disjoint_union_left.mpr ⟨hd, Heap.disjoint_comm dfh⟩, ?_, ?_⟩
  · rw [Heap.union_assoc, Heap.union_comm (Heap.disjoint_comm dfh), ← Heap.union_assoc]
    exact hagl
  · refine ⟨(a1.2, a2.2, a3.2, a4.2, a5.2), dist_of c' hl hL, htail, rfl,
      TempsHold_cons (PTree.gss _ _ _) (TempsHold_nil _), ?_⟩
    have e : (Cells .Freeable (base c c.ac) ∗ KA c' G)
        = ((Cells .Freeable (base c c.ac) ∗ (strAt c.pkB c.pf c.pn ∗ G)) ∗
            Case3C.Locs [(c'.vB, 8), (c'.lB, 8), (c'.mB, 33), (c'.kB, 8), (c'.tB, 4)]) := by
      simp only [KA, Kb, KL, Case3C.Locs, sep_emp_eq]
      ac_rfl
    rw [e]
    exact ⟨hp, hl, dph, rfl, hpre.2, hL⟩
end DebBookworm2023_28319C

namespace DebBookworm2023_28319C
attribute [irreducible] fld u

/-! ## 戦術（衛生を切り、文脈の名前 `L`・`hc`、評価の段の `hT`・`hH`・`hag` を使う） -/

macro "xget" : tactic => `(tactic| focus
  repeat (first
    | exact CC.Sep.mem_setLocal_head _ _ _
    | (apply CC.Sep.mem_setLocal_of_mem'; rotate_left; decide +kernel)
    | exact List.mem_cons_self
    | apply List.mem_cons_of_mem
    | fail "xget")
  done)

syntax "xmem" : tactic
macro_rules
  | `(tactic| xmem) => `(tactic| first
    | exact List.mem_cons_self
    | (apply List.mem_cons_of_mem; xmem))

set_option hygiene false in
macro "xoff" : tactic => `(tactic| first
  | exact L.e_conn | exact L.e_set | exact L.ud_str | exact L.c_proto | exact L.p_sshc
  | exact L.s_sess | exact L.s_ac)

set_option hygiene false in
syntax "xev" : tactic
set_option hygiene false in
macro_rules
  | `(tactic| xev) => `(tactic| first
    | exact EvalExpr.Econst_int _ _
    | exact EvalExpr.Econst_long _ _
    | (apply EvalExpr.Etempvar; apply hT.get; xget)
    | (apply ev_sshc
       · apply hT.get
         xget
       · xoff
       · xoff)
    | (apply ev_f1
       · apply hT.get
         xget
       · xoff
       · rfl
       · apply ldK hH hag
         xmem)
    | (apply ev_str L
       · apply hT.get
         xget
       · apply ldK hH hag
         xmem)
    | (apply ev_var rfl rfl
       apply ldK hH hag
       xmem)
    | exact ev_addr_var rfl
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
         | (apply nb_ptr0; first | exact wv_str hH hag | exact wv_str2 hH hag)
         | (apply Deb2026_8927.notbool_vptr
            apply wvK hH hag
            · xmem
            · decide)))

syntax "xargs" : tactic
macro_rules
  | `(tactic| xargs) => `(tactic| first
    | exact EvalExprlist.nil
    | (apply EvalExprlist.cons
       · xev
       · rfl
       · xargs))

set_option hygiene false in
macro "xbool" : tactic => `(tactic| first
  | rfl
  | (apply bv_ptr0; first | exact wv_str hH hag | exact wv_str2 hH hag)
  | (apply Deb2026_8927.boolVal_vptr
     apply wvK hH hag
     · xmem
     · decide)
  | fail "xbool")

set_option hygiene false in
macro "xstep" : tactic => `(tactic| focus first
  | (apply triple_seq_fwd
     apply triple_set_local_fwd
     intro le m hp hT hH hag
     xev)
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
     · apply triple_set_local_fwd
       intro le m hp hT hH hag
       xev
     apply wp_of)
  | refine skip_then (wp_of ?_)
  | refine nop_then (wp_of ?_))

end DebBookworm2023_28319C
