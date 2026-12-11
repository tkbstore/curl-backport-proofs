/-
CVE-2026-92392 trixie: P0 を修正後の関数（U1・D1）で述べ直す（PROTOCOL-auto §3.10）。

P0 の仮定（`status` = CURLE_OK、int を返す外部関数は 0、`Curl_req_done` はフィルタに `data` を指し直させる `reqSpec0`）の下で、
修正後の関数は返る時点で ref が NULL になる（`P0specs_U1`・`P0specs_D1`。P1 の定理を仮定を弱めて使う）。
P0 の事後条件（ref が `data` の番地）とは、同じメモリの断片では両立しない（`post_conflict`）。
これは述べ直した文（修正後の関数が P0 の事後条件を満たす）の否定の証明ではない。
-/
import DebTrixie2026_92392D0
open CC CC.Sep CC.HProp
open Case4C (IsPtr)
open Case5C (bitOf)

set_option maxRecDepth 20000

namespace DebTrixie2026_92392C

/-- 事後条件を弱めた仕様も満たす（事前条件・型は同じ）。 -/
def Ext.weaken {ge : CGenv} {id : Ident} {S S' : FunSpec} (X : Ext ge id S)
    (hty : S'.tyargs = S.tyargs ∧ S'.tyres = S.tyres ∧ S'.cc = S.cc)
    (hpre : ∀ vs h, S'.pre vs h → S.pre vs h) (hpost : ∀ v h, S.post v h → S'.post v h) : Ext ge id S' where
  b := X.b
  fd := X.fd
  sym := X.sym
  fp := X.fp
  ty := by rw [hty.1, hty.2.1, hty.2.2]; exact X.ty
  sat := fun vs k m hp hf hk hpr hd hag => by
    obtain ⟨v, m', hp', hs, hpo, hd', hag'⟩ := X.sat vs k m hp hf hk (hpre vs hp hpr) hd hag
    exact ⟨v, m', hp', hs, hpost v hp' hpo, hd', hag'⟩

def Ext.toAnyInt {ge : CGenv} {id : Ident} {targs : List Ty} {tres : Ty}
    (X : Ext ge id (anySpec targs tres isZero)) : Ext ge id (anySpec targs tres anyInt) :=
  X.weaken ⟨rfl, rfl, rfl⟩ (fun _ _ h => h) (fun v h ⟨hv, he⟩ => ⟨⟨_, hv⟩, he⟩)

def Ext.toReq1 {ge : CGenv} {c : Ctx} (X : Ext ge (identOfString "Curl_req_done") (reqSpec0 c)) :
    Ext ge (identOfString "Curl_req_done") (reqSpec1 c) :=
  X.weaken ⟨rfl, rfl, rfl⟩ (fun _ _ h => h) (fun v h ⟨hv, hr⟩ => ⟨⟨_, hv⟩, _, hr⟩)

def XU.toP1 {ge : CGenv} {c : Ctx} (X : XU ge c isZero (reqSpec0 c)) : XU ge c anyInt (reqSpec1 c) :=
  { X with pgrs := X.pgrs.toAnyInt, xwd := X.xwd.toAnyInt, fatal := X.fatal.toAnyInt, req := X.req.toReq1 }

def XD.toP1 {ge : CGenv} {c : Ctx} (X : XD ge c isZero (reqSpec0 c)) : XD ge c anyInt (reqSpec1 c) :=
  { X with pgrs := X.pgrs.toAnyInt, xwd := X.xwd.toAnyInt, req := X.req.toReq1 }

/-- P0 の仮定の下で、修正後（U1）の `multi_done` は返り、そのとき ref は NULL。 -/
theorem P0specs_U1 (ge : CGenv) (hcenv : ge.genv_cenv = DebTrixie2026_92392_u1.prog.prog_comp_env) (c : Ctx)
    (X : XU ge c isZero (reqSpec0 c))
    (prem : Bool) (w0 : Integers.Int) (nu0 lo0 r0 : Val)
    (hw0 : bitOf w0 0 = false) (hnu : IsPtr nu0) (hlo : IsPtr lo0) :
    ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebTrixie2026_92392_u1.f_multi_done)
      (mdSpec c (KU c) (Integers.Int.repr 0) prem w0 nu0 lo0 r0 (PostRef0 (KU c) c)) vs :=
  P1_U1 ge hcenv c X.toP1 _ prem w0 nu0 lo0 r0 hw0 hnu hlo

/-- P0 の仮定の下で、修正後（D1）の `multi_done` は返り、そのとき ref は NULL。 -/
theorem P0specs_D1 (ge : CGenv) (hcenv : ge.genv_cenv = DebTrixie2026_92392_d1.prog.prog_comp_env) (c : Ctx)
    (X : XD ge c isZero (reqSpec0 c))
    (prem : Bool) (w0 : Integers.Int) (nu0 lo0 r0 : Val)
    (hw0 : bitOf w0 0 = false) (hnu : IsPtr nu0) (hlo : IsPtr lo0) :
    ∀ vs, SatisfiesAt ge (FunctionEntry2 ge) (.Internal DebTrixie2026_92392_d1.f_multi_done)
      (mdSpec c (KD c) (Integers.Int.repr 0) prem w0 nu0 lo0 r0 (PostRef0 (KD c) c)) vs :=
  P1_D1 ge hcenv c X.toP1 _ prem w0 nu0 lo0 r0 hw0 hnu hlo

/-- `refCell c v` を左端に持つメモリの断片は、ref の番地の最初のバイトとして `v` の符号化の先頭を持つ。 -/
theorem ref_head {c : Ctx} {v : Val} {R : HProp} {hp : Heap} (h : (refCell c v ∗ R) hp) :
    ∀ mv, (encodeVal Mptr v).head? = some mv →
      hp c.rB (Integers.Ptrofs.unsigned c.rO) = some ⟨.Freeable, mv⟩ := by
  intro mv hmv
  obtain ⟨h1, h2, _, rfl, hm, _⟩ := h
  obtain ⟨hq, hb, _, rfl, ⟨_, rfl⟩, hbs⟩ := hm
  cases hl : encodeVal Mptr v with
  | nil => rw [hl] at hmv; cases hmv
  | cons x xs =>
    rw [hl] at hmv hbs
    cases hmv
    obtain ⟨g1, g2, _, rfl, rfl, _⟩ := hbs
    simp [Heap.union, Heap.emp, Heap.single]

/-- P1 の事後条件（ref が NULL）と P0 の事後条件（ref が `data` の番地）は、同じ断片では両立しない。 -/
theorem post_conflict (K : HProp) (c : Ctx) (v : Val) (hp : Heap) :
    PostRef0 K c v hp → PostRefData K c v hp → False := by
  rintro ⟨_, w, nu, lo, h0⟩ ⟨_, w', nu', lo', h1⟩
  have e0 := ref_head h0 _ rfl
  have e1 := ref_head h1 _ rfl
  rw [e0] at e1
  cases e1

end DebTrixie2026_92392C
