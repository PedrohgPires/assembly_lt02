data
	msg1: .asciiz "\nDigite o primeiro valor: "
	msg2: .asciiz "\nDigite o segundo valor: "
	msg3: .asciiz "\nA somatoria é de: "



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
	
	bge $t0, $t1, maior
	j maior2
	maior:
		add $s1, $t0, 0 #maior
		add $s2, $t1, 0 #menor
		j prosseguimento1
	maior2: 
		add $s1, $t1, 0 #maior
		add $s2, $t0, 0 #menor
		j prosseguimento1
	prosseguimento1:
		add $s3, $s2, 0 #contador é igual ao menor
		j prosseguimento
	prosseguimento:
		
		add $s3, $s3, 1 #acrescenta 1 ao contador
		bgt $s3, $s1, fim #se contador > maior, encerra
		
		rem $t1, $s3, 2  # $t1 = $s3 % 2
		beq $t1, $zero, prosseguimento# Se o resto for 0, volta
		add $s5, $s5, $s3
		j prosseguimento
		
		
		
		
		
		
	fim:
		li $v0, 4	#Mensagem 3
		la $a0, msg3
		syscall
	
		li $v0, 1	#Apresentando
		add $a0, $s5, 0
		syscall