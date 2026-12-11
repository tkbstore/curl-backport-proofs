/*
 * CompCert は参照されない static 関数を変換時に消す（cparser/Cleanup.ml）。
 * 対象の関数を残すため、それを参照するだけの大域変数を置く。関数の宣言と本体には触れない。
 * debbookworm2023_27538/epilogue.h と同じ逸脱。
 */
void *const debbookworm2023_28319_keep = (void *)ssh_check_fingerprint;
