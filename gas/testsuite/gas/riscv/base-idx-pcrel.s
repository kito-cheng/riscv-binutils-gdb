	# Medany (PC-relative) base+index addressing sequence.
.L1:	auipc   a1, %pcrel_hi(sym)
	add     a2, a0, a1, %pcrel_base_idx_add(.L1)
	lbu     a3, %pcrel_base_idx_lo(.L1)(a2)
	sb      a3, %pcrel_base_idx_lo(.L1)(a2)
	.globl sym
	.data
	.type sym, @object
	.size sym, 4
sym:
	.zero 4
