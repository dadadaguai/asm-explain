# HIP / GCN 汇编指令语义（中文）

hip.s_load = 标量加载：从内存/常量区加载数据到 SGPR
hip.s_store = 标量存储：把 SGPR 数据写入内存
hip.s_mov = 写入 SGPR（立即数或寄存器）
hip.s_cselect = SGPR 条件选择
hip.s_arith = SGPR 整数运算
hip.s_nop = SGPR 空操作
hip.s_bitwise = SGPR 按位运算
hip.s_shift = SGPR 移位运算
hip.s_bcnt = SGPR 位计数
hip.s_bitcmp = SGPR 位比较
hip.s_cmp = SGPR 比较，设置 SCC
hip.s_branch = 标量条件/无条件跳转
hip.s_saveexec = 保存并更新执行掩码 EXEC
hip.s_waitcnt = 等待内存访问/缓存操作完成
hip.s_endpgm = 结束内核执行
hip.s_pc = 程序计数器操作
hip.s_barrier = 屏障同步
hip.s_sendmsg = 发送系统消息
hip.s_sched = 调度/延迟提示

hip.v_add = VGPR 整数加法
hip.v_fadd = VGPR 浮点加法
hip.v_sub = VGPR 整数减法
hip.v_fsub = VGPR 浮点减法
hip.v_mul = VGPR 乘法
hip.v_fma = VGPR 融合乘加（FMA）
hip.v_div = VGPR 浮点除法
hip.v_mov = 写入 VGPR
hip.v_cmp = VGPR 比较，产生 VCC
hip.v_shift = VGPR 移位
hip.v_add_carry = VGPR 带进/借位的加减
hip.v_mbcnt = VGPR 掩码位计数
hip.v_cndmask = VGPR 条件选择
hip.v_bitwise = VGPR 按位运算
hip.v_cvt = VGPR 类型转换
hip.v_minmax = VGPR 取最大/最小值
hip.v_math = VGPR 数学函数
hip.v_dot = VGPR 点积（DOT）
hip.v_pk = VGPR 打包半精度运算
hip.v_simd = VGPR SIMD/车道操作
hip.v_dual = VGPR 双发射指令（gfx1100）
hip.v_mfma = VGPR 矩阵乘（MFMA）
hip.v_wmma = VGPR 波前矩阵乘（WMMA）

hip.global_load = 从全局内存加载
hip.global_store = 写入全局内存
hip.flat_mem = 扁平地址空间内存访问
hip.buffer_mem = 缓冲描述符内存访问
hip.ds_mem = 共享内存（LDS）访问
hip.atomic = 原子操作
hip.image = 图像内存操作

hip.directive = HIP 伪指令/元数据 {name}
