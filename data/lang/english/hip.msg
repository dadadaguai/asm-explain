# HIP / GCN assembly instruction semantics (English)

hip.s_load = scalar load: load data into SGPR from memory/constant
hip.s_store = scalar store: write SGPR data to memory
hip.s_mov = write SGPR (immediate or register)
hip.s_cselect = SGPR conditional select
hip.s_arith = SGPR integer arithmetic
hip.s_nop = SGPR no-op
hip.s_bitwise = SGPR bitwise operation
hip.s_shift = SGPR shift
hip.s_bcnt = SGPR bit count
hip.s_bitcmp = SGPR bit compare
hip.s_cmp = SGPR compare, sets SCC
hip.s_branch = scalar conditional/unconditional branch
hip.s_saveexec = save and update EXEC mask
hip.s_waitcnt = wait for memory/cache operations
hip.s_endpgm = end kernel
hip.s_pc = program counter operation
hip.s_barrier = barrier synchronization
hip.s_sendmsg = send system message
hip.s_sched = scheduling/delay hint

hip.v_add = VGPR integer add
hip.v_fadd = VGPR floating-point add
hip.v_sub = VGPR integer sub
hip.v_fsub = VGPR floating-point sub
hip.v_mul = VGPR multiply
hip.v_fma = VGPR fused multiply-add (FMA)
hip.v_div = VGPR floating-point divide
hip.v_mov = write VGPR
hip.v_cmp = VGPR compare, produces VCC
hip.v_shift = VGPR shift
hip.v_add_carry = VGPR add/sub with carry/borrow
hip.v_mbcnt = VGPR mask bit count
hip.v_cndmask = VGPR conditional select
hip.v_bitwise = VGPR bitwise operation
hip.v_cvt = VGPR type conversion
hip.v_minmax = VGPR min/max
hip.v_math = VGPR math function
hip.v_dot = VGPR dot product (DOT)
hip.v_pk = VGPR packed half-precision operation
hip.v_simd = VGPR SIMD/lane operation
hip.v_dual = VGPR dual-issue instruction (gfx1100)
hip.v_mfma = VGPR matrix multiply (MFMA)
hip.v_wmma = VGPR wave matrix multiply (WMMA)

hip.global_load = load from global memory
hip.global_store = store to global memory
hip.flat_mem = flat address space memory access
hip.buffer_mem = buffer descriptor memory access
hip.ds_mem = shared memory (LDS) access
hip.atomic = atomic operation
hip.image = image memory operation

hip.directive = HIP directive/metadata {name}
