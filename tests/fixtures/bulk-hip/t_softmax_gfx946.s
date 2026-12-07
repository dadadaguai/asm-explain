	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx946:sramecc+"
	.amdhsa_code_object_version 5
	.protected	_Z9k_softmaxPKfPfi      ; -- Begin function _Z9k_softmaxPKfPfi
	.globl	_Z9k_softmaxPKfPfi
	.p2align	8
	.type	_Z9k_softmaxPKfPfi,@function
_Z9k_softmaxPKfPfi:                     ; @_Z9k_softmaxPKfPfi
; %bb.0:
	s_load_dword s13, s[4:5], 0x10
	s_load_dword s0, s[4:5], 0x24
	s_waitcnt lgkmcnt(0)
	s_and_b32 s0, s0, 0xffff
	s_mul_i32 s6, s6, s0
	v_add_u32_e32 v0, s6, v0
	v_cmp_gt_i32_e32 vcc, s13, v0
	s_and_saveexec_b64 s[0:1], vcc
	s_cbranch_execz .LBB0_19
; %bb.1:
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	v_ashrrev_i32_e32 v1, 31, v0
	s_cmp_gt_i32 s13, 0
	s_mov_b32 s2, 0
	s_cselect_b64 s[0:1], -1, 0
	s_cmp_lt_i32 s13, 1
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v4, s9
	v_add_co_u32_e32 v2, vcc, s8, v2
	v_addc_co_u32_e32 v3, vcc, v4, v3, vcc
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mov_b32_e32 v3, v2
	s_cbranch_scc1 .LBB0_9
; %bb.2:                                ; %.lr.ph.preheader
	s_cmp_lt_u32 s13, 8
	s_cbranch_scc1 .LBB0_6
; %bb.3:                                ; %.lr.ph.preheader.new
	v_mov_b32_e32 v3, v2
	s_and_b32 s2, s13, -8
	s_add_u32 s4, s8, 28
	s_addc_u32 s5, s9, 0
	s_mov_b32 s3, 0
.LBB0_4:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	s_load_dwordx8 s[16:23], s[4:5], -0x1c
	s_add_i32 s3, s3, 8
	s_add_u32 s4, s4, 32
	s_addc_u32 s5, s5, 0
	s_cmp_eq_u32 s2, s3
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v4, s17
	v_mov_b32_e32 v5, s19
	v_max3_f32 v3, v3, s16, v4
	v_mov_b32_e32 v4, s21
	v_max3_f32 v3, v3, s18, v5
	v_mov_b32_e32 v5, s23
	v_max3_f32 v3, v3, s20, v4
	v_max3_f32 v3, v3, s22, v5
	s_cbranch_scc0 .LBB0_4
; %bb.5:                                ; %.preheader.loopexit.unr-lcssa
	s_and_b32 s4, s13, 7
	s_mov_b32 s3, 0
	s_cmp_eq_u32 s4, 0
	s_cbranch_scc0 .LBB0_7
	s_branch .LBB0_9
.LBB0_6:
	v_mov_b32_e32 v3, v2
	s_and_b32 s4, s13, 7
	s_mov_b32 s3, 0
	s_cmp_eq_u32 s4, 0
	s_cbranch_scc1 .LBB0_9
.LBB0_7:                                ; %.lr.ph.epil.preheader
	s_lshl_b64 s[2:3], s[2:3], 2
	s_add_u32 s2, s8, s2
	s_addc_u32 s3, s9, s3
.LBB0_8:                                ; %.lr.ph.epil
                                        ; =>This Inner Loop Header: Depth=1
	s_load_dword s5, s[2:3], 0x0
	v_max_f32_e32 v3, v3, v3
	s_add_u32 s2, s2, 4
	s_addc_u32 s3, s3, 0
	s_add_i32 s4, s4, -1
	s_cmp_lg_u32 s4, 0
	s_waitcnt lgkmcnt(0)
	v_max_f32_e64 v4, s5, s5
	v_max_f32_e32 v3, v3, v4
	s_cbranch_scc1 .LBB0_8
.LBB0_9:                                ; %.preheader
	s_andn2_b64 vcc, exec, s[0:1]
	s_cbranch_vccnz .LBB0_14
; %bb.10:                               ; %.lr.ph33.preheader
	s_cmp_lt_u32 s13, 8
	s_cbranch_scc1 .LBB0_15
; %bb.11:                               ; %.lr.ph33.preheader.new
	v_mov_b32_e32 v4, 0
	v_mov_b32_e32 v5, 0x7f800000
	s_and_b32 s12, s13, -8
	s_add_u32 s14, s8, 28
	s_addc_u32 s15, s9, 0
	s_mov_b32 s16, 0
	s_mov_b32 s17, 0x3fb8aa3b
	s_mov_b32 s18, 0xc2ce8ed0
	s_mov_b32 s19, 0x42b17218
.LBB0_12:                               ; %.lr.ph33
                                        ; =>This Inner Loop Header: Depth=1
	s_load_dwordx8 s[0:7], s[14:15], -0x1c
	s_add_i32 s16, s16, 8
	s_add_u32 s14, s14, 32
	s_addc_u32 s15, s15, 0
	s_cmp_eq_u32 s12, s16
	s_waitcnt lgkmcnt(0)
	v_sub_f32_e32 v6, s0, v3
	v_sub_f32_e32 v7, s1, v3
	v_sub_f32_e32 v8, s2, v3
	v_sub_f32_e32 v9, s3, v3
	v_sub_f32_e32 v10, s4, v3
	v_mul_f32_e32 v13, 0x3fb8aa3b, v6
	v_mul_f32_e32 v14, 0x3fb8aa3b, v7
	v_mul_f32_e32 v15, 0x3fb8aa3b, v8
	v_mul_f32_e32 v16, 0x3fb8aa3b, v9
	v_cmp_ngt_f32_e32 vcc, s18, v6
	v_fma_f32 v20, v6, s17, -v13
	v_rndne_f32_e32 v13, v13
	v_fma_f32 v21, v7, s17, -v14
	v_rndne_f32_e32 v14, v14
	v_fma_f32 v22, v8, s17, -v15
	v_fmac_f32_e32 v20, 0x32a5705f, v6
	v_fma_f32 v26, v6, s17, -v13
	v_fmac_f32_e32 v21, 0x32a5705f, v7
	v_rndne_f32_e32 v15, v15
	v_cvt_i32_f32_e32 v13, v13
	v_fmac_f32_e32 v22, 0x32a5705f, v8
	v_add_f32_e32 v20, v26, v20
	v_fma_f32 v26, v7, s17, -v14
	v_cvt_i32_f32_e32 v14, v14
	v_sub_f32_e32 v11, s5, v3
	v_mul_f32_e32 v17, 0x3fb8aa3b, v10
	v_exp_f32_e32 v20, v20
	v_add_f32_e32 v21, v26, v21
	v_fma_f32 v26, v8, s17, -v15
	v_fma_f32 v23, v9, s17, -v16
	v_rndne_f32_e32 v16, v16
	v_mul_f32_e32 v18, 0x3fb8aa3b, v11
	v_fma_f32 v24, v10, s17, -v17
	v_add_f32_e32 v22, v26, v22
	v_ldexp_f32 v13, v20, v13
	v_exp_f32_e32 v20, v21
	v_rndne_f32_e32 v17, v17
	v_fmac_f32_e32 v23, 0x32a5705f, v9
	v_fma_f32 v26, v9, s17, -v16
	v_cndmask_b32_e32 v13, 0, v13, vcc
	v_cmp_ngt_f32_e32 vcc, s18, v7
	v_cvt_i32_f32_e32 v15, v15
	v_sub_f32_e32 v12, s6, v3
	v_ldexp_f32 v14, v20, v14
	v_exp_f32_e32 v20, v22
	v_fma_f32 v25, v11, s17, -v18
	v_rndne_f32_e32 v18, v18
	v_fmac_f32_e32 v24, 0x32a5705f, v10
	v_cndmask_b32_e32 v14, 0, v14, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v6
	v_add_f32_e32 v23, v26, v23
	v_fma_f32 v26, v10, s17, -v17
	v_ldexp_f32 v15, v20, v15
	v_mul_f32_e32 v19, 0x3fb8aa3b, v12
	v_cndmask_b32_e32 v6, v5, v13, vcc
	v_cmp_ngt_f32_e32 vcc, s18, v8
	v_fmac_f32_e32 v25, 0x32a5705f, v11
	v_add_f32_e32 v24, v26, v24
	v_fma_f32 v26, v11, s17, -v18
	v_exp_f32_e32 v21, v23
	v_cndmask_b32_e32 v13, 0, v15, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v7
	v_cvt_i32_f32_e32 v16, v16
	v_add_f32_e32 v25, v26, v25
	v_fma_f32 v26, v12, s17, -v19
	v_rndne_f32_e32 v19, v19
	v_cndmask_b32_e32 v7, v5, v14, vcc
	v_ldexp_f32 v16, v21, v16
	v_cmp_ngt_f32_e32 vcc, s18, v9
	v_fmac_f32_e32 v26, 0x32a5705f, v12
	v_fma_f32 v27, v12, s17, -v19
	v_exp_f32_e32 v22, v24
	v_add_f32_e32 v4, v4, v6
	v_cndmask_b32_e32 v6, 0, v16, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v8
	v_cvt_i32_f32_e32 v17, v17
	v_add_f32_e32 v26, v27, v26
	v_sub_f32_e32 v27, s7, v3
	v_exp_f32_e32 v23, v25
	v_ldexp_f32 v17, v22, v17
	v_cndmask_b32_e32 v8, v5, v13, vcc
	v_cmp_ngt_f32_e32 vcc, s18, v10
	v_mul_f32_e32 v28, 0x3fb8aa3b, v27
	v_add_f32_e32 v4, v4, v7
	v_cvt_i32_f32_e32 v18, v18
	v_exp_f32_e32 v24, v26
	v_cndmask_b32_e32 v7, 0, v17, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v9
	v_fma_f32 v29, v27, s17, -v28
	v_rndne_f32_e32 v28, v28
	v_ldexp_f32 v18, v23, v18
	v_add_f32_e32 v4, v4, v8
	v_cndmask_b32_e32 v6, v5, v6, vcc
	v_cmp_ngt_f32_e32 vcc, s18, v11
	v_fmac_f32_e32 v29, 0x32a5705f, v27
	v_fma_f32 v30, v27, s17, -v28
	v_cvt_i32_f32_e32 v19, v19
	v_add_f32_e32 v4, v4, v6
	v_cndmask_b32_e32 v8, 0, v18, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v10
	v_add_f32_e32 v29, v30, v29
	v_ldexp_f32 v19, v24, v19
	v_cvt_i32_f32_e32 v20, v28
	v_cndmask_b32_e32 v7, v5, v7, vcc
	v_cmp_ngt_f32_e32 vcc, s18, v12
	v_exp_f32_e32 v25, v29
	v_add_f32_e32 v4, v4, v7
	v_cndmask_b32_e32 v6, 0, v19, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v11
	v_ldexp_f32 v20, v25, v20
	v_cndmask_b32_e32 v8, v5, v8, vcc
	v_cmp_ngt_f32_e32 vcc, s18, v27
	v_add_f32_e32 v4, v4, v8
	v_cndmask_b32_e32 v7, 0, v20, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v12
	v_cndmask_b32_e32 v6, v5, v6, vcc
	v_cmp_nlt_f32_e32 vcc, s19, v27
	v_add_f32_e32 v4, v4, v6
	v_cndmask_b32_e32 v7, v5, v7, vcc
	v_add_f32_e32 v4, v4, v7
	s_cbranch_scc0 .LBB0_12
; %bb.13:                               ; %._crit_edge.loopexit.unr-lcssa
	s_and_b32 s2, s13, 7
	s_mov_b32 s13, 0
	s_cmp_eq_u32 s2, 0
	s_cbranch_scc0 .LBB0_16
	s_branch .LBB0_18
.LBB0_14:
	v_mov_b32_e32 v4, 0
	s_branch .LBB0_18
.LBB0_15:
	v_mov_b32_e32 v4, 0
	s_mov_b32 s12, 0
	s_and_b32 s2, s13, 7
	s_mov_b32 s13, 0
	s_cmp_eq_u32 s2, 0
	s_cbranch_scc1 .LBB0_18
.LBB0_16:                               ; %.lr.ph33.epil.preheader
	s_lshl_b64 s[0:1], s[12:13], 2
	v_mov_b32_e32 v5, 0x7f800000
	s_add_u32 s0, s8, s0
	s_addc_u32 s1, s9, s1
	s_mov_b32 s3, 0x3fb8aa3b
	s_mov_b32 s4, 0xc2ce8ed0
	s_mov_b32 s5, 0x42b17218
.LBB0_17:                               ; %.lr.ph33.epil
                                        ; =>This Inner Loop Header: Depth=1
	s_load_dword s6, s[0:1], 0x0
	s_add_u32 s0, s0, 4
	s_addc_u32 s1, s1, 0
	s_add_i32 s2, s2, -1
	s_cmp_lg_u32 s2, 0
	s_waitcnt lgkmcnt(0)
	v_sub_f32_e32 v6, s6, v3
	v_mul_f32_e32 v7, 0x3fb8aa3b, v6
	v_cmp_ngt_f32_e32 vcc, s4, v6
	v_fma_f32 v8, v6, s3, -v7
	v_rndne_f32_e32 v7, v7
	v_fmac_f32_e32 v8, 0x32a5705f, v6
	v_fma_f32 v9, v6, s3, -v7
	v_cvt_i32_f32_e32 v7, v7
	v_add_f32_e32 v8, v9, v8
	s_nop 0
	v_exp_f32_e32 v8, v8
	v_ldexp_f32 v7, v8, v7
	v_cndmask_b32_e32 v7, 0, v7, vcc
	v_cmp_nlt_f32_e32 vcc, s5, v6
	v_cndmask_b32_e32 v6, v5, v7, vcc
	v_add_f32_e32 v4, v4, v6
	s_cbranch_scc1 .LBB0_17
.LBB0_18:                               ; %._crit_edge
	v_sub_f32_e32 v2, v2, v3
	s_mov_b32 s0, 0x3fb8aa3b
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_mul_f32_e32 v3, 0x3fb8aa3b, v2
	v_fma_f32 v5, v2, s0, -v3
	v_rndne_f32_e32 v3, v3
	v_fmac_f32_e32 v5, 0x32a5705f, v2
	v_fma_f32 v6, v2, s0, -v3
	v_cvt_i32_f32_e32 v3, v3
	s_mov_b32 s0, 0xc2ce8ed0
	v_cmp_ngt_f32_e32 vcc, s0, v2
	v_add_f32_e32 v5, v6, v5
	s_mov_b32 s0, 0x42b17218
	v_exp_f32_e32 v5, v5
	v_ldexp_f32 v3, v5, v3
	v_mov_b32_e32 v5, 0x7f800000
	v_cndmask_b32_e32 v3, 0, v3, vcc
	v_cmp_nlt_f32_e32 vcc, s0, v2
	v_cndmask_b32_e32 v2, v5, v3, vcc
	v_div_scale_f32 v3, s[0:1], v4, v4, v2
	v_div_scale_f32 v7, vcc, v2, v4, v2
	v_rcp_f32_e32 v5, v3
	v_fma_f32 v6, -v3, v5, 1.0
	v_fmac_f32_e32 v5, v6, v5
	v_mul_f32_e32 v6, v7, v5
	v_fma_f32 v8, -v3, v6, v7
	v_fmac_f32_e32 v6, v8, v5
	v_fma_f32 v3, -v3, v6, v7
	v_div_fmas_f32 v3, v3, v5, v6
	v_mov_b32_e32 v5, s11
	v_add_co_u32_e32 v0, vcc, s10, v0
	v_div_fixup_f32 v2, v3, v4, v2
	v_addc_co_u32_e32 v1, vcc, v5, v1, vcc
	global_store_dword v[0:1], v2, off
.LBB0_19:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z9k_softmaxPKfPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 280
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_flat_scratch_init 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 31
		.amdhsa_next_free_sgpr 24
		.amdhsa_reserve_flat_scratch 0
		.amdhsa_reserve_xnack_mask 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_cancellation_excp 0
		.amdhsa_vgpr_alloc_mode 0
		.amdhsa_bf16_overflow 0
		.amdhsa_bf8_overflow 1
		.amdhsa_fp8_overflow 1
		.amdhsa_bf16_denorm_mode 3
		.amdhsa_load_store_out_of_order 0
		.amdhsa_matrix_excp 0
		.amdhsa_scale_buffer_size 0
		.amdhsa_tf32_overflow 0
		.amdhsa_tf32_denorm_mode 3
		.amdhsa_bf16_rounding_mode 0
		.amdhsa_uc_cc_ack_early_return 1
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
.Lfunc_end0:
	.size	_Z9k_softmaxPKfPfi, .Lfunc_end0-_Z9k_softmaxPKfPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 1660
; NumSgprs: 28
; NumVgprs: 31
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 3
; VGPRBlocks: 7
; NumSGPRsForWavesPerEU: 28
; NumVGPRsForWavesPerEU: 31
; Occupancy: 8
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX938:BF16_OVFL: 0
; COMPUTE_PGM_RSRC3_GFX938:BF8_OVFL: 1
; COMPUTE_PGM_RSRC3_GFX938:FP8_OVFL: 1
; COMPUTE_PGM_RSRC3_GFX938:BF16_DENORM: 3
; COMPUTE_PGM_RSRC3_GFX946:SCALE_BUFFER_SIZE: 0
; COMPUTE_PGM_RSRC3_GFX946:TF32_OVFL: 0
; COMPUTE_PGM_RSRC3_GFX946:TF32_DENORM: 3
; COMPUTE_PGM_RSRC3_GFX946:BF16_RMODE: 0
; COMPUTE_PGM_RSRC3_GFX946:UC_CC_ACK_EARLY_RETURN: 1
	.type	__hip_cuid_9d8d78313690107b,@object ; @__hip_cuid_9d8d78313690107b
	.section	.bss,#alloc,#write
	.globl	__hip_cuid_9d8d78313690107b
__hip_cuid_9d8d78313690107b:
	.byte	0                               ; 0x0
	.size	__hip_cuid_9d8d78313690107b, 1

	.ident	"clang version 22.0.0git (http://10.16.1.181/dcutoolkit/driverruntime/llvm-project.git e27c9e8a4a4fb18afc9739a409c9dae4cc386cf4)"
	.section	".note.GNU-stack"
	.addrsig
	.addrsig_sym __hip_cuid_9d8d78313690107b
	.amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .offset:         16
        .size:           4
        .value_kind:     by_value
      - .offset:         24
        .size:           4
        .value_kind:     hidden_block_count_x
      - .offset:         28
        .size:           4
        .value_kind:     hidden_block_count_y
      - .offset:         32
        .size:           4
        .value_kind:     hidden_block_count_z
      - .offset:         36
        .size:           2
        .value_kind:     hidden_group_size_x
      - .offset:         38
        .size:           2
        .value_kind:     hidden_group_size_y
      - .offset:         40
        .size:           2
        .value_kind:     hidden_group_size_z
      - .offset:         42
        .size:           2
        .value_kind:     hidden_remainder_x
      - .offset:         44
        .size:           2
        .value_kind:     hidden_remainder_y
      - .offset:         46
        .size:           2
        .value_kind:     hidden_remainder_z
      - .offset:         64
        .size:           8
        .value_kind:     hidden_global_offset_x
      - .offset:         72
        .size:           8
        .value_kind:     hidden_global_offset_y
      - .offset:         80
        .size:           8
        .value_kind:     hidden_global_offset_z
      - .offset:         88
        .size:           2
        .value_kind:     hidden_grid_dims
    .fp64_status:    0
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 280
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _Z9k_softmaxPKfPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     28
    .sgpr_spill_count: 0
    .symbol:         _Z9k_softmaxPKfPfi.kd
    .unfolded_args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .offset:         16
        .size:           4
        .value_kind:     by_value
      - .offset:         24
        .size:           4
        .value_kind:     hidden_block_count_x
      - .offset:         28
        .size:           4
        .value_kind:     hidden_block_count_y
      - .offset:         32
        .size:           4
        .value_kind:     hidden_block_count_z
      - .offset:         36
        .size:           2
        .value_kind:     hidden_group_size_x
      - .offset:         38
        .size:           2
        .value_kind:     hidden_group_size_y
      - .offset:         40
        .size:           2
        .value_kind:     hidden_group_size_z
      - .offset:         42
        .size:           2
        .value_kind:     hidden_remainder_x
      - .offset:         44
        .size:           2
        .value_kind:     hidden_remainder_y
      - .offset:         46
        .size:           2
        .value_kind:     hidden_remainder_z
      - .offset:         64
        .size:           8
        .value_kind:     hidden_global_offset_x
      - .offset:         72
        .size:           8
        .value_kind:     hidden_global_offset_y
      - .offset:         80
        .size:           8
        .value_kind:     hidden_global_offset_z
      - .offset:         88
        .size:           2
        .value_kind:     hidden_grid_dims
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     31
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   'amdgcn-amd-amdhsa--gfx946:sramecc+'
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
