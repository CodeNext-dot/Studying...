.text
.globl main

main:
	addi t0, zero, 25
	addi t1, zero, 20
	
	add t2, t0, t1
	sub t3, t0, t1 # subtrair valores
	
	add t4, t2, t3
	
	li a7, 1
	mv a0, t2
	mv a1, t3
	mv a2, t4
	ecall
	
	li a7, 10
	ecall

# valores mostrados no terminal:

# Interrupt 8 was triggered, stopping emulation
# Emulation finished
#  PC: 0x28
#  a0: 0x2D 
#  a1: 0x5
#  a2: 0x32
#  a3: 0x0
#  a4: 0x0