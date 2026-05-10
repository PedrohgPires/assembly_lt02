data
	msg1: .asciiz "\nDigite um valor: "
	msg2: .asciiz "\nO maior valor é: "
	msg3: .asciiz "\nO menor valor é: "
	msg4: .asciiz "\nO valor é negativo. "



.text
main:
     laço:
	add $s5, $s5, 1 #contador
	
	li $v0, 4	#Mensagem 1
	la $a0, msg1
	syscall
	
	li $v0, 5           #lendo o valor
	syscall
	add $t0, $v0, 0
	
	
	blt $t0, $zero, negativo
	j prosseguimento
	negativo:
		li $v0, 4	#Mensagem 1
		la $a0, msg4
		syscall
		
		sub $s5, $s5, 1 #voltando pra posição perdida com o negativo
		j laço
	prosseguimento:	
		beq $s5, 1, primeira_vez
		j prosseguimento2
		primeira_vez:
			add $s1, $t0, 0 #maior
			add $s2, $t0, 0 #menor
			j laço
		prosseguimento2:
			bgt $t0, $s1, maior
			j prosseguimento3
			maior:
				add $s1, $t0, 0 #novo maior
				j verificacao
			prosseguimento3:
				ble $t0, $s2, menor
				j verificacao
				menor:
					add $s2, $t0, 0 #novo menor
					j verificacao
	verificacao:
		beq $s5, 10, encerramento
		j laço
		encerramento:
			li $v0, 4	#Mensagem 2
			la $a0, msg2
			syscall
			
			li $v0, 1	#Apresentando o maior
			add $a0, $s1, 0
			syscall
			
			li $v0, 4	#Mensagem 3
			la $a0, msg3
			syscall
			
			li $v0, 1	#Apresentando o menor
			add $a0, $s2, 0
			syscall
	
	
	
	