.text
.globl main

main:
	addi t0, zero, 10 # adiciona o valor 10 em t0
	addi t1, zero, 20 # adiciona o valor 20 em t1
	
	add t2, t1, t0 # soma t0 + t1 em t2
	
	li a7, 1 # solicita a impressão de um inteiro(1)
	
	mv a0, t2 # move o valor temporario de t2 para a0
	ecall # solicita a execução de um serviço armazenado em a7
	
	li a7, 10 # solicita encerrar o terminal(10)
	ecall # solicita a execução de um serviço armazenado em a7
	
	

# valores mostrados no terminal:

#Interrupt 8 was triggered, stopping emulation
#Emulation finished
# PC: 0x18
# a0: 0x1E <- valor em decimal: 1E == 30
# a1: 0x0
# a2: 0x0
# a3: 0x0
# a4: 0x0