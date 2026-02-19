.386
.model flat, stdcall
option casemap:none

ASSUME fs:nothing

.data
noti db "Hello",0
msg db "This is test", 0

.code

main proc
	push ebp
	mov esp, ebp
	sub ebp, 98h
	mov eax, [fs:30h]
	mov eax, [eax + 0Ch]
	mov eax, [eax + 14h]
	mov eax, [eax]
	mov eax, [eax]
	mov eax, [eax - 08h + 18h]

	mov ebx, eax
	add eax, [eax + 3Ch]
	mov eax, [eax + 18h + 60h]
	add eax, ebx

	xor edx, edx
	mov edx, eax
	mov eax, [edx + 18h]	;NumberOfNames
	mov [ebp - 4], eax
	
	mov eax, [edx + 20h]	;AddressOfNames
	add eax, ebx
	mov [ebp - 8], ebx		;moduleEntry
	mov [ebp - 0Ch], eax	;AddressOfNames + moduleEntry

	mov eax, [edx + 1Ch]	;AddressOfFunctions
	add eax, ebx
	mov [ebp - 10h], eax	;AddressOfFunctionsRVA + moduleEntry

	mov eax, [edx + 24h]	;AddressOfNamesOrdinals
	add eax, ebx
	mov [ebp - 14h], eax	;AddressOfNamesOrdinals + moduleEntry

	xor edx, edx

	xor esi, esi
	push esi
	pushw 7373h
	push 65726464h
	push 41636f72h
	push 50746547h
	mov [ebp - 18h], esp

startloop:
	mov esi, [ebp - 18h]
	mov edi, [ebp - 0Ch]
	mov edi, [edi + edx*4]
	add edi, [ebp - 8]
	xor ecx, ecx

	cld
	add cx, 13
	repe cmpsb

	jz end_finding

	inc edx
	cmp edx, [ebp - 4]
	jb startloop

end_finding:
	mov eax, [ebp - 0Ch]
	mov eax, [eax + edx*4]
	
	xor eax, eax
	mov ecx, edx
	mov ebx, [ebp - 8]
	mov edx, [ebp - 14h]	;AddressOfNameOrdinals
	mov eax, [ebp - 10h]	;AddressOfFunctions
	mov cl,  [edx + ecx*2]
	mov eax, [eax + ecx*4]
	add eax, ebx
	mov ebx, eax

	xor esi, esi
	push esi
	push 41797261h
	push 7262694ch
	push 64616f4ch
	mov esi, esp
	mov edx, [ebp - 8]
	push esi
	push edx
	call eax
	
	xor esi, esi
	push esi
	pushw 6c6ch
	push 642e3233h
	push 72657355h
	mov esi, esp
	push esi
	call eax

	xor esi, esi
	push esi
	push 0041786fh
	push 42656761h
	push 7373654dh
	mov esi, esp
	push esp
	push eax
	mov eax, ebx
	call eax
	xor esi, esi
	push esi
	push offset noti
	push offset msg
	push esi
	call eax

	add ebp, 98h
	mov esp, ebp
	pop ebp
	ret
main endp
end main
