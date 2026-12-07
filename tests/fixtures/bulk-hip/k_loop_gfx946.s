	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx946:sramecc+"
	.amdhsa_code_object_version 5
	.protected	_Z6k_loopPii            ; -- Begin function _Z6k_loopPii
	.globl	_Z6k_loopPii
	.p2align	8
	.type	_Z6k_loopPii,@function
_Z6k_loopPii:                           ; @_Z6k_loopPii
; %bb.0:
	s_load_dword s2, s[4:5], 0x8
	s_load_dword s3, s[4:5], 0x1c
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s2, 1
	s_cbranch_scc1 .LBB0_8
; %bb.1:                                ; %.lr.ph.preheader
	s_cmp_eq_u32 s2, 1
	s_cbranch_scc1 .LBB0_9
; %bb.2:                                ; %vector.ph
	s_add_i32 s1, s2, -2
	s_mov_b32 s0, 1
	s_lshr_b32 s8, s1, 1
	s_add_i32 s8, s8, 1
	s_cmp_lt_u32 s1, 14
	s_mov_b32 s1, 0
	s_cbranch_scc1 .LBB0_15
; %bb.3:                                ; %vector.ph.new
	s_and_b32 s10, s8, -8
	s_mov_b32 s7, 0
	s_mov_b32 s9, 0
.LBB0_4:                                ; %vector.body
                                        ; =>This Inner Loop Header: Depth=1
	s_and_b32 s11, s0, 1
	s_add_i32 s12, s0, 10
	s_add_i32 s13, s0, 12
	s_sub_i32 s14, -12, s0
	s_add_i32 s15, s0, 14
	s_sub_i32 s16, -14, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s13, s13, s14
	s_cselect_b32 s14, s15, s16
	s_sub_i32 s15, -10, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s12, s12, s15
	s_add_i32 s15, s0, 8
	s_sub_i32 s16, -8, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s15, s15, s16
	s_add_i32 s16, s0, 6
	s_sub_i32 s17, -6, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s16, s16, s17
	s_add_i32 s17, s0, 4
	s_sub_i32 s18, -4, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s17, s17, s18
	s_add_i32 s18, s0, 2
	s_sub_i32 s19, -2, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s18, s18, s19
	s_sub_i32 s19, 0, s0
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s11, s0, s19
	s_and_b32 s19, s1, 1
	s_add_i32 s20, s1, 12
	s_add_i32 s21, s1, 14
	s_sub_i32 s22, -14, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s21, s21, s22
	s_sub_i32 s22, -12, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s20, s20, s22
	s_add_i32 s22, s1, 10
	s_sub_i32 s23, -10, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s22, s22, s23
	s_add_i32 s23, s1, 8
	s_sub_i32 s24, -8, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s23, s23, s24
	s_add_i32 s24, s1, 6
	s_sub_i32 s25, -6, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s24, s24, s25
	s_add_i32 s25, s1, 4
	s_sub_i32 s26, -4, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s25, s25, s26
	s_add_i32 s26, s1, 2
	s_sub_i32 s27, -2, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s26, s26, s27
	s_sub_i32 s27, 0, s1
	s_cmp_eq_u32 s19, 0
	s_cselect_b32 s19, s1, s27
	s_add_i32 s9, s11, s9
	s_add_i32 s7, s19, s7
	s_add_i32 s9, s9, s18
	s_add_i32 s7, s7, s26
	s_add_i32 s9, s9, s17
	s_add_i32 s7, s7, s25
	s_add_i32 s9, s9, s16
	s_add_i32 s7, s7, s24
	s_add_i32 s9, s9, s15
	s_add_i32 s7, s7, s23
	s_add_i32 s9, s9, s12
	s_add_i32 s7, s7, s22
	s_add_i32 s9, s9, s13
	s_add_i32 s7, s7, s20
	s_add_i32 s10, s10, -8
	s_add_i32 s0, s0, 16
	s_add_i32 s1, s1, 16
	s_add_i32 s9, s9, s14
	s_add_i32 s7, s7, s21
	s_cmp_lg_u32 s10, 0
	s_cbranch_scc1 .LBB0_4
; %bb.5:                                ; %middle.block.unr-lcssa
	s_and_b32 s8, s8, 7
	s_cmp_eq_u32 s8, 0
	s_cbranch_scc1 .LBB0_7
.LBB0_6:                                ; %vector.body.epil
                                        ; =>This Inner Loop Header: Depth=1
	s_and_b32 s11, s1, 1
	s_and_b32 s10, s0, 1
	s_sub_i32 s12, 0, s0
	s_sub_i32 s13, 0, s1
	s_cmp_eq_u32 s11, 0
	s_cselect_b32 s11, s1, s13
	s_cmp_eq_u32 s10, 0
	s_cselect_b32 s10, s0, s12
	s_add_i32 s8, s8, -1
	s_add_i32 s7, s11, s7
	s_add_i32 s0, s0, 2
	s_add_i32 s1, s1, 2
	s_add_i32 s9, s10, s9
	s_cmp_lg_u32 s8, 0
	s_cbranch_scc1 .LBB0_6
.LBB0_7:                                ; %middle.block
	s_and_b32 s8, s2, -2
	s_add_i32 s7, s7, s9
	s_cmp_lg_u32 s8, s2
	s_cselect_b64 s[0:1], -1, 0
	s_and_b64 vcc, exec, s[0:1]
	s_cbranch_vccnz .LBB0_10
	s_branch .LBB0_12
.LBB0_8:
	s_mov_b32 s7, 0
	s_branch .LBB0_12
.LBB0_9:
	s_mov_b32 s7, 0
	s_mov_b32 s8, 0
	s_cbranch_execz .LBB0_12
.LBB0_10:                               ; %.lr.ph.preheader18
	s_sub_i32 s0, 0, s8
.LBB0_11:                               ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	s_bitcmp0_b32 s8, 0
	s_cselect_b32 s1, s8, s0
	s_add_i32 s8, s8, 1
	s_add_i32 s0, s0, -1
	s_add_i32 s7, s1, s7
	s_cmp_eq_u32 s2, s8
	s_cbranch_scc0 .LBB0_11
.LBB0_12:                               ; %._crit_edge
	s_and_b32 s0, 0xffff, s3
	s_mul_i32 s6, s6, s0
	v_add_u32_e32 v0, s6, v0
	v_cmp_gt_i32_e32 vcc, s2, v0
	s_and_saveexec_b64 s[0:1], vcc
	s_cbranch_execz .LBB0_14
; %bb.13:
	s_load_dwordx2 s[0:1], s[4:5], 0x0
	v_ashrrev_i32_e32 v1, 31, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v2, s1
	v_add_co_u32_e32 v0, vcc, s0, v0
	v_addc_co_u32_e32 v1, vcc, v2, v1, vcc
	v_mov_b32_e32 v2, s7
	global_store_dword v[0:1], v2, off
.LBB0_14:
	s_endpgm
.LBB0_15:
	s_mov_b32 s7, s1
	s_mov_b32 s9, s1
	s_and_b32 s8, s8, 7
	s_cmp_eq_u32 s8, 0
	s_cbranch_scc0 .LBB0_6
	s_branch .LBB0_7
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z6k_loopPii
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 272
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
		.amdhsa_next_free_vgpr 3
		.amdhsa_next_free_sgpr 28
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
	.size	_Z6k_loopPii, .Lfunc_end0-_Z6k_loopPii
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 668
; NumSgprs: 32
; NumVgprs: 3
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 3
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 32
; NumVGPRsForWavesPerEU: 3
; Occupancy: 10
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
	.type	__hip_cuid_f7c0de8b70491619,@object ; @__hip_cuid_f7c0de8b70491619
	.section	.bss,#alloc,#write
	.globl	__hip_cuid_f7c0de8b70491619
__hip_cuid_f7c0de8b70491619:
	.byte	0                               ; 0x0
	.size	__hip_cuid_f7c0de8b70491619, 1

	.ident	"clang version 22.0.0git (http://10.16.1.181/dcutoolkit/driverruntime/llvm-project.git e27c9e8a4a4fb18afc9739a409c9dae4cc386cf4)"
	.section	".note.GNU-stack"
	.addrsig
	.addrsig_sym __hip_cuid_f7c0de8b70491619
	.amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .offset:         8
        .size:           4
        .value_kind:     by_value
      - .offset:         16
        .size:           4
        .value_kind:     hidden_block_count_x
      - .offset:         20
        .size:           4
        .value_kind:     hidden_block_count_y
      - .offset:         24
        .size:           4
        .value_kind:     hidden_block_count_z
      - .offset:         28
        .size:           2
        .value_kind:     hidden_group_size_x
      - .offset:         30
        .size:           2
        .value_kind:     hidden_group_size_y
      - .offset:         32
        .size:           2
        .value_kind:     hidden_group_size_z
      - .offset:         34
        .size:           2
        .value_kind:     hidden_remainder_x
      - .offset:         36
        .size:           2
        .value_kind:     hidden_remainder_y
      - .offset:         38
        .size:           2
        .value_kind:     hidden_remainder_z
      - .offset:         56
        .size:           8
        .value_kind:     hidden_global_offset_x
      - .offset:         64
        .size:           8
        .value_kind:     hidden_global_offset_y
      - .offset:         72
        .size:           8
        .value_kind:     hidden_global_offset_z
      - .offset:         80
        .size:           2
        .value_kind:     hidden_grid_dims
    .fp64_status:    0
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 272
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _Z6k_loopPii
    .private_segment_fixed_size: 0
    .sgpr_count:     32
    .sgpr_spill_count: 0
    .symbol:         _Z6k_loopPii.kd
    .unfolded_args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .offset:         8
        .size:           4
        .value_kind:     by_value
      - .offset:         16
        .size:           4
        .value_kind:     hidden_block_count_x
      - .offset:         20
        .size:           4
        .value_kind:     hidden_block_count_y
      - .offset:         24
        .size:           4
        .value_kind:     hidden_block_count_z
      - .offset:         28
        .size:           2
        .value_kind:     hidden_group_size_x
      - .offset:         30
        .size:           2
        .value_kind:     hidden_group_size_y
      - .offset:         32
        .size:           2
        .value_kind:     hidden_group_size_z
      - .offset:         34
        .size:           2
        .value_kind:     hidden_remainder_x
      - .offset:         36
        .size:           2
        .value_kind:     hidden_remainder_y
      - .offset:         38
        .size:           2
        .value_kind:     hidden_remainder_z
      - .offset:         56
        .size:           8
        .value_kind:     hidden_global_offset_x
      - .offset:         64
        .size:           8
        .value_kind:     hidden_global_offset_y
      - .offset:         72
        .size:           8
        .value_kind:     hidden_global_offset_z
      - .offset:         80
        .size:           2
        .value_kind:     hidden_grid_dims
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     3
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   'amdgcn-amd-amdhsa--gfx946:sramecc+'
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
