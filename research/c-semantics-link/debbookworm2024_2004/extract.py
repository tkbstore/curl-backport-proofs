#!/usr/bin/env python3
"""CVE-2024-2004（research/backport-proof-debian/cases/bookworm/CVE-2024-2004.md）の4つの翻訳単位を作る。

- 関数の本体は input/functions/<版>/{protocol2num,Curl_vsetopt}.c（auto/build.py の出力）をそのまま写す。手で編集しない
- enum dupstring・enum dupblob はそれぞれの版の lib/urldata.h から、CURLoption の値は include/curl/curl.h から機械で作る
  （U: f0eacd9447 と 17d302e562 で同じことを確かめる。D: curl-7_88_1。series のパッチはこの2つのヘッダを変えない）
- 前置き（prelude.h）と epilogue.h だけが手で用意した部分である

使い方: python3 extract.py   （gh api で取得する。git の作業ツリーは使わない）
"""
import json
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
INPUT = HERE / "input"
U1 = "17d302e56221f5040092db77d4f85086e8a20e0e"
U0 = "f0eacd94476b431bcea565f8f94e62e336e4fde0"
OLD = "curl-7_88_1"
FUNCS = ["protocol2num", "Curl_vsetopt"]

TYPES = {"CURLOPTTYPE_LONG": 0, "CURLOPTTYPE_OBJECTPOINT": 10000, "CURLOPTTYPE_FUNCTIONPOINT": 20000,
         "CURLOPTTYPE_OFF_T": 30000, "CURLOPTTYPE_BLOB": 40000, "CURLOPTTYPE_STRINGPOINT": 10000,
         "CURLOPTTYPE_SLISTPOINT": 10000, "CURLOPTTYPE_CBPOINT": 10000, "CURLOPTTYPE_VALUES": 0}


def gh_raw(path: str, ref: str) -> str:
    out = subprocess.run(
        ["gh", "api", "-H", "Accept: application/vnd.github.raw",
         f"repos/curl/curl/contents/{path}?ref={ref}"],
        check=True, capture_output=True, text=True)
    return out.stdout


def cut_enum(src: str, name: str) -> str:
    m = re.search(rf"^enum {name} {{", src, re.MULTILINE)
    if m is None:
        sys.exit(f"enum not found: {name}")
    end = src.find("\n};\n", m.start())
    if end < 0:
        sys.exit(f"end of enum not found: {name}")
    return src[m.start():end + 4]


def curloption_enum(curlh: str) -> str:
    ents = re.findall(r"CURLOPT(?:DEPRECATED)?\(\s*(CURLOPT_\w+),\s*(CURLOPTTYPE_\w+),\s*(\d+)", curlh)
    if not ents:
        sys.exit("no CURLOPT entries")
    lines = [f"  {n} = {TYPES[t] + int(v)}," for n, t, v in ents]
    aliases = re.findall(r"^#define (CURLOPT_\w+)\s+(CURLOPT_\w+)\s*$", curlh, re.MULTILINE)
    alias_lines = "".join(f"#define {a} {b}\n" for a, b in aliases)
    return "typedef enum {\n" + "\n".join(lines) + "\n  CURLOPT_LASTENTRY\n} CURLoption;\n" + alias_lines


def enums(ref: str) -> str:
    h = gh_raw("lib/urldata.h", ref)
    return cut_enum(h, "dupstring") + "\n" + cut_enum(h, "dupblob")


def unit(ver: str, define: str) -> str:
    manifest = json.loads((INPUT / "manifest.json").read_text())
    header = (f"/* curl lib/setopt.c @ {ver}（manifest.json の sha256 {manifest['files'][ver]['lib/setopt.c']}）\n"
              f" * 関数の本体は extract.py が input/functions/{ver}/ から写したもの。手で編集しない。 */\n"
              + (f"#define {define} 1\n" if define else "")
              + '#include "prelude.h"\n\n')
    bodies = [(INPUT / "functions" / ver / f"{f}.c").read_text() for f in FUNCS]
    return header + "\n".join(bodies) + '\n#include "epilogue.h"\n'


def main() -> None:
    if enums(U1) != enums(U0):
        sys.exit("enum dupstring/dupblob differs between U1 and U0")
    if curloption_enum(gh_raw("include/curl/curl.h", U1)) != curloption_enum(gh_raw("include/curl/curl.h", U0)):
        sys.exit("CURLoption differs between U1 and U0")
    (HERE / "enum_u.h").write_text(enums(U0))
    (HERE / "enum_d.h").write_text(enums(OLD))
    (HERE / "opt_u.h").write_text(curloption_enum(gh_raw("include/curl/curl.h", U0)))
    (HERE / "opt_d.h").write_text(curloption_enum(gh_raw("include/curl/curl.h", OLD)))
    for ver, define in [("U1", "DEB_U"), ("U0", "DEB_U"), ("D1", ""), ("D0", "")]:
        (HERE / f"debbookworm2024_2004_{ver.lower()}.c").write_text(unit(ver, define))
    print("wrote debbookworm2024_2004_{u1,u0,d1,d0}.c enum_{u,d}.h opt_{u,d}.h")


if __name__ == "__main__":
    main()
