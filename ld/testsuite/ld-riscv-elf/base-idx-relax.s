	.text
	.global _start
_start:

.ifdef __medlow__
	lui	a1, %hi(symL)
	add	a2, a0, a1, %base_idx_add(symL)
	sh1add	a2, a0, a1, %base_idx_add(symL)
	lbu	a3, %base_idx_lo(symL)(a2)
	sb	a3, %base_idx_lo(symL)(a2)
.endif

.ifdef __medany__
.L1:	auipc	a1, %pcrel_hi(symL)
	add	a2, a0, a1, %pcrel_base_idx_add(.L1)
	lbu	a3, %pcrel_base_idx_lo(.L1)(a2)
	sb	a3, %pcrel_base_idx_lo(.L1)(a2)
.endif

	.size	_start, .-_start

	.data
	.global symL
symL:
	.dword	0x1111222233334444
