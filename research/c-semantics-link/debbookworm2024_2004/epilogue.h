/* protocol2num は static で、Curl_vsetopt からしか呼ばれない。CompCert が消さないよう参照する大域変数を置く（deb2026_7168 と同じ扱い）。 */
#define DEB_KEEP protocol2num
void *const deb_keep = (void *)DEB_KEEP;
