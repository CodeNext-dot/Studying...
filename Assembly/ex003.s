.text
.globl main

main:
	addi t0, zero, 10
	addi t1, zero, 12
	
	blt t0, t1, maior
	
	li t2, 0
	j fim

maior:
	li t2, 1

fim:
	li a7, 1
	
	mv a0, t2
	ecall

	li a7, 10
	ecall


# terminal

# Interrupt 8 was triggered, stopping emulation
# Emulation finished
#  PC: 0x24
#  a0: 0x1 <- significa que t1 é maior que t0
#  a1: 0x0
#  a2: 0x0
#  a3: 0x0
#  a4: 0x0