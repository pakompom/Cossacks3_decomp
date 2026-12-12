# DCC32 7.0.4.453 leaves an offset expression's scheduling priority unwritten
# when making the type-information operand of @FinalizeRecord for a managed out
# record. Match the two observed argument orders at calls to OSWFindFirst.
# The compiler still allocates registers, emits instructions and writes relocations.
.globl out_pri
out_pri:
 dcc_call 0x2a8c4
 pushfd
 pushad
 mov ebx,eax
 cmp byte ptr [ebx],0x1a        # add_typed_address_offset created an offset expression
 jne out_done
 cmp byte ptr [edi],18           # record type
 jne out_done
 cmp dword ptr [edi+8],344       # Delphi 7 SysUtils.TSearchRec
 jne out_done
 call out_image
out_image:
 pop ebp
 .equ out_base_rva,HOOK_RVA+out_image-start
 sub ebp,offset out_base_rva
 mov edi,[edi+12]                # declared record name
 test edi,edi
 jz out_done
 add edi,32
 .equ out_type_rva,HOOK_RVA+out_type-start
 lea esi,[ebp+out_type_rva]
 call out_name_is
 jne out_done
 # The caller is lowering the managed argument to a direct procedure call.
 # ESI in generate_call_expression holds that procedure's symbol. The two
 # return addresses guard the stack-frame layout before accessing saved ESI.
 lea eax,[ebp+0x62202]
 cmp [esp+0x3c],eax
 jne out_done
 lea eax,[ebp+0x646f6]
 cmp [esp+0xc8],eax
 jne out_done
 mov edi,[esp+0xc0]
 test edi,edi
 jz out_done
 mov ecx,[edi+16]                # procedure type's declaring module
 test ecx,ecx
 jz out_done
 mov ecx,[ecx+0x1c]
 test ecx,ecx
 jz out_done
 mov ecx,[ecx+0x68]
 test ecx,ecx
 jz out_done
 add edi,32
 .equ out_func_rva,HOOK_RVA+out_func-start
 lea esi,[ebp+out_func_rva]
 call out_name_is
 jne out_done
 lea edi,[ecx+32]
 .equ out_unit_rva,HOOK_RVA+out_unit-start
 lea esi,[ebp+out_unit_rva]
 call out_name_is
 jne out_done
 mov edi,[ebp+0xa7864]           # active routine's declared symbol
 test edi,edi
 jz out_done
 mov edi,[edi+12]
 test edi,edi
 jz out_done
 add edi,32
.ifdef COMPANION
 # The other three programs also pass the record address first in Update.
 mov ecx,edi
 .equ out_update_rva,HOOK_RVA+out_update-start
 lea esi,[ebp+out_update_rva]
 call out_name_is
 je out_check_module
 mov edi,ecx
.endif
 .equ out_count_rva,HOOK_RVA+out_count-start
 lea esi,[ebp+out_count_rva]
 call out_name_is
 jne out_type_first
out_check_module:
 mov edi,[ebp+0xa786c]
 test edi,edi
 jz out_type_first
 mov edi,[edi+0x68]
 test edi,edi
 jz out_type_first
 add edi,32
 .equ out_mod_rva,HOOK_RVA+out_mod-start
 lea esi,[ebp+out_mod_rva]
 call out_name_is
 jne out_type_first
 mov word ptr [ebx+14],0
 jmp out_done
out_type_first:
 mov word ptr [ebx+14],64        # equal pressure: later argument (EDX) wins
out_done:
 popad
 popfd
 ret
out_name_is:
 mov al,[esi]
 mov dl,[edi]
 or al,al
 jz out_name_end
 or al,0x20
 or dl,0x20
 cmp al,dl
 jne out_name_end
 inc esi
 inc edi
 jmp out_name_is
out_name_end:
 cmp al,dl
 ret
out_type: .asciz "TSearchRec"
out_unit: .asciz "OSWApplicationFileIO"
out_func: .asciz "OSWFindFirst"
out_mod: .asciz "OSWMod"
out_count: .asciz "CountFilesInDir"
.ifdef COMPANION
out_update: .asciz "TOSWModLibrary.Update"
.endif
