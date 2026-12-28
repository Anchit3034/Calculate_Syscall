BITS 64
default rel

extern printf
extern atoi

section .data
	add: db "Addition Result is: %ld",10,0
	sub: db "Subtraction Result: %ld",10,0
	mu_l: db "Multiply Result: %ld",10,0
	di_v: db "Divide Result: %ld",10,0
	Wel: db "Welcome to the calculator",10,0
	menu: db "What opertion you want to do",10,"1->add",10,"2->Sub",10,"3->MUL",10,"4->div",10,"Any other ->Exit",10,0
	num_entry: db "Enter First Number:",0
	num2_entry: db "Enter Second Number:",0
	op_entry: db "Enter Operation:",0
	result: db "%ld",10,0


section .bss
	num1: resd 1
	num2: resd 1
	op: resw 1
	buffer: resd 1


section .text
global main

_string_length:
	xor rax,rax
.count_lp:
	cmp byte [rdi+rax],0
	je .done
	inc rax
	jmp .count_lp

.done:	
	ret


	


main:
	push rbp
	mov rbp,rsp
	;printing welcome message
	lea rdi,[Wel]
	call _string_length
	
	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[Wel]
	syscall
	
	;printing menu message
	lea rdi,[menu]
	call _string_length

	mov rdx,rax
	mov rax,1
	mov rdi,1
	lea rsi,[menu]
	syscall
	
	;printing for first number
	lea rdi,[num_entry]
	call _string_length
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
	call _string_length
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
	call _string_length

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

	;mov rax,[op]
	;cmp rax,1
	mov rdi,op
	call atoi

	cmp rax,1
	
	je _addition
	cmp rax,2
	je _subtraction
	cmp rax,3
	je _multiple
	cmp rax,4
	je _divide

	;jne _other

	pop rbp
	;exit	
_exit:
	mov rax,60
	xor rdi,rdi
	syscall

	

_addition:
	push rbp
	mov rbp,rsp
	;num1_convert
	mov rdi,num1
	call atoi
	mov rbx,rax
	;num2_convert
	mov rdi,num2
	call atoi

	add rbx,rax

	lea rdi,[add]
	mov rsi,rbx
	xor rax,rax
	call printf

	pop rbp

	jmp _exit

_subtraction:
	push rbp
	mov rbp,rsp
	;num_convert
	mov rdi,num1
	call atoi
	mov rbx,rax
	;num2_convert
	mov rdi,num2
	call atoi
	;operation
	sub rbx,rax
	;operation

	;printing
	lea rdi,[sub]
	mov rsi,rbx
	xor rax,rax
	call printf

	;lea rdi,[result]
	;mov rsi,rbx
	;xor rax,rax
	;call printf
	pop rbp
	jmp _exit

_multiple:
	push rbp
	mov rbp,rsp
	;num_convert
	mov rdi,num1
	call atoi
	mov rbx,rax
	;num2_convert
	mov rdi,num2
	call atoi
	;operation
	imul rax,rbx
	;operation

	;printing
	lea rdi,[mu_l]
	mov rsi,rax
	xor rax,rax
	call printf

	pop rbp
	jmp _exit
	
_divide:
	push rbp
	mov rbp,rsp
	;num_convert
	mov rdi,num1
	call atoi
	mov rbx,rax
	;num2_convert
	mov rdi,num2
	call atoi
	
	;operation
	cqo
	idiv rbx
	;operation

	;printing
	lea rdi,[di_v]
	mov rsi,rax
	mov rdx,rdx
	xor rax,rax
	call printf
	
	pop rbp
	jmp _exit

	
	


