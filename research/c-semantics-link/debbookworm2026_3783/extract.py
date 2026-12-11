#!/usr/bin/env python3
"""CVE-2026-3783 bookworm（research/backport-proof-debian/cases/bookworm/CVE-2026-3783.md）の4つの翻訳単位を作る。

入力は input/（auto/build.py の出力）。各版の lib/http.c の sha256 を input/manifest.json と照合してから使う。
  debbookworm2026_3783_u1.c  上流の修正後 e3d7401a32（前置き prelude.h・enum_u.h。trixie の件の deb2026_3783/ の写し）
  debbookworm2026_3783_u0.c  上流の修正前 1495489c41（同上）
  debbookworm2026_3783_d1.c  curl-7_88_1 に Debian の CVE-2026-3783.patch まで当てたもの（前置き prelude_d.h・enum_d.h）
  debbookworm2026_3783_d0.c  curl-7_88_1 にこのパッチの直前まで当てたもの（同上）

関数の本体は原文から機械で切り出す。前置き（prelude*.h・enum_*.h）と後置き（epilogue.h）だけが手で用意した部分である。
最後に clightgen -lean -normalize で ../lean/GenDebBookworm2026_3783{U1,U0,D1,D0}.lean を作る。
使い方: python3 extract.py
"""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
INPUT = HERE / "input"
SRC = "lib/http.c"
FUNCS = ["output_auth_headers"]
SLOTS = {"u1": "U1", "u0": "U0", "d1": "D1", "d0": "D0"}
NAME = "debbookworm2026_3783"
# この worktree の根から ../../_vendor（lakefile.toml の require と同じ置き場所）
CLIGHTGEN = HERE.parents[2] / ".." / ".." / "_vendor" / "certora-clean" / "clightgen"


def cut_function(src: str, name: str) -> str:
    """関数の定義を返す。戻り値の型が前の行にある書き方にも対応する。前方宣言（`;` で終わる）は飛ばす。"""
    for m in re.finditer(rf"^(?:[A-Za-z_][^\n;]*\b)?{name}\(", src, re.MULTILINE):
        start = m.start()
        if src.startswith(name, start):  # 型は前の行
            start = src.rfind("\n", 0, start - 1) + 1
        body = src.find("\n{\n", m.start())
        if body < 0 or ";" in src[m.start():body]:
            continue
        end = src.find("\n}\n", body)
        if end < 0:
            sys.exit(f"end of function not found: {name}")
        return src[start:end + 2]
    sys.exit(f"function not found: {name}")


def read_input(slot: str, manifest: dict) -> str:
    path = INPUT / slot / SRC
    body = path.read_bytes()
    want = manifest["files"][slot][SRC]
    got = hashlib.sha256(body).hexdigest()
    if got != want:
        sys.exit(f"sha256 mismatch for {path}: {got} != {want}")
    return body.decode()


def unit(src: str, slot: str, label: str) -> str:
    side = slot[0]
    prelude = "prelude.h" if side == "U" else "prelude_d.h"
    bodies = [cut_function(src, f) for f in FUNCS]
    header = (f"/* curl {SRC} ({slot}: {label})\n"
              f" * 関数の本体は extract.py が input/ の原文から切り出したもの。手で編集しない。 */\n"
              f"#define SIDE_{side} 1\n"
              f'#include "enum_{side.lower()}.h"\n'
              f'#include "{prelude}"\n\n')
    return header + "\n".join(bodies) + '\n#include "epilogue.h"\n'


LABELS = {
    "U1": "上流の修正後 e3d7401a32",
    "U0": "上流の修正前 1495489c41",
    "D1": "curl-7_88_1 に Debian の series を CVE-2026-3783.patch まで当てたもの",
    "D0": "curl-7_88_1 に Debian の series を CVE-2026-3783.patch の直前まで当てたもの",
}


def main() -> None:
    manifest = json.loads((INPUT / "manifest.json").read_text())
    for s, slot in SLOTS.items():
        (HERE / f"{NAME}_{s}.c").write_text(unit(read_input(slot, manifest), slot, LABELS[slot]))
    lean = HERE.parent / "lean"
    for s, slot in SLOTS.items():
        out = lean / f"GenDebBookworm2026_3783{slot}.lean"
        subprocess.run([str(CLIGHTGEN.resolve()), "-lean", "-normalize", "-o", str(out), f"{NAME}_{s}.c"],
                       cwd=HERE, check=True)
        # clightgen は名前空間をファイル名の頭だけ大文字にして作る（Debbookworm…）。件の名前の頭（DebBookworm…）に揃える
        out.write_text(out.read_text().replace("Debbookworm2026_3783_", "DebBookworm2026_3783_"))
    print(f"wrote {NAME}_{{u1,u0,d1,d0}}.c and ../lean/GenDebBookworm2026_3783{{U1,U0,D1,D0}}.lean")


if __name__ == "__main__":
    main()
