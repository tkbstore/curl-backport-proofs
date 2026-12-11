#!/usr/bin/env python3
"""CVE-2025-14524 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2025-14524.md）の翻訳単位を作る。

入力は input/（auto/build.py の出力）。各版の lib/curl_sasl.c の sha256 を input/manifest.json と照合してから使う。
4つの翻訳単位:
  debbookworm2025_14524_u1.c  上流の修正後 1a822275d3（struct sasl_ctx・sasl_choose_*・Curl_sasl_start。前置き prelude.h・enum_u.h）
  debbookworm2025_14524_u0.c  上流の修正前 bb134bba29（同上）
  debbookworm2025_14524_d1.c  curl-7_88_1 に Debian の CVE-2025-14524.patch まで当てたもの（Curl_sasl_start。前置き prelude_d.h・enum_d.h）
  debbookworm2025_14524_d0.c  curl-7_88_1 にこのパッチの直前まで当てたもの（同上）

関数の本体と struct sasl_ctx は原文から機械で切り出す。前置きだけが手で用意した部分である。
prelude.h・enum_u.h は trixie の件の deb2025_14524/ の写し（U の関数の構文木を trixie の件と同じにするため）。
prelude_d.h は prelude.h を 7.88.1 に合わせたもの、enum_d.h は curl-7_88_1 の lib/urldata.h の enum dupstring。
使い方: python3 extract.py
"""
import hashlib
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
INPUT = HERE / "input"
SRC = "lib/curl_sasl.c"
FUNCS_U = ["sasl_choose_external", "sasl_choose_oauth", "sasl_choose_oauth2", "sasl_choose_plain",
           "sasl_choose_login", "Curl_sasl_start"]
FUNCS_D = ["Curl_sasl_start"]
SLOTS = {"u1": "U1", "u0": "U0", "d1": "D1", "d0": "D0"}
NAME = "debbookworm2025_14524"


def cut_function(src: str, name: str) -> str:
    """関数の定義を返す。戻り値の型が前の行にある書き方にも対応する。前方宣言（`;` で終わる）は飛ばす。"""
    for m in re.finditer(rf"^(?:[A-Za-z_][^\n;]*\b)?{name}\(", src, re.MULTILINE):
        start = m.start()
        if src.startswith(name, start):
            start = src.rfind("\n", 0, start - 1) + 1
        body = src.find("\n{\n", m.start())
        if body < 0 or ";" in src[m.start():body]:
            continue
        end = src.find("\n}\n", body)
        if end < 0:
            sys.exit(f"end of function not found: {name}")
        return src[start:end + 2]
    sys.exit(f"function not found: {name}")


def cut_struct(src: str, name: str) -> str:
    m = re.search(rf"^struct {name} {{", src, re.MULTILINE)
    if m is None:
        sys.exit(f"struct not found: {name}")
    end = src.find("\n};\n", m.start())
    return src[m.start():end + 4]


def read_checked(slot: str, manifest: dict) -> str:
    path = INPUT / slot / SRC
    data = path.read_bytes()
    want = manifest["files"][slot][SRC]
    got = hashlib.sha256(data).hexdigest()
    if got != want:
        sys.exit(f"sha256 mismatch for {path}: {got} != {want}")
    return data.decode()


def unit(src: str, slot: str) -> str:
    if slot.startswith("U"):
        bodies = [cut_struct(src, "sasl_ctx")] + [cut_function(src, f) for f in FUNCS_U]
        head = '#define SIDE_U 1\n#include "enum_u.h"\n#include "prelude.h"\n\n'
    else:
        bodies = [cut_function(src, f) for f in FUNCS_D]
        head = '#define SIDE_D 1\n#include "enum_d.h"\n#include "prelude_d.h"\n\n'
    return (f"/* curl {SRC} ({slot}, input/{slot}/{SRC})\n"
            f" * 関数の本体は extract.py が原文から切り出したもの。手で編集しない。 */\n" + head
            + "\n".join(bodies) + "\n")


def main() -> None:
    manifest = json.loads((INPUT / "manifest.json").read_text())
    for low, slot in SLOTS.items():
        (HERE / f"{NAME}_{low}.c").write_text(unit(read_checked(slot, manifest), slot))
    print(f"wrote {NAME}_{{u1,u0,d1,d0}}.c")


if __name__ == "__main__":
    main()
