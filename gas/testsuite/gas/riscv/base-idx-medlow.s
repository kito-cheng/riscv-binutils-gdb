	# Medlow (lui-based) base+index addressing sequence.
	lui     a1, %hi(sym)
	add     a2, a0, a1, %base_idx_add(sym)
	sh1add  a2, a0, a1, %base_idx_add(sym)
	lbu     a3, %base_idx_lo(sym)(a2)
	sb      a3, %base_idx_lo(sym)(a2)
	.globl sym
	.data
	.type sym, @object
	.size sym, 4
sym:
	.zero 4
