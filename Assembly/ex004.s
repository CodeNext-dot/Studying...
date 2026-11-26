.text
.globl main

main:
	addi t0, zero, 10
loop:
	li a7, 1
	mv a0, t0
	ecall
	
	li a7, 11
	li a0, 10
	ecall

	addi t0, t0, -1
	
	bgt t0, zero, loop

fim:
	li a7, 10
	ecall


# conta de 10 a 0