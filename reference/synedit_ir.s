# Delphi 7.0.4.453 leaves the result location at +$0C uninitialized for a
# function that returns an AnsiString directly into its destination. The game
# preserved ECX when unwinding the final missing registry value in LoadNewStyle.
# Identify that assignment from the live compiler IR before preparing its call.
.intel_syntax noprefix
.code32
.text
.globl syn_ir

syn_ir:
 # EAX is the call node and DL is its calling convention.
 pushfd
 pushad
 mov esi,eax
 test dl,dl
 jnz syn_resume
 cmp byte ptr [esi],0xa8           # NODE_CALL
 jne syn_resume
 cmp word ptr [esi+2],9            # ordinary node with an in-place result
 jne syn_resume
 mov eax,[esi+16]
 cmp byte ptr [eax],14             # TYPE_ANSISTRING
 jne syn_resume
 call syn_base
syn_base:
 pop ebp
 .equ syn_base_rva,HOOK_RVA+syn_base-start
 sub ebp,offset syn_base_rva

 mov eax,[ebp+0xa786c]             # current module
 test eax,eax
 jz syn_resume
 mov eax,[eax+0x68]                # module symbol
 .equ syn_unit_rva,HOOK_RVA+syn_unit-start
 lea edi,[ebp+syn_unit_rva]
 call syn_name_equal
 jne syn_resume
 mov eax,[ebp+0xa7864]             # current procedure
 test eax,eax
 jz syn_resume
 mov eax,[eax+12]
 .equ syn_method_rva,HOOK_RVA+syn_method-start
 lea edi,[ebp+syn_method_rva]
 call syn_name_equal
 jne syn_resume

 # The last argument is the address of the local AnsiString result.
 mov ebx,[esi+24]
 test ebx,ebx
 jz syn_resume
syn_argument:
 mov eax,[ebx+24]
 test eax,eax
 jz syn_result
 mov ebx,eax
 jmp syn_argument
syn_result:
 mov ebx,[ebx+20]
 cmp byte ptr [ebx],0x1e           # NODE_ADDRESS_OF
 jne syn_resume
 mov ebx,[ebx+20]
 cmp byte ptr [ebx],1
 ja syn_resume
 mov eax,[esi+20]
 mov dl,[eax]
 sub dl,9
 cmp dl,2                          # D7 direct-callee kinds 9 through 11
 ja syn_resume
 .equ syn_read_rva,HOOK_RVA+syn_read-start
 lea edi,[ebp+syn_read_rva]
 call syn_name_equal
 jne syn_resume
 mov eax,ebx
 .equ syn_bg_rva,HOOK_RVA+syn_bg-start
 lea edi,[ebp+syn_bg_rva]
 call syn_name_equal
 jne syn_resume
 # Location code 2 carries exactly the ECX dependency. D7 emits the unwind.
 mov byte ptr [esi+12],2
syn_resume:
 popad
 popfd
 .byte 0xe9
 .long 0x644b4-(HOOK_RVA+(. - start)+4)

syn_name_equal:
 test eax,eax
 jz syn_null_name
 add eax,32
syn_name_next:
 mov dl,[eax]
 cmp dl,[edi]
 jne syn_name_done
 test dl,dl
 je syn_name_done
 inc eax
 inc edi
 jmp syn_name_next
syn_name_done:
 ret
syn_null_name:
 or dl,1                           # return unequal
 ret

syn_unit: .asciz "SynEditHighlighter"
syn_method: .asciz "LoadNewStyle"
syn_read: .asciz "TRegistry.ReadString"
syn_bg: .asciz "bgDefault"
