#!/usr/bin/env python3
"""CVE-2025-0167 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2025-0167.md）の翻訳単位を作る。

入力は input/（auto/build.py の出力）。各版の lib/netrc.c の sha256 を input/manifest.json と照合してから使う。
4つの翻訳単位:
  debbookworm2025_0167_u1.c  上流の修正後 0e120c5b92
  debbookworm2025_0167_u0.c  上流の修正前 abf8062449
  debbookworm2025_0167_d1.c  curl-7_88_1 に Debian の series を CVE-2025-0167.patch まで当てたもの
  debbookworm2025_0167_d0.c  curl-7_88_1 に Debian の series をこのパッチの直前まで当てたもの

原文から機械で切り出すもの: (1) `enum host_lookup_state` から最初の `static ` の行の前まで（2つの enum と NETRC_* などの #define）、
(2) 関数 parsenetrc の本体（CVE-2024-2398 の extract.py と同じ切り出し方）。前置き（prelude_u.h・prelude_d.h）と epilogue.h だけが手で用意した部分である。
切り出した本体が input/functions/<slot>/parsenetrc.c（auto/build.py の切り出し）と同じことも確かめる。
使い方: python3 extract.py
"""
import hashlib
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
INPUT = HERE / "input"
SRC = "lib/netrc.c"
FUNC = "parsenetrc"
SLOTS = {"u1": ("U1", True), "u0": ("U0", True), "d1": ("D1", False), "d0": ("D0", False)}


def cut_function(src: str, name: str) -> str:
    """戻り値の型の行から始まり、行頭の `}` で終わる範囲を返す。前方宣言（`;` で終わる）は飛ばす。"""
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


def cut_defs(src: str) -> str:
    start = src.find("enum host_lookup_state {")
    end = src.find("\nstatic ", start)
    if start < 0 or end < 0:
        sys.exit("definitions not found")
    return src[start:end + 1]


def main() -> None:
    manifest = json.loads((INPUT / "manifest.json").read_text())
    for key, (slot, up) in SLOTS.items():
        raw = (INPUT / slot / SRC).read_bytes()
        digest = hashlib.sha256(raw).hexdigest()
        if digest != manifest["files"][slot][SRC]:
            sys.exit(f"{slot}: sha256 mismatch {digest}")
        src = raw.decode()
        body = cut_function(src, FUNC)
        ref = (INPUT / "functions" / slot / f"{FUNC}.c").read_text()
        if ref.strip() != body.strip():
            sys.exit(f"{slot}/{FUNC}: differs from input/functions")
        header = (f"/* curl {SRC} ({slot}、input/{slot}/{SRC}、sha256 {digest})\n"
                  f" * enum と #define、関数の本体は extract.py が原文から切り出したもの。手で編集しない。 */\n"
                  + (f'#include "prelude_u.h"\n\n' if up else f'#include "prelude_d.h"\n\n'))
        (HERE / f"debbookworm2025_0167_{key}.c").write_text(
            header + cut_defs(src) + "\n" + body + '\n#include "epilogue.h"\n')
    print("wrote debbookworm2025_0167_{u1,u0,d1,d0}.c")


if __name__ == "__main__":
    main()
