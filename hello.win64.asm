bits 64
default rel

section .data

msg:
	db "Hello, World!", 10

section .text

global _start

extern WriteConsoleA
extern GetStdHandle
extern ExitProcess

_start:
	sub rsp, 40

	mov ecx, -11
	call GetStdHandle

	mov rcx, rax
	lea rdx, [msg]
	mov r8d, 14
	xor r9d, r9d
	mov qword [rsp+32], 0
	call WriteConsoleA


	xor ecx, ecx
	call ExitProcess
