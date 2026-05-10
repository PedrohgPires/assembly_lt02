data
	msg1: .asciiz "\nDigite a primeira nota: "
	msg2: .asciiz "\nDigite a segunda nota: "
	msg3: .asciiz "\nDigite a terceira nota: "
	msg4: .asciiz "\nDigite a quarta nota: "
	msg5: .asciiz "\nAprovado"
	msg6: .asciiz "\nExame"
	msg7: .asciiz "\nRetido"
	
	
	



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
	
	li $v0, 4	#Mensagem 3
	la $a0, msg3
	syscall
	
	li $v0, 5           #lendo o terceiro valor
	syscall
	add $t2, $v0, 0
	
	li $v0, 4	#Mensagem 4
	la $a0, msg4
	syscall
	
	li $v0, 5           #lendo o segundo valor
	syscall
	add $t3, $v0, 0
	
	add $s1, $t0, $t1
	add $s1, $s1, $t2
	add $s1, $s1, $t3
	
	li $s2, 4
	div $s1, $s2
	mflo $s1
	
	li $s2, 6
	bge $s1, $s2, aprovado
	j prosseguimento1
	aprovado:
		li $v0, 4	#Mensagem 5
		la $a0, msg5
		syscall
		j fim
	prosseguimento1:
		li $s2, 3
		bge $s1, $s2, Exame
		j prosseguimento2
		Exame: 
			li $v0, 4	#Mensagem 6
			la $a0, msg6
			syscall
			j fim
		prosseguimento2:
			li $s2, 3
			blt $s1, $s2, Reprovado
			j fim
			Reprovado:
			li $v0, 4	#Mensagem 7
			la $a0, msg7
			syscall
			j fim
				
		
fim: