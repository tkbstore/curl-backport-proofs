import Clightdefs
open CC

namespace DebBookworm2023_28319_u0

namespace Info
  def version : String := "3.17"
  def build_number : String := ""
  def build_tag : String := ""
  def build_branch : String := ""
  def arch : String := "aarch64"
  def model : String := "default"
  def abi : String := "apple"
  def bitsize : Nat := 64
  def big_endian : Bool := false
  def source_file : String := "debbookworm2023_28319_u0.c"
  def normalized : Bool := true
end Info

def _Curl_base64_encode : Ident := identOfString "Curl_base64_encode"
def _Curl_cfree : Ident := identOfString "Curl_cfree"
def _Curl_easy : Ident := identOfString "Curl_easy"
def _Curl_failf2 : Ident := identOfString "Curl_failf2"
def _Curl_failf4 : Ident := identOfString "Curl_failf4"
def _Curl_set_in_callback : Ident := identOfString "Curl_set_in_callback"
def _Curl_strcasecompare : Ident := identOfString "Curl_strcasecompare"
def _UserDefined : Ident := identOfString "UserDefined"
def __109 : Ident := identOfString "_109"
def __LIBSSH2_SESSION : Ident := identOfString "_LIBSSH2_SESSION"
def ___builtin_annot : Ident := identOfString "__builtin_annot"
def ___builtin_annot_intval : Ident := identOfString "__builtin_annot_intval"
def ___builtin_bswap : Ident := identOfString "__builtin_bswap"
def ___builtin_bswap16 : Ident := identOfString "__builtin_bswap16"
def ___builtin_bswap32 : Ident := identOfString "__builtin_bswap32"
def ___builtin_bswap64 : Ident := identOfString "__builtin_bswap64"
def ___builtin_cls : Ident := identOfString "__builtin_cls"
def ___builtin_clsl : Ident := identOfString "__builtin_clsl"
def ___builtin_clsll : Ident := identOfString "__builtin_clsll"
def ___builtin_clz : Ident := identOfString "__builtin_clz"
def ___builtin_clzl : Ident := identOfString "__builtin_clzl"
def ___builtin_clzll : Ident := identOfString "__builtin_clzll"
def ___builtin_ctz : Ident := identOfString "__builtin_ctz"
def ___builtin_ctzl : Ident := identOfString "__builtin_ctzl"
def ___builtin_ctzll : Ident := identOfString "__builtin_ctzll"
def ___builtin_debug : Ident := identOfString "__builtin_debug"
def ___builtin_expect : Ident := identOfString "__builtin_expect"
def ___builtin_fabs : Ident := identOfString "__builtin_fabs"
def ___builtin_fabsf : Ident := identOfString "__builtin_fabsf"
def ___builtin_fmadd : Ident := identOfString "__builtin_fmadd"
def ___builtin_fmax : Ident := identOfString "__builtin_fmax"
def ___builtin_fmin : Ident := identOfString "__builtin_fmin"
def ___builtin_fmsub : Ident := identOfString "__builtin_fmsub"
def ___builtin_fnmadd : Ident := identOfString "__builtin_fnmadd"
def ___builtin_fnmsub : Ident := identOfString "__builtin_fnmsub"
def ___builtin_fsqrt : Ident := identOfString "__builtin_fsqrt"
def ___builtin_membar : Ident := identOfString "__builtin_membar"
def ___builtin_memcpy_aligned : Ident := identOfString "__builtin_memcpy_aligned"
def ___builtin_sel : Ident := identOfString "__builtin_sel"
def ___builtin_sqrt : Ident := identOfString "__builtin_sqrt"
def ___builtin_unreachable : Ident := identOfString "__builtin_unreachable"
def ___builtin_va_arg : Ident := identOfString "__builtin_va_arg"
def ___builtin_va_copy : Ident := identOfString "__builtin_va_copy"
def ___builtin_va_end : Ident := identOfString "__builtin_va_end"
def ___builtin_va_start : Ident := identOfString "__builtin_va_start"
def ___compcert_i64_dtos : Ident := identOfString "__compcert_i64_dtos"
def ___compcert_i64_dtou : Ident := identOfString "__compcert_i64_dtou"
def ___compcert_i64_sar : Ident := identOfString "__compcert_i64_sar"
def ___compcert_i64_sdiv : Ident := identOfString "__compcert_i64_sdiv"
def ___compcert_i64_shl : Ident := identOfString "__compcert_i64_shl"
def ___compcert_i64_shr : Ident := identOfString "__compcert_i64_shr"
def ___compcert_i64_smod : Ident := identOfString "__compcert_i64_smod"
def ___compcert_i64_smulh : Ident := identOfString "__compcert_i64_smulh"
def ___compcert_i64_stod : Ident := identOfString "__compcert_i64_stod"
def ___compcert_i64_stof : Ident := identOfString "__compcert_i64_stof"
def ___compcert_i64_udiv : Ident := identOfString "__compcert_i64_udiv"
def ___compcert_i64_umod : Ident := identOfString "__compcert_i64_umod"
def ___compcert_i64_umulh : Ident := identOfString "__compcert_i64_umulh"
def ___compcert_i64_utod : Ident := identOfString "__compcert_i64_utod"
def ___compcert_i64_utof : Ident := identOfString "__compcert_i64_utof"
def ___compcert_va_composite : Ident := identOfString "__compcert_va_composite"
def ___compcert_va_float64 : Ident := identOfString "__compcert_va_float64"
def ___compcert_va_int32 : Ident := identOfString "__compcert_va_int32"
def ___compcert_va_int64 : Ident := identOfString "__compcert_va_int64"
def ___stringlit_1 : Ident := identOfString "__stringlit_1"
def ___stringlit_2 : Ident := identOfString "__stringlit_2"
def ___stringlit_3 : Ident := identOfString "__stringlit_3"
def ___stringlit_4 : Ident := identOfString "__stringlit_4"
def ___stringlit_5 : Ident := identOfString "__stringlit_5"
def ___stringlit_6 : Ident := identOfString "__stringlit_6"
def _actualcode : Ident := identOfString "actualcode"
def _b64_pos : Ident := identOfString "b64_pos"
def _conn : Ident := identOfString "conn"
def _connectdata : Ident := identOfString "connectdata"
def _convert_ssh2_keytype : Ident := identOfString "convert_ssh2_keytype"
def _curl_msnprintf : Ident := identOfString "curl_msnprintf"
def _data : Ident := identOfString "data"
def _debbookworm2023_28319_keep : Ident := identOfString "debbookworm2023_28319_keep"
def _fingerprint : Ident := identOfString "fingerprint"
def _fingerprint__1 : Ident := identOfString "fingerprint__1"
def _fingerprint_b64 : Ident := identOfString "fingerprint_b64"
def _fingerprint_b64_len : Ident := identOfString "fingerprint_b64_len"
def _i : Ident := identOfString "i"
def _keylen : Ident := identOfString "keylen"
def _keytype : Ident := identOfString "keytype"
def _libssh2_hostkey_hash : Ident := identOfString "libssh2_hostkey_hash"
def _libssh2_session_hostkey : Ident := identOfString "libssh2_session_hostkey"
def _main : Ident := identOfString "main"
def _md5buffer : Ident := identOfString "md5buffer"
def _proto : Ident := identOfString "proto"
def _pub_pos : Ident := identOfString "pub_pos"
def _pubkey_md5 : Ident := identOfString "pubkey_md5"
def _pubkey_sha256 : Ident := identOfString "pubkey_sha256"
def _rc : Ident := identOfString "rc"
def _remotekey : Ident := identOfString "remotekey"
def _set : Ident := identOfString "set"
def _ssh_check_fingerprint : Ident := identOfString "ssh_check_fingerprint"
def _ssh_conn : Ident := identOfString "ssh_conn"
def _ssh_hostkeyfunc : Ident := identOfString "ssh_hostkeyfunc"
def _ssh_hostkeyfunc_userp : Ident := identOfString "ssh_hostkeyfunc_userp"
def _ssh_knownhost : Ident := identOfString "ssh_knownhost"
def _ssh_session : Ident := identOfString "ssh_session"
def _sshc : Ident := identOfString "sshc"
def _sshkeytype : Ident := identOfString "sshkeytype"
def _state : Ident := identOfString "state"
def _str : Ident := identOfString "str"
def _strncmp : Ident := identOfString "strncmp"
def _t'1 : Ident := (Positive.ofNat 128)
def _t'10 : Ident := (Positive.ofNat 137)
def _t'11 : Ident := (Positive.ofNat 138)
def _t'12 : Ident := (Positive.ofNat 139)
def _t'13 : Ident := (Positive.ofNat 140)
def _t'14 : Ident := (Positive.ofNat 141)
def _t'15 : Ident := (Positive.ofNat 142)
def _t'16 : Ident := (Positive.ofNat 143)
def _t'17 : Ident := (Positive.ofNat 144)
def _t'18 : Ident := (Positive.ofNat 145)
def _t'19 : Ident := (Positive.ofNat 146)
def _t'2 : Ident := (Positive.ofNat 129)
def _t'20 : Ident := (Positive.ofNat 147)
def _t'21 : Ident := (Positive.ofNat 148)
def _t'22 : Ident := (Positive.ofNat 149)
def _t'23 : Ident := (Positive.ofNat 150)
def _t'24 : Ident := (Positive.ofNat 151)
def _t'25 : Ident := (Positive.ofNat 152)
def _t'26 : Ident := (Positive.ofNat 153)
def _t'27 : Ident := (Positive.ofNat 154)
def _t'28 : Ident := (Positive.ofNat 155)
def _t'29 : Ident := (Positive.ofNat 156)
def _t'3 : Ident := (Positive.ofNat 130)
def _t'30 : Ident := (Positive.ofNat 157)
def _t'31 : Ident := (Positive.ofNat 158)
def _t'32 : Ident := (Positive.ofNat 159)
def _t'33 : Ident := (Positive.ofNat 160)
def _t'34 : Ident := (Positive.ofNat 161)
def _t'35 : Ident := (Positive.ofNat 162)
def _t'36 : Ident := (Positive.ofNat 163)
def _t'37 : Ident := (Positive.ofNat 164)
def _t'38 : Ident := (Positive.ofNat 165)
def _t'39 : Ident := (Positive.ofNat 166)
def _t'4 : Ident := (Positive.ofNat 131)
def _t'40 : Ident := (Positive.ofNat 167)
def _t'41 : Ident := (Positive.ofNat 168)
def _t'5 : Ident := (Positive.ofNat 132)
def _t'6 : Ident := (Positive.ofNat 133)
def _t'7 : Ident := (Positive.ofNat 134)
def _t'8 : Ident := (Positive.ofNat 135)
def _t'9 : Ident := (Positive.ofNat 136)

def v___stringlit_3 : GlobVar Ty := {
  gvar_info := (tarray tschar 91),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 68)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 50)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 54)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 82)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_5 : GlobVar Ty := {
  gvar_info := (tarray tschar 63),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 68)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_4 : GlobVar Ty := {
  gvar_info := (tarray tschar 5),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 48)),
                (InitData.Init_int8 (Integers.Int.repr 50)),
                (InitData.Init_int8 (Integers.Int.repr 120)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_2 : GlobVar Ty := {
  gvar_info := (tarray tschar 40),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 50)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 54)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_1 : GlobVar Ty := {
  gvar_info := (tarray tschar 66),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 68)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 50)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 54)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 118)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def v___stringlit_6 : GlobVar Ty := {
  gvar_info := (tarray tschar 88),
  gvar_init := [(InitData.Init_int8 (Integers.Int.repr 68)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 98)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 58)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 99)),
                (InitData.Init_int8 (Integers.Int.repr 104)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 100)),
                (InitData.Init_int8 (Integers.Int.repr 53)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 102)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 103)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 112)),
                (InitData.Init_int8 (Integers.Int.repr 114)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 46)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 82)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 109)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 105)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 110)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 101)),
                (InitData.Init_int8 (Integers.Int.repr 113)),
                (InitData.Init_int8 (Integers.Int.repr 117)),
                (InitData.Init_int8 (Integers.Int.repr 97)),
                (InitData.Init_int8 (Integers.Int.repr 108)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 116)),
                (InitData.Init_int8 (Integers.Int.repr 111)),
                (InitData.Init_int8 (Integers.Int.repr 32)),
                (InitData.Init_int8 (Integers.Int.repr 37)),
                (InitData.Init_int8 (Integers.Int.repr 115)),
                (InitData.Init_int8 (Integers.Int.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def f_ssh_check_fingerprint : Function := {
  fn_return := tint,
  fn_callconv := cc_default,
  fn_params := [(_data, (tptr (Ty.Tstruct _Curl_easy noattr)))],
  fn_vars := [(_fingerprint_b64, (tptr tschar)),
              (_fingerprint_b64_len, tulong),
              (_md5buffer, (tarray tschar 33)), (_keylen, tulong),
              (_sshkeytype, tint)],
  fn_temps := [(_conn, (tptr (Ty.Tstruct _connectdata noattr))),
               (_sshc, (tptr (Ty.Tstruct _ssh_conn noattr))),
               (_pubkey_md5, (tptr tschar)), (_pubkey_sha256, (tptr tschar)),
               (_fingerprint, (tptr tschar)), (_pub_pos, tulong),
               (_b64_pos, tulong), (_fingerprint__1, (tptr tschar)),
               (_i, tint), (_rc, tint), (_remotekey, (tptr tschar)),
               (_keytype, tint), (_t'14, tint), (_t'13, tint), (_t'12, tint),
               (_t'11, tint), (_t'10, (tptr tschar)), (_t'9, tint),
               (_t'8, tint), (_t'7, (tptr tschar)), (_t'6, tint),
               (_t'5, tint), (_t'4, tint), (_t'3, tint), (_t'2, tint),
               (_t'1, (tptr tschar)),
               (_t'41, (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
               (_t'40, tint), (_t'39, tint), (_t'38, tint),
               (_t'37, (tptr tschar)), (_t'36, tschar), (_t'35, tschar),
               (_t'34, tschar), (_t'33, (tptr tschar)), (_t'32, tschar),
               (_t'31, (tptr tschar)), (_t'30, (tptr tschar)),
               (_t'29, (tptr tschar)), (_t'28, (tptr tschar)), (_t'27, tint),
               (_t'26, (tptr tschar)),
               (_t'25, (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
               (_t'24, tschar), (_t'23, tint),
               (_t'22, (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
               (_t'21, tint), (_t'20, tulong), (_t'19, (tptr tvoid)),
               (_t'18,
                (tptr (Ty.Tfunction
                        [(tptr tvoid), tint, (tptr tschar), tulong] tint
                        cc_default))), (_t'17, tint), (_t'16, tint),
               (_t'15,
                (tptr (Ty.Tfunction
                        [(tptr tvoid), tint, (tptr tschar), tulong] tint
                        cc_default)))],
  fn_body :=
(Stmt.Ssequence
  (Stmt.Sset _conn
    (Expr.Efield
      (Expr.Ederef
        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
        (Ty.Tstruct _Curl_easy noattr)) _conn
      (tptr (Ty.Tstruct _connectdata noattr))))
  (Stmt.Ssequence
    (Stmt.Sset _sshc
      (Expr.Eaddrof
        (Expr.Efield
          (Expr.Efield
            (Expr.Ederef
              (Expr.Etempvar _conn (tptr (Ty.Tstruct _connectdata noattr)))
              (Ty.Tstruct _connectdata noattr)) _proto
            (Ty.Tstruct __109 noattr)) _sshc (Ty.Tstruct _ssh_conn noattr))
        (tptr (Ty.Tstruct _ssh_conn noattr))))
    (Stmt.Ssequence
      (Stmt.Sset _pubkey_md5
        (Expr.Ederef
          (Expr.Ebinop Binop.Oadd
            (Expr.Efield
              (Expr.Efield
                (Expr.Ederef
                  (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                  (Ty.Tstruct _Curl_easy noattr)) _set
                (Ty.Tstruct _UserDefined noattr)) _str
              (tarray (tptr tschar) 2))
            (Expr.Econst_int (Integers.Int.repr 0) tint)
            (tptr (tptr tschar))) (tptr tschar)))
      (Stmt.Ssequence
        (Stmt.Sset _pubkey_sha256
          (Expr.Ederef
            (Expr.Ebinop Binop.Oadd
              (Expr.Efield
                (Expr.Efield
                  (Expr.Ederef
                    (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                    (Ty.Tstruct _Curl_easy noattr)) _set
                  (Ty.Tstruct _UserDefined noattr)) _str
                (tarray (tptr tschar) 2))
              (Expr.Econst_int (Integers.Int.repr 1) tint)
              (tptr (tptr tschar))) (tptr tschar)))
        (Stmt.Ssequence
          (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
          (Stmt.Ssequence
            (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
            (Stmt.Ssequence
              (Stmt.Sifthenelse (Expr.Etempvar _pubkey_sha256 (tptr tschar))
                (Stmt.Ssequence
                  (Stmt.Sset _fingerprint
                    (Expr.Ecast (Expr.Econst_int (Integers.Int.repr 0) tint)
                      (tptr tvoid)))
                  (Stmt.Ssequence
                    (Stmt.Sassign (Expr.Evar _fingerprint_b64 (tptr tschar))
                      (Expr.Ecast
                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                        (tptr tvoid)))
                    (Stmt.Ssequence
                      (Stmt.Sset _pub_pos
                        (Expr.Ecast
                          (Expr.Econst_int (Integers.Int.repr 0) tint)
                          tulong))
                      (Stmt.Ssequence
                        (Stmt.Sset _b64_pos
                          (Expr.Ecast
                            (Expr.Econst_int (Integers.Int.repr 0) tint)
                            tulong))
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Sset _t'41
                                (Expr.Efield
                                  (Expr.Ederef
                                    (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                    (Ty.Tstruct _ssh_conn noattr))
                                  _ssh_session
                                  (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))))
                              (Stmt.Scall (some _t'1)
                                (Expr.Evar _libssh2_hostkey_hash (Ty.Tfunction
                                                                   [(tptr (Ty.Tstruct __LIBSSH2_SESSION noattr)),
                                                                    tint]
                                                                   (tptr tschar)
                                                                   cc_default))
                                [(Expr.Etempvar _t'41 (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
                                 (Expr.Econst_int (Integers.Int.repr 3) tint)]))
                            (Stmt.Sset _fingerprint
                              (Expr.Etempvar _t'1 (tptr tschar))))
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                (Expr.Etempvar _fingerprint (tptr tschar))
                                                tint)
                              (Stmt.Ssequence
                                (Stmt.Scall none
                                  (Expr.Evar _Curl_failf2 (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                             (tptr tschar)]
                                                            tvoid cc_default))
                                  [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                   (Expr.Evar ___stringlit_1 (tarray tschar 66))])
                                (Stmt.Ssequence
                                  (Stmt.Scall none
                                    (Expr.Evar _state (Ty.Tfunction
                                                        [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                         tint] tvoid
                                                        cc_default))
                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                     (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                  (Stmt.Ssequence
                                    (Stmt.Sassign
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                          (Ty.Tstruct _ssh_conn noattr))
                                        _actualcode tint)
                                      (Expr.Econst_int (Integers.Int.repr 60) tint))
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'40
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                            (Ty.Tstruct _ssh_conn noattr))
                                          _actualcode tint))
                                      (Stmt.Sreturn (some (Expr.Etempvar _t'40 tint)))))))
                              Stmt.Sskip)
                            (Stmt.Ssequence
                              (Stmt.Ssequence
                                (Stmt.Scall (some _t'2)
                                  (Expr.Evar _Curl_base64_encode (Ty.Tfunction
                                                                   [(tptr tschar),
                                                                    tulong,
                                                                    (tptr (tptr tschar)),
                                                                    (tptr tulong)]
                                                                   tint
                                                                   cc_default))
                                  [(Expr.Etempvar _fingerprint (tptr tschar)),
                                   (Expr.Econst_int (Integers.Int.repr 32) tint),
                                   (Expr.Eaddrof
                                     (Expr.Evar _fingerprint_b64 (tptr tschar))
                                     (tptr (tptr tschar))),
                                   (Expr.Eaddrof
                                     (Expr.Evar _fingerprint_b64_len tulong)
                                     (tptr tulong))])
                                (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                    (Expr.Etempvar _t'2 tint)
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                    tint)
                                  (Stmt.Ssequence
                                    (Stmt.Scall none
                                      (Expr.Evar _state (Ty.Tfunction
                                                          [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                           tint] tvoid
                                                          cc_default))
                                      [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                       (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                    (Stmt.Ssequence
                                      (Stmt.Sassign
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                            (Ty.Tstruct _ssh_conn noattr))
                                          _actualcode tint)
                                        (Expr.Econst_int (Integers.Int.repr 60) tint))
                                      (Stmt.Ssequence
                                        (Stmt.Sset _t'39
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                              (Ty.Tstruct _ssh_conn noattr))
                                            _actualcode tint))
                                        (Stmt.Sreturn (some (Expr.Etempvar _t'39 tint))))))
                                  Stmt.Sskip))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Sset _t'37
                                    (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                      (Expr.Etempvar _t'37 (tptr tschar))
                                                      tint)
                                    (Stmt.Ssequence
                                      (Stmt.Scall none
                                        (Expr.Evar _Curl_failf2 (Ty.Tfunction
                                                                  [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                   (tptr tschar)]
                                                                  tvoid
                                                                  cc_default))
                                        [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                         (Expr.Evar ___stringlit_2 (tarray tschar 40))])
                                      (Stmt.Ssequence
                                        (Stmt.Scall none
                                          (Expr.Evar _state (Ty.Tfunction
                                                              [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                               tint] tvoid
                                                              cc_default))
                                          [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                           (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                        (Stmt.Ssequence
                                          (Stmt.Sassign
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                (Ty.Tstruct _ssh_conn noattr))
                                              _actualcode tint)
                                            (Expr.Econst_int (Integers.Int.repr 60) tint))
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'38
                                              (Expr.Efield
                                                (Expr.Ederef
                                                  (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                  (Ty.Tstruct _ssh_conn noattr))
                                                _actualcode tint))
                                            (Stmt.Sreturn (some (Expr.Etempvar _t'38 tint)))))))
                                    Stmt.Sskip))
                                (Stmt.Ssequence
                                  (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)
                                  (Stmt.Ssequence
                                    (Stmt.Sloop
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'35
                                              (Expr.Ederef
                                                (Expr.Ebinop Binop.Oadd
                                                  (Expr.Etempvar _pubkey_sha256 (tptr tschar))
                                                  (Expr.Etempvar _pub_pos tulong)
                                                  (tptr tschar)) tschar))
                                            (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                (Expr.Etempvar _t'35 tschar)
                                                                (Expr.Econst_int (Integers.Int.repr 61) tint)
                                                                tint)
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'36
                                                  (Expr.Ederef
                                                    (Expr.Ebinop Binop.Oadd
                                                      (Expr.Etempvar _pubkey_sha256 (tptr tschar))
                                                      (Expr.Etempvar _pub_pos tulong)
                                                      (tptr tschar)) tschar))
                                                (Stmt.Sset _t'3
                                                  (Expr.Ecast
                                                    (Expr.Etempvar _t'36 tschar)
                                                    tbool)))
                                              (Stmt.Sset _t'3
                                                (Expr.Econst_int (Integers.Int.repr 0) tint))))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'3 tint)
                                            Stmt.Sskip
                                            Stmt.Sbreak))
                                        (Stmt.Sset _pub_pos
                                          (Expr.Ebinop Binop.Oadd
                                            (Expr.Etempvar _pub_pos tulong)
                                            (Expr.Econst_int (Integers.Int.repr 1) tint)
                                            tulong)))
                                      Stmt.Sskip)
                                    (Stmt.Ssequence
                                      (Stmt.Sloop
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'31
                                                (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'32
                                                  (Expr.Ederef
                                                    (Expr.Ebinop Binop.Oadd
                                                      (Expr.Etempvar _t'31 (tptr tschar))
                                                      (Expr.Etempvar _b64_pos tulong)
                                                      (tptr tschar)) tschar))
                                                (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                    (Expr.Etempvar _t'32 tschar)
                                                                    (Expr.Econst_int (Integers.Int.repr 61) tint)
                                                                    tint)
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'33
                                                      (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'34
                                                        (Expr.Ederef
                                                          (Expr.Ebinop Binop.Oadd
                                                            (Expr.Etempvar _t'33 (tptr tschar))
                                                            (Expr.Etempvar _b64_pos tulong)
                                                            (tptr tschar))
                                                          tschar))
                                                      (Stmt.Sset _t'4
                                                        (Expr.Ecast
                                                          (Expr.Etempvar _t'34 tschar)
                                                          tbool))))
                                                  (Stmt.Sset _t'4
                                                    (Expr.Econst_int (Integers.Int.repr 0) tint)))))
                                            (Stmt.Sifthenelse (Expr.Etempvar _t'4 tint)
                                              Stmt.Sskip
                                              Stmt.Sbreak))
                                          (Stmt.Sset _b64_pos
                                            (Expr.Ebinop Binop.Oadd
                                              (Expr.Etempvar _b64_pos tulong)
                                              (Expr.Econst_int (Integers.Int.repr 1) tint)
                                              tulong)))
                                        Stmt.Sskip)
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                              (Expr.Etempvar _pub_pos tulong)
                                                              (Expr.Etempvar _b64_pos tulong)
                                                              tint)
                                            (Stmt.Sset _t'5
                                              (Expr.Econst_int (Integers.Int.repr 1) tint))
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'30
                                                  (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                                (Stmt.Scall (some _t'6)
                                                  (Expr.Evar _strncmp 
                                                  (Ty.Tfunction
                                                    [(tptr tschar),
                                                     (tptr tschar), tulong]
                                                    tint cc_default))
                                                  [(Expr.Etempvar _t'30 (tptr tschar)),
                                                   (Expr.Etempvar _pubkey_sha256 (tptr tschar)),
                                                   (Expr.Etempvar _pub_pos tulong)]))
                                              (Stmt.Sset _t'5
                                                (Expr.Ecast
                                                  (Expr.Etempvar _t'6 tint)
                                                  tbool))))
                                          (Stmt.Sifthenelse (Expr.Etempvar _t'5 tint)
                                            (Stmt.Ssequence
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'29
                                                  (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                                (Stmt.Scall none
                                                  (Expr.Evar _Curl_cfree 
                                                  (Ty.Tfunction
                                                    [(tptr tvoid)] tvoid
                                                    cc_default))
                                                  [(Expr.Etempvar _t'29 (tptr tschar))]))
                                              (Stmt.Ssequence
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'28
                                                    (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                                  (Stmt.Scall none
                                                    (Expr.Evar _Curl_failf4 
                                                    (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                       (tptr tschar),
                                                       (tptr tschar),
                                                       (tptr tschar)] tvoid
                                                      cc_default))
                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                     (Expr.Evar ___stringlit_3 (tarray tschar 91)),
                                                     (Expr.Etempvar _t'28 (tptr tschar)),
                                                     (Expr.Etempvar _pubkey_sha256 (tptr tschar))]))
                                                (Stmt.Ssequence
                                                  (Stmt.Scall none
                                                    (Expr.Evar _state 
                                                    (Ty.Tfunction
                                                      [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                       tint] tvoid
                                                      cc_default))
                                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                     (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                                  (Stmt.Ssequence
                                                    (Stmt.Sassign
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                          (Ty.Tstruct _ssh_conn noattr))
                                                        _actualcode tint)
                                                      (Expr.Econst_int (Integers.Int.repr 60) tint))
                                                    (Stmt.Ssequence
                                                      (Stmt.Sset _t'27
                                                        (Expr.Efield
                                                          (Expr.Ederef
                                                            (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                            (Ty.Tstruct _ssh_conn noattr))
                                                          _actualcode tint))
                                                      (Stmt.Sreturn (some (Expr.Etempvar _t'27 tint))))))))
                                            Stmt.Sskip))
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Sset _t'26
                                              (Expr.Evar _fingerprint_b64 (tptr tschar)))
                                            (Stmt.Scall none
                                              (Expr.Evar _Curl_cfree 
                                              (Ty.Tfunction [(tptr tvoid)]
                                                tvoid cc_default))
                                              [(Expr.Etempvar _t'26 (tptr tschar))]))
                                          (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))))))))))))))
                Stmt.Sskip)
              (Stmt.Ssequence
                (Stmt.Sifthenelse (Expr.Etempvar _pubkey_md5 (tptr tschar))
                  (Stmt.Ssequence
                    (Stmt.Sset _fingerprint__1
                      (Expr.Ecast
                        (Expr.Econst_int (Integers.Int.repr 0) tint)
                        (tptr tvoid)))
                    (Stmt.Ssequence
                      (Stmt.Ssequence
                        (Stmt.Ssequence
                          (Stmt.Sset _t'25
                            (Expr.Efield
                              (Expr.Ederef
                                (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                (Ty.Tstruct _ssh_conn noattr)) _ssh_session
                              (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))))
                          (Stmt.Scall (some _t'7)
                            (Expr.Evar _libssh2_hostkey_hash (Ty.Tfunction
                                                               [(tptr (Ty.Tstruct __LIBSSH2_SESSION noattr)),
                                                                tint]
                                                               (tptr tschar)
                                                               cc_default))
                            [(Expr.Etempvar _t'25 (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
                             (Expr.Econst_int (Integers.Int.repr 1) tint)]))
                        (Stmt.Sset _fingerprint__1
                          (Expr.Etempvar _t'7 (tptr tschar))))
                      (Stmt.Ssequence
                        (Stmt.Sifthenelse (Expr.Etempvar _fingerprint__1 (tptr tschar))
                          (Stmt.Ssequence
                            (Stmt.Ssequence
                              (Stmt.Sset _i
                                (Expr.Econst_int (Integers.Int.repr 0) tint))
                              (Stmt.Sloop
                                (Stmt.Ssequence
                                  (Stmt.Sifthenelse (Expr.Ebinop Binop.Olt
                                                      (Expr.Etempvar _i tint)
                                                      (Expr.Econst_int (Integers.Int.repr 16) tint)
                                                      tint)
                                    Stmt.Sskip
                                    Stmt.Sbreak)
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'24
                                      (Expr.Ederef
                                        (Expr.Ebinop Binop.Oadd
                                          (Expr.Etempvar _fingerprint__1 (tptr tschar))
                                          (Expr.Etempvar _i tint)
                                          (tptr tschar)) tschar))
                                    (Stmt.Scall none
                                      (Expr.Evar _curl_msnprintf (Ty.Tfunction
                                                                   [(tptr tschar),
                                                                    tulong,
                                                                    (tptr tschar),
                                                                    tint]
                                                                   tint
                                                                   cc_default))
                                      [(Expr.Ebinop Binop.Oadd
                                         (Expr.Evar _md5buffer (tarray tschar 33))
                                         (Expr.Ebinop Binop.Omul
                                           (Expr.Etempvar _i tint)
                                           (Expr.Econst_int (Integers.Int.repr 2) tint)
                                           tint) (tptr tschar)),
                                       (Expr.Econst_int (Integers.Int.repr 3) tint),
                                       (Expr.Evar ___stringlit_4 (tarray tschar 5)),
                                       (Expr.Ecast
                                         (Expr.Etempvar _t'24 tschar) tuchar)])))
                                (Stmt.Sset _i
                                  (Expr.Ebinop Binop.Oadd
                                    (Expr.Etempvar _i tint)
                                    (Expr.Econst_int (Integers.Int.repr 1) tint)
                                    tint))))
                            (Stmt.Sloop Stmt.Sskip Stmt.Sbreak))
                          Stmt.Sskip)
                        (Stmt.Ssequence
                          (Stmt.Ssequence
                            (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                                (Expr.Etempvar _fingerprint__1 (tptr tschar))
                                                tint)
                              (Stmt.Sset _t'8
                                (Expr.Econst_int (Integers.Int.repr 1) tint))
                              (Stmt.Ssequence
                                (Stmt.Scall (some _t'9)
                                  (Expr.Evar _Curl_strcasecompare (Ty.Tfunction
                                                                    [(tptr tschar),
                                                                    (tptr tschar)]
                                                                    tint
                                                                    cc_default))
                                  [(Expr.Evar _md5buffer (tarray tschar 33)),
                                   (Expr.Etempvar _pubkey_md5 (tptr tschar))])
                                (Stmt.Sset _t'8
                                  (Expr.Ecast
                                    (Expr.Eunop Unop.Onotbool
                                      (Expr.Etempvar _t'9 tint) tint) tbool))))
                            (Stmt.Sifthenelse (Expr.Etempvar _t'8 tint)
                              (Stmt.Ssequence
                                (Stmt.Sifthenelse (Expr.Etempvar _fingerprint__1 (tptr tschar))
                                  (Stmt.Scall none
                                    (Expr.Evar _Curl_failf4 (Ty.Tfunction
                                                              [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                               (tptr tschar),
                                                               (tptr tschar),
                                                               (tptr tschar)]
                                                              tvoid
                                                              cc_default))
                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                     (Expr.Evar ___stringlit_6 (tarray tschar 88)),
                                     (Expr.Evar _md5buffer (tarray tschar 33)),
                                     (Expr.Etempvar _pubkey_md5 (tptr tschar))])
                                  (Stmt.Scall none
                                    (Expr.Evar _Curl_failf2 (Ty.Tfunction
                                                              [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                               (tptr tschar)]
                                                              tvoid
                                                              cc_default))
                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                     (Expr.Evar ___stringlit_5 (tarray tschar 63))]))
                                (Stmt.Ssequence
                                  (Stmt.Scall none
                                    (Expr.Evar _state (Ty.Tfunction
                                                        [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                         tint] tvoid
                                                        cc_default))
                                    [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                     (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                  (Stmt.Ssequence
                                    (Stmt.Sassign
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                          (Ty.Tstruct _ssh_conn noattr))
                                        _actualcode tint)
                                      (Expr.Econst_int (Integers.Int.repr 60) tint))
                                    (Stmt.Ssequence
                                      (Stmt.Sset _t'23
                                        (Expr.Efield
                                          (Expr.Ederef
                                            (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                            (Ty.Tstruct _ssh_conn noattr))
                                          _actualcode tint))
                                      (Stmt.Sreturn (some (Expr.Etempvar _t'23 tint)))))))
                              Stmt.Sskip))
                          (Stmt.Sloop Stmt.Sskip Stmt.Sbreak)))))
                  Stmt.Sskip)
                (Stmt.Ssequence
                  (Stmt.Sifthenelse (Expr.Eunop Unop.Onotbool
                                      (Expr.Etempvar _pubkey_md5 (tptr tschar))
                                      tint)
                    (Stmt.Sset _t'14
                      (Expr.Ecast
                        (Expr.Eunop Unop.Onotbool
                          (Expr.Etempvar _pubkey_sha256 (tptr tschar)) tint)
                        tbool))
                    (Stmt.Sset _t'14
                      (Expr.Econst_int (Integers.Int.repr 0) tint)))
                  (Stmt.Sifthenelse (Expr.Etempvar _t'14 tint)
                    (Stmt.Ssequence
                      (Stmt.Sset _t'15
                        (Expr.Efield
                          (Expr.Efield
                            (Expr.Ederef
                              (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                              (Ty.Tstruct _Curl_easy noattr)) _set
                            (Ty.Tstruct _UserDefined noattr))
                          _ssh_hostkeyfunc
                          (tptr (Ty.Tfunction
                                  [(tptr tvoid), tint, (tptr tschar), tulong]
                                  tint cc_default))))
                      (Stmt.Sifthenelse (Expr.Etempvar _t'15 (tptr (Ty.Tfunction
                                                                    [(tptr tvoid),
                                                                    tint,
                                                                    (tptr tschar),
                                                                    tulong]
                                                                    tint
                                                                    cc_default)))
                        (Stmt.Ssequence
                          (Stmt.Sassign (Expr.Evar _keylen tulong)
                            (Expr.Econst_int (Integers.Int.repr 0) tint))
                          (Stmt.Ssequence
                            (Stmt.Sassign (Expr.Evar _sshkeytype tint)
                              (Expr.Econst_int (Integers.Int.repr 0) tint))
                            (Stmt.Ssequence
                              (Stmt.Sset _rc
                                (Expr.Econst_int (Integers.Int.repr 0) tint))
                              (Stmt.Ssequence
                                (Stmt.Ssequence
                                  (Stmt.Ssequence
                                    (Stmt.Sset _t'22
                                      (Expr.Efield
                                        (Expr.Ederef
                                          (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                          (Ty.Tstruct _ssh_conn noattr))
                                        _ssh_session
                                        (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))))
                                    (Stmt.Scall (some _t'10)
                                      (Expr.Evar _libssh2_session_hostkey 
                                      (Ty.Tfunction
                                        [(tptr (Ty.Tstruct __LIBSSH2_SESSION noattr)),
                                         (tptr tulong), (tptr tint)]
                                        (tptr tschar) cc_default))
                                      [(Expr.Etempvar _t'22 (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
                                       (Expr.Eaddrof
                                         (Expr.Evar _keylen tulong)
                                         (tptr tulong)),
                                       (Expr.Eaddrof
                                         (Expr.Evar _sshkeytype tint)
                                         (tptr tint))]))
                                  (Stmt.Sset _remotekey
                                    (Expr.Etempvar _t'10 (tptr tschar))))
                                (Stmt.Ssequence
                                  (Stmt.Sifthenelse (Expr.Etempvar _remotekey (tptr tschar))
                                    (Stmt.Ssequence
                                      (Stmt.Ssequence
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'21
                                            (Expr.Evar _sshkeytype tint))
                                          (Stmt.Scall (some _t'11)
                                            (Expr.Evar _convert_ssh2_keytype 
                                            (Ty.Tfunction [tint] tint
                                              cc_default))
                                            [(Expr.Etempvar _t'21 tint)]))
                                        (Stmt.Sset _keytype
                                          (Expr.Etempvar _t'11 tint)))
                                      (Stmt.Ssequence
                                        (Stmt.Scall none
                                          (Expr.Evar _Curl_set_in_callback 
                                          (Ty.Tfunction
                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                             tbool] tvoid cc_default))
                                          [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                           (Expr.Econst_int (Integers.Int.repr 1) tint)])
                                        (Stmt.Ssequence
                                          (Stmt.Ssequence
                                            (Stmt.Ssequence
                                              (Stmt.Sset _t'18
                                                (Expr.Efield
                                                  (Expr.Efield
                                                    (Expr.Ederef
                                                      (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                      (Ty.Tstruct _Curl_easy noattr))
                                                    _set
                                                    (Ty.Tstruct _UserDefined noattr))
                                                  _ssh_hostkeyfunc
                                                  (tptr (Ty.Tfunction
                                                          [(tptr tvoid),
                                                           tint,
                                                           (tptr tschar),
                                                           tulong] tint
                                                          cc_default))))
                                              (Stmt.Ssequence
                                                (Stmt.Sset _t'19
                                                  (Expr.Efield
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))
                                                        (Ty.Tstruct _Curl_easy noattr))
                                                      _set
                                                      (Ty.Tstruct _UserDefined noattr))
                                                    _ssh_hostkeyfunc_userp
                                                    (tptr tvoid)))
                                                (Stmt.Ssequence
                                                  (Stmt.Sset _t'20
                                                    (Expr.Evar _keylen tulong))
                                                  (Stmt.Scall (some _t'12)
                                                    (Expr.Etempvar _t'18 (tptr 
                                                    (Ty.Tfunction
                                                      [(tptr tvoid), tint,
                                                       (tptr tschar), tulong]
                                                      tint cc_default)))
                                                    [(Expr.Etempvar _t'19 (tptr tvoid)),
                                                     (Expr.Etempvar _keytype tint),
                                                     (Expr.Etempvar _remotekey (tptr tschar)),
                                                     (Expr.Etempvar _t'20 tulong)]))))
                                            (Stmt.Sset _rc
                                              (Expr.Etempvar _t'12 tint)))
                                          (Stmt.Ssequence
                                            (Stmt.Scall none
                                              (Expr.Evar _Curl_set_in_callback 
                                              (Ty.Tfunction
                                                [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                 tbool] tvoid cc_default))
                                              [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                               (Expr.Econst_int (Integers.Int.repr 0) tint)])
                                            (Stmt.Sifthenelse (Expr.Ebinop Binop.One
                                                                (Expr.Etempvar _rc tint)
                                                                (Expr.Econst_int (Integers.Int.repr 0) tint)
                                                                tint)
                                              (Stmt.Ssequence
                                                (Stmt.Scall none
                                                  (Expr.Evar _state (Ty.Tfunction
                                                                    [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                                    tint]
                                                                    tvoid
                                                                    cc_default))
                                                  [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                                   (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                                (Stmt.Ssequence
                                                  (Stmt.Sassign
                                                    (Expr.Efield
                                                      (Expr.Ederef
                                                        (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                        (Ty.Tstruct _ssh_conn noattr))
                                                      _actualcode tint)
                                                    (Expr.Econst_int (Integers.Int.repr 60) tint))
                                                  (Stmt.Ssequence
                                                    (Stmt.Sset _t'17
                                                      (Expr.Efield
                                                        (Expr.Ederef
                                                          (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                          (Ty.Tstruct _ssh_conn noattr))
                                                        _actualcode tint))
                                                    (Stmt.Sreturn (some (Expr.Etempvar _t'17 tint))))))
                                              Stmt.Sskip)))))
                                    (Stmt.Ssequence
                                      (Stmt.Scall none
                                        (Expr.Evar _state (Ty.Tfunction
                                                            [(tptr (Ty.Tstruct _Curl_easy noattr)),
                                                             tint] tvoid
                                                            cc_default))
                                        [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr))),
                                         (Expr.Econst_int (Integers.Int.repr 58) tint)])
                                      (Stmt.Ssequence
                                        (Stmt.Sassign
                                          (Expr.Efield
                                            (Expr.Ederef
                                              (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                              (Ty.Tstruct _ssh_conn noattr))
                                            _actualcode tint)
                                          (Expr.Econst_int (Integers.Int.repr 60) tint))
                                        (Stmt.Ssequence
                                          (Stmt.Sset _t'16
                                            (Expr.Efield
                                              (Expr.Ederef
                                                (Expr.Etempvar _sshc (tptr (Ty.Tstruct _ssh_conn noattr)))
                                                (Ty.Tstruct _ssh_conn noattr))
                                              _actualcode tint))
                                          (Stmt.Sreturn (some (Expr.Etempvar _t'16 tint)))))))
                                  (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint))))))))
                        (Stmt.Ssequence
                          (Stmt.Scall (some _t'13)
                            (Expr.Evar _ssh_knownhost (Ty.Tfunction
                                                        [(tptr (Ty.Tstruct _Curl_easy noattr))]
                                                        tint cc_default))
                            [(Expr.Etempvar _data (tptr (Ty.Tstruct _Curl_easy noattr)))])
                          (Stmt.Sreturn (some (Expr.Etempvar _t'13 tint))))))
                    (Stmt.Sreturn (some (Expr.Econst_int (Integers.Int.repr 0) tint)))))))))))))
}

def v_debbookworm2023_28319_keep : GlobVar Ty := {
  gvar_info := (tptr tvoid),
  gvar_init := [(InitData.Init_addrof _ssh_check_fingerprint (Integers.Ptrofs.repr 0))],
  gvar_readonly := true,
  gvar_volatile := false
}

def composites : List CompositeDef :=
[(CompositeDef.Composite _ssh_conn SU.Struct
   [(Member.Member_plain _ssh_session
      (tptr (Ty.Tstruct __LIBSSH2_SESSION noattr))),
    (Member.Member_plain _actualcode tint)]
   noattr),
 (CompositeDef.Composite __109 SU.Struct
   [(Member.Member_plain _sshc (Ty.Tstruct _ssh_conn noattr))]
   noattr),
 (CompositeDef.Composite _connectdata SU.Struct
   [(Member.Member_plain _proto (Ty.Tstruct __109 noattr))]
   noattr),
 (CompositeDef.Composite _UserDefined SU.Struct
   [(Member.Member_plain _str (tarray (tptr tschar) 2)),
    (Member.Member_plain _ssh_hostkeyfunc
      (tptr (Ty.Tfunction [(tptr tvoid), tint, (tptr tschar), tulong] tint
              cc_default))),
    (Member.Member_plain _ssh_hostkeyfunc_userp (tptr tvoid))]
   noattr),
 (CompositeDef.Composite _Curl_easy SU.Struct
   [(Member.Member_plain _conn (tptr (Ty.Tstruct _connectdata noattr))),
    (Member.Member_plain _set (Ty.Tstruct _UserDefined noattr))]
   noattr)]

def global_definitions : List (Ident × GlobDef FunDef Ty) :=
[(___compcert_va_int32,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_int32"
                                   (mksignature [XType.Xptr] XType.Xint
                                     cc_default)) [(tptr tvoid)] tuint
     cc_default)),
 (___compcert_va_int64,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_int64"
                                   (mksignature [XType.Xptr] XType.Xlong
                                     cc_default)) [(tptr tvoid)] tulong
     cc_default)),
 (___compcert_va_float64,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_float64"
                                   (mksignature [XType.Xptr] XType.Xfloat
                                     cc_default)) [(tptr tvoid)] tdouble
     cc_default)),
 (___compcert_va_composite,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_va_composite"
                                   (mksignature [XType.Xptr, XType.Xlong]
                                     XType.Xptr cc_default))
     [(tptr tvoid), tulong] (tptr tvoid) cc_default)),
 (___compcert_i64_dtos,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_dtos"
                                   (mksignature [XType.Xfloat] XType.Xlong
                                     cc_default)) [tdouble] tlong
     cc_default)),
 (___compcert_i64_dtou,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_dtou"
                                   (mksignature [XType.Xfloat] XType.Xlong
                                     cc_default)) [tdouble] tulong
     cc_default)),
 (___compcert_i64_stod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_stod"
                                   (mksignature [XType.Xlong] XType.Xfloat
                                     cc_default)) [tlong] tdouble
     cc_default)),
 (___compcert_i64_utod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_utod"
                                   (mksignature [XType.Xlong] XType.Xfloat
                                     cc_default)) [tulong] tdouble
     cc_default)),
 (___compcert_i64_stof,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_stof"
                                   (mksignature [XType.Xlong] XType.Xsingle
                                     cc_default)) [tlong] tfloat cc_default)),
 (___compcert_i64_utof,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_utof"
                                   (mksignature [XType.Xlong] XType.Xsingle
                                     cc_default)) [tulong] tfloat
     cc_default)),
 (___compcert_i64_sdiv,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_sdiv"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___compcert_i64_udiv,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_udiv"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default))
     [tulong, tulong] tulong cc_default)),
 (___compcert_i64_smod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_smod"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___compcert_i64_umod,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_umod"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default))
     [tulong, tulong] tulong cc_default)),
 (___compcert_i64_shl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_shl"
                                   (mksignature [XType.Xlong, XType.Xint]
                                     XType.Xlong cc_default)) [tlong, tint]
     tlong cc_default)),
 (___compcert_i64_shr,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_shr"
                                   (mksignature [XType.Xlong, XType.Xint]
                                     XType.Xlong cc_default)) [tulong, tint]
     tulong cc_default)),
 (___compcert_i64_sar,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_sar"
                                   (mksignature [XType.Xlong, XType.Xint]
                                     XType.Xlong cc_default)) [tlong, tint]
     tlong cc_default)),
 (___compcert_i64_smulh,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_smulh"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___compcert_i64_umulh,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_runtime "__compcert_i64_umulh"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default))
     [tulong, tulong] tulong cc_default)),
 (___stringlit_3, GlobDef.Gvar v___stringlit_3),
 (___stringlit_5, GlobDef.Gvar v___stringlit_5),
 (___stringlit_4, GlobDef.Gvar v___stringlit_4),
 (___stringlit_2, GlobDef.Gvar v___stringlit_2),
 (___stringlit_1, GlobDef.Gvar v___stringlit_1),
 (___stringlit_6, GlobDef.Gvar v___stringlit_6),
 (___builtin_bswap64,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap64"
                                   (mksignature [XType.Xlong] XType.Xlong
                                     cc_default)) [tulong] tulong
     cc_default)),
 (___builtin_bswap,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tuint cc_default)),
 (___builtin_bswap32,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap32"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tuint cc_default)),
 (___builtin_bswap16,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_bswap16"
                                   (mksignature [XType.Xint16unsigned]
                                     XType.Xint16unsigned cc_default))
     [tushort] tushort cc_default)),
 (___builtin_clz,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clz"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tint cc_default)),
 (___builtin_clzl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clzl"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_clzll,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clzll"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_ctz,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_ctz"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tuint] tint cc_default)),
 (___builtin_ctzl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_ctzl"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_ctzll,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_ctzll"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tulong] tint cc_default)),
 (___builtin_fabs,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fabs"
                                   (mksignature [XType.Xfloat] XType.Xfloat
                                     cc_default)) [tdouble] tdouble
     cc_default)),
 (___builtin_fabsf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fabsf"
                                   (mksignature [XType.Xsingle] XType.Xsingle
                                     cc_default)) [tfloat] tfloat
     cc_default)),
 (___builtin_fsqrt,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fsqrt"
                                   (mksignature [XType.Xfloat] XType.Xfloat
                                     cc_default)) [tdouble] tdouble
     cc_default)),
 (___builtin_sqrt,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_sqrt"
                                   (mksignature [XType.Xfloat] XType.Xfloat
                                     cc_default)) [tdouble] tdouble
     cc_default)),
 (___builtin_memcpy_aligned,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_memcpy_aligned"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong,
                                      XType.Xlong] XType.Xvoid cc_default))
     [(tptr tvoid), (tptr tvoid), tulong, tulong] tvoid cc_default)),
 (___builtin_sel,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_sel"
                                   (mksignature [XType.Xbool] XType.Xvoid
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [tbool] tvoid
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (___builtin_annot,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_annot"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [(tptr tschar)] tvoid
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (___builtin_annot_intval,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_annot_intval"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xint cc_default))
     [(tptr tschar), tint] tint cc_default)),
 (___builtin_membar,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_membar"
                                   (mksignature [] XType.Xvoid cc_default))
     [] tvoid cc_default)),
 (___builtin_va_start,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_start"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (___builtin_va_arg,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_arg"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr tvoid), tuint] tvoid cc_default)),
 (___builtin_va_copy,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_copy"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr tvoid), (tptr tvoid)] tvoid cc_default)),
 (___builtin_va_end,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_va_end"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (___builtin_unreachable,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_unreachable"
                                   (mksignature [] XType.Xvoid cc_default))
     [] tvoid cc_default)),
 (___builtin_expect,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_expect"
                                   (mksignature [XType.Xlong, XType.Xlong]
                                     XType.Xlong cc_default)) [tlong, tlong]
     tlong cc_default)),
 (___builtin_cls,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_cls"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tint] tint cc_default)),
 (___builtin_clsl,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clsl"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tlong] tint cc_default)),
 (___builtin_clsll,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_clsll"
                                   (mksignature [XType.Xlong] XType.Xint
                                     cc_default)) [tlong] tint cc_default)),
 (___builtin_fmadd,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmadd"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fmsub,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmsub"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fnmadd,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fnmadd"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fnmsub,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fnmsub"
                                   (mksignature
                                     [XType.Xfloat, XType.Xfloat,
                                      XType.Xfloat] XType.Xfloat cc_default))
     [tdouble, tdouble, tdouble] tdouble cc_default)),
 (___builtin_fmax,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmax"
                                   (mksignature [XType.Xfloat, XType.Xfloat]
                                     XType.Xfloat cc_default))
     [tdouble, tdouble] tdouble cc_default)),
 (___builtin_fmin,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_builtin "__builtin_fmin"
                                   (mksignature [XType.Xfloat, XType.Xfloat]
                                     XType.Xfloat cc_default))
     [tdouble, tdouble] tdouble cc_default)),
 (___builtin_debug,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "__builtin_debug"
                                   (mksignature [XType.Xint] XType.Xvoid
                                     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false }))
     [tint] tvoid
     { cc_vararg := (some 1), cc_unproto := false, cc_structret := false })),
 (_libssh2_hostkey_hash,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "libssh2_hostkey_hash"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xptr cc_default))
     [(tptr (Ty.Tstruct __LIBSSH2_SESSION noattr)), tint] (tptr tschar)
     cc_default)),
 (_libssh2_session_hostkey,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "libssh2_session_hostkey"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr]
                                     XType.Xptr cc_default))
     [(tptr (Ty.Tstruct __LIBSSH2_SESSION noattr)), (tptr tulong),
      (tptr tint)] (tptr tschar) cc_default)),
 (_Curl_base64_encode,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_base64_encode"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xptr,
                                      XType.Xptr] XType.Xint cc_default))
     [(tptr tschar), tulong, (tptr (tptr tschar)), (tptr tulong)] tint
     cc_default)),
 (_strncmp,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "strncmp"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xlong]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar), tulong] tint cc_default)),
 (_Curl_cfree,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_cfree"
                                   (mksignature [XType.Xptr] XType.Xvoid
                                     cc_default)) [(tptr tvoid)] tvoid
     cc_default)),
 (_Curl_failf2,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_failf2"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar)] tvoid
     cc_default)),
 (_Curl_failf4,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_failf4"
                                   (mksignature
                                     [XType.Xptr, XType.Xptr, XType.Xptr,
                                      XType.Xptr] XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), (tptr tschar), (tptr tschar),
      (tptr tschar)] tvoid cc_default)),
 (_curl_msnprintf,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "curl_msnprintf"
                                   (mksignature
                                     [XType.Xptr, XType.Xlong, XType.Xptr,
                                      XType.Xint] XType.Xint cc_default))
     [(tptr tschar), tulong, (tptr tschar), tint] tint cc_default)),
 (_Curl_strcasecompare,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_strcasecompare"
                                   (mksignature [XType.Xptr, XType.Xptr]
                                     XType.Xint cc_default))
     [(tptr tschar), (tptr tschar)] tint cc_default)),
 (_state,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "state"
                                   (mksignature [XType.Xptr, XType.Xint]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tint] tvoid cc_default)),
 (_convert_ssh2_keytype,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "convert_ssh2_keytype"
                                   (mksignature [XType.Xint] XType.Xint
                                     cc_default)) [tint] tint cc_default)),
 (_ssh_knownhost,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "ssh_knownhost"
                                   (mksignature [XType.Xptr] XType.Xint
                                     cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr))] tint cc_default)),
 (_Curl_set_in_callback,
   GlobDef.Gfun (FunDef.External (ExtFun.EF_external "Curl_set_in_callback"
                                   (mksignature [XType.Xptr, XType.Xbool]
                                     XType.Xvoid cc_default))
     [(tptr (Ty.Tstruct _Curl_easy noattr)), tbool] tvoid cc_default)),
 (_ssh_check_fingerprint, GlobDef.Gfun (FunDef.Internal f_ssh_check_fingerprint)),
 (_debbookworm2023_28319_keep, GlobDef.Gvar v_debbookworm2023_28319_keep)]

def public_idents : List Ident :=
[_debbookworm2023_28319_keep, _Curl_set_in_callback, _ssh_knownhost,
 _convert_ssh2_keytype, _state, _Curl_strcasecompare, _curl_msnprintf,
 _Curl_failf4, _Curl_failf2, _Curl_cfree, _strncmp, _Curl_base64_encode,
 _libssh2_session_hostkey, _libssh2_hostkey_hash, ___builtin_debug,
 ___builtin_fmin, ___builtin_fmax, ___builtin_fnmsub, ___builtin_fnmadd,
 ___builtin_fmsub, ___builtin_fmadd, ___builtin_clsll, ___builtin_clsl,
 ___builtin_cls, ___builtin_expect, ___builtin_unreachable,
 ___builtin_va_end, ___builtin_va_copy, ___builtin_va_arg,
 ___builtin_va_start, ___builtin_membar, ___builtin_annot_intval,
 ___builtin_annot, ___builtin_sel, ___builtin_memcpy_aligned,
 ___builtin_sqrt, ___builtin_fsqrt, ___builtin_fabsf, ___builtin_fabs,
 ___builtin_ctzll, ___builtin_ctzl, ___builtin_ctz, ___builtin_clzll,
 ___builtin_clzl, ___builtin_clz, ___builtin_bswap16, ___builtin_bswap32,
 ___builtin_bswap, ___builtin_bswap64, ___compcert_i64_umulh,
 ___compcert_i64_smulh, ___compcert_i64_sar, ___compcert_i64_shr,
 ___compcert_i64_shl, ___compcert_i64_umod, ___compcert_i64_smod,
 ___compcert_i64_udiv, ___compcert_i64_sdiv, ___compcert_i64_utof,
 ___compcert_i64_stof, ___compcert_i64_utod, ___compcert_i64_stod,
 ___compcert_i64_dtou, ___compcert_i64_dtos, ___compcert_va_composite,
 ___compcert_va_float64, ___compcert_va_int64, ___compcert_va_int32]

def prog : Program :=
  mkprogram composites global_definitions public_idents _main

end DebBookworm2023_28319_u0

