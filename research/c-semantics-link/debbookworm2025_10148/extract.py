#!/usr/bin/env python3
"""CVE-2025-10148 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2025-10148.md）の翻訳単位を作る。

入力は input/（auto/build.py の出力）。各版の lib/ws.c の sha256 を input/manifest.json と照合してから使う。
4つの翻訳単位:
  debbookworm2025_10148_u1.c  上流の修正後 84db7a9eae（関数 ws_enc_add_frame。前置き prelude_u.h）
  debbookworm2025_10148_u0.c  上流の修正前 7c9878ff0c（同上）
  debbookworm2025_10148_d1.c  curl-7_88_1 に Debian の CVE-2025-10148.patch まで当てたもの（関数 ws_packethead。前置き prelude_d.h）
  debbookworm2025_10148_d0.c  curl-7_88_1 にこのパッチの直前まで当てたもの（同上）

関数の本体は原文から機械で切り出す。前置き（prelude_u.h・prelude_d.h）と epilogue.h だけが手で用意した部分である。
prelude_u.h は trixie の件の deb2025_10148/prelude.h の写し（U の関数の構文木を trixie の件と同じにするため）。
使い方: python3 extract.py
"""
import hashlib
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
INPUT = HERE / "input"
SRC = "lib/ws.c"
SLOTS = {
    "u1": ("U1", "ws_enc_add_frame", "prelude_u.h"),
    "u0": ("U0", "ws_enc_add_frame", "prelude_u.h"),
    "d1": ("D1", "ws_packethead", "prelude_d.h"),
    "d0": ("D0", "ws_packethead", "prelude_d.h"),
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
    for key, (slot, func, prelude) in SLOTS.items():
        raw = (INPUT / slot / SRC).read_bytes()
        digest = hashlib.sha256(raw).hexdigest()
        if digest != manifest["files"][slot][SRC]:
            sys.exit(f"{slot}: sha256 mismatch {digest}")
        body = cut_function(raw.decode(), func)
        cut = (INPUT / "functions" / slot / f"{func}.c").read_text()
        if cut.strip() != body.strip():
            sys.exit(f"{slot}: body differs from input/functions/{slot}/{func}.c")
        header = (f"/* curl {SRC} ({slot}、input/{slot}/{SRC}、sha256 {digest})\n"
                  f" * 関数の本体は extract.py が原文から切り出したもの。手で編集しない。 */\n"
                  f'#include "{prelude}"\n\n')
        keep = f"void *const debbookworm2025_10148_keep = (void *){func};\n"
        out = HERE / f"debbookworm2025_10148_{key}.c"
        out.write_text(header + body + '\n#include "epilogue.h"\n' + keep)
        print(f"wrote {out.name}")


if __name__ == "__main__":
    main()
