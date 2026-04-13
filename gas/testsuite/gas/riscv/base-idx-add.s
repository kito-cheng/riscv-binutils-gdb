    # Don't allow base_idx_add in amoadd.
.option arch, +a
        amoadd.w x8,x9,%base_idx_add(sym)(x10)
        # Do require base_idx_add in 4-operand add.
        add a5,a5,a0,0
        .globl        sym
        .section        .tbss,"awT",@nobits
        .align        2
        .type        sym, @object
        .size        sym, 4
sym:
        .zero        4
