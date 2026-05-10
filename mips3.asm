data
	msg1: .asciiz "\nDigite o primeiro valor: "
	msg2: .asciiz "\nDigite o segundo valor: "
	msg3: .asciiz "\nO resultado da diferença do maior pelo menor é de: "



.text
main:
	li $v0, 4	#Mensagem 1
	la $a0, msg1
	syscall
	
	li $v0, 5           #lendo o primeiro valor
	syscall
	add $t0, $v0, 0
	
	li $v0, 4	#Mensagem 2
	la $a0, msg2
	syscall
	
	li $v0, 5           #lendo o segundo valor
	syscall
	add $t1, $v0, 0
	
	bgt $t0, $t1, maior
	sub $t2, $t1, $t0
	j prosseguimento
	maior:
		sub $t2, $t0, $t1
		
	prosseguimento:
		
	li $v0, 4	#Mensagem 3
	la $a0, msg3
	syscall
	
	li $v0, 1	#Apresentando
	add $a0, $t2, 0
	syscall