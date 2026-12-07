	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx946:sramecc+"
	.amdhsa_code_object_version 5
	.protected	_Z6k_img2Pf             ; -- Begin function _Z6k_img2Pf
	.globl	_Z6k_img2Pf
	.p2align	8
	.type	_Z6k_img2Pf,@function
_Z6k_img2Pf:                            ; @_Z6k_img2Pf
; %bb.0:
	;;#ASMSTART
	image_sample_lz v[0:3], v[4:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
	;;#ASMEND
	;;#ASMSTART
	image_sample_c_d v[0:3], v[4:7], v[8:11], s[12:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D
	;;#ASMEND
	;;#ASMSTART
	image_sample_c_b v[0:3], v[4:7], s[8:11], s[12:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D
	;;#ASMEND
	;;#ASMSTART
	image_get_lod v[0:3], v[4:7], s[8:11], s[12:15] dmask:0xf dim:SQ_RSRC_IMG_2D
	;;#ASMEND
	;;#ASMSTART
	image_get_resinfo v[0:3], v[4], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
	;;#ASMEND
	;;#ASMSTART
	image_load_mip v[0:3], v[4:7], v[8:11], v12 dmask:0xf dim:SQ_RSRC_IMG_3D
	;;#ASMEND
	;;#ASMSTART
	image_store_mip v[0:3], v[4:7], v[8:11], v12 dmask:0xf dim:SQ_RSRC_IMG_3D
	;;#ASMEND
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z6k_img2Pf
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 8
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
		.amdhsa_next_free_vgpr 1
		.amdhsa_next_free_sgpr 0
		.amdhsa_reserve_vcc 0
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
	.size	_Z6k_img2Pf, .Lfunc_end0-_Z6k_img2Pf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 60
; NumSgprs: 4
; NumVgprs: 0
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 4
; NumVGPRsForWavesPerEU: 1
; Occupancy: 10
; WaveLimiterHint : 0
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
	.type	__hip_cuid_4e529cd9d547f689,@object ; @__hip_cuid_4e529cd9d547f689
	.section	.bss,#alloc,#write
	.globl	__hip_cuid_4e529cd9d547f689
__hip_cuid_4e529cd9d547f689:
	.byte	0                               ; 0x0
	.size	__hip_cuid_4e529cd9d547f689, 1

	.ident	"clang version 22.0.0git (http://10.16.1.181/dcutoolkit/driverruntime/llvm-project.git e27c9e8a4a4fb18afc9739a409c9dae4cc386cf4)"
	.section	".note.GNU-stack"
	.addrsig
	.addrsig_sym __hip_cuid_4e529cd9d547f689
	.amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
    .fp64_status:    0
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 8
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _Z6k_img2Pf
    .private_segment_fixed_size: 0
    .sgpr_count:     4
    .sgpr_spill_count: 0
    .symbol:         _Z6k_img2Pf.kd
    .unfolded_args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     0
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   'amdgcn-amd-amdhsa--gfx946:sramecc+'
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
