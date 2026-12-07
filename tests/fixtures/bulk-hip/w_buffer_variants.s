.text
.amdgcn_target "amdgcn-amd-amdhsa--gfx936:sramecc+"
.amdhsa_code_object_version 5
.protected	_Z5k_bufPf
.globl	_Z5k_bufPf
.p2align	8
.type	_Z5k_bufPf,@function
_Z5k_bufPf:
buffer_load_dwordx3 v[0:2], off, s[4:7], s0
buffer_store_dwordx3 v[0:2], off, s[4:7], s0
buffer_load_format_x v0, off, s[4:7], s0
buffer_load_format_xy v[0:1], off, s[4:7], s0
buffer_load_format_xyz v[0:2], off, s[4:7], s0
buffer_load_format_xyzw v[0:3], off, s[4:7], s0
buffer_store_format_x v0, off, s[4:7], s0
buffer_store_format_xy v[0:1], off, s[4:7], s0
buffer_store_format_xyz v[0:2], off, s[4:7], s0
buffer_store_format_xyzw v[0:3], off, s[4:7], s0
buffer_store_lds_dword s[4:7], s0 lds:0x100
buffer_load_dword v0, off, s[4:7], s0 lds:0x100
s_endpgm
