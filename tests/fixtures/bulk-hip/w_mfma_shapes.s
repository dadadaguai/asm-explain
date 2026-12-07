.text
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.amdhsa_code_object_version 5
.protected	_Z6k_mfmaPf
.globl	_Z6k_mfmaPf
.p2align	8
.type	_Z6k_mfmaPf,@function
_Z6k_mfmaPf:
v_mfma_f32_32x32x1f32 v[0:31], v[32], v[33], v[34:65]
v_mfma_f32_32x32x2f32 v[0:31], v[32:33], v[34:35], v[36:67]
v_mfma_f32_16x16x1f32 v[0:3], v[4], v[5], v[6:9]
v_mfma_f32_16x16x4f16 v[0:3], v[4:5], v[6:7], v[8:11]
v_mfma_f32_32x32x4f16 v[0:31], v[32:33], v[34:35], v[36:67]
v_mfma_f32_32x32x16f16 v[0:31], v[32:39], v[40:47], v[48:79]
v_mfma_f32_16x16x32f16 v[0:3], v[4:11], v[12:19], v[20:27]
v_mfma_f32_16x16x4bf16 v[0:3], v[4:5], v[6:7], v[8:11]
v_mfma_f32_32x32x4bf16 v[0:31], v[32:33], v[34:35], v[36:67]
v_mfma_f32_16x16x8bf16 v[0:3], v[4:7], v[8:11], v[12:15]
v_mfma_f32_32x32x8bf16 v[0:31], v[32:35], v[36:39], v[40:71]
v_mfma_f32_16x16x16bf16 v[0:3], v[4:7], v[8:11], v[12:19]
v_mfma_f32_16x16x32bf16 v[0:3], v[4:11], v[12:19], v[20:35]
v_mfma_f32_32x32x16_bf16 v[0:31], v[32:39], v[40:47], v[48:79]
v_mfma_f32_32x32x16_bf8_bf8 v[0:31], v[32:35], v[36:39], v[40:71]
v_mfma_f32_32x32x16_fp8_fp8 v[0:31], v[32:35], v[36:39], v[40:71]
v_mfma_f32_16x16x128f8f6f4 v[0:3], v[4:11], v[12:19], v[20:27]
v_mfma_scale_f32_16x16x128f8f6f4 v[0:3], v[4:11], v[12:19], v[20:27], v[28:31]
v_mfma_f64_4x4x4f64 v[0:1], v[2], v[3], v[4:5]
v_mfma_i32_16x16x32_i8 v[0:3], v[4:7], v[8:11], v[12:19]
v_mfma_i32_32x32x4i8 v[0:7], v[8], v[9], v[10:17]
v_mfma_i32_16x16x4i8 v[0:3], v[4], v[5], v[6:9]
v_mfma_i32_32x32x8i8 v[0:7], v[8:9], v[10:11], v[12:19]
v_mfma_i32_32x32x32_i8 v[0:7], v[8:15], v[16:23], v[24:39]
v_wmma_i32_16x16x16_iu4 v[0:3], v[4:5], v[6:7], v[8:11]
v_wmma_bf16_16x16x16_bf16 v[0:7], v[8:11], v[12:15], v[16:23]
v_wmma_f32_16x16x16_fp8_fp8 v[0:7], v[8:11], v[12:15], v[16:23]
v_wmma_f32_16x16x16_bf8_bf8 v[0:7], v[8:11], v[12:15], v[16:23]
v_wmma_f32_16x16x16_bf8_fp8 v[0:7], v[8:11], v[12:15], v[16:23]
v_wmma_f32_16x16x32_bf16 v[0:7], v[8:15], v[16:23], v[24:31]
s_endpgm
