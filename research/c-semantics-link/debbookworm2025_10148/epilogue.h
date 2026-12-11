/*
 * CompCert は参照されない static 関数を変換時に消す（cparser/Cleanup.ml）。
 * 対象の関数を残すため、extract.py がこの後ろに、それを参照するだけの大域変数 debbookworm2025_10148_keep を置く。
 * 関数の宣言と本体には触れない（trixie の件 deb2025_10148/epilogue.h と同じ逸脱）。
 */
