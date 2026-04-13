    # Don't allow regrel_add in amoadd.
.option arch, +a
        amoadd.w x8,x9,%regrel_add(sym)(x10)
        # Do require regrel_add in 4-operand add.
        add a5,a5,a0,0
        .globl        sym
        .section        .tbss,"awT",@nobits
        .align        2
        .type        sym, @object
        .size        sym, 4
sym:
        .zero        4
