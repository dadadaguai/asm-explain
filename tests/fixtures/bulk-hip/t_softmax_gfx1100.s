	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx1100"
	.amdhsa_code_object_version 5
	.protected	_Z9k_softmaxPKfPfi      ; -- Begin function _Z9k_softmaxPKfPfi
	.globl	_Z9k_softmaxPKfPfi
	.p2align	8
	.type	_Z9k_softmaxPKfPfi,@function
_Z9k_softmaxPKfPfi:                     ; @_Z9k_softmaxPKfPfi
; %bb.0:
	s_load_b32 s44, s[2:3], 0x10
	s_mov_b64 s[34:35], s[2:3]
	v_mov_b32_e32 v40, v0
	s_add_u32 s40, s34, 24
	v_dual_mov_b32 v31, v0 :: v_dual_mov_b32 v0, 0
	s_mov_b64 s[36:37], s[4:5]
	s_mov_b64 s[38:39], s[0:1]
	s_addc_u32 s41, s35, 0
	s_mov_b32 s42, s14
	s_mov_b32 s43, s13
	s_mov_b64 s[4:5], s[38:39]
	s_mov_b64 s[8:9], s[40:41]
	s_mov_b64 s[10:11], s[36:37]
	s_mov_b32 s12, s13
	s_mov_b32 s13, s14
	s_mov_b32 s14, s15
	s_mov_b32 s32, 0
	s_mov_b32 s33, s15
	s_getpc_b64 s[0:1]
	s_add_u32 s0, s0, __ockl_get_group_id@rel32@lo+4
	s_addc_u32 s1, s1, __ockl_get_group_id@rel32@hi+12
	s_delay_alu instid0(SALU_CYCLE_1)
	s_swappc_b64 s[30:31], s[0:1]
	v_dual_mov_b32 v41, v0 :: v_dual_mov_b32 v0, 0
	v_mov_b32_e32 v31, v40
	s_mov_b64 s[4:5], s[38:39]
	s_mov_b64 s[8:9], s[40:41]
	s_mov_b64 s[10:11], s[36:37]
	s_mov_b32 s12, s43
	s_mov_b32 s13, s42
	s_mov_b32 s14, s33
	s_getpc_b64 s[0:1]
	s_add_u32 s0, s0, __ockl_get_local_size@rel32@lo+4
	s_addc_u32 s1, s1, __ockl_get_local_size@rel32@hi+12
	s_delay_alu instid0(SALU_CYCLE_1)
	s_swappc_b64 s[30:31], s[0:1]
	v_mov_b32_e32 v42, v0
	v_dual_mov_b32 v31, v40 :: v_dual_mov_b32 v0, 0
	s_mov_b64 s[4:5], s[38:39]
	s_mov_b64 s[8:9], s[40:41]
	s_mov_b64 s[10:11], s[36:37]
	s_mov_b32 s12, s43
	s_mov_b32 s13, s42
	s_mov_b32 s14, s33
	s_getpc_b64 s[0:1]
	s_add_u32 s0, s0, __ockl_get_local_id@rel32@lo+4
	s_addc_u32 s1, s1, __ockl_get_local_id@rel32@hi+12
	s_delay_alu instid0(SALU_CYCLE_1) | instskip(SKIP_2) | instid1(VALU_DEP_1)
	s_swappc_b64 s[30:31], s[0:1]
	v_mad_u64_u32 v[1:2], null, v42, v41, v[0:1]
	s_mov_b32 s0, exec_lo
	v_cmpx_gt_i32_e64 s44, v1
	s_cbranch_execz .LBB0_19
; %bb.1:
	s_load_b128 s[8:11], s[34:35], 0x0
	v_ashrrev_i32_e32 v2, 31, v1
	s_cmp_gt_i32 s44, 0
	s_mov_b32 s0, 0
	s_cselect_b32 s4, -1, 0
	s_cmp_lt_i32 s44, 1
	v_lshlrev_b64 v[3:4], 2, v[1:2]
	s_waitcnt lgkmcnt(0)
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_2)
	v_add_co_u32 v3, vcc_lo, s8, v3
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v4, vcc_lo
	global_load_b32 v0, v[3:4], off
	s_waitcnt vmcnt(0)
	v_mov_b32_e32 v3, v0
	s_cbranch_scc1 .LBB0_9
; %bb.2:                                ; %.lr.ph.preheader
	s_cmp_lt_u32 s44, 8
	s_cbranch_scc1 .LBB0_6
; %bb.3:                                ; %.lr.ph.preheader.new
	v_mov_b32_e32 v3, v0
	s_and_b32 s0, s44, -8
	s_add_u32 s2, s8, 28
	s_addc_u32 s3, s9, 0
	s_mov_b32 s1, 0
	.p2align	6
.LBB0_4:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	s_load_b256 s[12:19], s[2:3], -0x1c
	s_add_i32 s1, s1, 8
	s_add_u32 s2, s2, 32
	s_addc_u32 s3, s3, 0
	s_cmp_eq_u32 s0, s1
	s_waitcnt lgkmcnt(0)
	v_max3_f32 v3, v3, s12, s13
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_max3_f32 v3, v3, s14, s15
	v_max3_f32 v3, v3, s16, s17
	s_delay_alu instid0(VALU_DEP_1)
	v_max3_f32 v3, v3, s18, s19
	s_cbranch_scc0 .LBB0_4
; %bb.5:                                ; %.preheader.loopexit.unr-lcssa
	s_and_b32 s2, s44, 7
	s_mov_b32 s1, 0
	s_cmp_eq_u32 s2, 0
	s_cbranch_scc0 .LBB0_7
	s_branch .LBB0_9
.LBB0_6:
	v_mov_b32_e32 v3, v0
	s_and_b32 s2, s44, 7
	s_mov_b32 s1, 0
	s_cmp_eq_u32 s2, 0
	s_cbranch_scc1 .LBB0_9
.LBB0_7:                                ; %.lr.ph.epil.preheader
	s_lshl_b64 s[0:1], s[0:1], 2
	s_delay_alu instid0(SALU_CYCLE_1)
	s_add_u32 s0, s8, s0
	s_addc_u32 s1, s9, s1
.LBB0_8:                                ; %.lr.ph.epil
                                        ; =>This Inner Loop Header: Depth=1
	s_load_b32 s3, s[0:1], 0x0
	s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_3) | instid1(SALU_CYCLE_1)
	v_max_f32_e32 v3, v3, v3
	s_add_u32 s0, s0, 4
	s_addc_u32 s1, s1, 0
	s_add_i32 s2, s2, -1
	s_cmp_lg_u32 s2, 0
	s_waitcnt lgkmcnt(0)
	v_max_f32_e64 v4, s3, s3
	s_delay_alu instid0(VALU_DEP_1)
	v_max_f32_e32 v3, v3, v4
	s_cbranch_scc1 .LBB0_8
.LBB0_9:                                ; %.preheader
	s_and_not1_b32 vcc_lo, exec_lo, s4
	s_cbranch_vccnz .LBB0_14
; %bb.10:                               ; %.lr.ph33.preheader
	s_cmp_lt_u32 s44, 8
	s_cbranch_scc1 .LBB0_15
; %bb.11:                               ; %.lr.ph33.preheader.new
	v_mov_b32_e32 v4, 0
	s_and_b32 s12, s44, -8
	s_add_u32 s14, s8, 28
	s_addc_u32 s15, s9, 0
	s_mov_b32 s13, 0
.LBB0_12:                               ; %.lr.ph33
                                        ; =>This Inner Loop Header: Depth=1
	s_load_b256 s[0:7], s[14:15], -0x1c
	s_add_i32 s13, s13, 8
	s_add_u32 s14, s14, 32
	s_addc_u32 s15, s15, 0
	s_cmp_eq_u32 s12, s13
	s_waitcnt lgkmcnt(0)
	v_sub_f32_e32 v6, s1, v3
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_dual_sub_f32 v5, s0, v3 :: v_dual_mul_f32 v14, 0x3fb8aa3b, v6
	v_mul_f32_e32 v13, 0x3fb8aa3b, v5
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v5
	s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_3)
	v_fma_f32 v22, 0x3fb8aa3b, v6, -v14
	v_fma_f32 v21, 0x3fb8aa3b, v5, -v13
	v_sub_f32_e32 v10, s5, v3
	v_rndne_f32_e32 v13, v13
	v_rndne_f32_e32 v14, v14
	s_delay_alu instid0(VALU_DEP_4) | instskip(NEXT) | instid1(VALU_DEP_4)
	v_fmac_f32_e32 v21, 0x32a5705f, v5
	v_dual_sub_f32 v9, s4, v3 :: v_dual_mul_f32 v18, 0x3fb8aa3b, v10
	v_sub_f32_e32 v8, s3, v3
	v_fma_f32 v29, 0x3fb8aa3b, v5, -v13
	v_fma_f32 v30, 0x3fb8aa3b, v6, -v14
	s_delay_alu instid0(VALU_DEP_4) | instskip(NEXT) | instid1(VALU_DEP_4)
	v_mul_f32_e32 v17, 0x3fb8aa3b, v9
	v_dual_sub_f32 v7, s2, v3 :: v_dual_mul_f32 v16, 0x3fb8aa3b, v8
	v_fma_f32 v26, 0x3fb8aa3b, v10, -v18
	v_fmac_f32_e32 v22, 0x32a5705f, v6
	s_delay_alu instid0(VALU_DEP_4) | instskip(SKIP_3) | instid1(VALU_DEP_4)
	v_fma_f32 v25, 0x3fb8aa3b, v9, -v17
	v_sub_f32_e32 v12, s7, v3
	v_mul_f32_e32 v15, 0x3fb8aa3b, v7
	v_dual_fmac_f32 v26, 0x32a5705f, v10 :: v_dual_add_f32 v21, v29, v21
	v_fmac_f32_e32 v25, 0x32a5705f, v9
	s_delay_alu instid0(VALU_DEP_4)
	v_dual_sub_f32 v11, s6, v3 :: v_dual_mul_f32 v20, 0x3fb8aa3b, v12
	v_add_f32_e32 v22, v30, v22
	v_fma_f32 v23, 0x3fb8aa3b, v7, -v15
	v_rndne_f32_e32 v15, v15
	v_exp_f32_e32 v21, v21
	v_fma_f32 v28, 0x3fb8aa3b, v12, -v20
	v_cvt_i32_f32_e32 v13, v13
	v_fmac_f32_e32 v23, 0x32a5705f, v7
	v_fma_f32 v31, 0x3fb8aa3b, v7, -v15
	v_exp_f32_e32 v22, v22
	v_fma_f32 v24, 0x3fb8aa3b, v8, -v16
	v_rndne_f32_e32 v16, v16
	v_cvt_i32_f32_e32 v14, v14
	v_dual_fmac_f32 v28, 0x32a5705f, v12 :: v_dual_add_f32 v23, v31, v23
	v_ldexp_f32 v13, v21, v13
	v_rndne_f32_e32 v17, v17
	v_fmac_f32_e32 v24, 0x32a5705f, v8
	v_fma_f32 v32, 0x3fb8aa3b, v8, -v16
	v_exp_f32_e32 v23, v23
	v_ldexp_f32 v14, v22, v14
	v_cndmask_b32_e32 v13, 0, v13, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v6
	v_dual_mul_f32 v19, 0x3fb8aa3b, v11 :: v_dual_add_f32 v24, v32, v24
	v_rndne_f32_e32 v18, v18
	v_cvt_i32_f32_e32 v15, v15
	v_fma_f32 v33, 0x3fb8aa3b, v9, -v17
	v_cndmask_b32_e32 v14, 0, v14, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v5
	v_fma_f32 v34, 0x3fb8aa3b, v10, -v18
	v_exp_f32_e32 v24, v24
	v_add_f32_e32 v25, v33, v25
	v_ldexp_f32 v15, v23, v15
	v_cndmask_b32_e32 v5, 0x7f800000, v13, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v7
	v_cvt_i32_f32_e32 v16, v16
	v_add_f32_e32 v26, v34, v26
	v_exp_f32_e32 v25, v25
	v_cvt_i32_f32_e32 v17, v17
	v_dual_cndmask_b32 v13, 0, v15 :: v_dual_add_f32 v4, v4, v5
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v6
	v_ldexp_f32 v16, v24, v16
	v_fma_f32 v27, 0x3fb8aa3b, v11, -v19
	v_rndne_f32_e32 v19, v19
	v_rndne_f32_e32 v20, v20
	v_cndmask_b32_e32 v6, 0x7f800000, v14, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v8
	v_ldexp_f32 v17, v25, v17
	v_fmac_f32_e32 v27, 0x32a5705f, v11
	v_fma_f32 v35, 0x3fb8aa3b, v11, -v19
	v_exp_f32_e32 v26, v26
	v_cndmask_b32_e32 v5, 0, v16, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v7
	v_cvt_i32_f32_e32 v18, v18
	v_fma_f32 v36, 0x3fb8aa3b, v12, -v20
	v_dual_add_f32 v27, v35, v27 :: v_dual_add_f32 v4, v4, v6
	v_cndmask_b32_e32 v7, 0x7f800000, v13, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v9
	s_delay_alu instid0(VALU_DEP_4) | instskip(NEXT) | instid1(VALU_DEP_4)
	v_add_f32_e32 v28, v36, v28
	v_exp_f32_e32 v27, v27
	v_ldexp_f32 v18, v26, v18
	v_cvt_i32_f32_e32 v19, v19
	v_cndmask_b32_e32 v6, 0, v17, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v8
	v_exp_f32_e32 v28, v28
	v_add_f32_e32 v4, v4, v7
	v_cvt_i32_f32_e32 v20, v20
	v_cndmask_b32_e32 v5, 0x7f800000, v5, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v10
	v_ldexp_f32 v19, v27, v19
	s_delay_alu instid0(VALU_DEP_3) | instskip(SKIP_1) | instid1(TRANS32_DEP_1)
	v_dual_add_f32 v4, v4, v5 :: v_dual_cndmask_b32 v7, 0, v18
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v9
	v_ldexp_f32 v20, v28, v20
	v_cndmask_b32_e32 v6, 0x7f800000, v6, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v11
	s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_3) | instid1(VALU_DEP_2)
	v_dual_add_f32 v4, v4, v6 :: v_dual_cndmask_b32 v5, 0, v19
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v10
	v_cndmask_b32_e32 v7, 0x7f800000, v7, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v12
	v_add_f32_e32 v4, v4, v7
	v_cndmask_b32_e32 v6, 0, v20, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v11
	v_cndmask_b32_e32 v5, 0x7f800000, v5, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v12
	s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_1) | instid1(VALU_DEP_1)
	v_add_f32_e32 v4, v4, v5
	v_cndmask_b32_e32 v6, 0x7f800000, v6, vcc_lo
	v_add_f32_e32 v4, v4, v6
	s_cbranch_scc0 .LBB0_12
; %bb.13:                               ; %._crit_edge.loopexit.unr-lcssa
	s_and_b32 s2, s44, 7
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
	s_and_b32 s2, s44, 7
	s_mov_b32 s13, 0
	s_cmp_eq_u32 s2, 0
	s_cbranch_scc1 .LBB0_18
.LBB0_16:                               ; %.lr.ph33.epil.preheader
	s_lshl_b64 s[0:1], s[12:13], 2
	s_delay_alu instid0(SALU_CYCLE_1)
	s_add_u32 s0, s8, s0
	s_addc_u32 s1, s9, s1
	s_set_inst_prefetch_distance 0x1
	.p2align	6
.LBB0_17:                               ; %.lr.ph33.epil
                                        ; =>This Inner Loop Header: Depth=1
	s_load_b32 s3, s[0:1], 0x0
	s_add_u32 s0, s0, 4
	s_addc_u32 s1, s1, 0
	s_add_i32 s2, s2, -1
	s_delay_alu instid0(SALU_CYCLE_1) | instskip(SKIP_2) | instid1(VALU_DEP_1)
	s_cmp_lg_u32 s2, 0
	s_waitcnt lgkmcnt(0)
	v_sub_f32_e32 v5, s3, v3
	v_mul_f32_e32 v6, 0x3fb8aa3b, v5
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v5
	s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_1) | instid1(VALU_DEP_2)
	v_fma_f32 v7, 0x3fb8aa3b, v5, -v6
	v_rndne_f32_e32 v6, v6
	v_fmac_f32_e32 v7, 0x32a5705f, v5
	s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_1) | instid1(VALU_DEP_2)
	v_fma_f32 v8, 0x3fb8aa3b, v5, -v6
	v_cvt_i32_f32_e32 v6, v6
	v_add_f32_e32 v7, v8, v7
	s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_1)
	v_exp_f32_e32 v7, v7
	s_waitcnt_depctr 0xfff
	v_ldexp_f32 v6, v7, v6
	v_cndmask_b32_e32 v6, 0, v6, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v5
	s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_cndmask_b32_e32 v5, 0x7f800000, v6, vcc_lo
	v_add_f32_e32 v4, v4, v5
	s_cbranch_scc1 .LBB0_17
.LBB0_18:                               ; %._crit_edge
	s_set_inst_prefetch_distance 0x2
	v_sub_f32_e32 v0, v0, v3
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_mul_f32_e32 v3, 0x3fb8aa3b, v0
	v_fma_f32 v5, 0x3fb8aa3b, v0, -v3
	v_rndne_f32_e32 v3, v3
	s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
	v_fmac_f32_e32 v5, 0x32a5705f, v0
	v_fma_f32 v6, 0x3fb8aa3b, v0, -v3
	v_cvt_i32_f32_e32 v3, v3
	s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_1) | instid1(VALU_DEP_2)
	v_add_f32_e32 v5, v6, v5
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v0
	v_exp_f32_e32 v5, v5
	s_waitcnt_depctr 0xfff
	v_ldexp_f32 v3, v5, v3
	s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_2)
	v_cndmask_b32_e32 v3, 0, v3, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v0
	v_cndmask_b32_e32 v3, 0x7f800000, v3, vcc_lo
	s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_2)
	v_div_scale_f32 v0, null, v4, v4, v3
	v_div_scale_f32 v7, vcc_lo, v3, v4, v3
	v_rcp_f32_e32 v5, v0
	s_waitcnt_depctr 0xfff
	v_fma_f32 v6, -v0, v5, 1.0
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_fmac_f32_e32 v5, v6, v5
	v_mul_f32_e32 v6, v7, v5
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_fma_f32 v8, -v0, v6, v7
	v_fmac_f32_e32 v6, v8, v5
	s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
	v_fma_f32 v0, -v0, v6, v7
	v_div_fmas_f32 v5, v0, v5, v6
	v_lshlrev_b64 v[0:1], 2, v[1:2]
	s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
	v_div_fixup_f32 v2, v5, v4, v3
	v_add_co_u32 v0, vcc_lo, s10, v0
	s_delay_alu instid0(VALU_DEP_3)
	v_add_co_ci_u32_e32 v1, vcc_lo, s11, v1, vcc_lo
	global_store_b32 v[0:1], v2, off
.LBB0_19:
	s_sendmsg sendmsg(MSG_DEALLOC_VGPRS)
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z9k_softmaxPKfPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 280
		.amdhsa_user_sgpr_count 13
		.amdhsa_user_sgpr_dispatch_ptr 1
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 1
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_wavefront_size32 1
		.amdhsa_uses_dynamic_stack 1
		.amdhsa_enable_private_segment 1
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 1
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 2
		.amdhsa_next_free_vgpr 43
		.amdhsa_next_free_sgpr 45
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_workgroup_processor_mode 1
		.amdhsa_memory_ordered 1
		.amdhsa_forward_progress 0
		.amdhsa_shared_vgpr_count 0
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
; codeLenInByte = 2040
; NumSgprs: 47
; NumVgprs: 43
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 5
; VGPRBlocks: 5
; NumSGPRsForWavesPerEU: 47
; NumVGPRsForWavesPerEU: 43
; Occupancy: 16
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 1
; COMPUTE_PGM_RSRC2:USER_SGPR: 13
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 1
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 2
	.text
	.p2alignl 7, 3214868480
	.fill 96, 4, 3214868480
	.type	__hip_cuid_c3939e412d74d848,@object ; @__hip_cuid_c3939e412d74d848
	.section	.bss,#alloc,#write
	.globl	__hip_cuid_c3939e412d74d848
__hip_cuid_c3939e412d74d848:
	.byte	0                               ; 0x0
	.size	__hip_cuid_c3939e412d74d848, 1

	.hidden	__ockl_get_group_id
	.hidden	__ockl_get_local_size
	.hidden	__ockl_get_local_id
	.ident	"clang version 22.0.0git (http://10.16.1.181/dcutoolkit/driverruntime/llvm-project.git e27c9e8a4a4fb18afc9739a409c9dae4cc386cf4)"
	.section	".note.GNU-stack"
	.addrsig
	.addrsig_sym __hip_cuid_c3939e412d74d848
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
      - .offset:         104
        .size:           8
        .value_kind:     hidden_hostcall_buffer
      - .offset:         112
        .size:           8
        .value_kind:     hidden_multigrid_sync_arg
      - .offset:         120
        .size:           8
        .value_kind:     hidden_heap_v1
      - .offset:         128
        .size:           8
        .value_kind:     hidden_default_queue
      - .offset:         224
        .size:           8
        .value_kind:     hidden_queue_ptr
    .fp64_status:    0
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 280
    .max_flat_workgroup_size: 256
    .name:           _Z9k_softmaxPKfPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     47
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
      - .offset:         104
        .size:           8
        .value_kind:     hidden_hostcall_buffer
      - .offset:         112
        .size:           8
        .value_kind:     hidden_multigrid_sync_arg
      - .offset:         120
        .size:           8
        .value_kind:     hidden_heap_v1
      - .offset:         128
        .size:           8
        .value_kind:     hidden_default_queue
      - .offset:         224
        .size:           8
        .value_kind:     hidden_queue_ptr
    .uniform_work_group_size: 1
    .uses_dynamic_stack: true
    .vgpr_count:     43
    .vgpr_spill_count: 0
    .wavefront_size: 32
    .workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1100
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
