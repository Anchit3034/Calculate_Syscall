BITS 64
default rel


section .bss
num1: resd 1
num2: resd 1
op: resw 1

section .data
add: db "Addition Result of %ld and %ld is: %ld",10,0
sub: db "Subtraction Result of %ld from %ld is: %ld",10,0
mul: db "Multiply Result of %ld by %ld is: %ld",10,0
div: db "Divide Result of %ld by %ld is: %ld",10,0
Wel: db "Welcome to the calculator",10,0
menu: db "What opertion you want to do, 1->add, 2->Sub,3->MUL,4->div,5->Exit",10,0

section .text
global _start

	
