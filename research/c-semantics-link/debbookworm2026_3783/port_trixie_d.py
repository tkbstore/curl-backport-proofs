#!/usr/bin/env python3
"""trixie の件の D の証明 lean/Deb2026_3783D{1,0}.lean（curl 8.14.1）から、この件の D の証明
lean/DebBookworm2026_3783D{1,0}.lean（curl 7.88.1）を機械的に作る。

1. 名前の置き換え（モジュール・名前空間）
2. 7.88.1 と 8.14.1 の違いの置き換え
   - enum dupstring: STRING_BEARER の添字 56 → 64、STRING_LAST 70 → 79（enum_d.h）。struct auth の型と配置は同じ
   - 7.88.1 の output_auth_headers は最後が `return CURLE_OK;`（8.14.1 は `return result;`）。D1 の最後の return を
     定数を返す補題（Case5C.return_const）に置き換える（D0 の経路は Bearer の分岐の `return result;` で戻るので変わらない）
使い方: python3 port_trixie_d.py
"""
from pathlib import Path

LEAN = Path(__file__).resolve().parent.parent / "lean"
NAMES = [("GenDeb2026_3783D1", "GenDebBookworm2026_3783D1"), ("GenDeb2026_3783D0", "GenDebBookworm2026_3783D0"),
         ("Deb2026_3783D1", "DebBookworm2026_3783D1"), ("Deb2026_3783D0", "DebBookworm2026_3783D0"),
         ("Deb2026_3783_d1", "DebBookworm2026_3783_d1"), ("Deb2026_3783_d0", "DebBookworm2026_3783_d0"),
         ("Deb2026_3783D", "DebBookworm2026_3783D")]
DOC = [  # 冒頭の説明（コメント）だけ
    ("CVE-2026-3783（research/backport-proof-debian/cases/CVE-2026-3783.md）: curl 8.14.1 に Debian の CVE-2026-3783.patch を当てたもの（D1）の\n"
     "`output_auth_headers`。構成は `deb2026_3783/prelude.h`。",
     "CVE-2026-3783 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2026-3783.md）: curl 7.88.1 に Debian の series を\n"
     "CVE-2026-3783.patch まで当てたもの（D1）の `output_auth_headers`。構成は `debbookworm2026_3783/prelude_d.h`。\n"
     "trixie の件の `Deb2026_3783D1.lean` を `debbookworm2026_3783/port_trixie_d.py` が写したもの。"),
    ("CVE-2026-3783: curl 8.14.1（D0、パッチを当てる前）の `output_auth_headers`。",
     "CVE-2026-3783 bookworm: curl 7.88.1 に Debian の series をこのパッチの直前まで当てたもの（D0）の `output_auth_headers`。\n"
     "trixie の件の `Deb2026_3783D0.lean` を `debbookworm2026_3783/port_trixie_d.py` が写したもの。"),
    ("添字 56）", "添字 64）"),
]
ENUM = [
    ("(Cop.ptrofsOfInt .Signed (Integers.Int.repr 56))", "(Cop.ptrofsOfInt .Signed (Integers.Int.repr 64))"),
    ("(tarray (tptr tschar) 70))", "(tarray (tptr tschar) 79))"),
    ("(.Econst_int (Integers.Int.repr 56) tint) (tptr (tptr tschar))", "(.Econst_int (Integers.Int.repr 64) tint) (tptr (tptr tschar))"),
]
RETURN_D1 = [
    ("open Case5C (addr call_fwd RR skip_fall)", "open Case5C (addr call_fwd RR skip_fall return_const)"),
    ("    exact return_temp ge _ _ _ _ _result (Integers.Int.repr 0) _ _ (by temps_mem) rfl\n",
     "    exact return_const ge _ _ _ _ (Integers.Int.repr 0) _ _ _ (fun _ => rfl)\n"),
]


def port(text: str, extra: list[tuple[str, str]]) -> str:
    for a, b in DOC:
        text = text.replace(a, b)
    for a, b in NAMES:
        text = text.replace(a, b)
    for a, b in ENUM + extra:
        if a not in text:
            raise SystemExit(f"pattern not found: {a!r}")
        text = text.replace(a, b)
    return text


def main() -> None:
    d1 = (LEAN / "Deb2026_3783D1.lean").read_text()
    d0 = (LEAN / "Deb2026_3783D0.lean").read_text()
    (LEAN / "DebBookworm2026_3783D1.lean").write_text(port(d1, RETURN_D1))
    # D0 は enum の置き換えが D1 から import する定理（eval_bearer など）の中にしか無いので、名前だけを置き換える
    out0 = d0
    for a, b in DOC:
        out0 = out0.replace(a, b)
    for a, b in NAMES:
        out0 = out0.replace(a, b)
    (LEAN / "DebBookworm2026_3783D0.lean").write_text(out0)
    print("wrote DebBookworm2026_3783D1.lean DebBookworm2026_3783D0.lean")


if __name__ == "__main__":
    main()
