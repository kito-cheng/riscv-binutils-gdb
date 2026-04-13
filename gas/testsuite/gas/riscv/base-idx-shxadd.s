.option arch, +a
    # Don't allow base_idx_add in amoadd.
        amoadd.w x8,x9,%base_idx_add(sym)(x10)
        # Do require base_idx_add in 4-operand add.
        sh1add            a0,a0,a5,0
        sh1add.uw        a0,a0,a5,0
        sh2add           a0,a0,a5,0
        sh2add.uw        a0,a0,a5,0
        sh3add            a0,a0,a5,0
        sh3add.uw        a0,a0,a5,0
        add.uw      a0,a0,a5,0
        .globl        sym
        .section        .tbss,"awT",@nobits
        .align        2
        .type        sym, @object
        .size        sym, 4
sym:
        .zero        4
