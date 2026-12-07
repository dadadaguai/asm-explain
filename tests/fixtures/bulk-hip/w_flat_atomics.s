.text
.amdgcn_target "amdgcn-amd-amdhsa--gfx936:sramecc+"
.amdhsa_code_object_version 5
.protected	_Z6k_flatPi
.globl	_Z6k_flatPi
.p2align	8
.type	_Z6k_flatPi,@function
_Z6k_flatPi:
flat_atomic_add v0, v[0:1]
flat_atomic_sub v0, v[0:1]
flat_atomic_smin v0, v[0:1], v2
flat_atomic_umin v0, v[0:1], v2
flat_atomic_smax v0, v[0:1], v2
flat_atomic_umax v0, v[0:1], v2
flat_atomic_and v0, v[0:1], v2
flat_atomic_or v0, v[0:1], v2
flat_atomic_xor v0, v[0:1], v2
flat_atomic_inc v0, v[0:1], v2
flat_atomic_dec v0, v[0:1], v2
flat_atomic_swap v0, v[0:1], v2
flat_atomic_cmpswap v[0:1], v[2:3], v[4:5]
flat_atomic_add_f32 v0, v[0:1], v2
flat_atomic_min_f32 v0, v[0:1], v2
flat_atomic_max_f32 v0, v[0:1], v2
flat_atomic_add_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_sub_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_smin_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_umin_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_smax_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_umax_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_inc_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_dec_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_swap_x2 v[0:1], v[2:3], v[4:5]
flat_atomic_cmpswap_x2 v[0:3], v[4:7], v[8:11]
s_endpgm
