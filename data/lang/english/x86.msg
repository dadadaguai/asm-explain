# x86 instruction and directive semantics (English)

# Data movement
x86.mov = copy {src} to {dst} (MOV)
x86.mov_load = load the value from address {src} into {dst} (MOV)
x86.mov_store = store {src} to address {dst} (MOV)
x86.movzx = zero-extend {src} into {dst} (MOVZX)
x86.movsx = sign-extend {src} into {dst} (MOVSX)
x86.cltq = sign-extend EAX into RAX (CDQE)
x86.cltd = sign-extend EAX into EDX:EAX (CDQ)
x86.cqto = sign-extend RAX into RDX:RAX (CQO)

# Address
x86.lea = compute address expression {src} into {dst} (LEA, no memory access)

# Arithmetic
x86.add = {dst} = {dst} + {src} (ADD)
x86.sub = {dst} = {dst} - {src} (SUB)
x86.imul = {dst} = {dst} * {src} (IMUL)
x86.imul3 = {dst} = {src} * {imm} (IMUL)
x86.neg = {dst} = -{dst} (NEG)
x86.inc = {dst} = {dst} + 1 (INC)
x86.dec = {dst} = {dst} - 1 (DEC)

# Logic
x86.and = {dst} = {dst} & {src} (AND)
x86.or = {dst} = {dst} | {src} (OR)
x86.xor = {dst} = {dst} ^ {src} (XOR)
x86.not = {dst} = ~{dst} (NOT)

# Shifts
x86.sal = {dst} = {dst} << {src} (SAL, arithmetic shift left)
x86.shl = {dst} = {dst} << {src} (SHL, logical shift left)
x86.sar = {dst} = {dst} >> {src} (SAR, arithmetic shift right)
x86.shr = {dst} = {dst} >> {src} (SHR, logical shift right)

# Compare / test
x86.test = bitwise AND of {lhs} and {rhs}, flags only (TEST)
x86.cmp = compare {lhs} with {rhs}, flags only (CMP)

# Control flow
x86.call = call {target} (CALL)
x86.ret = return from function (RET)
x86.jmp = jump to {target} (JMP)
x86.je = jump if equal to {target} (JE)
x86.jne = jump if not equal to {target} (JNE)
x86.jg = jump if signed greater to {target} (JG)
x86.jge = jump if signed greater or equal to {target} (JGE)
x86.jl = jump if signed less to {target} (JL)
x86.jle = jump if signed less or equal to {target} (JLE)
x86.ja = jump if unsigned above to {target} (JA)
x86.jae = jump if unsigned above or equal to {target} (JAE)
x86.jb = jump if unsigned below to {target} (JB)
x86.jbe = jump if unsigned below or equal to {target} (JBE)
x86.js = jump if sign flag set to {target} (JS)
x86.jns = jump if sign flag clear to {target} (JNS)
x86.leave = restore stack frame (LEAVE)
x86.nop = no operation (NOP)
x86.endbr64 = indirect branch tracking marker (ENDBR64, CET)
x86.endbr32 = indirect branch tracking marker (ENDBR32, CET)
x86.syscall = system call, enter kernel (SYSCALL)
x86.sysret = return from system call to user mode (SYSRET)

# cross-line patterns (function prologue / epilogue)
x86.prologue = function prologue: set up stack frame ({src} → {dst})
x86.epilogue = function epilogue: restore stack frame and return

# Stack
x86.push = push {src} onto the stack (PUSH)
x86.pop = pop from the stack into {dst} (POP)

# Division
x86.idiv = signed divide by {src}, quotient/remainder written back (IDIV)
x86.div = unsigned divide by {src}, quotient/remainder written back (DIV)

# Conditional set
x86.sete = set {dst} to 1 if equal, else 0 (SETE)
x86.setne = set {dst} to 1 if not equal, else 0 (SETNE)
x86.setg = set {dst} to 1 if signed greater (SETG)
x86.setge = set {dst} to 1 if signed greater or equal (SETGE)
x86.setl = set {dst} to 1 if signed less (SETL)
x86.setle = set {dst} to 1 if signed less or equal (SETLE)
x86.seta = set {dst} to 1 if unsigned above (SETA)
x86.setae = set {dst} to 1 if unsigned above or equal (SETAE)
x86.setb = set {dst} to 1 if unsigned below (SETB)
x86.setbe = set {dst} to 1 if unsigned below or equal (SETBE)
x86.setc = set {dst} to 1 if carry (CF=1), else 0 (SETC)
x86.setnc = set {dst} to 1 if no carry (CF=0), else 0 (SETNC)
x86.cmov = conditionally copy {src} to {dst} (CMOV)

# SSE / scalar float
x86.movss = copy {src} to {dst} (MOVSS)
x86.movsd = copy {src} to {dst} (MOVSD)
x86.movaps = copy {src} to {dst} (MOVAPS)
x86.movapd = copy {src} to {dst} (MOVAPD)
x86.movd = copy {src} to {dst} (MOVD)
x86.movdqa = copy {src} to {dst} (MOVDQA)
x86.movups = copy {src} to {dst} (MOVUPS)
x86.addss = {dst} = {dst} + {src} (ADDSS)
x86.addsd = {dst} = {dst} + {src} (ADDSD)
x86.subss = {dst} = {dst} - {src} (SUBSS)
x86.subsd = {dst} = {dst} - {src} (SUBSD)
x86.mulss = {dst} = {dst} * {src} (MULSS)
x86.mulsd = {dst} = {dst} * {src} (MULSD)
x86.divss = {dst} = {dst} / {src} (DIVSS)
x86.divsd = {dst} = {dst} / {src} (DIVSD)
x86.cvtss2sd = convert {src} from single to double into {dst} (CVTSS2SD)
x86.cvtsd2ss = convert {src} from double to single into {dst} (CVTSD2SS)
x86.cvtsi2ss = convert {src} from integer to single into {dst} (CVTSI2SS)
x86.cvtsi2sd = convert {src} from integer to double into {dst} (CVTSI2SD)
x86.cvttsd2si = truncate {src} from double to integer into {dst} (CVTTSD2SI)
x86.cvttss2si = truncate {src} from single to integer into {dst} (CVTTSS2SI)
x86.ucomiss = compare {lhs} with {rhs}, flags only (UCOMISS)
x86.ucomisd = compare {lhs} with {rhs}, flags only (UCOMISD)
x86.comisd = compare double {lhs} with {rhs}, flags only (COMISD)
x86.maxsd = {dst} = max({dst}, {src}) (MAXSD)
x86.pxor = {dst} = {dst} ^ {src} (PXOR)
x86.xorps = {dst} = {dst} ^ {src} (XORPS)

# Directives
x86.directive = assembler directive {name}
x86.directive.cfi = call-frame/debug-info directive (CFI), no effect on logic
x86.directive.intel_syntax = switch to Intel syntax (.intel_syntax)
x86.directive.att_syntax = switch to AT&T syntax (.att_syntax)
x86.directive.text = switch to code section (.text)
x86.directive.data = switch to initialized data section (.data)
x86.directive.bss = switch to uninitialized data section, zeroed at runtime (.bss)
x86.directive.globl = declare global symbol {name} so the linker can see it (.globl)
x86.directive.type = declare symbol type (.type)
x86.directive.size = declare symbol size (.size)
x86.directive.section = switch to {section}
x86.directive.string = define a byte sequence ending with a string (.string)
x86.directive.ascii = define a string byte sequence (.ascii, no implicit NUL)
x86.directive.asciz = define a NUL-terminated string (.asciz)
x86.directive.long = define 32-bit integer data (.long)
x86.directive.quad = define 64-bit integer data (.quad)
x86.directive.byte = define 8-bit byte data (.byte)
x86.directive.align = align to a byte boundary (.align)
x86.directive.local = declare local symbol (.local)
x86.directive.comm = declare common storage (.comm)
x86.directive.zero = reserve and zero bytes (.zero)
x86.directive.space = reserve {count} byte(s), initialized to 0 (directive, no machine code)
x86.directive.file = record source file name (.file)
x86.directive.ident = record compiler identification (.ident)
x86.directive.weak = declare weak symbol (.weak)
x86.directive.hidden = declare hidden visibility (.hidden)
x86.directive.set = define symbol alias (.set)
x86.directive.equ = assembler-time constant: {name} = {expr}
x86.directive.equ_len = assembler-time constant: location counter value - {sym} label = string length
