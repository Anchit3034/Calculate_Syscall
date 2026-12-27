BITS 64
default rel

section .data
	add: db "Addition Result of %ld and %ld is: %ld",10,0
	sub: db "Subtraction Result of %ld from %ld is: %ld",10,0
	mul: db "Multiply Result of %ld by %ld is: %ld",10,0
	div: db "Divide Result of %ld by %ld is: %ld",10,0
	Wel: db "Welcome to the calculator",10,0
	menu: db "What opertion you want to do, 1->add, 2->Sub,3->MUL,4->div,5->Exit",10,0


section .bss
	num1: resd 1
	num2: resd 1
	op: resw 1


section .text
global _start

string_length:
	xor rax,rax
.count_lp:
	cmp byte [rdi+rax],0
	je .done
	inc rax
	jmp .count_lp

.done:	
	ret



_start:
	;printing welcome message
	lea rdi,[Wel]
	call string_length
	
	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[Wel]
	syscall
	
	;printing menu message
	lea rdi,[menu]
	call string_length

	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[menu]
	syscall

	;input testing
	xor rax,rax
	mov rdi,0
	lea rsi,[op]
	mov rdx,2
	syscall

	
	
	mov rax,60
	xor edi,edi
	syscall
