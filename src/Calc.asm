BITS 64
default rel

section .data
	add: db "Addition Result is:",10,0
	sub: db "Subtraction Result of %ld from %ld is: %ld",10,0
	mul: db "Multiply Result of %ld by %ld is: %ld",10,0
	div: db "Divide Result of %ld by %ld is: %ld",10,0
	Wel: db "Welcome to the calculator",10,0
	menu: db "What opertion you want to do, 1->add, 2->Sub,3->MUL,4->div,5->Exit",10,0
	num_entry: db "Enter First Number:",0
	num2_entry: db "Enter Second Number:",0
	op_entry: db "Enter Operation:",0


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

_addition:
	mov rax,[num1]
	mov rdi,[num2]
	add rax,rdi
	mov rcx,rax

	lea rdi,[add]
	call string_length
	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[add]
	syscall

	mov rax,1
	mov rdi,1
	mov rsi,rcx
	mov rdx,4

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
	
	;printing for first number
	lea rdi,[num_entry]
	call string_length
	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[num_entry]
	syscall
	
	;input for num1
	xor eax,eax
	mov rdi,0
	lea rsi,[num1]
	mov rdx,4
	syscall

	;printing for second number
	lea rdi,[num2_entry]
	call string_length
	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[num2_entry]
	syscall

	;input for num2
	xor eax,eax
	mov rdi,0
	lea rsi,[num2]
	mov rdx,4
	syscall
	

	;printing for op
	lea rdi,[op_entry]
	call string_length

	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[op_entry]
	syscall
	;input for op
	xor rax,rax
	mov rdi,0
	lea rsi,[op]
	mov rdx,2
	syscall

	mov rax,[op]
	cmp rax,1
	je _addition
	;jne .other
	;exit	
	mov rax,60
	xor edi,edi
	syscall
