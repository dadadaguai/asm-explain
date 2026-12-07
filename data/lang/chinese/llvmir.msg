# LLVM IR 指令语义（中文）

llvm.alloca = 在栈上分配 {type}，地址存入 {dst}（ALLOCA）
llvm.load = 把 {src} 指向的值加载到 {dst}（LOAD）
llvm.store = 把 {value} 存储到 {ptr} 指向的内存（STORE）

llvm.add = {dst} = {a} + {b}（ADD）
llvm.sub = {dst} = {a} - {b}（SUB）
llvm.mul = {dst} = {a} × {b}（MUL）
llvm.udiv = {dst} = {a} ÷ {b}（UDIV 无符号除法）
llvm.sdiv = {dst} = {a} ÷ {b}（SDIV 有符号除法）
llvm.urem = {dst} = {a} % {b}（UREM 无符号取余）
llvm.srem = {dst} = {a} % {b}（SREM 有符号取余）
llvm.shl = {dst} = {a} << {b}（SHL）
llvm.lshr = {dst} = {a} >> {b}（LSHR 逻辑右移）
llvm.ashr = {dst} = {a} >> {b}（ASHR 算术右移）
llvm.and = {dst} = {a} & {b}（AND）
llvm.or = {dst} = {a} | {b}（OR）
llvm.xor = {dst} = {a} ^ {b}（XOR）

llvm.fadd = {dst} = {a} + {b}（FADD 浮点加法）
llvm.fsub = {dst} = {a} - {b}（FSUB 浮点减法）
llvm.fmul = {dst} = {a} × {b}（FMUL 浮点乘法）
llvm.fdiv = {dst} = {a} ÷ {b}（FDIV 浮点除法）
llvm.frem = {dst} = {a} % {b}（FREM 浮点取余）
llvm.fneg = 对 {src} 取相反数，存入 {dst}（FNEG）

llvm.icmp = 比较 {a} 与 {b}，结果存入 {dst}（ICMP）
llvm.fcmp = 比较 {a} 与 {b}，结果存入 {dst}（FCMP）
llvm.select = 按条件选择 {a} 或 {b}，存入 {dst}（SELECT）

llvm.sext = 把 {src} 符号扩展到 {dst}（SEXT）
llvm.zext = 把 {src} 零扩展到 {dst}（ZEXT）
llvm.trunc = 把 {src} 截断到 {dst}（TRUNC）
llvm.bitcast = 把 {src} 按位重解释到 {dst}（BITCAST）
llvm.fptosi = 把 {src} 浮点转有符号整数，存入 {dst}（FPTOSI）
llvm.fptoui = 把 {src} 浮点转无符号整数，存入 {dst}（FPTOUI）
llvm.sitofp = 把 {src} 有符号整数转浮点，存入 {dst}（SITOFP）
llvm.uitofp = 把 {src} 无符号整数转浮点，存入 {dst}（UITOFP）
llvm.fptrunc = 把 {src} 浮点截断到 {dst}（FPTRUNC）
llvm.fpext = 把 {src} 浮点扩展到 {dst}（FPEXT）
llvm.ptrtoint = 把指针 {src} 转为整数 {dst}（PTRTOINT）
llvm.inttoptr = 把整数 {src} 转为指针 {dst}（INTTOPTR）
llvm.addrspacecast = 把 {src} 的地址空间转换到 {dst}（ADDRSPACECAST）
llvm.freeze = 冻结 {src}，阻止 undef/poison 传播，存入 {dst}（FREEZE）

llvm.gep = 计算 {src} 的元素地址，存入 {dst}（GEP）
llvm.extractvalue = 提取 {src} 的成员，存入 {dst}（EXTRACTVALUE）
llvm.insertvalue = 把 {src} 插入聚合值，存入 {dst}（INSERTVALUE）
llvm.va_arg = 从可变参数列表读取一个参数，存入 {dst}（VA_ARG）
llvm.extractelement = 提取 {src} 的向量元素，存入 {dst}（EXTRACTELEMENT）
llvm.insertelement = 向 {src} 插入向量元素，存入 {dst}（INSERTELEMENT）
llvm.shufflevector = 混洗 {src} 的向量元素，存入 {dst}（SHUFFLEVECTOR）
llvm.phi = 从不同前驱块取值，存入 {dst}（PHI）
llvm.br = 跳转到 {target}（BR）
llvm.brcond = 若 {cond} 成立则跳转到 {then}，否则跳转到 {else}（BR）
llvm.ret = 返回 {value}（RET）
llvm.call = 调用函数 {target}（CALL）
llvm.invoke = 调用函数 {target}（INVOKE，可能抛出异常）
llvm.resume = 恢复异常传播（RESUME）
llvm.landingpad = 捕获异常到 {dst}（LANDINGPAD）
llvm.switch = 按 {cond} 多路跳转（SWITCH）
llvm.unreachable = 不可达代码（UNREACHABLE）
llvm.fence = 内存屏障（FENCE）
llvm.atomicrmw = 原子读-修改-写操作（ATOMICRMW）
llvm.cmpxchg = 原子比较并交换（CMPXCHG）
llvm.clause = LLVM 子句 {name}

llvm.define = 定义函数（define）
llvm.declare = 声明函数（declare）
llvm.global = 定义全局变量（global）
llvm.constant = 定义常量（constant）
llvm.directive.type = 命名类型定义
llvm.directive.comdat = COMDAT 段声明
llvm.directive.source_filename = 源文件名声明
llvm.directive.datalayout = 数据布局声明
llvm.directive.triple = 目标三元组声明
llvm.directive.attributes = 函数属性声明
llvm.directive.metadata = 元数据
