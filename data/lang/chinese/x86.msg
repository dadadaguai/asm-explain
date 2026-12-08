# x86 指令与汇编器指令语义（中文，保留英文助记符作为对照）

# 数据传送
x86.mov = 把{src} 复制到{dst}（MOV）
x86.mov_load = 从地址 {src} 读取值，存入{dst}（MOV，加载）
x86.mov_store = 把{src} 存储到地址 {dst}（MOV，存储）
x86.movzx = 把{src} 零扩展（高位补 0）后复制到{dst}（MOVZX）
x86.movsx = 把{src} 符号扩展（按符号位填充）后复制到{dst}（MOVSX）
x86.cltq = 将 EAX 符号扩展到 RAX（CDQE）
x86.cltd = 将 EAX 符号扩展到 EDX:EAX（CDQ）
x86.cqto = 将 RAX 符号扩展到 RDX:RAX（CQO）

# 地址计算
x86.lea = 计算地址表达式 {src}，结果存入{dst}（LEA，不访问内存）

# 算术
x86.add = {dst} = {dst} + {src}（加法）
x86.sub = {dst} = {dst} - {src}（减法）
x86.imul = {dst} = {dst} × {src}（有符号乘法）
x86.imul3 = {dst} = {src} × {imm}（IMUL）
x86.neg = {dst} = -{dst}（取相反数）
x86.inc = {dst} = {dst} + 1（自增）
x86.dec = {dst} = {dst} - 1（自减）

# 逻辑
x86.and = {dst} = {dst} & {src}（按位与）
x86.or = {dst} = {dst} | {src}（按位或）
x86.xor = {dst} = {dst} ^ {src}（按位异或）
x86.not = {dst} = ~{dst}（按位取反）

# 移位
x86.sal = {dst} = {dst} << {src}（算术左移）
x86.shl = {dst} = {dst} << {src}（逻辑左移）
x86.sar = {dst} = {dst} >> {src}（算术右移，保留符号位）
x86.shr = {dst} = {dst} >> {src}（逻辑右移，高位补 0）

# 比较 / 测试
x86.test = 计算{lhs}与{rhs}的按位与，仅影响标志位（TEST）
x86.cmp = 比较{lhs}与{rhs}（计算{lhs}-{rhs}），仅影响标志位（CMP）

# 控制流
x86.call = 调用函数 {target}（CALL）
x86.ret = 从函数返回（RET）
x86.jmp = 无条件跳转到 {target}（JMP）
x86.je = 相等则跳转（JE，ZF=1）：{target}
x86.jne = 不相等则跳转（JNE，ZF=0）：{target}
x86.jg = 有符号大于则跳转（JG）：{target}
x86.jge = 有符号大于等于则跳转（JGE）：{target}
x86.jl = 有符号小于则跳转（JL）：{target}
x86.jle = 有符号小于等于则跳转（JLE）：{target}
x86.ja = 无符号高于则跳转（JA）：{target}
x86.jae = 无符号高于等于则跳转（JAE）：{target}
x86.jb = 无符号低于则跳转（JB）：{target}
x86.jbe = 无符号低于等于则跳转（JBE）：{target}
x86.js = 符号位为 1（负数）则跳转（JS）：{target}
x86.jns = 符号位为 0（非负）则跳转（JNS）：{target}
x86.leave = 恢复栈帧（LEAVE：RSP 指向 RBP，再弹出 RBP）
x86.nop = 空操作（NOP）
x86.endbr64 = 间接分支追踪标记（ENDBR64，CET）
x86.endbr32 = 间接分支追踪标记（ENDBR32，CET）
x86.syscall = 系统调用，进入内核（SYSCALL）
x86.sysret = 从系统调用返回用户态（SYSRET）

# 跨行模式（函数序言 / 尾声）
x86.prologue = 函数序言：建立栈帧（{src} → {dst}）
x86.epilogue = 函数尾声：恢复栈帧并返回

# 栈
x86.push = 将{src} 压入栈顶（PUSH）
x86.pop = 从栈顶弹出到{dst}（POP）

# 除法
x86.idiv = 用{src}除被除数（EDX:EAX / RDX:RAX），商与余数写回（IDIV）
x86.div = 用{src}除被除数（EDX:EAX / RDX:RAX），商与余数写回（DIV）

# 条件置位
x86.sete = 相等则置 1，否则置 0（SETE）：{dst}
x86.setne = 不相等则置 1，否则置 0（SETNE）：{dst}
x86.setg = 有符号大于则置 1（SETG）：{dst}
x86.setge = 有符号大于等于则置 1（SETGE）：{dst}
x86.setl = 有符号小于则置 1（SETL）：{dst}
x86.setle = 有符号小于等于则置 1（SETLE）：{dst}
x86.seta = 无符号高于则置 1（SETA）：{dst}
x86.setae = 无符号高于等于则置 1（SETAE）：{dst}
x86.setb = 无符号低于则置 1（SETB）：{dst}
x86.setbe = 无符号低于等于则置 1（SETBE）：{dst}
x86.setc = 若进位（CF=1）则把{dst} 置 1，否则置 0（SETC）
x86.setnc = 若无进位（CF=0）则把{dst} 置 1，否则置 0（SETNC）
x86.cmov = 按条件把{src} 复制到{dst}（CMOV 条件移动）

# SSE / 标量浮点
x86.movss = {dst} = {src}（MOVSS 单精度浮点传送）
x86.movsd = {dst} = {src}（MOVSD 双精度浮点传送）
x86.movaps = {dst} = {src}（MOVAPS 对齐 128 位向量传送）
x86.movapd = {dst} = {src}（MOVAPD 对齐双精度向量传送）
x86.movd = {dst} = {src}（MOVD 32 位数据传送）
x86.movdqa = 把{src} 复制到{dst}（MOVDQA 对齐整数向量传送）
x86.movups = 把{src} 复制到{dst}（MOVUPS 未对齐向量传送）
x86.addss = {dst} = {dst} + {src}（单精度浮点加法）
x86.addsd = {dst} = {dst} + {src}（双精度浮点加法）
x86.subss = {dst} = {dst} - {src}（单精度浮点减法）
x86.subsd = {dst} = {dst} - {src}（双精度浮点减法）
x86.mulss = {dst} = {dst} × {src}（单精度浮点乘法）
x86.mulsd = {dst} = {dst} × {src}（双精度浮点乘法）
x86.divss = {dst} = {dst} ÷ {src}（单精度浮点除法）
x86.divsd = {dst} = {dst} ÷ {src}（双精度浮点除法）
x86.cvtss2sd = {dst} = 单精度转双精度({src})（CVTSS2SD）
x86.cvtsd2ss = {dst} = 双精度转单精度({src})（CVTSD2SS）
x86.cvtsi2ss = {dst} = 整数转单精度({src})（CVTSI2SS）
x86.cvtsi2sd = {dst} = 整数转双精度({src})（CVTSI2SD）
x86.cvttsd2si = {dst} = 双精度截断转整数({src})（CVTTSD2SI）
x86.cvttss2si = {dst} = 单精度截断转整数({src})（CVTTSS2SI）
x86.ucomiss = 比较{lhs}与{rhs}（单精度），仅影响标志位（UCOMISS）
x86.ucomisd = 比较{lhs}与{rhs}（双精度），仅影响标志位（UCOMISD）
x86.comisd = 比较双精度{lhs}与{rhs}，仅影响标志位（COMISD）
x86.maxsd = {dst} = max({dst}, {src})（MAXSD）
x86.pxor = {dst} = {dst} ^ {src}（PXOR 按位异或）
x86.xorps = {dst} = {dst} ^ {src}（XORPS 按位异或）

# 汇编器指令
x86.directive = 汇编器指令 {name}
x86.directive.cfi = 调用帧/调试信息指令（CFI），不影响程序逻辑
x86.directive.intel_syntax = 切换到 Intel 语法（.intel_syntax）
x86.directive.att_syntax = 切换到 AT&T 语法（.att_syntax）
x86.directive.text = 切换到代码段（.text）
x86.directive.data = 切换到已初始化数据段（.data）
x86.directive.bss = 切换到未初始化数据段（运行时自动清零）（.bss）
x86.directive.globl = 声明全局符号 {name}，使其对链接器可见（.globl）
x86.directive.type = 声明符号类型（.type）
x86.directive.size = 声明符号大小（.size）
x86.directive.section = 切换到{section}
x86.directive.string = 定义字符串字节序列（.string）
x86.directive.ascii = 定义字符串字节序列（.ascii，不自动补 NUL）
x86.directive.asciz = 定义以 NUL 结尾的字符串（.asciz）
x86.directive.long = 定义 32 位整数数据（.long）
x86.directive.quad = 定义 64 位整数数据（.quad）
x86.directive.byte = 定义 8 位字节数据（.byte）
x86.directive.align = 对齐到指定字节边界（.align）
x86.directive.local = 声明局部符号（.local）
x86.directive.comm = 声明公共存储区（.comm）
x86.directive.zero = 预留并清零指定字节（.zero）
x86.directive.space = 预留 {count} 字节空间，初始化为 0（伪指令，不生成机器码）
x86.directive.file = 记录源文件名（.file）
x86.directive.ident = 记录编译器版本标识（.ident）
x86.directive.weak = 声明弱符号（.weak）
x86.directive.hidden = 声明符号隐藏可见性（.hidden）
x86.directive.set = 定义符号别名（.set）
x86.directive.equ = 汇编期常量：{name} = {expr}
x86.directive.equ_len = 汇编期常量：当前地址计数器的值 - {sym} 标号值 = 字符串长度
