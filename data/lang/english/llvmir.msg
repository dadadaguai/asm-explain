# LLVM IR instruction semantics (English)

llvm.alloca = allocate {type} on the stack into {dst} (ALLOCA)
llvm.load = load the value pointed to by {src} into {dst} (LOAD)
llvm.store = store {value} to the memory pointed to by {ptr} (STORE)

llvm.add = {dst} = {a} + {b} (ADD)
llvm.sub = {dst} = {a} - {b} (SUB)
llvm.mul = {dst} = {a} * {b} (MUL)
llvm.udiv = {dst} = {a} / {b} (UDIV unsigned)
llvm.sdiv = {dst} = {a} / {b} (SDIV signed)
llvm.urem = {dst} = {a} % {b} (UREM unsigned)
llvm.srem = {dst} = {a} % {b} (SREM signed)
llvm.shl = {dst} = {a} << {b} (SHL)
llvm.lshr = {dst} = {a} >> {b} (LSHR logical)
llvm.ashr = {dst} = {a} >> {b} (ASHR arithmetic)
llvm.and = {dst} = {a} & {b} (AND)
llvm.or = {dst} = {a} | {b} (OR)
llvm.xor = {dst} = {a} ^ {b} (XOR)

llvm.fadd = {dst} = {a} + {b} (FADD)
llvm.fsub = {dst} = {a} - {b} (FSUB)
llvm.fmul = {dst} = {a} * {b} (FMUL)
llvm.fdiv = {dst} = {a} / {b} (FDIV)
llvm.frem = {dst} = {a} % {b} (FREM)
llvm.fneg = negate {src} into {dst} (FNEG)

llvm.icmp = compare {a} with {b}, store result into {dst} (ICMP)
llvm.fcmp = compare {a} with {b}, store result into {dst} (FCMP)
llvm.select = conditionally select {a} or {b} into {dst} (SELECT)

llvm.sext = sign-extend {src} to {dst} (SEXT)
llvm.zext = zero-extend {src} to {dst} (ZEXT)
llvm.trunc = truncate {src} to {dst} (TRUNC)
llvm.bitcast = bitcast {src} to {dst} (BITCAST)
llvm.fptosi = convert {src} from float to signed integer into {dst} (FPTOSI)
llvm.fptoui = convert {src} from float to unsigned integer into {dst} (FPTOUI)
llvm.sitofp = convert {src} from signed integer to float into {dst} (SITOFP)
llvm.uitofp = convert {src} from unsigned integer to float into {dst} (UITOFP)
llvm.fptrunc = truncate {src} to {dst} (FPTRUNC)
llvm.fpext = extend {src} to {dst} (FPEXT)
llvm.ptrtoint = convert pointer {src} to integer {dst} (PTRTOINT)
llvm.inttoptr = convert integer {src} to pointer {dst} (INTTOPTR)
llvm.addrspacecast = cast {src} to another address space {dst} (ADDRSPACECAST)
llvm.freeze = freeze {src} into {dst} (FREEZE)

llvm.gep = compute element address of {src} into {dst} (GEP)
llvm.extractvalue = extract member of {src} into {dst} (EXTRACTVALUE)
llvm.insertvalue = insert {src} into aggregate into {dst} (INSERTVALUE)
llvm.va_arg = read a varargs argument into {dst} (VA_ARG)
llvm.extractelement = extract vector element of {src} into {dst} (EXTRACTELEMENT)
llvm.insertelement = insert element into {src} into {dst} (INSERTELEMENT)
llvm.shufflevector = shuffle vector elements of {src} into {dst} (SHUFFLEVECTOR)
llvm.phi = select value from predecessor blocks into {dst} (PHI)
llvm.br = branch to {target} (BR)
llvm.brcond = if {cond} branch to {then}, else to {else} (BR)
llvm.ret = return {value} (RET)
llvm.call = call {target} (CALL)
llvm.invoke = call {target} (INVOKE, may throw)
llvm.resume = resume exception unwinding (RESUME)
llvm.landingpad = catch exception into {dst} (LANDINGPAD)
llvm.switch = multiway branch on {cond} (SWITCH)
llvm.unreachable = unreachable code (UNREACHABLE)
llvm.fence = memory fence (FENCE)
llvm.atomicrmw = atomic read-modify-write (ATOMICRMW)
llvm.cmpxchg = atomic compare-and-swap (CMPXCHG)
llvm.clause = LLVM clause {name}

llvm.define = define function (define)
llvm.declare = declare function (declare)
llvm.global = define global variable (global)
llvm.constant = define constant (constant)
llvm.directive.type = named type definition
llvm.directive.comdat = COMDAT section declaration
llvm.directive.source_filename = source file name
llvm.directive.datalayout = data layout declaration
llvm.directive.triple = target triple declaration
llvm.directive.attributes = function attributes
llvm.directive.metadata = metadata
