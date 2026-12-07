#include "asm_explain/hip/instruction.h"

namespace asm_explain::hip {

#define E(mnemonic, id) {mnemonic, id}

struct Entry {
    std::string_view mnemonic;
    std::string_view id;
};

constexpr Entry kTable[] = {
    E("s_load_dword", "hip.s_load"), E("s_load_dwordx2", "hip.s_load"),
    E("s_load_dwordx4", "hip.s_load"), E("s_load_dwordx8", "hip.s_load"),
    E("s_load_dwordx16", "hip.s_load"), E("s_buffer_load_dword", "hip.s_load"),
    E("s_buffer_load_dwordx2", "hip.s_load"), E("s_buffer_load_dwordx4", "hip.s_load"),
    E("s_buffer_load_dwordx8", "hip.s_load"),
    E("s_store_dword", "hip.s_store"), E("s_store_dwordx2", "hip.s_store"),
    E("s_store_dwordx4", "hip.s_store"), E("s_buffer_store_dword", "hip.s_store"),
    E("s_buffer_store_dwordx2", "hip.s_store"), E("s_buffer_store_dwordx4", "hip.s_store"),
    E("s_mov_b32", "hip.s_mov"), E("s_mov_b64", "hip.s_mov"),
    E("s_movk_i32", "hip.s_mov"),
    E("s_cselect_b32", "hip.s_cselect"), E("s_cselect_b64", "hip.s_cselect"),
    E("s_add_i32", "hip.s_arith"), E("s_add_u32", "hip.s_arith"),
    E("s_sub_i32", "hip.s_arith"), E("s_sub_u32", "hip.s_arith"),
    E("s_mul_i32", "hip.s_arith"), E("s_addc_u32", "hip.s_arith"),
    E("s_subb_u32", "hip.s_arith"),
    E("s_and_b32", "hip.s_bitwise"), E("s_and_b64", "hip.s_bitwise"),
    E("s_or_b32", "hip.s_bitwise"), E("s_or_b64", "hip.s_bitwise"),
    E("s_xor_b32", "hip.s_bitwise"), E("s_xor_b64", "hip.s_bitwise"),
    E("s_not_b32", "hip.s_bitwise"), E("s_not_b64", "hip.s_bitwise"),
    E("s_andn2_b32", "hip.s_bitwise"), E("s_orn2_b32", "hip.s_bitwise"),
    E("s_nand_b32", "hip.s_bitwise"), E("s_nor_b32", "hip.s_bitwise"),
    E("s_xnor_b32", "hip.s_bitwise"),
    E("s_lshl_b32", "hip.s_shift"), E("s_lshr_b32", "hip.s_shift"),
    E("s_ashr_i32", "hip.s_shift"), E("s_lshl_b64", "hip.s_shift"),
    E("s_lshr_b64", "hip.s_shift"), E("s_ashr_i64", "hip.s_shift"),
    E("s_bcnt1_i32_b64", "hip.s_bcnt"), E("s_bitcmp0_b32", "hip.s_bitcmp"),
    E("s_cmp_eq_i32", "hip.s_cmp"), E("s_cmp_lg_i32", "hip.s_cmp"),
    E("s_cmp_gt_i32", "hip.s_cmp"), E("s_cmp_ge_i32", "hip.s_cmp"),
    E("s_cmp_lt_i32", "hip.s_cmp"), E("s_cmp_le_i32", "hip.s_cmp"),
    E("s_cmp_eq_u32", "hip.s_cmp"), E("s_cmp_lg_u32", "hip.s_cmp"),
    E("s_cmp_gt_u32", "hip.s_cmp"), E("s_cmp_ge_u32", "hip.s_cmp"),
    E("s_cmp_lt_u32", "hip.s_cmp"), E("s_cmp_le_u32", "hip.s_cmp"),
    E("s_cmp_eq_u64", "hip.s_cmp"), E("s_cmp_lg_u64", "hip.s_cmp"),
    E("s_branch", "hip.s_branch"), E("s_cbranch_scc0", "hip.s_branch"),
    E("s_cbranch_scc1", "hip.s_branch"), E("s_cbranch_vccz", "hip.s_branch"),
    E("s_cbranch_vccnz", "hip.s_branch"), E("s_cbranch_execz", "hip.s_branch"),
    E("s_cbranch_execnz", "hip.s_branch"),
    E("s_and_saveexec_b64", "hip.s_saveexec"), E("s_or_saveexec_b64", "hip.s_saveexec"),
    E("s_xor_saveexec_b64", "hip.s_saveexec"),
    E("s_waitcnt", "hip.s_waitcnt"), E("s_waitcnt_vbcnt", "hip.s_waitcnt"),
    E("s_endpgm", "hip.s_endpgm"),
    E("s_getpc_b64", "hip.s_pc"), E("s_swappc_b64", "hip.s_pc"),
    E("s_barrier", "hip.s_barrier"),
    E("v_add_u32", "hip.v_add"), E("v_add_i32", "hip.v_add"),
    E("v_add_f32", "hip.v_fadd"),
    E("v_sub_u32", "hip.v_sub"), E("v_sub_i32", "hip.v_sub"),
    E("v_subrev_u32", "hip.v_sub"), E("v_subrev_i32", "hip.v_sub"),
    E("v_sub_f32", "hip.v_fsub"), E("v_subrev_f32", "hip.v_fsub"),
    E("v_mul_f32", "hip.v_mul"), E("v_mul_lo_u32", "hip.v_mul"),
    E("v_mul_hi_u32", "hip.v_mul"), E("v_mul_hi_i32", "hip.v_mul"),
    E("v_mul_i32_i24", "hip.v_mul"), E("v_mul_u32_u24", "hip.v_mul"),
    E("v_fma_f32", "hip.v_fma"), E("v_fma_f64", "hip.v_fma"),
    E("v_mad_f32", "hip.v_fma"), E("v_mad_u32_u24", "hip.v_fma"),
    E("v_mad_i32_i24", "hip.v_fma"), E("v_fmac_f32", "hip.v_fma"),
    E("v_div_scale_f32", "hip.v_div"), E("v_div_fixup_f32", "hip.v_div"),
    E("v_div_fmas_f32", "hip.v_div"),
    E("v_mov_b32", "hip.v_mov"), E("v_mov_b64", "hip.v_mov"),
    E("v_cmp_eq_i32", "hip.v_cmp"), E("v_cmp_lg_i32", "hip.v_cmp"),
    E("v_cmp_gt_i32", "hip.v_cmp"), E("v_cmp_ge_i32", "hip.v_cmp"),
    E("v_cmp_lt_i32", "hip.v_cmp"), E("v_cmp_le_i32", "hip.v_cmp"),
    E("v_cmp_ne_i32", "hip.v_cmp"), E("v_cmp_eq_u32", "hip.v_cmp"),
    E("v_cmp_lg_u32", "hip.v_cmp"), E("v_cmp_gt_u32", "hip.v_cmp"),
    E("v_cmp_ge_u32", "hip.v_cmp"), E("v_cmp_lt_u32", "hip.v_cmp"),
    E("v_cmp_le_u32", "hip.v_cmp"), E("v_cmp_ne_u32", "hip.v_cmp"),
    E("v_cmp_f_u32", "hip.v_cmp"), E("v_cmp_lt_f32", "hip.v_cmp"),
    E("v_cmp_eq_f32", "hip.v_cmp"), E("v_cmp_lg_f32", "hip.v_cmp"),
    E("v_cmp_gt_f32", "hip.v_cmp"), E("v_cmp_ge_f32", "hip.v_cmp"),
    E("v_cmp_leq_f32", "hip.v_cmp"), E("v_cmp_neq_f32", "hip.v_cmp"),
    E("v_cmp_o_f32", "hip.v_cmp"), E("v_cmp_u_f32", "hip.v_cmp"),
    E("v_cmp_class_f32", "hip.v_cmp"),
    E("v_lshlrev_b32", "hip.v_shift"), E("v_lshlrev_b64", "hip.v_shift"),
    E("v_lshrrev_b32", "hip.v_shift"), E("v_lshrrev_b64", "hip.v_shift"),
    E("v_ashrrev_i32", "hip.v_shift"), E("v_ashrrev_i64", "hip.v_shift"),
    E("v_add_co_u32", "hip.v_add_carry"), E("v_addc_co_u32", "hip.v_add_carry"),
    E("v_sub_co_u32", "hip.v_add_carry"), E("v_subb_co_u32", "hip.v_add_carry"),
    E("v_subrev_co_u32", "hip.v_add_carry"), E("v_subbrev_co_u32", "hip.v_add_carry"),
    E("v_mbcnt_hi_u32_b32", "hip.v_mbcnt"), E("v_mbcnt_lo_u32_b32", "hip.v_mbcnt"),
    E("v_cndmask_b32", "hip.v_cndmask"),
    E("v_and_b32", "hip.v_bitwise"), E("v_or_b32", "hip.v_bitwise"),
    E("v_xor_b32", "hip.v_bitwise"), E("v_not_b32", "hip.v_bitwise"),
    E("v_and_or_b32", "hip.v_bitwise"), E("v_xnor_b32", "hip.v_bitwise"),
    E("v_lshl_or_b32", "hip.v_bitwise"),
    E("v_cvt_f32_i32", "hip.v_cvt"), E("v_cvt_f32_u32", "hip.v_cvt"),
    E("v_cvt_i32_f32", "hip.v_cvt"), E("v_cvt_u32_f32", "hip.v_cvt"),
    E("v_cvt_f64_f32", "hip.v_cvt"), E("v_cvt_f32_f64", "hip.v_cvt"),
    E("v_cvt_f16_f32", "hip.v_cvt"), E("v_cvt_f32_f16", "hip.v_cvt"),
    E("v_max_f32", "hip.v_minmax"), E("v_min_f32", "hip.v_minmax"),
    E("v_max_f64", "hip.v_minmax"), E("v_min_f64", "hip.v_minmax"),
    E("v_max_i32", "hip.v_minmax"), E("v_min_i32", "hip.v_minmax"),
    E("v_max_u32", "hip.v_minmax"), E("v_min_u32", "hip.v_minmax"),
    E("v_med3_f32", "hip.v_minmax"), E("v_med3_i32", "hip.v_minmax"),
    E("v_med3_u32", "hip.v_minmax"),
    E("v_rcp_f32", "hip.v_math"), E("v_sqrt_f32", "hip.v_math"),
    E("v_rsq_f32", "hip.v_math"), E("v_log_f32", "hip.v_math"),
    E("v_exp_f32", "hip.v_math"), E("v_sin_f32", "hip.v_math"),
    E("v_cos_f32", "hip.v_math"), E("v_floor_f32", "hip.v_math"),
    E("v_ceil_f32", "hip.v_math"), E("v_trunc_f32", "hip.v_math"),
    E("v_fract_f32", "hip.v_math"),
    E("global_load_dword", "hip.global_load"),
    E("global_load_dwordx2", "hip.global_load"),
    E("global_load_dwordx3", "hip.global_load"),
    E("global_load_dwordx4", "hip.global_load"),
    E("global_load_ubyte", "hip.global_load"),
    E("global_load_sbyte", "hip.global_load"),
    E("global_load_ushort", "hip.global_load"),
    E("global_load_sshort", "hip.global_load"),
    E("global_load_b32", "hip.global_load"), E("global_load_b64", "hip.global_load"),
    E("global_store_dword", "hip.global_store"),
    E("global_store_dwordx2", "hip.global_store"),
    E("global_store_dwordx3", "hip.global_store"),
    E("global_store_dwordx4", "hip.global_store"),
    E("global_store_byte", "hip.global_store"),
    E("global_store_short", "hip.global_store"),
    E("global_store_b32", "hip.global_store"), E("global_store_b64", "hip.global_store"),
    E("flat_load_dword", "hip.flat_mem"), E("flat_load_dwordx2", "hip.flat_mem"),
    E("flat_load_dwordx4", "hip.flat_mem"), E("flat_store_dword", "hip.flat_mem"),
    E("flat_store_dwordx2", "hip.flat_mem"), E("flat_store_dwordx4", "hip.flat_mem"),
    E("buffer_load_dword", "hip.buffer_mem"), E("buffer_load_dwordx2", "hip.buffer_mem"),
    E("buffer_load_dwordx4", "hip.buffer_mem"), E("buffer_store_dword", "hip.buffer_mem"),
    E("buffer_store_dwordx2", "hip.buffer_mem"), E("buffer_store_dwordx4", "hip.buffer_mem"),
    E("buffer_load_ubyte", "hip.buffer_mem"), E("buffer_load_sbyte", "hip.buffer_mem"),
    E("buffer_load_ushort", "hip.buffer_mem"), E("buffer_load_sshort", "hip.buffer_mem"),
    E("buffer_load_format_xyzw", "hip.buffer_mem"),
    E("buffer_store_byte", "hip.buffer_mem"), E("buffer_store_short", "hip.buffer_mem"),
    E("buffer_store_format_xyzw", "hip.buffer_mem"),
    E("ds_read_b32", "hip.ds_mem"), E("ds_read_b64", "hip.ds_mem"),
    E("ds_read2_b32", "hip.ds_mem"), E("ds_read2_b64", "hip.ds_mem"),
    E("ds_read2st64_b32", "hip.ds_mem"),
    E("ds_write_b32", "hip.ds_mem"), E("ds_write_b64", "hip.ds_mem"),
    E("ds_write2_b32", "hip.ds_mem"), E("ds_write2_b64", "hip.ds_mem"),
    E("ds_swizzle_b32", "hip.ds_mem"),
    E("atomic_add", "hip.atomic"), E("atomic_sub", "hip.atomic"),
    E("atomic_min", "hip.atomic"), E("atomic_max", "hip.atomic"),
    E("atomic_and", "hip.atomic"), E("atomic_or", "hip.atomic"),
    E("atomic_xor", "hip.atomic"), E("atomic_inc", "hip.atomic"),
    E("atomic_dec", "hip.atomic"), E("atomic_cmpswap", "hip.atomic"),
    E("atomic_cas", "hip.atomic"),
    E("global_atomic_add", "hip.atomic"), E("global_atomic_sub", "hip.atomic"),
    E("global_atomic_min", "hip.atomic"), E("global_atomic_max", "hip.atomic"),
    E("global_atomic_and", "hip.atomic"), E("global_atomic_or", "hip.atomic"),
    E("global_atomic_xor", "hip.atomic"), E("global_atomic_cmpswap", "hip.atomic"),
    E("flat_atomic_add", "hip.atomic"), E("flat_atomic_sub", "hip.atomic"),
    E("flat_atomic_min", "hip.atomic"), E("flat_atomic_max", "hip.atomic"),
    E("flat_atomic_and", "hip.atomic"), E("flat_atomic_or", "hip.atomic"),
    E("flat_atomic_xor", "hip.atomic"), E("flat_atomic_cmpswap", "hip.atomic"),
    E("ds_add_rtn_u32", "hip.atomic"), E("ds_sub_rtn_u32", "hip.atomic"),
    E("ds_min_rtn_u32", "hip.atomic"), E("ds_max_rtn_u32", "hip.atomic"),
    E("ds_and_rtn_b32", "hip.atomic"), E("ds_or_rtn_b32", "hip.atomic"),
    E("ds_xor_rtn_b32", "hip.atomic"), E("ds_cmpst_rtn_b32", "hip.atomic"),
    E("buffer_atomic_add", "hip.atomic"), E("buffer_atomic_sub", "hip.atomic"),
    E("buffer_atomic_cmpswap", "hip.atomic"),
    E("ds_add_u32", "hip.atomic"), E("ds_sub_u32", "hip.atomic"),
    E("ds_min_u32", "hip.atomic"), E("ds_max_u32", "hip.atomic"),
    E("ds_and_b32", "hip.atomic"), E("ds_or_b32", "hip.atomic"),
    E("ds_xor_b32", "hip.atomic"),
    E("global_atomic_add_f32", "hip.atomic"),
    E("global_atomic_smax", "hip.atomic"), E("global_atomic_smin", "hip.atomic"),
    E("global_atomic_swap", "hip.atomic"),
    E("s_min_i32", "hip.s_arith"), E("s_mul_hi_i32", "hip.s_arith"),
    E("s_nop", "hip.s_nop"),
    E("v_alignbit_b32", "hip.v_bitwise"), E("v_bfe_u32", "hip.v_bitwise"),
    E("v_bfi_b32", "hip.v_bitwise"),
    E("v_cvt_f32_ubyte0", "hip.v_cvt"), E("v_cvt_pkrtz_f16_f32", "hip.v_cvt"),
    E("v_frexp_exp_i32_f32", "hip.v_math"), E("v_frexp_mant_f32", "hip.v_math"),
    E("v_dot2_f32_f16", "hip.v_dot"), E("v_dot4_i32_i8", "hip.v_dot"),
    E("v_pk_add_f16", "hip.v_pk"),
    E("v_mfma_f32_16x16x16f16", "hip.v_mfma"),
    E("v_mfma_f32_16x16x4f32", "hip.v_mfma"),
    E("v_mfma_f32_32x32x4f32", "hip.v_mfma"),
    E("v_mfma_f32_32x32x8f16", "hip.v_mfma"),
    E("v_mfma_f64_16x16x4f64", "hip.v_mfma"),
    E("v_mfma_i32_16x16x16i8", "hip.v_mfma"),
    E("image_load", "hip.image"), E("image_store", "hip.image"),
    E("image_sample", "hip.image"), E("image_gather4", "hip.image"),
    E("image_sample_lz", "hip.image"), E("image_sample_c_d", "hip.image"),
    E("image_sample_c_b", "hip.image"), E("image_get_lod", "hip.image"),
    E("image_get_resinfo", "hip.image"), E("image_load_mip", "hip.image"),
    E("image_store_mip", "hip.image"),
    E("s_load_b32", "hip.s_load"), E("s_load_b64", "hip.s_load"),
    E("s_load_b128", "hip.s_load"),
    E("s_sendmsg", "hip.s_sendmsg"),
    E("s_clause", "hip.s_sched"), E("s_delay_alu", "hip.s_sched"),
    E("v_add_co_ci_u32", "hip.v_add_carry"),
    E("v_dual_mov_b32", "hip.v_mov"),
    E("v_cmpx_gt_i32", "hip.v_cmp"), E("v_cmpx_lt_i32", "hip.v_cmp"),
    E("v_cmpx_eq_i32", "hip.v_cmp"), E("v_cmpx_ne_i32", "hip.v_cmp"),
    E("v_cmpx_ge_i32", "hip.v_cmp"), E("v_cmpx_le_i32", "hip.v_cmp"),
    E("v_cmpx_eq_u32", "hip.v_cmp"), E("v_cmpx_gt_u32", "hip.v_cmp"),
    E("v_cmpx_lt_u32", "hip.v_cmp"), E("v_cmpx_lg_u32", "hip.v_cmp"),
    E("v_cmpx_f_u32", "hip.v_cmp"), E("v_cmpx_gt_f32", "hip.v_cmp"),
    E("v_cmpx_lt_f32", "hip.v_cmp"), E("v_cmpx_eq_f32", "hip.v_cmp"),
    E("v_cmpx_neq_f32", "hip.v_cmp"),
    E("v_mad_u64_u32", "hip.v_fma"),
    E("v_wmma_f32_16x16x16_f16", "hip.v_wmma"),
    E("v_wmma_f32_16x16x16_bf16", "hip.v_wmma"),
    E("v_wmma_i32_16x16x16_iu8", "hip.v_wmma"),
    E("v_wmma_f16_16x16x16_f16", "hip.v_wmma"),
};

#undef E

std::string_view stripEncoding(std::string_view mnemonic) {
    if (mnemonic.size() > 4) {
        const auto tail = mnemonic.substr(mnemonic.size() - 4);
        if (tail == "_e32" || tail == "_e64") {
            mnemonic.remove_suffix(4);
        }
    }
    return mnemonic;
}

std::string_view instructionSemanticId(std::string_view baseMnemonic) {
    for (const auto& e : kTable) {
        if (e.mnemonic == baseMnemonic) {
            return e.id;
        }
    }
    return {};
}

std::vector<std::string_view> allHipSemanticIds() {
    std::vector<std::string_view> ids;
    auto add = [&](std::string_view id) {
        for (const auto existing : ids) {
            if (existing == id) {
                return;
            }
        }
        ids.push_back(id);
    };
    for (const auto& e : kTable) {
        add(e.id);
    }
    add("hip.directive");
    return ids;
}

}  // namespace asm_explain::hip
