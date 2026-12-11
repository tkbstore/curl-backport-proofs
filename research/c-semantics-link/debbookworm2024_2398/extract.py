#!/usr/bin/env python3
"""CVE-2024-2398 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2024-2398.md）の翻訳単位を作る。

入力は input/（auto/build.py の出力）。各版の lib/http2.c の sha256 を input/manifest.json と照合してから使う。
4つの翻訳単位:
  debbookworm2024_2398_u1.c  上流の修正後 deca803999（free_push_headers・on_header）
  debbookworm2024_2398_u0.c  上流の修正前 1347cf255b（on_header）
  debbookworm2024_2398_d1.c  curl-7_88_1 に Debian の series を CVE-2024-2398.patch まで当てたもの（free_push_headers・on_header）
  debbookworm2024_2398_d0.c  curl-7_88_1 に Debian の series をこのパッチの直前まで当てたもの（on_header）

関数の本体は原文から機械で切り出す（CVE-2023-28319 の extract.py と同じ切り出し方）。前置き（prelude.h）と epilogue.h だけが手で用意した部分である。
切り出した本体が input/functions/<slot>/<name>.c（auto/build.py の切り出し）と同じことも確かめる。
使い方: python3 extract.py
"""
import hashlib
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
INPUT = HERE / "input"
SRC = "lib/http2.c"
SLOTS = {
    "u1": ("U1", ["free_push_headers", "on_header"], True, True),
    "u0": ("U0", ["on_header"], True, False),
    "d1": ("D1", ["free_push_headers", "on_header"], False, True),
    "d0": ("D0", ["on_header"], False, False),
}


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


def main() -> None:
    manifest = json.loads((INPUT / "manifest.json").read_text())
    for key, (slot, funcs, up, after) in SLOTS.items():
        raw = (INPUT / slot / SRC).read_bytes()
        digest = hashlib.sha256(raw).hexdigest()
        if digest != manifest["files"][slot][SRC]:
            sys.exit(f"{slot}: sha256 mismatch {digest}")
        cuts = [cut_function(raw.decode(), f) for f in funcs]
        for f, body in zip(funcs, cuts):
            ref = (INPUT / "functions" / slot / f"{f}.c").read_text()
            if ref.strip() != body.strip():
                sys.exit(f"{slot}/{f}: differs from input/functions")
        header = (f"/* curl {SRC} ({slot}、input/{slot}/{SRC}、sha256 {digest})\n"
                  f" * 関数の本体は extract.py が原文から切り出したもの。手で編集しない。 */\n"
                  + ("#define DEBBW_UP 1\n" if up else "")
                  + ("#define DEBBW_AFTER 1\n" if after else "")
                  + '#include "prelude.h"\n\n')
        (HERE / f"debbookworm2024_2398_{key}.c").write_text(header + "\n".join(cuts) + '\n#include "epilogue.h"\n')
    print("wrote debbookworm2024_2398_{u1,u0,d1,d0}.c")


if __name__ == "__main__":
    main()
