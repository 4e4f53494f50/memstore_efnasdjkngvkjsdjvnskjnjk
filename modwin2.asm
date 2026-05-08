.CODE
MAIN		PROC

sub		rsp, 128h
mov		QWORD PTR[rsp], 1

vpxor	ymm0, ymm0, ymm0
vpxor	ymm1, ymm1, ymm1

mov		rax, rsp
sub		rsp, 20h
mov		rcx, 2000h
mov		rdi, 10000h
lea		rdx, [rsp - 20h]
;lea		rdx, [rsp - 20h]
lea		r10, [rsp - 28h]
mov		r11, rdx
sub		r11, 30h
mov		r12, rdx
sub		r12, 38h
xor		r8, r8
xor		r9, r9
xor		r13, r13
xor		r14, r14

;rsp = 0-1fh
;rdx = 20-27h
;r10 = 28-2fh
;r11 = 30-37h
;r12 = 38-3fh

;i overwrote the original for some reason but i remember it
;rdx was only a pointer to [rsp -20h], and that was the only other
;mem location i was writing to


	clearOutBuffer:
		
		vmovups		YMMWORD PTR[rsp], ymm0
		;vmovups	YMMWORD PTR[rsp], ymm0
		mov			QWORD PTR[rdx], r8
		mov			QWORD PTR[r10], r9
		mov			QWORD PTR[r11], r13
		mov			QWORD PTR[r12], r14
		
		;sub	rsp, 40h
		sub		rsp, 40h
		;sub	rdx, 40h
		sub		rdx, 40h
		sub		r10, 40h
		sub		r11, 40h
		sub		r12, 40h
		sub		rcx, 1
		test	rcx, rcx
		jnz		clearOutBuffer
		
		pBut:
			test	rdi, rdi
			jz		exit
			mov		rsp, rax
			
			lea		rdx, [rsp - 20h]
			
			lea		r10, [rsp - 28h]
			
			mov		r11, rdx ;-20h
			sub		r11, 10h ;30h
			
			mov		r12, r10 ;-28h
			sub		r12, 10h ;-38h
			
			sub		rdi, 1
			mov		rcx, 2000h
			jmp		clearOutBuffer
	
exit:
mov		rsp, rax
add		rsp, 128h
ret
MAIN	ENDP
END
