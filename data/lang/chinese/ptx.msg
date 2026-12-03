# PTX 指令与指令语义（中文，保留英文助记符作为对照）

# 数据访问与传送
ptx.ld = 把{src} 加载到{dst}（LD）
ptx.st = 把{src} 存储到{dst}（ST）
ptx.mov = 把{src} 复制到{dst}（MOV）
ptx.cvt = 把{src} 类型转换后存入{dst}（CVT）

# 算术
ptx.add = {dst} = {a} + {b}（ADD）
ptx.sub = {dst} = {a} - {b}（SUB）
ptx.mul = {dst} = {a} × {b}（MUL）
ptx.div = {dst} = {a} ÷ {b}（DIV）
ptx.mad = {dst} = {a} × {b} + {c}（MAD 乘加）
ptx.fma = {dst} = {a} × {b} + {c}（FMA 融合乘加）
ptx.neg = {dst} = -{src}（NEG）
ptx.abs = {dst} = |{src}|（ABS）
ptx.min = {dst} = min({a}, {b})（MIN）
ptx.max = {dst} = max({a}, {b})（MAX）

# 逻辑与移位
ptx.and = {dst} = {a} & {b}（AND）
ptx.or = {dst} = {a} | {b}（OR）
ptx.xor = {dst} = {a} ^ {b}（XOR）
ptx.not = {dst} = ~{src}（NOT）
ptx.shl = {dst} = {a} << {b}（SHL）
ptx.shr = {dst} = {a} >> {b}（SHR）

# 比较与谓词
ptx.setp = 比较{a}与{b}，把结果布尔值存入{dst}（SETP）

# 控制流
ptx.bra = 跳转到{target}（BRA）
ptx.call = 调用函数{target}（CALL）
ptx.ret = 从函数返回（RET）
ptx.exit = 退出线程（EXIT）

# 指令
ptx.directive = PTX 指令 {name}
ptx.directive.version = PTX 版本声明（.version）
ptx.directive.target = 目标架构声明（.target）
ptx.directive.address_size = 地址宽度声明（.address_size）
ptx.directive.entry = 定义内核入口（.entry）
ptx.directive.func = 定义函数（.func）
ptx.directive.param = 声明参数（.param）
ptx.directive.local = 声明局部变量（.local）
ptx.directive.global = 声明全局变量（.global）
