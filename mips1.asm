.data
	msg1: .asciiz "\nDigite o comprimento: "
	msg2: .asciiz "\nDigite a largura: "
	msg3: .asciiz "\nDigite a altura: "
	msg4: .asciiz "\nO volume do paralelepípedo é de: "


.text
main:
	li $v0, 4	#Mensagem 1
	la $a0, msg1
	syscall
	
	
	li $v0, 5           #lendo o comprimento
	syscall
	add $t0, $v0, 0
	
	li $v0, 4	#Mensagem 2
	la $a0, msg2
	syscall
	
	li $v0, 5  #Lendo a largura
	syscall
	add $t1, $v0, 0 
	
	li $v0, 4	#Mensagem 3
	la $a0, msg3
	syscall
	
	li $v0, 5           #lendo a altura
	syscall
	add $t2, $v0, 0
	
	mul $t0, $t0, $t1
	mul $t0, $t0, $t2
	
	li $v0, 4	#Mensagem 3
	la $a0, msg4
	syscall
	
	li $v0, 1	#Apresentando
	add $a0, $t0, 0
	syscall
	
	
	