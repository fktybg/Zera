; Zera derleyici 0.7.0-proto — kaynak: zera.zr
; mod: performans (debug kapalı, GC kapalı; heap manuel: yeni/birak)

global _start

section .text
zera_io__ac:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 2
    push rax
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-16]
    push rax
    mov eax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    pop rax
    syscall
    leave
    ret
    xor eax, eax
    leave
    ret
zera_io__oku:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    pop rax
    syscall
    leave
    ret
    xor eax, eax
    leave
    ret
zera_io__yaz:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 1
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    pop rax
    syscall
    leave
    ret
    xor eax, eax
    leave
    ret
zera_io__kapat:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, 3
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    pop rax
    syscall
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_io__uzunluk_sifira:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov rax, 0
    mov [rbp-16], al
.L1s:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L3c
    jmp .L2e
.L3c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-16], al
    jmp .L1s
.L2e:
    movzx eax, byte [rbp-16]
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_io__yol_sifirli:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_io__uzunluk_sifira
    mov [rbp-16], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], al
.L5s:
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L7c
    jmp .L6e
.L7c:
    mov rax, [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    pop rbx
    mov [rbx], al
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-32], al
    jmp .L5s
.L6e:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_memory__kop:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    mov [rbp-32], rax
.L9s:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L11c
    jmp .L10e
.L11c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
    jmp .L9s
.L10e:
    mov rax, [rbp-8]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_memory__dlr:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    mov [rbp-32], rax
.L13s:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L15c
    jmp .L14e
.L15c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    movzx eax, byte [rbp-16]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
    jmp .L13s
.L14e:
    mov rax, [rbp-8]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_memory__sfa:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__dlr
    leave
    ret
    xor eax, eax
    leave
    ret
zera_memory__karsi:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    mov [rbp-32], rax
.L17s:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L19c
    jmp .L18e
.L19c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L21c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-40]
    leave
    ret
.L21c:
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
    jmp .L17s
.L18e:
    mov rax, 0
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_string__esit_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, 0
    mov [rbp-24], al
    mov rax, 0
    mov [rbp-32], al
.L23s:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-24]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L25c
    jmp .L24e
.L25c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L27c
    mov rax, 1
    mov [rbp-32], al
    jmp .L24e
.L27c:
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-24], al
    jmp .L23s
.L24e:
    movzx eax, byte [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_string__esit_uzunluk:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    mov [rbp-32], al
    mov rax, 1
    mov [rbp-40], al
.L29s:
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L31c
    jmp .L30e
.L31c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L33c
    mov rax, 0
    mov [rbp-40], al
    jmp .L30e
.L33c:
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-32], al
    jmp .L29s
.L30e:
    movzx eax, byte [rbp-40]
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_string__sayi_yaz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, 24
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], al
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L35c
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 48
    pop rbx
    mov [rbx], al
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    mov rdi, rax
    call __zera_free
    mov rax, 1
    mov rbx, [rbp-48]
    leave
    ret
.L35c:
.L37s:
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L39c
    jmp .L38e
.L39c:
    mov rax, [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 48
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    xor edx, edx
    div rbx
    mov rax, rdx
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], al
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-32], al
    mov rax, [rbp-8]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    xor edx, edx
    div rbx
    mov [rbp-8], rax
    jmp .L37s
.L38e:
    mov rax, 0
    mov [rbp-40], al
.L41s:
    movzx eax, byte [rbp-40]
    push rax
    movzx eax, byte [rbp-32]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L43c
    jmp .L42e
.L43c:
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-40]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-40]
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    pop rbx
    mov [rbx], al
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-40], al
    jmp .L41s
.L42e:
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    mov rdi, rax
    call __zera_free
    movzx eax, byte [rbp-32]
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_lexer__lexer_olustur:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rdi, 32
    call __zera_alloc
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax]
    push rax
    mov rax, [rbp-8]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-24]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_lexer__bosluk_mu:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 32
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L47
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 9
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L47
    xor eax, eax
    jmp .L48
.L47:
    mov eax, 1
.L48:
    test rax, rax
    jnz .L45
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 13
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L45
    xor eax, eax
    jmp .L46
.L45:
    mov eax, 1
.L46:
    test rax, rax
    jz .L49c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L49c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_lexer__rakam_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L51
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 57
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L51
    mov eax, 1
    jmp .L52
.L51:
    xor eax, eax
.L52:
    test rax, rax
    jz .L53c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L53c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_lexer__hex_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L55
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 57
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L55
    mov eax, 1
    jmp .L56
.L55:
    xor eax, eax
.L56:
    test rax, rax
    jz .L57c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L57c:
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 97
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L59
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 102
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L59
    mov eax, 1
    jmp .L60
.L59:
    xor eax, eax
.L60:
    test rax, rax
    jz .L61c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L61c:
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 65
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L63
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 70
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L63
    mov eax, 1
    jmp .L64
.L63:
    xor eax, eax
.L64:
    test rax, rax
    jz .L65c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L65c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_lexer__hex_deger:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L67
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 57
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L67
    mov eax, 1
    jmp .L68
.L67:
    xor eax, eax
.L68:
    test rax, rax
    jz .L69c
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
.L69c:
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 97
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L71
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 102
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L71
    mov eax, 1
    jmp .L72
.L71:
    xor eax, eax
.L72:
    test rax, rax
    jz .L73c
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 97
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, [rbp-16]
    leave
    ret
.L73c:
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 65
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_lexer__harf_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 97
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L75
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 122
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L75
    mov eax, 1
    jmp .L76
.L75:
    xor eax, eax
.L76:
    test rax, rax
    jz .L77c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L77c:
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 65
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L79
    movzx eax, byte [rbp-8]
    movzx eax, al
    push rax
    mov rax, 90
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L79
    mov eax, 1
    jmp .L80
.L79:
    xor eax, eax
.L80:
    test rax, rax
    jz .L81c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L81c:
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 95
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L83c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L83c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_lexer__alfanum_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    movzx eax, byte [rbp-8]
    push rax
    pop rdi
    call zera_lexer__harf_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L85
    movzx eax, byte [rbp-8]
    push rax
    pop rdi
    call zera_lexer__rakam_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L85
    xor eax, eax
    jmp .L86
.L85:
    mov eax, 1
.L86:
    test rax, rax
    jz .L87c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
.L87c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_lexer__kelime_esit:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L89c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L89c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_string__esit_uzunluk
    and eax, 4294967295
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_lexer__anahtar_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 368
    mov [rbp-360], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    lea rax, [rel zera_str1]
    mov [rbp-24], rax
    mov rax, 4
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L91c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L91c:
    lea rax, [rel zera_str2]
    mov [rbp-40], rax
    mov rax, 6
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L93c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L93c:
    lea rax, [rel zera_str3]
    mov [rbp-56], rax
    mov rax, 4
    mov [rbp-64], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L95c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L95c:
    lea rax, [rel zera_str4]
    mov [rbp-72], rax
    mov rax, 5
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L97c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L97c:
    lea rax, [rel zera_str5]
    mov [rbp-88], rax
    mov rax, 5
    mov [rbp-96], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L99c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L99c:
    lea rax, [rel zera_str6]
    mov [rbp-104], rax
    mov rax, 3
    mov [rbp-112], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L101c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L101c:
    lea rax, [rel zera_str7]
    mov [rbp-120], rax
    mov rax, 5
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-120]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L103c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L103c:
    lea rax, [rel zera_str8]
    mov [rbp-136], rax
    mov rax, 3
    mov [rbp-144], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-136]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L105c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L105c:
    lea rax, [rel zera_str9]
    mov [rbp-152], rax
    mov rax, 4
    mov [rbp-160], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L107c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L107c:
    lea rax, [rel zera_str10]
    mov [rbp-168], rax
    mov rax, 4
    mov [rbp-176], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-168]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L109c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L109c:
    lea rax, [rel zera_str11]
    mov [rbp-184], rax
    mov rax, 5
    mov [rbp-192], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-184]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L111c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L111c:
    lea rax, [rel zera_str12]
    mov [rbp-200], rax
    mov rax, 5
    mov [rbp-208], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L113c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L113c:
    lea rax, [rel zera_str13]
    mov [rbp-216], rax
    mov rax, 6
    mov [rbp-224], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-216]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L115c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L115c:
    lea rax, [rel zera_str14]
    mov [rbp-232], rax
    mov rax, 2
    mov [rbp-240], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-232]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L117c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L117c:
    lea rax, [rel zera_str15]
    mov [rbp-248], rax
    mov rax, 4
    mov [rbp-256], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-248]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L119c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L119c:
    lea rax, [rel zera_str16]
    mov [rbp-264], rax
    mov rax, 5
    mov [rbp-272], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-264]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L121c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L121c:
    lea rax, [rel zera_str17]
    mov [rbp-280], rax
    mov rax, 3
    mov [rbp-288], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-280]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L123c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L123c:
    lea rax, [rel zera_str18]
    mov [rbp-296], rax
    mov rax, 4
    mov [rbp-304], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-296]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L125c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L125c:
    lea rax, [rel zera_str19]
    mov [rbp-312], rax
    mov rax, 5
    mov [rbp-320], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-312]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L127c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L127c:
    lea rax, [rel zera_str20]
    mov [rbp-328], rax
    mov rax, 4
    mov [rbp-336], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-328]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L129c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L129c:
    lea rax, [rel zera_str21]
    mov [rbp-344], rax
    mov rax, 6
    mov [rbp-352], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-344]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L131c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
.L131c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-360]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-360]
    leave
    ret
zera_lexer__tip_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 128
    mov [rbp-120], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    lea rax, [rel zera_str22]
    mov [rbp-24], rax
    mov rax, 2
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L133c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
.L133c:
    lea rax, [rel zera_str23]
    mov [rbp-40], rax
    mov rax, 3
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L135c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
.L135c:
    lea rax, [rel zera_str24]
    mov [rbp-56], rax
    mov rax, 3
    mov [rbp-64], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L137c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
.L137c:
    lea rax, [rel zera_str25]
    mov [rbp-72], rax
    mov rax, 3
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L139c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
.L139c:
    lea rax, [rel zera_str26]
    mov [rbp-88], rax
    mov rax, 3
    mov [rbp-96], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L141c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
.L141c:
    lea rax, [rel zera_str27]
    mov [rbp-104], rax
    mov rax, 3
    mov [rbp-112], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_lexer__kelime_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L143c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
.L143c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-120]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-120]
    leave
    ret
zera_lexer__tek_islec_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    lea rax, [rel zera_str28]
    mov [rbp-16], rax
    mov rax, 19
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], al
    mov rax, 0
    mov [rbp-40], al
.L145s:
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-32]
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L147c
    jmp .L146e
.L147c:
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-32]
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    movzx eax, byte [rbp-8]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L149c
    mov rax, 1
    mov [rbp-40], al
    jmp .L146e
.L149c:
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    mov [rbp-32], al
    jmp .L145s
.L146e:
    movzx eax, byte [rbp-40]
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_lexer__sonraki_token:
    push rbp
    mov rbp, rsp
    sub rsp, 176
    mov [rbp-176], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
.L151s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L153c
    jmp .L152e
.L153c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-24], al
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L155c
    mov rax, [rbp-8]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 4294967295
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L151s
.L155c:
    movzx eax, byte [rbp-24]
    push rax
    pop rdi
    call zera_lexer__bosluk_mu
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L157c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L151s
.L157c:
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L159
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L159
    mov eax, 1
    jmp .L160
.L159:
    xor eax, eax
.L160:
    test rax, rax
    jz .L161c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L163c
.L165s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L167c
    jmp .L166e
.L167c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L169c
    jmp .L166e
.L169c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L165s
.L166e:
    jmp .L151s
.L163c:
.L161c:
    jmp .L152e
    jmp .L151s
.L152e:
    mov rax, [rbp-16]
    lea rax, [rax+4]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L171c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L171c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-40], al
    movzx eax, byte [rbp-40]
    push rax
    pop rdi
    call zera_lexer__rakam_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L173c
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L175
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L175
    mov eax, 1
    jmp .L176
.L175:
    xor eax, eax
.L176:
    test rax, rax
    jz .L177c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-48], al
    movzx eax, byte [rbp-48]
    push rax
    mov rax, 120
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L179
    movzx eax, byte [rbp-48]
    push rax
    mov rax, 88
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L179
    xor eax, eax
    jmp .L180
.L179:
    mov eax, 1
.L180:
    test rax, rax
    jz .L181c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-56], rax
.L183s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L185c
    jmp .L184e
.L185c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-64], al
    movzx eax, byte [rbp-64]
    push rax
    pop rdi
    call zera_lexer__hex_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L187c
    jmp .L184e
.L187c:
    mov rax, [rbp-56]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    push rax
    movzx eax, byte [rbp-64]
    push rax
    pop rdi
    call zera_lexer__hex_deger
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-56], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L183s
.L184e:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L189c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L189c:
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L181c:
    movzx eax, byte [rbp-48]
    push rax
    mov rax, 98
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L191
    movzx eax, byte [rbp-48]
    push rax
    mov rax, 66
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L191
    xor eax, eax
    jmp .L192
.L191:
    mov eax, 1
.L192:
    test rax, rax
    jz .L193c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-72], rax
.L195s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L197c
    jmp .L196e
.L197c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-80], al
    movzx eax, byte [rbp-80]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L199
    movzx eax, byte [rbp-80]
    push rax
    mov rax, 49
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L199
    mov eax, 1
    jmp .L200
.L199:
    xor eax, eax
.L200:
    test rax, rax
    jz .L201c
    jmp .L196e
.L201c:
    mov rax, [rbp-72]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    push rax
    movzx eax, byte [rbp-80]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-72], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L195s
.L196e:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L203c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L203c:
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-72]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L193c:
.L177c:
    mov rax, 0
    mov [rbp-88], rax
.L205s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L207c
    jmp .L206e
.L207c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-96], al
    movzx eax, byte [rbp-96]
    push rax
    pop rdi
    call zera_lexer__rakam_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L209c
    jmp .L206e
.L209c:
    mov rax, [rbp-88]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    imul rax, rbx
    push rax
    movzx eax, byte [rbp-96]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    sub rax, rbx
    and eax, 255
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-88], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L205s
.L206e:
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-88]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L173c:
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L211c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-104], al
.L213s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L215c
    jmp .L214e
.L215c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-112], al
    movzx eax, byte [rbp-112]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L217c
    jmp .L214e
.L217c:
    movzx eax, byte [rbp-112]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L219c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 1
    mov [rbp-104], al
    jmp .L214e
.L219c:
    movzx eax, byte [rbp-112]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L221c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L213s
.L221c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L213s
.L214e:
    movzx eax, byte [rbp-104]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L223c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L223c:
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 3
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L211c:
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L225c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L227c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L227c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-120], al
    mov rax, 0
    mov [rbp-128], rax
    movzx eax, byte [rbp-120]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L229c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L231c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L231c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-136], al
    movzx eax, byte [rbp-136]
    push rax
    mov rax, 110
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L233c
    mov rax, 10
    mov [rbp-128], rax
    jmp .L234e
.L233c:
    movzx eax, byte [rbp-136]
    push rax
    mov rax, 116
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L235c
    mov rax, 9
    mov [rbp-128], rax
    jmp .L236e
.L235c:
    movzx eax, byte [rbp-136]
    push rax
    mov rax, 114
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L237c
    mov rax, 13
    mov [rbp-128], rax
    jmp .L238e
.L237c:
    movzx eax, byte [rbp-136]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L239c
    mov rax, 0
    mov [rbp-128], rax
    jmp .L240e
.L239c:
    movzx eax, byte [rbp-136]
    mov [rbp-128], rax
.L240e:
.L238e:
.L236e:
.L234e:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L230e
.L229c:
    movzx eax, byte [rbp-120]
    mov [rbp-128], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
.L230e:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jnz .L241
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L241
    xor eax, eax
    jmp .L242
.L241:
    mov eax, 1
.L242:
    test rax, rax
    jz .L243c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L243c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 2
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-128]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L225c:
    movzx eax, byte [rbp-40]
    push rax
    pop rdi
    call zera_lexer__harf_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L245c
.L247s:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L249c
    jmp .L248e
.L249c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    pop rdi
    call zera_lexer__alfanum_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L251c
    jmp .L248e
.L251c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L247s
.L248e:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-144], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-152], rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-152]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-144]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-152]
    push rax
    mov rax, [rbp-144]
    push rax
    pop rsi
    pop rdi
    call zera_lexer__anahtar_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L253c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 5
    pop rbx
    mov [rbx], eax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L253c:
    mov rax, [rbp-152]
    push rax
    mov rax, [rbp-144]
    push rax
    pop rsi
    pop rdi
    call zera_lexer__tip_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L255c
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 6
    pop rbx
    mov [rbx], eax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L255c:
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 4
    pop rbx
    mov [rbx], eax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L245c:
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L257c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-160], al
    mov rax, 0
    mov [rbp-168], al
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L261
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L261
    mov eax, 1
    jmp .L262
.L261:
    xor eax, eax
.L262:
    test rax, rax
    jnz .L259
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 33
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L263
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L263
    mov eax, 1
    jmp .L264
.L263:
    xor eax, eax
.L264:
    test rax, rax
    jnz .L259
    xor eax, eax
    jmp .L260
.L259:
    mov eax, 1
.L260:
    test rax, rax
    jz .L265c
    mov rax, 1
    mov [rbp-168], al
.L265c:
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 60
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L269
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L269
    mov eax, 1
    jmp .L270
.L269:
    xor eax, eax
.L270:
    test rax, rax
    jnz .L267
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 62
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L271
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L271
    mov eax, 1
    jmp .L272
.L271:
    xor eax, eax
.L272:
    test rax, rax
    jnz .L267
    xor eax, eax
    jmp .L268
.L267:
    mov eax, 1
.L268:
    test rax, rax
    jz .L273c
    mov rax, 1
    mov [rbp-168], al
.L273c:
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L277
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L277
    mov eax, 1
    jmp .L278
.L277:
    xor eax, eax
.L278:
    test rax, rax
    jnz .L275
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L279
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L279
    mov eax, 1
    jmp .L280
.L279:
    xor eax, eax
.L280:
    test rax, rax
    jnz .L275
    xor eax, eax
    jmp .L276
.L275:
    mov eax, 1
.L276:
    test rax, rax
    jz .L281c
    mov rax, 1
    mov [rbp-168], al
.L281c:
    movzx eax, byte [rbp-168]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L283c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 7
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, 2
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L283c:
.L257c:
    movzx eax, byte [rbp-40]
    push rax
    pop rdi
    call zera_lexer__tek_islec_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L285c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 7
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
.L285c:
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], eax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-176]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
zera_parser__token_sifirla:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+4]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_parser__dugum_yeni:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rdi, 88
    call __zera_alloc
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax]
    push rax
    mov eax, [rbp-8]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-24]
    lea rax, [rax+4]
    push rax
    mov eax, [rbp-16]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+32]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+40]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+48]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+80]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__parser_olustur:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov rdi, 48
    call __zera_alloc
    mov [rbp-16], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    push rax
    mov rax, [rbp-8]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    push rax
    mov rdi, 32
    call __zera_alloc
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    push rax
    mov rdi, 32
    call __zera_alloc
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+28]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-16]
    lea rax, [rax+32]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+40]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_parser__token_sifirla
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_parser__token_sifirla
    mov rax, [rbp-16]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_lexer__sonraki_token
    mov rax, [rbp-16]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_lexer__sonraki_token
    mov rax, [rbp-16]
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_parser__parser_sil:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L287c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L289c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rdi, rax
    call __zera_free
.L289c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L291c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    mov rdi, rax
    call __zera_free
.L291c:
    mov rax, [rbp-8]
    mov rdi, rax
    call __zera_free
.L287c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_parser__hata_ver:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L293c
    mov rax, [rbp-8]
    lea rax, [rax+24]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+28]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
.L293c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__ilerlet:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-16], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_parser__token_sifirla
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L295
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L295
    mov eax, 1
    jmp .L296
.L295:
    xor eax, eax
.L296:
    test rax, rax
    jz .L297c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_lexer__sonraki_token
.L297c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_parser__metin_esit:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L299c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L299c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_string__esit_uzunluk
    and eax, 4294967295
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__kw_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L301c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L301c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__metin_esit
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__op1_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L303
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L303
    xor eax, eax
    jmp .L304
.L303:
    mov eax, 1
.L304:
    test rax, rax
    jz .L305c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
.L305c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    movzx eax, byte [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L307c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
.L307c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_parser__op2_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L309
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L309
    xor eax, eax
    jmp .L310
.L309:
    mov eax, 1
.L310:
    test rax, rax
    jz .L311c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L311c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    movzx eax, byte [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L313
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    movzx eax, byte [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L313
    mov eax, 1
    jmp .L314
.L313:
    xor eax, eax
.L314:
    test rax, rax
    jz .L315c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L315c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__bekle_kw:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L317c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L317c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_parser__bekle_op1:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L319c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
.L319c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_parser__ptr_tip_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 208
    mov [rbp-208], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    lea rax, [rel zera_str29]
    mov [rbp-24], rax
    mov rax, 4
    mov [rbp-32], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L321c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    mov [rbp-40], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L323c
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
.L323c:
    mov rax, [rbp-40]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L325c
    lea rax, [rel zera_str30]
    mov [rbp-48], rax
    mov rax, 51
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
.L325c:
    lea rax, [rel zera_str31]
    mov [rbp-64], rax
    mov rax, 16
    mov [rbp-72], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 40
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    xor eax, eax
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 41
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L327c
.L329s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L331c
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
.L331c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    mov [rbp-96], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L333c
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
.L333c:
    mov rax, [rbp-96]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L335c
    lea rax, [rel zera_str32]
    mov [rbp-104], rax
    mov rax, 43
    mov [rbp-112], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
.L335c:
    mov rax, [rbp-80]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L337c
    mov rax, [rbp-96]
    mov [rbp-80], rax
    mov rax, [rbp-96]
    mov [rbp-88], rax
    jmp .L338e
.L337c:
    mov rax, [rbp-88]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-96]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-96]
    mov [rbp-88], rax
.L338e:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 44
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L339c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L329s
.L339c:
    jmp .L330e
    jmp .L329s
.L330e:
.L327c:
    lea rax, [rel zera_str33]
    mov [rbp-120], rax
    mov rax, 16
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, 63
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-136], rax
    mov rax, [rbp-136]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-80]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    mov rbx, [rbp-208]
    leave
    ret
.L321c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L341c
    mov rax, 60
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-144], rax
    mov rax, [rbp-144]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-144]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 62
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-152], rax
    mov rax, [rbp-152]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-144]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-152]
    mov rbx, [rbp-208]
    leave
    ret
.L341c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L343c
    mov rax, 61
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-160], rax
    mov rax, [rbp-160]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 46
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L345c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L347c
    lea rax, [rel zera_str34]
    mov [rbp-168], rax
    mov rax, 33
    mov [rbp-176], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-176]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
.L347c:
    mov rax, [rbp-160]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L345c:
    mov rax, 62
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-184], rax
    mov rax, [rbp-184]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-160]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-184]
    mov rbx, [rbp-208]
    leave
    ret
.L343c:
    lea rax, [rel zera_str35]
    mov [rbp-192], rax
    mov rax, 28
    mov [rbp-200], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-192]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-208]
    leave
    ret
zera_parser__tip_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 80
    mov [rbp-72], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 42
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L349c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__ptr_tip_coz
    mov rbx, [rbp-72]
    leave
    ret
.L349c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L351c
    mov rax, 60
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-72]
    leave
    ret
.L351c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L353c
    mov rax, 61
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-32], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 46
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L355c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L357c
    lea rax, [rel zera_str36]
    mov [rbp-40], rax
    mov rax, 33
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-72]
    leave
    ret
.L357c:
    mov rax, [rbp-32]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L355c:
    mov rax, [rbp-32]
    mov rbx, [rbp-72]
    leave
    ret
.L353c:
    lea rax, [rel zera_str37]
    mov [rbp-56], rax
    mov rax, 16
    mov [rbp-64], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-72]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-72]
    leave
    ret
zera_parser__birincil_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 272
    mov [rbp-272], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L359c
    mov rax, 30
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L359c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L361c
    mov rax, 31
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L361c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L363c
    mov rax, 32
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L363c:
    lea rax, [rel zera_str38]
    mov [rbp-64], rax
    mov rax, 3
    mov [rbp-72], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L365c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 33
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov rbx, [rbp-272]
    leave
    ret
.L365c:
    lea rax, [rel zera_str39]
    mov [rbp-80], rax
    mov rax, 4
    mov [rbp-88], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L367c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L369c
    mov rax, 60
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-56], rax
    mov rax, [rbp-56]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L370e
.L369c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L371c
    mov rax, 61
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-56], rax
    mov rax, [rbp-56]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 46
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L373c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L375c
    lea rax, [rel zera_str40]
    mov [rbp-96], rax
    mov rax, 33
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-272]
    leave
    ret
.L375c:
    mov rax, [rbp-56]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L373c:
    jmp .L372e
.L371c:
    lea rax, [rel zera_str41]
    mov [rbp-112], rax
    mov rax, 29
    mov [rbp-120], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-272]
    leave
    ret
.L372e:
.L370e:
    mov rax, 45
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 91
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L377c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    lea rax, [rel zera_str42]
    mov [rbp-128], rax
    mov rax, 16
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 93
    push rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-136]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
.L377c:
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L367c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L379c
    mov rax, 60
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-56], rax
    mov rax, [rbp-56]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 40
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L381c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-32], rax
    lea rax, [rel zera_str43]
    mov [rbp-144], rax
    mov rax, 16
    mov [rbp-152], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, 42
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L381c:
    mov rax, 44
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L379c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 42
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L383c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__ptr_tip_coz
    mov [rbp-56], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L385c
    xor eax, eax
    mov rbx, [rbp-272]
    leave
    ret
.L385c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 40
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L387c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-32], rax
    lea rax, [rel zera_str44]
    mov [rbp-160], rax
    mov rax, 16
    mov [rbp-168], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-160]
    push rax
    mov rax, [rbp-168]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, 42
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L387c:
    mov rax, 44
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L383c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L389c
    lea rax, [rel zera_str45]
    mov [rbp-176], rax
    mov rax, 1
    mov [rbp-184], rax
    lea rax, [rel zera_str46]
    mov [rbp-192], rax
    mov rax, 1
    mov [rbp-200], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-184]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__metin_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L393
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-192]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__metin_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L393
    xor eax, eax
    jmp .L394
.L393:
    mov eax, 1
.L394:
    test rax, rax
    jz .L391
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 40
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L391
    mov eax, 1
    jmp .L392
.L391:
    xor eax, eax
.L392:
    test rax, rax
    jz .L395c
    mov rax, 43
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-184]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__metin_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L397c
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    jmp .L398e
.L397c:
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], eax
.L398e:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    lea rax, [rel zera_str47]
    mov [rbp-208], rax
    mov rax, 16
    mov [rbp-216], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-208]
    push rax
    mov rax, [rbp-216]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L395c:
    mov rax, 34
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L389c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 40
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L399c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-32], rax
    lea rax, [rel zera_str48]
    mov [rbp-224], rax
    mov rax, 16
    mov [rbp-232], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-224]
    push rax
    mov rax, [rbp-232]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-32]
    mov rbx, [rbp-272]
    leave
    ret
.L399c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 91
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L401c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 93
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L403c
.L405s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L407c
    xor eax, eax
    mov rbx, [rbp-272]
    leave
    ret
.L407c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-32], rax
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L409c
    mov rax, [rbp-32]
    mov [rbp-40], rax
    mov rax, [rbp-32]
    mov [rbp-48], rax
    jmp .L410e
.L409c:
    mov rax, [rbp-48]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    mov [rbp-48], rax
.L410e:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 44
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L411c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L405s
.L411c:
    jmp .L406e
    jmp .L405s
.L406e:
.L403c:
    lea rax, [rel zera_str49]
    mov [rbp-240], rax
    mov rax, 16
    mov [rbp-248], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 93
    push rax
    mov rax, [rbp-240]
    push rax
    mov rax, [rbp-248]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, 41
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-272]
    leave
    ret
.L401c:
    lea rax, [rel zera_str50]
    mov [rbp-256], rax
    mov rax, 18
    mov [rbp-264], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-256]
    push rax
    mov rax, [rbp-264]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-272]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-272]
    leave
    ret
zera_parser__sonek_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 112
    mov [rbp-112], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__birincil_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 0
    mov [rbp-56], eax
.L413s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L415c
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
.L415c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-56], eax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 46
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L417c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L419c
    mov rax, 40
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L413s
.L419c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L421c
    mov rax, 39
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L413s
.L421c:
    lea rax, [rel zera_str51]
    mov [rbp-64], rax
    mov rax, 41
    mov [rbp-72], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
.L417c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 91
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L423c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 38
    push rax
    mov eax, [rbp-56]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    lea rax, [rel zera_str52]
    mov [rbp-80], rax
    mov rax, 16
    mov [rbp-88], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 93
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L413s
.L423c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 40
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L425c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    xor eax, eax
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 41
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L427c
.L429s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L431c
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
.L431c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-32], rax
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L433c
    mov rax, [rbp-32]
    mov [rbp-40], rax
    mov rax, [rbp-32]
    mov [rbp-48], rax
    jmp .L434e
.L433c:
    mov rax, [rbp-48]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    mov [rbp-48], rax
.L434e:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 44
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L435c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L429s
.L435c:
    jmp .L430e
    jmp .L429s
.L430e:
.L427c:
    lea rax, [rel zera_str53]
    mov [rbp-96], rax
    mov rax, 16
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, 37
    push rax
    mov eax, [rbp-56]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L413s
.L425c:
    jmp .L414e
    jmp .L413s
.L414e:
    mov rax, [rbp-16]
    mov rbx, [rbp-112]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
zera_parser__tekli_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    xor eax, eax
    mov [rbp-24], rax
    lea rax, [rel zera_str54]
    mov [rbp-32], rax
    mov rax, 5
    mov [rbp-40], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L437c
    mov rax, 35
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tekli_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-48]
    leave
    ret
.L437c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 45
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L439
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 126
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L439
    xor eax, eax
    jmp .L440
.L439:
    mov eax, 1
.L440:
    test rax, rax
    jz .L441c
    mov rax, 35
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tekli_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-48]
    leave
    ret
.L441c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__sonek_coz
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_parser__carp_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tekli_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
.L443s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L445c
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
.L445c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 42
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L449
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 47
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L449
    xor eax, eax
    jmp .L450
.L449:
    mov eax, 1
.L450:
    test rax, rax
    jnz .L447
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 59
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L447
    xor eax, eax
    jmp .L448
.L447:
    mov eax, 1
.L448:
    test rax, rax
    jz .L451c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tekli_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L443s
.L451c:
    jmp .L444e
    jmp .L443s
.L444e:
    mov rax, [rbp-16]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__topla_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__carp_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
.L453s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L455c
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
.L455c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 43
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L457
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 45
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L457
    xor eax, eax
    jmp .L458
.L457:
    mov eax, 1
.L458:
    test rax, rax
    jz .L459c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__carp_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L453s
.L459c:
    jmp .L454e
    jmp .L453s
.L454e:
    mov rax, [rbp-16]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__kaydir_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__topla_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
.L461s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L463c
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
.L463c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 47
    push rax
    mov rax, 47
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__op2_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L465
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 92
    push rax
    mov rax, 92
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__op2_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L465
    xor eax, eax
    jmp .L466
.L465:
    mov eax, 1
.L466:
    test rax, rax
    jz .L467c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__topla_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L461s
.L467c:
    jmp .L462e
    jmp .L461s
.L462e:
    mov rax, [rbp-16]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__bit_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__kaydir_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
.L469s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L471c
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
.L471c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 64
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L475
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 92
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L475
    xor eax, eax
    jmp .L476
.L475:
    mov eax, 1
.L476:
    test rax, rax
    jnz .L473
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 35
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L473
    xor eax, eax
    jmp .L474
.L473:
    mov eax, 1
.L474:
    test rax, rax
    jz .L477c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__kaydir_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L469s
.L477c:
    jmp .L470e
    jmp .L469s
.L470e:
    mov rax, [rbp-16]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_parser__kars_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__bit_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], eax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 61
    push rax
    mov rax, 61
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__op2_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L479
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 33
    push rax
    mov rax, 61
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__op2_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L479
    xor eax, eax
    jmp .L480
.L479:
    mov eax, 1
.L480:
    test rax, rax
    jz .L481c
    mov rax, 1
    mov [rbp-32], eax
.L481c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 60
    push rax
    mov rax, 61
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__op2_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L483
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 62
    push rax
    mov rax, 61
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__op2_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L483
    xor eax, eax
    jmp .L484
.L483:
    mov eax, 1
.L484:
    test rax, rax
    jz .L485c
    mov rax, 1
    mov [rbp-32], eax
.L485c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 60
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L487
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 62
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L487
    xor eax, eax
    jmp .L488
.L487:
    mov eax, 1
.L488:
    test rax, rax
    jz .L489c
    mov rax, 1
    mov [rbp-32], eax
.L489c:
    mov eax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L491c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__bit_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-40]
    leave
    ret
.L491c:
    mov rax, [rbp-16]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_parser__ve_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__kars_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
    lea rax, [rel zera_str55]
    mov [rbp-32], rax
    mov rax, 2
    mov [rbp-40], rax
.L493s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L495c
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
.L495c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L497c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__kars_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L493s
.L497c:
    jmp .L494e
    jmp .L493s
.L494e:
    mov rax, [rbp-16]
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_parser__ifade_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ve_coz
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
    lea rax, [rel zera_str56]
    mov [rbp-32], rax
    mov rax, 4
    mov [rbp-40], rax
.L499s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L501c
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
.L501c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L503c
    mov rax, 36
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ve_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov [rbp-16], rax
    jmp .L499s
.L503c:
    jmp .L500e
    jmp .L499s
.L500e:
    mov rax, [rbp-16]
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_parser__blok_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 96
    mov [rbp-96], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    lea rax, [rel zera_str57]
    mov [rbp-48], rax
    mov rax, 3
    mov [rbp-56], rax
    lea rax, [rel zera_str58]
    mov [rbp-64], rax
    mov rax, 5
    mov [rbp-72], rax
.L505s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L507c
    xor eax, eax
    mov rbx, [rbp-96]
    leave
    ret
.L507c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L509c
    jmp .L506e
.L509c:
    mov eax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L511
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L511
    mov eax, 1
    jmp .L512
.L511:
    xor eax, eax
.L512:
    test rax, rax
    jz .L513c
    jmp .L506e
.L513c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L515c
    lea rax, [rel zera_str59]
    mov [rbp-80], rax
    mov rax, 16
    mov [rbp-88], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-96]
    leave
    ret
.L515c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__deyim_coz
    mov [rbp-40], rax
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L517
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L517
    xor eax, eax
    jmp .L518
.L517:
    mov eax, 1
.L518:
    test rax, rax
    jz .L519c
    xor eax, eax
    mov rbx, [rbp-96]
    leave
    ret
.L519c:
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L521c
    mov rax, [rbp-40]
    mov [rbp-24], rax
    mov rax, [rbp-40]
    mov [rbp-32], rax
    jmp .L522e
.L521c:
    mov rax, [rbp-32]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    mov [rbp-32], rax
.L522e:
    jmp .L505s
.L506e:
    mov rax, [rbp-24]
    mov rbx, [rbp-96]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-96]
    leave
    ret
zera_parser__deyim_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 256
    mov [rbp-248], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    lea rax, [rel zera_str60]
    mov [rbp-40], rax
    mov rax, 3
    mov [rbp-48], rax
    lea rax, [rel zera_str61]
    mov [rbp-56], rax
    mov rax, 18
    mov [rbp-64], rax
    lea rax, [rel zera_str62]
    mov [rbp-72], rax
    mov rax, 4
    mov [rbp-80], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L523c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 12
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_parser__blok_coz
    pop rbx
    mov [rbx], rax
    lea rax, [rel zera_str63]
    mov [rbp-88], rax
    mov rax, 5
    mov [rbp-96], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-96]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L525c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_parser__blok_coz
    pop rbx
    mov [rbx], rax
.L525c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_kw
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L523c:
    lea rax, [rel zera_str64]
    mov [rbp-104], rax
    mov rax, 5
    mov [rbp-112], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L527c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 13
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_parser__blok_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_kw
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L527c:
    lea rax, [rel zera_str65]
    mov [rbp-120], rax
    mov rax, 3
    mov [rbp-128], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L529c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 14
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov rbx, [rbp-248]
    leave
    ret
.L529c:
    lea rax, [rel zera_str66]
    mov [rbp-136], rax
    mov rax, 5
    mov [rbp-144], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-144]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L531c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 15
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov rbx, [rbp-248]
    leave
    ret
.L531c:
    lea rax, [rel zera_str67]
    mov [rbp-152], rax
    mov rax, 6
    mov [rbp-160], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-152]
    push rax
    mov rax, [rbp-160]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L533c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 16
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L533c:
    lea rax, [rel zera_str68]
    mov [rbp-168], rax
    mov rax, 5
    mov [rbp-176], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-176]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L535c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 17
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L535c:
    lea rax, [rel zera_str69]
    mov [rbp-184], rax
    mov rax, 6
    mov [rbp-192], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-184]
    push rax
    mov rax, [rbp-192]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L537c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 18
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_parser__blok_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_kw
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L537c:
    lea rax, [rel zera_str70]
    mov [rbp-200], rax
    mov rax, 5
    mov [rbp-208], rax
    lea rax, [rel zera_str71]
    mov [rbp-216], rax
    mov rax, 4
    mov [rbp-224], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-208]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L539
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-216]
    push rax
    mov rax, [rbp-224]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L539
    xor eax, eax
    jmp .L540
.L539:
    mov eax, 1
.L540:
    test rax, rax
    jz .L541c
    lea rax, [rel zera_str72]
    mov [rbp-232], rax
    mov rax, 55
    mov [rbp-240], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-232]
    push rax
    mov rax, [rbp-240]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-248]
    leave
    ret
.L541c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L543
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 58
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L543
    mov eax, 1
    jmp .L544
.L543:
    xor eax, eax
.L544:
    test rax, rax
    jz .L545c
    mov rax, 10
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 61
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L547c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
.L547c:
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L545c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-32], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L549c
    xor eax, eax
    mov rbx, [rbp-248]
    leave
    ret
.L549c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 61
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L551c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 11
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
.L551c:
    mov rax, 19
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-248]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-248]
    leave
    ret
zera_parser__kume_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 176
    mov [rbp-176], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L553c
    lea rax, [rel zera_str73]
    mov [rbp-24], rax
    mov rax, 21
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
.L553c:
    mov rax, 4
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-40], rax
    mov rax, [rbp-40]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    xor eax, eax
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 0
    mov [rbp-72], eax
    lea rax, [rel zera_str74]
    mov [rbp-80], rax
    mov rax, 3
    mov [rbp-88], rax
.L555s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L557c
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
.L557c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L559c
    jmp .L556e
.L559c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L561c
    lea rax, [rel zera_str75]
    mov [rbp-96], rax
    mov rax, 16
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
.L561c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L563c
    lea rax, [rel zera_str76]
    mov [rbp-112], rax
    mov rax, 25
    mov [rbp-120], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
.L563c:
    mov rax, 5
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-64], rax
    mov rax, [rbp-64]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 61
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L565c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 0
    mov [rbp-72], eax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 45
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L567c
    mov rax, 1
    mov [rbp-72], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L567c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L569c
    lea rax, [rel zera_str77]
    mov [rbp-128], rax
    mov rax, 27
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-136]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
.L569c:
    mov rax, [rbp-64]
    lea rax, [rax+8]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov eax, [rbp-72]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L571c
    mov rax, [rbp-64]
    lea rax, [rax+48]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L572e
.L571c:
    mov rax, [rbp-64]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
.L572e:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L565c:
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L573c
    mov rax, [rbp-64]
    mov [rbp-48], rax
    mov rax, [rbp-64]
    mov [rbp-56], rax
    jmp .L574e
.L573c:
    mov rax, [rbp-56]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-64]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    mov [rbp-56], rax
.L574e:
    jmp .L555s
.L556e:
    lea rax, [rel zera_str78]
    mov [rbp-144], rax
    mov rax, 18
    mov [rbp-152], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_kw
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L575c
    lea rax, [rel zera_str79]
    mov [rbp-160], rax
    mov rax, 25
    mov [rbp-168], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-160]
    push rax
    mov rax, [rbp-168]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
.L575c:
    mov rax, [rbp-40]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    mov rbx, [rbp-176]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-176]
    leave
    ret
zera_parser__yapi_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 192
    mov [rbp-192], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-24], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L577c
    lea rax, [rel zera_str80]
    mov [rbp-32], rax
    mov rax, 21
    mov [rbp-40], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L577c:
    mov rax, 6
    push rax
    mov eax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-48], rax
    mov rax, [rbp-48]
    lea rax, [rax+8]
    push rax
    mov eax, [rbp-16]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-48]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    xor eax, eax
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    lea rax, [rel zera_str81]
    mov [rbp-80], rax
    mov rax, 3
    mov [rbp-88], rax
.L579s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L581c
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L581c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L583c
    jmp .L580e
.L583c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L585c
    lea rax, [rel zera_str82]
    mov [rbp-96], rax
    mov rax, 16
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L585c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L587c
    lea rax, [rel zera_str83]
    mov [rbp-112], rax
    mov rax, 26
    mov [rbp-120], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L587c:
    mov rax, 7
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-72], rax
    mov rax, [rbp-72]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    lea rax, [rel zera_str84]
    mov [rbp-128], rax
    mov rax, 16
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 58
    push rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-136]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-72]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L589c
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L589c:
    mov rax, [rbp-72]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L591c
    lea rax, [rel zera_str85]
    mov [rbp-144], rax
    mov rax, 43
    mov [rbp-152], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L591c:
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L593c
    mov rax, [rbp-72]
    mov [rbp-56], rax
    mov rax, [rbp-72]
    mov [rbp-64], rax
    jmp .L594e
.L593c:
    mov rax, [rbp-64]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-72]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    mov [rbp-64], rax
.L594e:
    jmp .L579s
.L580e:
    lea rax, [rel zera_str86]
    mov [rbp-160], rax
    mov rax, 18
    mov [rbp-168], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-160]
    push rax
    mov rax, [rbp-168]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_kw
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L595c
    lea rax, [rel zera_str87]
    mov [rbp-176], rax
    mov rax, 26
    mov [rbp-184], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-184]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
.L595c:
    mov rax, [rbp-48]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    mov rbx, [rbp-192]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-192]
    leave
    ret
zera_parser__fonk_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 240
    mov [rbp-240], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-24], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    mov [rbp-32], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L597c
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L597c:
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L599c
    lea rax, [rel zera_str88]
    mov [rbp-40], rax
    mov rax, 43
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L599c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L601c
    lea rax, [rel zera_str89]
    mov [rbp-56], rax
    mov rax, 26
    mov [rbp-64], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L601c:
    mov rax, 8
    push rax
    mov eax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-72], rax
    mov rax, [rbp-72]
    lea rax, [rax+8]
    push rax
    mov eax, [rbp-16]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-72]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    lea rax, [rel zera_str90]
    mov [rbp-80], rax
    mov rax, 16
    mov [rbp-88], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 40
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    xor eax, eax
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    xor eax, eax
    mov [rbp-112], rax
    xor eax, eax
    mov [rbp-120], rax
    xor eax, eax
    mov [rbp-128], rax
    xor eax, eax
    mov [rbp-136], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 41
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L603c
.L605s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L607c
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L607c:
    xor eax, eax
    mov [rbp-112], rax
.L609s:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L611c
    lea rax, [rel zera_str91]
    mov [rbp-144], rax
    mov rax, 26
    mov [rbp-152], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L611c:
    mov rax, 9
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-120], rax
    mov rax, [rbp-120]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-120]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-96]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L613c
    mov rax, [rbp-120]
    mov [rbp-96], rax
    mov rax, [rbp-120]
    mov [rbp-104], rax
    jmp .L614e
.L613c:
    mov rax, [rbp-104]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-120]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-120]
    mov [rbp-104], rax
.L614e:
    mov rax, [rbp-112]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L615c
    mov rax, [rbp-120]
    mov [rbp-112], rax
.L615c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 44
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L617c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L609s
.L617c:
    jmp .L610e
    jmp .L609s
.L610e:
    lea rax, [rel zera_str92]
    mov [rbp-160], rax
    mov rax, 16
    mov [rbp-168], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 58
    push rax
    mov rax, [rbp-160]
    push rax
    mov rax, [rbp-168]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    mov [rbp-128], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L619c
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L619c:
    mov rax, [rbp-128]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L621c
    lea rax, [rel zera_str93]
    mov [rbp-176], rax
    mov rax, 43
    mov [rbp-184], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-184]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
.L621c:
    mov rax, [rbp-112]
    mov [rbp-136], rax
.L623s:
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L625c
    jmp .L624e
.L625c:
    mov rax, [rbp-136]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-128]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-136], rax
    jmp .L623s
.L624e:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 44
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L627c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L605s
.L627c:
    jmp .L606e
    jmp .L605s
.L606e:
.L603c:
    lea rax, [rel zera_str94]
    mov [rbp-192], rax
    mov rax, 16
    mov [rbp-200], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 41
    push rax
    mov rax, [rbp-192]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-72]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-96]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_parser__blok_coz
    pop rbx
    mov [rbx], rax
    lea rax, [rel zera_str95]
    mov [rbp-208], rax
    mov rax, 3
    mov [rbp-216], rax
    lea rax, [rel zera_str96]
    mov [rbp-224], rax
    mov rax, 18
    mov [rbp-232], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-208]
    push rax
    mov rax, [rbp-216]
    push rax
    mov rax, [rbp-224]
    push rax
    mov rax, [rbp-232]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_kw
    mov rax, [rbp-72]
    mov rbx, [rbp-240]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-240]
    leave
    ret
zera_parser__ust_duzey_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 336
    mov [rbp-336], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    mov [rbp-16], eax
    xor eax, eax
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], eax
    mov rax, 0
    mov [rbp-40], eax
    xor eax, eax
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    lea rax, [rel zera_str97]
    mov [rbp-72], rax
    mov rax, 4
    mov [rbp-80], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L629c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L631c
    lea rax, [rel zera_str98]
    mov [rbp-88], rax
    mov rax, 36
    mov [rbp-96], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-96]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
.L631c:
    mov rax, 2
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-336]
    leave
    ret
.L629c:
    lea rax, [rel zera_str99]
    mov [rbp-104], rax
    mov rax, 5
    mov [rbp-112], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L633c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L635c
    lea rax, [rel zera_str100]
    mov [rbp-120], rax
    mov rax, 22
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
.L635c:
    mov rax, 3
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 91
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L637c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L639s:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L641c
    lea rax, [rel zera_str101]
    mov [rbp-136], rax
    mov rax, 39
    mov [rbp-144], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-144]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
.L641c:
    mov rax, 34
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-64], rax
    mov rax, [rbp-64]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L643c
    mov rax, [rbp-64]
    mov [rbp-48], rax
    mov rax, [rbp-64]
    mov [rbp-56], rax
    jmp .L644e
.L643c:
    mov rax, [rbp-56]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-64]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    mov [rbp-56], rax
.L644e:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 44
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L645c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L639s
.L645c:
    jmp .L640e
    jmp .L639s
.L640e:
    lea rax, [rel zera_str102]
    mov [rbp-152], rax
    mov rax, 16
    mov [rbp-160], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 93
    push rax
    mov rax, [rbp-152]
    push rax
    mov rax, [rbp-160]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, [rbp-24]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
.L637c:
    lea rax, [rel zera_str103]
    mov [rbp-168], rax
    mov rax, 16
    mov [rbp-176], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 61
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-176]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__bekle_op1
    mov rax, 0
    mov [rbp-40], eax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 45
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L647c
    mov rax, 1
    mov [rbp-40], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L647c:
    lea rax, [rel zera_str104]
    mov [rbp-184], rax
    mov rax, 3
    mov [rbp-192], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L649
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L649
    xor eax, eax
    jmp .L650
.L649:
    mov eax, 1
.L650:
    test rax, rax
    jz .L651c
    mov eax, [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L653c
    mov rax, [rbp-24]
    lea rax, [rax+48]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    pop rbx
    mov [rbx], rax
    jmp .L654e
.L653c:
    mov rax, [rbp-24]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
.L654e:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-336]
    leave
    ret
.L651c:
    mov eax, [rbp-40]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L655
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-184]
    push rax
    mov rax, [rbp-192]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L655
    mov eax, 1
    jmp .L656
.L655:
    xor eax, eax
.L656:
    test rax, rax
    jz .L657c
    mov rax, [rbp-24]
    lea rax, [rax+48]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    mov rbx, [rbp-336]
    leave
    ret
.L657c:
    lea rax, [rel zera_str105]
    mov [rbp-200], rax
    mov rax, 35
    mov [rbp-208], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-208]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
.L633c:
    lea rax, [rel zera_str106]
    mov [rbp-216], rax
    mov rax, 4
    mov [rbp-224], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-216]
    push rax
    mov rax, [rbp-224]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L659c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__kume_coz
    mov rbx, [rbp-336]
    leave
    ret
.L659c:
    lea rax, [rel zera_str107]
    mov [rbp-232], rax
    mov rax, 5
    mov [rbp-240], rax
    lea rax, [rel zera_str108]
    mov [rbp-248], rax
    mov rax, 6
    mov [rbp-256], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-232]
    push rax
    mov rax, [rbp-240]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L661c
    mov rax, 1
    mov [rbp-32], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    jmp .L662e
.L661c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-248]
    push rax
    mov rax, [rbp-256]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L663c
    mov rax, 0
    mov [rbp-32], eax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
.L663c:
.L662e:
    lea rax, [rel zera_str109]
    mov [rbp-264], rax
    mov rax, 4
    mov [rbp-272], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-264]
    push rax
    mov rax, [rbp-272]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L665c
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_parser__fonk_coz
    mov rbx, [rbp-336]
    leave
    ret
.L665c:
    lea rax, [rel zera_str110]
    mov [rbp-280], rax
    mov rax, 4
    mov [rbp-288], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-280]
    push rax
    mov rax, [rbp-288]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__kw_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L667c
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_parser__yapi_coz
    mov rbx, [rbp-336]
    leave
    ret
.L667c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L669
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 58
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L669
    mov eax, 1
    jmp .L670
.L669:
    xor eax, eax
.L670:
    test rax, rax
    jz .L671c
    mov rax, 10
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov eax, [rbp-32]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__tip_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 61
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L673c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
.L673c:
    mov rax, [rbp-24]
    mov rbx, [rbp-336]
    leave
    ret
.L671c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L675c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    mov [rbp-296], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L677c
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
.L677c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 61
    push rax
    pop rsi
    pop rdi
    call zera_parser__op1_mi
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L679
    mov rax, [rbp-296]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L679
    mov eax, 1
    jmp .L680
.L679:
    xor eax, eax
.L680:
    test rax, rax
    jz .L681c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ilerlet
    mov rax, 11
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov eax, [rbp-32]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-296]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ifade_coz
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-336]
    leave
    ret
.L681c:
    lea rax, [rel zera_str111]
    mov [rbp-304], rax
    mov rax, 55
    mov [rbp-312], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-304]
    push rax
    mov rax, [rbp-312]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
.L675c:
    lea rax, [rel zera_str112]
    mov [rbp-320], rax
    mov rax, 25
    mov [rbp-328], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-320]
    push rax
    mov rax, [rbp-328]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_parser__hata_ver
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-336]
    leave
    ret
zera_parser__program_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov rax, 1
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_parser__dugum_yeni
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
.L683s:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L685c
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
.L685c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L687c
    jmp .L684e
.L687c:
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_parser__ust_duzey_coz
    mov [rbp-40], rax
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L689
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L689
    xor eax, eax
    jmp .L690
.L689:
    mov eax, 1
.L690:
    test rax, rax
    jz .L691c
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
.L691c:
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L693c
    mov rax, [rbp-40]
    mov [rbp-24], rax
    mov rax, [rbp-40]
    mov [rbp-32], rax
    jmp .L694e
.L693c:
    mov rax, [rbp-32]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    mov [rbp-32], rax
.L694e:
    jmp .L683s
.L684e:
    mov rax, [rbp-16]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_enc__tampon_olustur:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    mov [rbp-16], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 64
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L695c
    mov rax, 64
    mov [rbp-16], rax
.L695c:
    mov rdi, 24
    call __zera_alloc
    mov [rbp-24], rax
    mov rax, [rbp-24]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__tampon_sil:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L697c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L699c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    mov rdi, rax
    call __zera_free
.L699c:
    mov rax, [rbp-8]
    mov rdi, rax
    call __zera_free
.L697c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_enc__tampon_buyut:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-24], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L701c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L701c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    mov [rbp-32], rax
.L703s:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L705c
    jmp .L704e
.L705c:
    mov rax, [rbp-32]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    imul rax, rbx
    mov [rbp-32], rax
    jmp .L703s
.L704e:
    mov rax, [rbp-32]
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-40], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L707c
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
.L707c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-8]
    lea rax, [rax]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_enc__yaz_b8:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_enc__tampon_buyut
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    movzx eax, byte [rbp-16]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__yaz_b16:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    pop rsi
    pop rdi
    call zera_enc__tampon_buyut
    movzx eax, word [rbp-16]
    mov [rbp-24], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__yaz_b32:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    pop rsi
    pop rdi
    call zera_enc__tampon_buyut
    mov eax, [rbp-16]
    mov [rbp-24], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 16
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 24
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__yaz_b64:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    pop rsi
    pop rdi
    call zera_enc__tampon_buyut
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 16
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 24
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 32
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 40
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 56
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__yaz_baytlar:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L709c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L709c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_enc__tampon_buyut
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__yaz_sifirlar:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L711c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
.L711c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_enc__tampon_buyut
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_memory__sfa
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__yama_i32:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 16
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 24
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__yama_b64:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 16
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 24
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 32
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 40
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 56
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    pop rbx
    mov [rbx], al
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__rex:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov [rbp-48], r9
    mov rax, 64
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    and eax, 255
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    and eax, 255
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-48]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    and eax, 255
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    mov [rbp-56], al
    movzx eax, byte [rbp-56]
    push rax
    mov rax, 64
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L713
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L713
    xor eax, eax
    jmp .L714
.L713:
    mov eax, 1
.L714:
    test rax, rax
    jz .L715c
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-56]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L715c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_enc__mrm:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shl rax, cl
    and eax, 255
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__mod_disp:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    mov [rbp-40], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    mov [rbp-48], al
    mov rax, [rbp-32]
    mov [rbp-56], rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L717c
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L719c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 36
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L719c:
    mov rax, [rbp-32]
    push rax
    mov rax, 18446744073709551488
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setge al
    movzx eax, al
    test rax, rax
    jz .L721
    mov rax, [rbp-32]
    push rax
    mov rax, 127
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setle al
    movzx eax, al
    test rax, rax
    jz .L721
    mov eax, 1
    jmp .L722
.L721:
    xor eax, eax
.L722:
    test rax, rax
    jz .L723c
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 36
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L723c:
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 36
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    and eax, 4294967295
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L717c:
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L725
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L725
    mov eax, 1
    jmp .L726
.L725:
    xor eax, eax
.L726:
    test rax, rax
    jz .L727c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L727c:
    mov rax, [rbp-32]
    push rax
    mov rax, 18446744073709551488
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setge al
    movzx eax, al
    test rax, rax
    jz .L729
    mov rax, [rbp-32]
    push rax
    mov rax, 127
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setle al
    movzx eax, al
    test rax, rax
    jz .L729
    mov eax, 1
    jmp .L730
.L729:
    xor eax, eax
.L730:
    test rax, rax
    jz .L731c
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L731c:
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    and eax, 4294967295
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_enc__enc_mov_i:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-24]
    mov [rbp-32], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 18446744071562067968
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setge al
    movzx eax, al
    test rax, rax
    jz .L733
    mov rax, [rbp-24]
    push rax
    mov rax, 2147483647
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setle al
    movzx eax, al
    test rax, rax
    jz .L733
    mov eax, 1
    jmp .L734
.L733:
    xor eax, eax
.L734:
    test rax, rax
    jz .L735c
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 199
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    and eax, 4294967295
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
.L735c:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 184
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__enc_mov32_i:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L737c
    mov rax, [rbp-8]
    push rax
    mov rax, 65
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L737c:
    mov rax, [rbp-8]
    push rax
    mov rax, 184
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_mov_eax_i:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 184
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_enc__enc_movrr:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 137
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_mov32_rr:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 137
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_ldr:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L739c
    mov rax, [rbp-8]
    push rax
    mov rax, 102
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L739c:
    mov rax, 0
    mov [rbp-48], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L741c
    mov rax, 1
    mov [rbp-48], al
.L741c:
    mov rax, 0
    mov [rbp-56], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L745
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L745
    mov eax, 1
    jmp .L746
.L745:
    xor eax, eax
.L746:
    test rax, rax
    jz .L743
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L743
    mov eax, 1
    jmp .L744
.L743:
    xor eax, eax
.L744:
    test rax, rax
    jz .L747c
    mov rax, 1
    mov [rbp-56], al
.L747c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-56]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L749c
    mov rax, [rbp-8]
    push rax
    mov rax, 138
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L750e
.L749c:
    mov rax, [rbp-8]
    push rax
    mov rax, 139
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L750e:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_enc__enc_str:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L751c
    mov rax, [rbp-8]
    push rax
    mov rax, 102
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L751c:
    mov rax, 0
    mov [rbp-48], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L753c
    mov rax, 1
    mov [rbp-48], al
.L753c:
    mov rax, 0
    mov [rbp-56], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L757
    movzx eax, byte [rbp-40]
    movzx eax, al
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L757
    mov eax, 1
    jmp .L758
.L757:
    xor eax, eax
.L758:
    test rax, rax
    jz .L755
    movzx eax, byte [rbp-40]
    movzx eax, al
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L755
    mov eax, 1
    jmp .L756
.L755:
    xor eax, eax
.L756:
    test rax, rax
    jz .L759c
    mov rax, 1
    mov [rbp-56], al
.L759c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-48]
    push rax
    movzx eax, byte [rbp-40]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-56]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L761c
    mov rax, [rbp-8]
    push rax
    mov rax, 136
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L762e
.L761c:
    mov rax, [rbp-8]
    push rax
    mov rax, 137
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L762e:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-40]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_enc__enc_str_i:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-56], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L763c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 198
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, 255
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-56]
    leave
    ret
.L763c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L765c
    mov rax, [rbp-8]
    push rax
    mov rax, 102
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 199
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, 65535
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 65535
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-56]
    leave
    ret
.L765c:
    mov rax, 0
    mov [rbp-48], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L767c
    mov rax, 1
    mov [rbp-48], al
.L767c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-48]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 199
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    and eax, 4294967295
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-56]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-56]
    leave
    ret
zera_enc__enc_lea_rel:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 141
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_ldg:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L769c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 182
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L770e
.L769c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L771c
    mov rax, [rbp-8]
    push rax
    mov rax, 102
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 183
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L772e
.L771c:
    mov rax, 0
    mov [rbp-32], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L773c
    mov rax, 1
    mov [rbp-32], al
.L773c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 139
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L772e:
.L770e:
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__enc_stg:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L775c
    mov rax, [rbp-8]
    push rax
    mov rax, 102
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L775c:
    mov rax, 0
    mov [rbp-32], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L777c
    mov rax, 1
    mov [rbp-32], al
.L777c:
    mov rax, 0
    mov [rbp-40], al
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L781
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L781
    mov eax, 1
    jmp .L782
.L781:
    xor eax, eax
.L782:
    test rax, rax
    jz .L779
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L779
    mov eax, 1
    jmp .L780
.L779:
    xor eax, eax
.L780:
    test rax, rax
    jz .L783c
    mov rax, 1
    mov [rbp-40], al
.L783c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L785c
    mov rax, [rbp-8]
    push rax
    mov rax, 136
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L786e
.L785c:
    mov rax, [rbp-8]
    push rax
    mov rax, 137
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L786e:
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_enc__enc_lea_b:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 141
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__enc_alu_rr:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__enc_alu_i:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 129
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    and eax, 4294967295
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__enc_alu_i32:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 129
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_enc__enc_imul_rr:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 175
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_test_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 133
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_xor32:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 49
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_push_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L787c
    mov rax, [rbp-8]
    push rax
    mov rax, 65
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L787c:
    mov rax, [rbp-8]
    push rax
    mov rax, 80
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_pop_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L789c
    mov rax, [rbp-8]
    push rax
    mov rax, 65
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L789c:
    mov rax, [rbp-8]
    push rax
    mov rax, 88
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    mov rbx, rax
    pop rax
    add rax, rbx
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_jmp_l:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 233
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_enc__enc_jcc_l:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_call_f:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 232
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_enc__enc_call_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L791c
    mov rax, [rbp-8]
    push rax
    mov rax, 65
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L791c:
    mov rax, [rbp-8]
    push rax
    mov rax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, 2
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_leave:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 201
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_enc__enc_ret:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 195
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_enc__enc_syscall:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 5
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_enc__enc_ldzx:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L793c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 182
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L793c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L795c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 183
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L795c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L797c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 139
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L797c:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 139
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mod_disp
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_enc__enc_ldgzx:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L799c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 182
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-32]
    leave
    ret
.L799c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L801c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 183
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-32]
    leave
    ret
.L801c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L803c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 139
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-32]
    leave
    ret
.L803c:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 139
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    mov rax, 5
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_movzx_r:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L805c
    mov rax, 0
    mov [rbp-40], al
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L807
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L807
    mov eax, 1
    jmp .L808
.L807:
    xor eax, eax
.L808:
    test rax, rax
    jz .L809c
    mov rax, 1
    mov [rbp-40], al
.L809c:
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-40]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 182
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L805c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L811c
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 183
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L811c:
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L813c
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov32_rr
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L813c:
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L815c
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
.L815c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_enc__enc_mask_bn:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L817c
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movzx_r
.L817c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_imul_i:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 105
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_neg_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 247
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_not_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 247
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, 2
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_cqo:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 72
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 153
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_enc__enc_idiv_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 247
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, 7
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_div_r:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-16]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 247
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, 6
    push rax
    movzx eax, byte [rbp-16]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_enc__enc_shift_cl:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    movzx eax, byte [rbp-24]
    movzx eax, al
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    mov rcx, rbx
    shr rax, cl
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__rex
    mov rax, [rbp-8]
    push rax
    mov rax, 211
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    movzx eax, byte [rbp-16]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    and rax, rbx
    and eax, 255
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__mrm
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_enc__enc_setcc_al:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 15
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-8]
    push rax
    mov rax, 192
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_elf__yerlesim_hesapla:
    push rbp
    mov rbp, rsp
    sub rsp, 80
    mov [rbp-80], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, 1
    mov [rbp-40], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L819c
    mov rax, 2
    mov [rbp-40], rax
.L819c:
    mov rax, 64
    push rax
    mov rax, 56
    push rax
    mov rax, [rbp-40]
    mov rbx, rax
    pop rax
    imul rax, rbx
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-48], rax
    mov rax, 0
    mov [rbp-56], rax
    mov rax, 0
    mov [rbp-64], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L821c
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-8]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 4096
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-72], rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, 4095
    mov rbx, rax
    pop rax
    and rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-56], rax
    mov rax, 4194304
    push rax
    mov rax, [rbp-56]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-64], rax
.L821c:
    mov rax, [rbp-32]
    lea rax, [rax]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    push rax
    mov rax, 4194304
    push rax
    mov rax, [rbp-48]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-64]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+40]
    push rax
    mov rax, 4194304
    push rax
    mov rax, [rbp-48]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-80]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-80]
    leave
    ret
zera_elf__yama_rip32:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-40], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_elf__yama_veri_ptr:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_b64
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_elf__phdr_yaz:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov [rbp-48], r9
    mov rax, [rbp+16]
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    push rax
    mov eax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-8]
    push rax
    mov rax, 4096
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_elf__elf_olustur:
    push rbp
    mov rbp, rsp
    sub rsp, 112
    mov [rbp-112], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov qword [rbp-72], 0
    mov qword [rbp-64], 0
    mov qword [rbp-56], 0
    mov qword [rbp-48], 0
    mov qword [rbp-40], 0
    mov qword [rbp-32], 0
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    push rax
    lea rax, [rbp-72]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_elf__yerlesim_hesapla
    lea rax, [rbp-72]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 4096
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-80], rax
    mov rax, [rbp-80]
    push rax
    pop rdi
    call zera_enc__tampon_olustur
    mov [rbp-88], rax
    mov rax, [rbp-88]
    push rax
    mov rax, 127
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 69
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 76
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 70
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 2
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-88]
    push rax
    mov rax, 8
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_sifirlar
    mov rax, [rbp-88]
    push rax
    mov rax, 2
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    mov rax, 62
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-88]
    push rax
    lea rax, [rbp-72]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-88]
    push rax
    mov rax, 64
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-88]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    mov rax, [rbp-88]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b32
    mov rax, [rbp-88]
    push rax
    mov rax, 64
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    mov rax, 56
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    lea rax, [rbp-72]
    lea rax, [rax]
    mov rax, [rax]
    and eax, 65535
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    mov rax, 64
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    mov rax, [rbp-88]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b16
    lea rax, [rbp-72]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-96], rax
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    push rax
    mov rax, 4
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 4194304
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_elf__phdr_yaz
    add rsp, 16
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L823c
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    push rax
    mov rax, 4
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    or rax, rbx
    and eax, 255
    push rax
    lea rax, [rbp-72]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    lea rax, [rbp-72]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_elf__phdr_yaz
    add rsp, 16
.L823c:
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yaz_baytlar
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L825c
    lea rax, [rbp-72]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-88]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-104], rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_sifirlar
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yaz_baytlar
.L825c:
    mov rax, [rbp-88]
    mov rbx, [rbp-112]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
zera_elf__elf_dosyaya_yaz:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 577
    push rax
    mov rax, 493
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__ac
    mov [rbp-24], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setl al
    movzx eax, al
    test rax, rax
    jz .L827c
    mov rax, [rbp-24]
    mov rbx, [rbp-40]
    leave
    ret
.L827c:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
    mov [rbp-32], rax
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_io__kapat
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L829c
    mov rax, 0
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, [rbp-40]
    leave
    ret
.L829c:
    mov rax, 0
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__hizala_yukari:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L831c
    mov rax, [rbp-8]
    mov rbx, [rbp-32]
    leave
    ret
.L831c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    xor edx, edx
    div rbx
    mov rax, rdx
    mov [rbp-24], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L833c
    mov rax, [rbp-8]
    mov rbx, [rbp-32]
    leave
    ret
.L833c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_codegen__str_esit:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L835c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
.L835c:
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L837c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
.L837c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_string__esit_uzunluk
    and eax, 4294967295
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__hata_ver:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+240]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L839c
    mov rax, [rbp-8]
    lea rax, [rax+240]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+244]
    push rax
    mov eax, [rbp-16]
    pop rbx
    mov [rbx], eax
    mov rax, [rbp-8]
    lea rax, [rax+248]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+256]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
.L839c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__bn_bayt:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L843
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 98
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L843
    mov eax, 1
    jmp .L844
.L843:
    xor eax, eax
.L844:
    test rax, rax
    jz .L841
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 56
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L841
    mov eax, 1
    jmp .L842
.L841:
    xor eax, eax
.L842:
    test rax, rax
    jz .L845c
    mov rax, 1
    mov rbx, [rbp-24]
    leave
    ret
.L845c:
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L851
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 98
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L851
    mov eax, 1
    jmp .L852
.L851:
    xor eax, eax
.L852:
    test rax, rax
    jz .L849
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 49
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L849
    mov eax, 1
    jmp .L850
.L849:
    xor eax, eax
.L850:
    test rax, rax
    jz .L847
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 54
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L847
    mov eax, 1
    jmp .L848
.L847:
    xor eax, eax
.L848:
    test rax, rax
    jz .L853c
    mov rax, 2
    mov rbx, [rbp-24]
    leave
    ret
.L853c:
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L859
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 98
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L859
    mov eax, 1
    jmp .L860
.L859:
    xor eax, eax
.L860:
    test rax, rax
    jz .L857
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 51
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L857
    mov eax, 1
    jmp .L858
.L857:
    xor eax, eax
.L858:
    test rax, rax
    jz .L855
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 50
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L855
    mov eax, 1
    jmp .L856
.L855:
    xor eax, eax
.L856:
    test rax, rax
    jz .L861c
    mov rax, 4
    mov rbx, [rbp-24]
    leave
    ret
.L861c:
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L867
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 98
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L867
    mov eax, 1
    jmp .L868
.L867:
    xor eax, eax
.L868:
    test rax, rax
    jz .L865
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 54
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L865
    mov eax, 1
    jmp .L866
.L865:
    xor eax, eax
.L866:
    test rax, rax
    jz .L863
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 52
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L863
    mov eax, 1
    jmp .L864
.L863:
    xor eax, eax
.L864:
    test rax, rax
    jz .L869c
    mov rax, 8
    mov rbx, [rbp-24]
    leave
    ret
.L869c:
    mov rax, 0
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_codegen__arg_reg:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L871c
    mov rax, 7
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
.L871c:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L873c
    mov rax, 6
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
.L873c:
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L875c
    mov rax, 2
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
.L875c:
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L877c
    mov rax, 1
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
.L877c:
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L879c
    mov rax, 8
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
.L879c:
    mov rax, 9
    and eax, 255
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_codegen__tip_eleman_boyutu:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L881c
    mov rax, [rbp-16]
    and eax, 255
    and eax, 255
    mov rbx, [rbp-32]
    leave
    ret
.L881c:
    movzx eax, byte [rbp-8]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L883
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L883
    mov eax, 1
    jmp .L884
.L883:
    xor eax, eax
.L884:
    test rax, rax
    jz .L885c
    mov rax, [rbp-24]
    lea rax, [rax+32]
    mov rax, [rax]
    and eax, 255
    and eax, 255
    mov rbx, [rbp-32]
    leave
    ret
.L885c:
    mov rax, 1
    and eax, 255
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_codegen__cg_olustur:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov rdi, 264
    call __zera_alloc
    mov [rbp-8], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 264
    push rax
    pop rsi
    pop rdi
    call zera_memory__sfa
    mov rax, [rbp-8]
    lea rax, [rax]
    push rax
    mov rax, 65536
    push rax
    pop rdi
    call zera_enc__tampon_olustur
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    push rax
    mov rax, 16384
    push rax
    pop rdi
    call zera_enc__tampon_olustur
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    push rax
    mov rax, 16384
    push rax
    pop rdi
    call zera_enc__tampon_olustur
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+144]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+152]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 16
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_sifirlar
    mov rax, [rbp-8]
    lea rax, [rax+192]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_codegen__cg_sil:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-16], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L887c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L889c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_enc__tampon_sil
.L889c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L891c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_enc__tampon_sil
.L891c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L893c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_enc__tampon_sil
.L893c:
    mov rax, [rbp-8]
    mov rdi, rax
    call __zera_free
.L887c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-16]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-16]
    leave
    ret
zera_codegen__cg_modul_ekle:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-56], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rdi, 32
    call __zera_alloc
    mov [rbp-40], rax
    mov rax, [rbp-40]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+24]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L895c
    mov rax, [rbp-8]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    jmp .L896e
.L895c:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-48], rax
.L897s:
    mov rax, [rbp-48]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L899c
    jmp .L898e
.L899c:
    mov rax, [rbp-48]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-48], rax
    jmp .L897s
.L898e:
    mov rax, [rbp-48]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
.L896e:
    mov rax, [rbp-40]
    mov rbx, [rbp-56]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-56]
    leave
    ret
zera_codegen__modul_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-32], rax
.L901s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L903c
    jmp .L902e
.L903c:
    mov rax, [rbp-32]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L905c
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
.L905c:
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L901s
.L902e:
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__yapi_bul_mod:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-40], rax
.L907s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L909c
    jmp .L908e
.L909c:
    mov rax, [rbp-16]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L913
    mov rax, [rbp-40]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L913
    xor eax, eax
    jmp .L914
.L913:
    mov eax, 1
.L914:
    test rax, rax
    jz .L911
    mov rax, [rbp-40]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-40]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L911
    mov eax, 1
    jmp .L912
.L911:
    xor eax, eax
.L912:
    test rax, rax
    jz .L915c
    mov rax, [rbp-40]
    mov rbx, [rbp-48]
    leave
    ret
.L915c:
    mov rax, [rbp-40]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L907s
.L908e:
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_codegen__yapi_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov rax, [rbp-16]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L917c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__modul_bul
    mov [rbp-48], rax
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L919c
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
.L919c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul_mod
    mov rbx, [rbp-64]
    leave
    ret
.L917c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul_mod
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L921c
    mov rax, [rbp-56]
    mov rbx, [rbp-64]
    leave
    ret
.L921c:
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul_mod
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_codegen__alan_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L923c
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
.L923c:
    mov rax, [rbp-8]
    lea rax, [rax+48]
    mov rax, [rax]
    mov [rbp-32], rax
.L925s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L927c
    jmp .L926e
.L927c:
    mov rax, [rbp-32]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L929c
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
.L929c:
    mov rax, [rbp-32]
    lea rax, [rax+48]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L925s
.L926e:
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__kume_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-32], rax
.L931s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L933c
    jmp .L932e
.L933c:
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L935c
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
.L935c:
    mov rax, [rbp-32]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L931s
.L932e:
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__kume_uye_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-40], rax
.L937s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L939c
    jmp .L938e
.L939c:
    mov rax, [rbp-40]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-40]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L941c
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L941c:
    mov rax, [rbp-40]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L937s
.L938e:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_codegen__sabit_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov rax, [rbp-8]
    lea rax, [rax+48]
    mov rax, [rax]
    mov [rbp-48], rax
.L943s:
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L945c
    jmp .L944e
.L945c:
    mov rax, [rbp-48]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L947
    mov rax, [rbp-48]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-48]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L947
    mov eax, 1
    jmp .L948
.L947:
    xor eax, eax
.L948:
    test rax, rax
    jz .L949c
    mov rax, [rbp-48]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L951c
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L951c:
    mov rax, [rbp-8]
    lea rax, [rax+120]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L953c
    mov rax, [rbp-48]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-56], rax
.L955s:
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L957c
    jmp .L956e
.L957c:
    mov rax, [rbp-56]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+120]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+120]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L959c
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
.L959c:
    mov rax, [rbp-56]
    lea rax, [rax+16]
    mov rax, [rax]
    mov [rbp-56], rax
    jmp .L955s
.L956e:
.L953c:
.L949c:
    mov rax, [rbp-48]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-48], rax
    jmp .L943s
.L944e:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_codegen__global_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-40], rax
.L961s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L963c
    jmp .L962e
.L963c:
    mov rax, [rbp-40]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L965
    mov rax, [rbp-40]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-40]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L965
    mov eax, 1
    jmp .L966
.L965:
    xor eax, eax
.L966:
    test rax, rax
    jz .L967c
    mov rax, [rbp-40]
    mov rbx, [rbp-48]
    leave
    ret
.L967c:
    mov rax, [rbp-40]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L961s
.L962e:
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_codegen__fonk_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+64]
    mov rax, [rax]
    mov [rbp-40], rax
.L969s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L971c
    jmp .L970e
.L971c:
    mov rax, [rbp-40]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L973
    mov rax, [rbp-40]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-40]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L973
    mov eax, 1
    jmp .L974
.L973:
    xor eax, eax
.L974:
    test rax, rax
    jz .L975c
    mov rax, [rbp-40]
    mov rbx, [rbp-48]
    leave
    ret
.L975c:
    mov rax, [rbp-40]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L969s
.L970e:
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_codegen__yerel_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+96]
    mov rax, [rax]
    mov [rbp-32], rax
.L977s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L979c
    jmp .L978e
.L979c:
    mov rax, [rbp-32]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L981c
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
.L981c:
    mov rax, [rbp-32]
    lea rax, [rax+64]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L977s
.L978e:
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__tip_dugum_coz:
    push rbp
    mov rbp, rsp
    sub rsp, 176
    mov [rbp-168], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov rax, [rbp-16]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L983c
    lea rax, [rel zera_str113]
    mov [rbp-48], rax
    mov rax, 14
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L983c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 60
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L985c
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__bn_bayt
    mov [rbp-64], rax
    mov rax, [rbp-64]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L987c
    lea rax, [rel zera_str114]
    mov [rbp-72], rax
    mov rax, 24
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L987c:
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-64]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L985c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L989c
    xor eax, eax
    mov [rbp-88], rax
    mov rax, [rbp-16]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L991c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul
    mov [rbp-88], rax
    jmp .L992e
.L991c:
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul
    mov [rbp-88], rax
.L992e:
    mov rax, [rbp-88]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L993c
    lea rax, [rel zera_str115]
    mov [rbp-96], rax
    mov rax, 18
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L993c:
    mov rax, [rbp-24]
    push rax
    mov rax, 3
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-88]
    lea rax, [rax+32]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-88]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L989c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 63
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L995c
    mov rax, [rbp-24]
    push rax
    mov rax, 5
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L995c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 62
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L997c
    mov rax, 0
    mov [rbp-112], al
    mov rax, 0
    mov [rbp-120], rax
    mov rax, 0
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-112]
    push rax
    lea rax, [rbp-120]
    push rax
    lea rax, [rbp-128]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L999c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L999c:
    movzx eax, byte [rbp-112]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1001c
    mov rax, [rbp-24]
    push rax
    mov rax, 2
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-120]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L1001c:
    movzx eax, byte [rbp-112]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1003c
    mov rax, [rbp-24]
    push rax
    mov rax, 4
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-128]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L1003c:
    lea rax, [rel zera_str116]
    mov [rbp-136], rax
    mov rax, 24
    mov [rbp-144], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-144]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
.L997c:
    lea rax, [rel zera_str117]
    mov [rbp-152], rax
    mov rax, 21
    mov [rbp-160], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-152]
    push rax
    mov rax, [rbp-160]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-168]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-168]
    leave
    ret
zera_codegen__metin_havuzuna_ekle:
    push rbp
    mov rbp, rsp
    sub rsp, 80
    mov [rbp-80], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-40], rax
    mov rax, 0
    mov [rbp-48], rax
    mov rax, 0
    mov [rbp-56], rax
    mov rax, 0
    mov [rbp-64], al
    mov rax, 0
    mov [rbp-72], al
.L1005s:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1007c
    jmp .L1006e
.L1007c:
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-48]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-64], al
    movzx eax, byte [rbp-64]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1009
    mov rax, [rbp-48]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L1009
    mov eax, 1
    jmp .L1010
.L1009:
    xor eax, eax
.L1010:
    test rax, rax
    jz .L1011c
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-72], al
    movzx eax, byte [rbp-72]
    push rax
    mov rax, 110
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1013c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 10
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L1014e
.L1013c:
    movzx eax, byte [rbp-72]
    push rax
    mov rax, 116
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1015c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 9
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L1016e
.L1015c:
    movzx eax, byte [rbp-72]
    push rax
    mov rax, 114
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1017c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 13
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L1018e
.L1017c:
    movzx eax, byte [rbp-72]
    push rax
    mov rax, 48
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1019c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    jmp .L1020e
.L1019c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    movzx eax, byte [rbp-72]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
.L1020e:
.L1018e:
.L1016e:
.L1014e:
    mov rax, [rbp-48]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-48], rax
    mov rax, [rbp-56]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-56], rax
    jmp .L1005s
.L1011c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    movzx eax, byte [rbp-64]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-48]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-48], rax
    mov rax, [rbp-56]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-56], rax
    jmp .L1005s
.L1006e:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b8
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    mov rbx, [rbp-80]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-80]
    leave
    ret
zera_codegen__metin_cozulmus_uzunluk:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, 0
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], rax
.L1021s:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1023c
    jmp .L1022e
.L1023c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1025
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L1025
    mov eax, 1
    jmp .L1026
.L1025:
    xor eax, eax
.L1026:
    test rax, rax
    jz .L1027c
    mov rax, [rbp-24]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-24], rax
    jmp .L1028e
.L1027c:
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-24], rax
.L1028e:
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
    jmp .L1021s
.L1022e:
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__yeni_etiket:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+192]
    mov rax, [rax]
    mov [rbp-16], rax
    mov rax, [rbp-8]
    lea rax, [rax+192]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_codegen__etiket_tanimla:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rdi, 24
    call __zera_alloc
    mov [rbp-32], rax
    mov rax, [rbp-32]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+88]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+88]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__etiket_ofset_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+88]
    mov rax, [rax]
    mov [rbp-24], rax
.L1029s:
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1031c
    jmp .L1030e
.L1031c:
    mov rax, [rbp-24]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1033c
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, [rbp-32]
    leave
    ret
.L1033c:
    mov rax, [rbp-24]
    lea rax, [rax+16]
    mov rax, [rax]
    mov [rbp-24], rax
    jmp .L1029s
.L1030e:
    mov rax, 0
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_codegen__fn_fix_ekle:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov [rbp-48], r9
    mov rdi, 48
    call __zera_alloc
    mov [rbp-56], rax
    mov rax, [rbp-56]
    lea rax, [rax]
    push rax
    movzx eax, byte [rbp-16]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-56]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+80]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_codegen__dis_fix_ekle:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-56], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov rdi, 48
    call __zera_alloc
    mov [rbp-48], rax
    mov rax, [rbp-48]
    lea rax, [rax]
    push rax
    movzx eax, byte [rbp-16]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-48]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    lea rax, [rax+32]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+72]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-56]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-56]
    leave
    ret
zera_codegen__pass1_envanter:
    push rbp
    mov rbp, rsp
    sub rsp, 352
    mov [rbp-352], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-16], rax
.L1035s:
    mov rax, [rbp-16]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1037c
    jmp .L1036e
.L1037c:
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-24], rax
.L1039s:
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1041c
    jmp .L1040e
.L1041c:
    mov rax, [rbp-24]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1043c
    mov rdi, 64
    call __zera_alloc
    mov [rbp-32], rax
    mov rax, [rbp-32]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+32]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+40]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+48]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+32]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
.L1043c:
    mov rax, [rbp-24]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-24], rax
    jmp .L1039s
.L1040e:
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-16], rax
    jmp .L1035s
.L1036e:
    mov rax, [rbp-8]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-40], rax
.L1045s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1047c
    jmp .L1046e
.L1047c:
    mov rax, [rbp-8]
    lea rax, [rax+112]
    push rax
    mov rax, [rbp-40]
    lea rax, [rax]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    mov rax, [rbp-40]
    lea rax, [rax+24]
    mov rax, [rax]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-80], rax
.L1049s:
    mov rax, [rbp-80]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1051c
    jmp .L1050e
.L1051c:
    mov rax, 0
    mov [rbp-88], al
    mov rax, 0
    mov [rbp-96], rax
    mov rax, 0
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-88]
    push rax
    lea rax, [rbp-96]
    push rax
    lea rax, [rbp-104]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1053c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-352]
    leave
    ret
.L1053c:
    movzx eax, byte [rbp-88]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1055c
    lea rax, [rel zera_str118]
    mov [rbp-112], rax
    mov rax, 42
    mov [rbp-120], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-352]
    leave
    ret
.L1055c:
    mov rax, 8
    mov [rbp-128], rax
    movzx eax, byte [rbp-88]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1057c
    mov rax, [rbp-96]
    mov [rbp-128], rax
.L1057c:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__hizala_yukari
    mov [rbp-48], rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-56]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1059c
    mov rax, [rbp-128]
    mov [rbp-56], rax
.L1059c:
    mov rdi, 56
    call __zera_alloc
    mov [rbp-136], rax
    mov rax, [rbp-136]
    lea rax, [rax]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+24]
    push rax
    movzx eax, byte [rbp-88]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-136]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-96]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdi
    call zera_codegen__iy_ptr_yap
    push rax
    pop rdi
    call zera_codegen__iy_val
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    lea rax, [rax+48]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-128]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-48], rax
    mov rax, [rbp-64]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1061c
    mov rax, [rbp-136]
    mov [rbp-64], rax
    mov rax, [rbp-136]
    mov [rbp-72], rax
    jmp .L1062e
.L1061c:
    mov rax, [rbp-72]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-136]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-136]
    mov [rbp-72], rax
.L1062e:
    mov rax, [rbp-80]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-80], rax
    jmp .L1049s
.L1050e:
    mov rax, [rbp-40]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-64]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__hizala_yukari
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L1045s
.L1046e:
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-16], rax
.L1063s:
    mov rax, [rbp-16]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1065c
    jmp .L1064e
.L1065c:
    mov rax, [rbp-8]
    lea rax, [rax+112]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-144], rax
.L1067s:
    mov rax, [rbp-144]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1069c
    jmp .L1068e
.L1069c:
    mov rax, [rbp-144]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1071c
    mov rdi, 40
    call __zera_alloc
    mov [rbp-152], rax
    mov rax, [rbp-152]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-152]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-152]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-152]
    lea rax, [rax+24]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-160], rax
    mov rax, [rbp-144]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-168], rax
.L1073s:
    mov rax, [rbp-168]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1075c
    jmp .L1074e
.L1075c:
    mov rax, [rbp-168]
    lea rax, [rax+8]
    mov eax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1077c
    mov rax, [rbp-168]
    lea rax, [rax+48]
    mov rax, [rax]
    mov [rbp-160], rax
.L1077c:
    mov rdi, 32
    call __zera_alloc
    mov [rbp-176], rax
    mov rax, [rbp-176]
    lea rax, [rax]
    push rax
    mov rax, [rbp-168]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-176]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-168]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-176]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-160]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-176]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-152]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-152]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-176]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-160], rax
    mov rax, [rbp-168]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-168], rax
    jmp .L1073s
.L1074e:
    mov rax, [rbp-152]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+40]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-152]
    pop rbx
    mov [rbx], rax
.L1071c:
    mov rax, [rbp-144]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1079c
    mov rdi, 48
    call __zera_alloc
    mov [rbp-184], rax
    mov rax, [rbp-184]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-184]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-184]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-184]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+48]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-184]
    lea rax, [rax+32]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-144]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-192], rax
.L1081s:
    mov rax, [rbp-192]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1083c
    jmp .L1082e
.L1083c:
    mov rdi, 24
    call __zera_alloc
    mov [rbp-200], rax
    mov rax, [rbp-200]
    lea rax, [rax]
    push rax
    mov rax, [rbp-192]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-200]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-192]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-200]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-184]
    lea rax, [rax+32]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-184]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-200]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-192]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-192], rax
    jmp .L1081s
.L1082e:
    mov rax, [rbp-184]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+48]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-184]
    pop rbx
    mov [rbx], rax
.L1079c:
    mov rax, [rbp-144]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1085c
    mov rax, 0
    mov [rbp-208], al
    mov rax, 0
    mov [rbp-216], rax
    mov rax, 0
    mov [rbp-224], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-208]
    push rax
    lea rax, [rbp-216]
    push rax
    lea rax, [rbp-224]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1087c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-352]
    leave
    ret
.L1087c:
    mov rax, 8
    mov [rbp-232], rax
    movzx eax, byte [rbp-208]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1089
    movzx eax, byte [rbp-208]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1089
    xor eax, eax
    jmp .L1090
.L1089:
    mov eax, 1
.L1090:
    test rax, rax
    jz .L1091c
    mov rax, [rbp-216]
    mov [rbp-232], rax
.L1091c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 8
    push rax
    pop rsi
    pop rdi
    call zera_codegen__hizala_yukari
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-240], rax
    mov rax, [rbp-240]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1093c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-240]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_sifirlar
.L1093c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-248], rax
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1095
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 30
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1095
    mov eax, 1
    jmp .L1096
.L1095:
    xor eax, eax
.L1096:
    test rax, rax
    jz .L1097c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    jmp .L1098e
.L1097c:
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1099
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 31
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1099
    mov eax, 1
    jmp .L1100
.L1099:
    xor eax, eax
.L1100:
    test rax, rax
    jz .L1101c
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_b64
    jmp .L1102e
.L1101c:
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-232]
    push rax
    pop rsi
    pop rdi
    call zera_enc__yaz_sifirlar
.L1102e:
.L1098e:
    mov rdi, 64
    call __zera_alloc
    mov [rbp-256], rax
    mov rax, [rbp-256]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-256]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-256]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-256]
    lea rax, [rax+24]
    push rax
    movzx eax, byte [rbp-208]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-256]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-216]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-256]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-224]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-256]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-248]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-256]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+56]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-256]
    pop rbx
    mov [rbx], rax
.L1085c:
    mov rax, [rbp-144]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1103c
    mov rax, 0
    mov [rbp-264], al
    mov rax, 0
    mov [rbp-272], rax
    mov rax, 0
    mov [rbp-280], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-264]
    push rax
    lea rax, [rbp-272]
    push rax
    lea rax, [rbp-280]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1105c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-352]
    leave
    ret
.L1105c:
    mov rdi, 88
    call __zera_alloc
    mov [rbp-288], rax
    mov rax, [rbp-288]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-144]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-144]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+32]
    push rax
    movzx eax, byte [rbp-264]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-288]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-272]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-280]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+56]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+64]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+72]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    xor eax, eax
    mov [rbp-296], rax
    xor eax, eax
    mov [rbp-304], rax
    mov rax, [rbp-144]
    lea rax, [rax+64]
    mov rax, [rax]
    mov [rbp-312], rax
.L1107s:
    mov rax, [rbp-312]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1109c
    jmp .L1108e
.L1109c:
    mov rax, 0
    mov [rbp-320], al
    mov rax, 0
    mov [rbp-328], rax
    mov rax, 0
    mov [rbp-336], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-312]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-320]
    push rax
    lea rax, [rbp-328]
    push rax
    lea rax, [rbp-336]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1111c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-352]
    leave
    ret
.L1111c:
    mov rdi, 48
    call __zera_alloc
    mov [rbp-344], rax
    mov rax, [rbp-344]
    lea rax, [rax]
    push rax
    mov rax, [rbp-312]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-344]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-312]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-344]
    lea rax, [rax+16]
    push rax
    movzx eax, byte [rbp-320]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-344]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-328]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-344]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-336]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-344]
    lea rax, [rax+40]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-296]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1113c
    mov rax, [rbp-344]
    mov [rbp-296], rax
    mov rax, [rbp-344]
    mov [rbp-304], rax
    jmp .L1114e
.L1113c:
    mov rax, [rbp-304]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-344]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-344]
    mov [rbp-304], rax
.L1114e:
    mov rax, [rbp-288]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-288]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-312]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-312], rax
    jmp .L1107s
.L1108e:
    mov rax, [rbp-288]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-296]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-288]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+64]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-288]
    pop rbx
    mov [rbx], rax
.L1103c:
    mov rax, [rbp-144]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-144], rax
    jmp .L1067s
.L1068e:
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-16], rax
    jmp .L1063s
.L1064e:
    mov rax, [rbp-8]
    lea rax, [rax+128]
    push rax
    mov rdi, 88
    call __zera_alloc
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+128]
    mov rax, [rax]
    push rax
    mov rax, 88
    push rax
    pop rsi
    pop rdi
    call zera_memory__sfa
    mov rax, [rbp-8]
    lea rax, [rax+136]
    push rax
    mov rdi, 88
    call __zera_alloc
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+136]
    mov rax, [rax]
    push rax
    mov rax, 88
    push rax
    pop rsi
    pop rdi
    call zera_memory__sfa
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-352]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-352]
    leave
    ret
zera_codegen__iy_ptr_yap:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    leave
    ret
    xor eax, eax
    leave
    ret
zera_codegen__iy_val:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    leave
    ret
    xor eax, eax
    leave
    ret
zera_codegen__yuva_ayir:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+168]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__hizala_yukari
    mov [rbp-32], rax
    mov rax, [rbp-8]
    lea rax, [rax+168]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+168]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+176]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1115c
    mov rax, [rbp-8]
    lea rax, [rax+176]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+168]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
.L1115c:
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__yerel_ekle:
    push rbp
    mov rbp, rsp
    sub rsp, 80
    mov [rbp-72], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    mov [rbp-48], r9
    mov rax, [rbp+16]
    mov [rbp-56], rax
    mov rdi, 72
    call __zera_alloc
    mov [rbp-64], rax
    mov rax, [rbp-64]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+24]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-64]
    lea rax, [rax+25]
    push rax
    movzx eax, byte [rbp-40]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-64]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-56]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+48]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-64]
    lea rax, [rax+56]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+96]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+96]
    push rax
    mov rax, [rbp-64]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    mov rbx, [rbp-72]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-72]
    leave
    ret
zera_codegen__adres_yukle_yerel:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-16]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1117c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 5
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_lea_b
    jmp .L1118e
.L1117c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_lea_b
.L1118e:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_codegen__deger_yukle_yerel:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-16]
    lea rax, [rax+25]
    movzx eax, byte [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1119c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    movzx eax, byte [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__adres_yukle_yerel
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
.L1119c:
    mov rax, [rbp-16]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1121c
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 8
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 5
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    jmp .L1122e
.L1121c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 8
    push rax
    movzx eax, byte [rbp-24]
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
.L1122e:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_codegen__tip_son_ayarla:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov rax, [rbp-8]
    lea rax, [rax+200]
    push rax
    movzx eax, byte [rbp-16]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+208]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+216]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+224]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+225]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+232]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__lvalue_adres_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 224
    mov [rbp-224], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1123c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    mov [rbp-40], rax
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1125c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__adres_yukle_yerel
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1125c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__global_bul
    mov [rbp-48], rax
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1127c
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_lea_rel
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-48]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-48]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1129c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-48]
    lea rax, [rax+32]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    jmp .L1130e
.L1129c:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
.L1130e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1127c:
    lea rax, [rel zera_str119]
    mov [rbp-64], rax
    mov rax, 21
    mov [rbp-72], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1123c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 40
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1131c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1133c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1133c:
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__bn_bayt
    mov [rbp-80], rax
    mov rax, [rbp-80]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1135c
    lea rax, [rel zera_str120]
    mov [rbp-88], rax
    mov rax, 26
    mov [rbp-96], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-96]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1135c:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-80]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1131c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1137c
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1139c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__modul_bul
    mov [rbp-104], rax
    mov rax, [rbp-104]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1141
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1141
    mov eax, 1
    jmp .L1142
.L1141:
    xor eax, eax
.L1142:
    test rax, rax
    jz .L1143c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__global_bul
    mov [rbp-112], rax
    mov rax, [rbp-112]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1145c
    lea rax, [rel zera_str121]
    mov [rbp-120], rax
    mov rax, 24
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1145c:
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_lea_rel
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-112]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-112]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1147c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-112]
    lea rax, [rax+32]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    jmp .L1148e
.L1147c:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
.L1148e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1143c:
.L1139c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1149c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1149c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1151
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1151
    mov eax, 1
    jmp .L1152
.L1151:
    xor eax, eax
.L1152:
    test rax, rax
    jz .L1153c
    lea rax, [rel zera_str122]
    mov [rbp-144], rax
    mov rax, 37
    mov [rbp-152], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1153c:
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__alan_bul
    mov [rbp-160], rax
    mov rax, [rbp-160]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1155c
    lea rax, [rel zera_str123]
    mov [rbp-168], rax
    mov rax, 21
    mov [rbp-176], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-176]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1155c:
    mov rax, [rbp-160]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1157c
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-160]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_lea_b
.L1157c:
    mov rax, [rbp-160]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1159c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-160]
    lea rax, [rax+32]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    jmp .L1160e
.L1159c:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    pop rbx
    mov [rbx], rax
.L1160e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1137c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 38
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1161c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1163c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1163c:
    mov rax, 1
    mov [rbp-184], rax
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1165c
    mov rax, [rbp-8]
    lea rax, [rax+208]
    mov rax, [rax]
    mov [rbp-184], rax
    jmp .L1166e
.L1165c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1167
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1167
    mov eax, 1
    jmp .L1168
.L1167:
    xor eax, eax
.L1168:
    test rax, rax
    jz .L1169c
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-184], rax
    jmp .L1170e
.L1169c:
    lea rax, [rel zera_str124]
    mov [rbp-192], rax
    mov rax, 29
    mov [rbp-200], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-192]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1170e:
.L1166e:
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1171c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1171c:
    mov rax, [rbp-184]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1173c
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-184]
    and eax, 4294967295
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_imul_i
.L1173c:
    mov rax, [rbp-32]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-184]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
.L1161c:
    lea rax, [rel zera_str125]
    mov [rbp-208], rax
    mov rax, 21
    mov [rbp-216], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-208]
    push rax
    mov rax, [rbp-216]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-224]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-224]
    leave
    ret
zera_codegen__boyut_hiza_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 112
    mov [rbp-112], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1175
    mov rax, [rbp-32]
    lea rax, [rax+80]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L1175
    xor eax, eax
    jmp .L1176
.L1175:
    mov eax, 1
.L1176:
    test rax, rax
    jz .L1177c
    lea rax, [rel zera_str126]
    mov [rbp-40], rax
    mov rax, 31
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-112]
    leave
    ret
.L1177c:
    mov rax, 0
    mov [rbp-56], rax
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 44
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1179c
    mov rax, 0
    mov [rbp-64], al
    mov rax, 0
    mov [rbp-72], rax
    mov rax, 0
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-64]
    push rax
    lea rax, [rbp-72]
    push rax
    lea rax, [rbp-80]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1181c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-112]
    leave
    ret
.L1181c:
    movzx eax, byte [rbp-64]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1183c
    mov rax, [rbp-72]
    mov [rbp-56], rax
    jmp .L1184e
.L1183c:
    mov rax, 8
    mov [rbp-56], rax
.L1184e:
    jmp .L1180e
.L1179c:
    xor eax, eax
    mov [rbp-88], rax
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1185c
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul
    mov [rbp-88], rax
    jmp .L1186e
.L1185c:
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1187
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1187
    mov eax, 1
    jmp .L1188
.L1187:
    xor eax, eax
.L1188:
    test rax, rax
    jz .L1189c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yapi_bul
    mov [rbp-88], rax
.L1189c:
.L1186e:
    mov rax, [rbp-88]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1191c
    lea rax, [rel zera_str127]
    mov [rbp-96], rax
    mov rax, 28
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-112]
    leave
    ret
.L1191c:
    mov eax, [rbp-24]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1193c
    mov rax, [rbp-88]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-56], rax
    jmp .L1194e
.L1193c:
    mov rax, [rbp-88]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-56], rax
.L1194e:
.L1180e:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-112]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
zera_codegen__adres_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 144
    mov [rbp-144], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1195
    mov rax, [rbp-24]
    lea rax, [rax+80]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L1195
    xor eax, eax
    jmp .L1196
.L1195:
    mov eax, 1
.L1196:
    test rax, rax
    jz .L1197c
    lea rax, [rel zera_str128]
    mov [rbp-32], rax
    mov rax, 28
    mov [rbp-40], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1197c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-48], rax
    mov rax, [rbp-24]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1199c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1201c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__adres_yukle_yerel
    mov rax, [rbp-56]
    lea rax, [rax+25]
    movzx eax, byte [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1203c
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, 8
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    jmp .L1204e
.L1203c:
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
.L1204e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1201c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fonk_bul
    mov [rbp-64], rax
    mov rax, [rbp-64]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1205c
    mov rax, [rbp-48]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_lea_rel
    mov [rbp-72], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, 5
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1205c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__global_bul
    mov [rbp-80], rax
    mov rax, [rbp-80]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1207c
    mov rax, [rbp-48]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_lea_rel
    mov [rbp-88], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-88]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-80]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1209c
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, 8
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    jmp .L1210e
.L1209c:
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
.L1210e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1207c:
    lea rax, [rel zera_str129]
    mov [rbp-96], rax
    mov rax, 25
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1199c:
    mov rax, [rbp-24]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1211
    mov rax, [rbp-24]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1211
    mov eax, 1
    jmp .L1212
.L1211:
    xor eax, eax
.L1212:
    test rax, rax
    jz .L1213c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__modul_bul
    mov [rbp-112], rax
    mov rax, [rbp-112]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1215
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1215
    mov eax, 1
    jmp .L1216
.L1215:
    xor eax, eax
.L1216:
    test rax, rax
    jz .L1217c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fonk_bul
    mov [rbp-120], rax
    mov rax, [rbp-120]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1219c
    mov rax, [rbp-48]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_lea_rel
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, 5
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1219c:
.L1217c:
.L1213c:
    mov rax, 8
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-24]
    push rax
    lea rax, [rbp-136]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__lvalue_adres_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1221c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
.L1221c:
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-144]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-144]
    leave
    ret
zera_codegen__be_bc_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 112
    mov [rbp-104], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1225
    mov rax, [rbp-32]
    lea rax, [rax+80]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1225
    xor eax, eax
    jmp .L1226
.L1225:
    mov eax, 1
.L1226:
    test rax, rax
    jnz .L1223
    mov rax, [rbp-32]
    lea rax, [rax+80]
    mov rax, [rax]
    lea rax, [rax+80]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L1223
    xor eax, eax
    jmp .L1224
.L1223:
    mov eax, 1
.L1224:
    test rax, rax
    jz .L1227c
    lea rax, [rel zera_str130]
    mov [rbp-40], rax
    mov rax, 26
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-104]
    leave
    ret
.L1227c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1229c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-104]
    leave
    ret
.L1229c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    mov [rbp-64], al
    mov rax, [rbp-8]
    lea rax, [rax+208]
    mov rax, [rax]
    mov [rbp-72], rax
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    mov [rbp-80], rax
    movzx eax, byte [rbp-64]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1231c
    lea rax, [rel zera_str131]
    mov [rbp-88], rax
    mov rax, 53
    mov [rbp-96], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-96]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-104]
    leave
    ret
.L1231c:
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+80]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1233c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-104]
    leave
    ret
.L1233c:
    mov rax, [rbp-56]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov eax, [rbp-24]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1235c
    mov rax, [rbp-56]
    push rax
    mov rax, 41
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    jmp .L1236e
.L1235c:
    mov rax, [rbp-56]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
.L1236e:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-64]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-104]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-104]
    leave
    ret
zera_codegen__sistem_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 80
    mov [rbp-72], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-40], rax
.L1237s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1239c
    jmp .L1238e
.L1239c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1241c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-72]
    leave
    ret
.L1241c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
    mov rax, [rbp-40]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L1237s
.L1238e:
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1243
    mov rax, [rbp-32]
    push rax
    mov rax, 7
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jnz .L1243
    xor eax, eax
    jmp .L1244
.L1243:
    mov eax, 1
.L1244:
    test rax, rax
    jz .L1245c
    lea rax, [rel zera_str132]
    mov [rbp-48], rax
    mov rax, 25
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-72]
    leave
    ret
.L1245c:
    mov rax, [rbp-32]
    mov [rbp-64], rax
.L1247s:
    mov rax, [rbp-64]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1249c
    jmp .L1248e
.L1249c:
    mov rax, [rbp-64]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-64], rax
    mov rax, [rbp-64]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1251c
    mov rax, [rbp-24]
    push rax
    mov rax, 9
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1252e
.L1251c:
    mov rax, [rbp-64]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1253c
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1254e
.L1253c:
    mov rax, [rbp-64]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1255c
    mov rax, [rbp-24]
    push rax
    mov rax, 10
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1256e
.L1255c:
    mov rax, [rbp-64]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1257c
    mov rax, [rbp-24]
    push rax
    mov rax, 2
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1258e
.L1257c:
    mov rax, [rbp-64]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1259c
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1260e
.L1259c:
    mov rax, [rbp-64]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1261c
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1262e
.L1261c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
.L1262e:
.L1260e:
.L1258e:
.L1256e:
.L1254e:
.L1252e:
    jmp .L1247s
.L1248e:
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_syscall
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-72]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-72]
    leave
    ret
zera_codegen__arg_al:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], rax
.L1263s:
    mov rax, [rbp-24]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1265c
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
.L1265c:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1267c
    mov rax, [rbp-24]
    mov rbx, [rbp-40]
    leave
    ret
.L1267c:
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
    mov rax, [rbp-24]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-24], rax
    jmp .L1263s
.L1264e:
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_codegen__cagri_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 304
    mov [rbp-304], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1269
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1269
    mov eax, 1
    jmp .L1270
.L1269:
    xor eax, eax
.L1270:
    test rax, rax
    jz .L1271c
    lea rax, [rel zera_str133]
    mov [rbp-40], rax
    mov rax, 5
    mov [rbp-48], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1273c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__adres_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1273c:
    lea rax, [rel zera_str134]
    mov [rbp-56], rax
    mov rax, 5
    mov [rbp-64], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1275c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__boyut_hiza_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1275c:
    lea rax, [rel zera_str135]
    mov [rbp-72], rax
    mov rax, 4
    mov [rbp-80], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1277c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__boyut_hiza_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1277c:
    lea rax, [rel zera_str136]
    mov [rbp-88], rax
    mov rax, 2
    mov [rbp-96], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-96]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1279c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__be_bc_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1279c:
    lea rax, [rel zera_str137]
    mov [rbp-104], rax
    mov rax, 2
    mov [rbp-112], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1281c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__be_bc_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1281c:
    lea rax, [rel zera_str138]
    mov [rbp-120], rax
    mov rax, 6
    mov [rbp-128], rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1283c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__sistem_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1283c:
.L1271c:
    xor eax, eax
    mov [rbp-136], rax
    mov rax, 0
    mov [rbp-144], rax
    mov rax, 0
    mov [rbp-152], eax
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1285c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    mov [rbp-160], rax
    mov rax, [rbp-160]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1287c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-160]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__deger_yukle_yerel
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-144], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-144]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 1
    mov [rbp-152], eax
    jmp .L1288e
.L1287c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fonk_bul
    mov [rbp-136], rax
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1289c
    lea rax, [rel zera_str139]
    mov [rbp-168], rax
    mov rax, 20
    mov [rbp-176], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-176]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1289c:
.L1288e:
    jmp .L1286e
.L1285c:
    mov rax, [rbp-32]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1291
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1291
    mov eax, 1
    jmp .L1292
.L1291:
    xor eax, eax
.L1292:
    test rax, rax
    jz .L1293c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__modul_bul
    mov [rbp-184], rax
    mov rax, [rbp-184]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1295
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1295
    mov eax, 1
    jmp .L1296
.L1295:
    xor eax, eax
.L1296:
    test rax, rax
    jz .L1297c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-184]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fonk_bul
    mov [rbp-136], rax
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1299c
    lea rax, [rel zera_str140]
    mov [rbp-192], rax
    mov rax, 27
    mov [rbp-200], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-192]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1299c:
    jmp .L1298e
.L1297c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1301c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1301c:
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-144], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-144]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 1
    mov [rbp-152], eax
.L1298e:
    jmp .L1294e
.L1293c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1303c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1303c:
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-144], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-144]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 1
    mov [rbp-152], eax
.L1294e:
.L1286e:
    mov rax, 0
    mov [rbp-208], rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-216], rax
.L1305s:
    mov rax, [rbp-216]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1307c
    jmp .L1306e
.L1307c:
    mov rax, [rbp-208]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-208], rax
    mov rax, [rbp-216]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-216], rax
    jmp .L1305s
.L1306e:
    mov eax, [rbp-152]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1309
    mov rax, [rbp-208]
    push rax
    mov rax, [rbp-136]
    lea rax, [rax+64]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1309
    mov eax, 1
    jmp .L1310
.L1309:
    xor eax, eax
.L1310:
    test rax, rax
    jz .L1311c
    lea rax, [rel zera_str141]
    mov [rbp-224], rax
    mov rax, 36
    mov [rbp-232], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-224]
    push rax
    mov rax, [rbp-232]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1311c:
    mov rax, 0
    mov [rbp-240], rax
    mov rax, [rbp-208]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1313c
    mov rax, [rbp-208]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-240], rax
    mov rax, [rbp-208]
    mov [rbp-248], rax
.L1315s:
    mov rax, [rbp-248]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setbe al
    movzx eax, al
    test rax, rax
    jz .L1317c
    jmp .L1316e
.L1317c:
    mov rax, [rbp-248]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-248], rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    mov rax, [rbp-248]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__arg_al
    mov [rbp-256], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-256]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1319c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1319c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    jmp .L1315s
.L1316e:
.L1313c:
    mov rax, [rbp-208]
    mov [rbp-264], rax
    mov rax, [rbp-264]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1321c
    mov rax, 6
    mov [rbp-264], rax
.L1321c:
    mov rax, 0
    mov [rbp-272], rax
.L1323s:
    mov rax, [rbp-272]
    push rax
    mov rax, [rbp-264]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1325c
    jmp .L1324e
.L1325c:
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    mov rax, [rbp-272]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__arg_al
    mov [rbp-280], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-280]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1327c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1327c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-272]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-272], rax
    jmp .L1323s
.L1324e:
    mov rax, [rbp-264]
    mov [rbp-288], rax
.L1329s:
    mov rax, [rbp-288]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1331c
    jmp .L1330e
.L1331c:
    mov rax, [rbp-288]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-288], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-288]
    push rax
    pop rdi
    call zera_codegen__arg_reg
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    jmp .L1329s
.L1330e:
    mov eax, [rbp-152]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1333c
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 11
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-144]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    mov rax, [rbp-24]
    push rax
    mov rax, 11
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_call_r
    jmp .L1334e
.L1333c:
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_call_f
    mov [rbp-296], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-296]
    push rax
    mov rax, [rbp-136]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
.L1334e:
    mov rax, [rbp-240]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1335c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-240]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    imul rax, rbx
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_i
.L1335c:
    mov eax, [rbp-152]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1337c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-136]
    lea rax, [rax+32]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-136]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    mov rax, [rbp-136]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    jmp .L1338e
.L1337c:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
.L1338e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-304]
    leave
    ret
zera_codegen__ikili_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 320
    mov [rbp-320], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-40], rax
    lea rax, [rel zera_str142]
    mov [rbp-48], rax
    mov rax, 2
    mov [rbp-56], rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1339c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-64], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-72], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1341c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1341c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 132
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-80]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-64]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1343c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1343c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 132
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-88], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-88]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-64]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov32_i
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_jmp_l
    mov [rbp-96], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-96]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-72]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1339c:
    lea rax, [rel zera_str143]
    mov [rbp-104], rax
    mov rax, 4
    mov [rbp-112], rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1345c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-120], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1347c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1347c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 133
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-120]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1349c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1349c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 133
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-144], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-144]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-120]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_jmp_l
    mov [rbp-152], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-152]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-128]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov32_i
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1345c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1351c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1351c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    mov [rbp-160], al
    mov rax, [rbp-8]
    lea rax, [rax+208]
    mov rax, [rax]
    mov [rbp-168], rax
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    mov [rbp-176], rax
    mov rax, [rbp-8]
    lea rax, [rax+224]
    movzx eax, byte [rax]
    mov [rbp-184], al
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1353c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1353c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    mov [rbp-192], al
    mov rax, [rbp-8]
    lea rax, [rax+224]
    movzx eax, byte [rax]
    mov [rbp-200], al
    mov rax, [rbp-24]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov rax, 0
    mov [rbp-208], eax
    mov rax, 0
    mov [rbp-216], eax
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1357
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1357
    xor eax, eax
    jmp .L1358
.L1357:
    mov eax, 1
.L1358:
    test rax, rax
    jnz .L1355
    movzx eax, byte [rbp-160]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1355
    xor eax, eax
    jmp .L1356
.L1355:
    mov eax, 1
.L1356:
    test rax, rax
    jz .L1359c
    mov rax, 1
    mov [rbp-208], eax
.L1359c:
    movzx eax, byte [rbp-192]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1363
    movzx eax, byte [rbp-192]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1363
    xor eax, eax
    jmp .L1364
.L1363:
    mov eax, 1
.L1364:
    test rax, rax
    jnz .L1361
    movzx eax, byte [rbp-192]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1361
    xor eax, eax
    jmp .L1362
.L1361:
    mov eax, 1
.L1362:
    test rax, rax
    jz .L1365c
    mov rax, 1
    mov [rbp-216], eax
.L1365c:
    mov rax, 0
    mov [rbp-224], eax
    movzx eax, byte [rbp-184]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1367
    movzx eax, byte [rbp-200]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1367
    xor eax, eax
    jmp .L1368
.L1367:
    mov eax, 1
.L1368:
    test rax, rax
    jz .L1369c
    mov rax, 1
    mov [rbp-224], eax
.L1369c:
    mov rax, [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1371c
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-232], al
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 43
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1373c
    mov eax, [rbp-208]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1375
    mov eax, [rbp-216]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1375
    xor eax, eax
    jmp .L1376
.L1375:
    mov eax, 1
.L1376:
    test rax, rax
    jz .L1377c
    lea rax, [rel zera_str144]
    mov [rbp-240], rax
    mov rax, 51
    mov [rbp-248], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-240]
    push rax
    mov rax, [rbp-248]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1377c:
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1373c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1379c
    mov eax, [rbp-208]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1381
    mov eax, [rbp-216]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1381
    mov eax, 1
    jmp .L1382
.L1381:
    xor eax, eax
.L1382:
    test rax, rax
    jz .L1383c
    mov rax, [rbp-24]
    push rax
    mov rax, 41
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1383c:
    mov eax, [rbp-208]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1385
    mov eax, [rbp-216]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1385
    xor eax, eax
    jmp .L1386
.L1385:
    mov eax, 1
.L1386:
    test rax, rax
    jz .L1387c
    lea rax, [rel zera_str145]
    mov [rbp-256], rax
    mov rax, 62
    mov [rbp-264], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-256]
    push rax
    mov rax, [rbp-264]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1387c:
    mov rax, [rbp-24]
    push rax
    mov rax, 41
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1379c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 42
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1389c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_imul_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1389c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1391
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 59
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1391
    xor eax, eax
    jmp .L1392
.L1391:
    mov eax, 1
.L1392:
    test rax, rax
    jz .L1393c
    mov eax, [rbp-224]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1395c
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_cqo
    mov rax, [rbp-24]
    push rax
    mov rax, 3
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_idiv_r
    jmp .L1396e
.L1395c:
    mov rax, [rbp-24]
    push rax
    mov rax, 2
    push rax
    mov rax, 2
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-24]
    push rax
    mov rax, 3
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_div_r
.L1396e:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 59
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1397c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 2
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
.L1397c:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1393c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 64
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1399c
    mov rax, [rbp-24]
    push rax
    mov rax, 33
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1399c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1401c
    mov rax, [rbp-24]
    push rax
    mov rax, 9
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1401c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 35
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1403c
    mov rax, [rbp-24]
    push rax
    mov rax, 49
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1403c:
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 60
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1405
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 62
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1405
    xor eax, eax
    jmp .L1406
.L1405:
    mov eax, 1
.L1406:
    test rax, rax
    jz .L1407c
    mov rax, [rbp-24]
    push rax
    mov rax, 57
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, 146
    mov [rbp-272], al
    movzx eax, byte [rbp-232]
    push rax
    mov rax, 60
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1409c
    mov eax, [rbp-224]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1411c
    mov rax, 156
    mov [rbp-272], al
    jmp .L1412e
.L1411c:
    mov rax, 146
    mov [rbp-272], al
.L1412e:
    jmp .L1410e
.L1409c:
    mov eax, [rbp-224]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1413c
    mov rax, 159
    mov [rbp-272], al
    jmp .L1414e
.L1413c:
    mov rax, 151
    mov [rbp-272], al
.L1414e:
.L1410e:
    mov rax, [rbp-24]
    push rax
    movzx eax, byte [rbp-272]
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_setcc_al
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movzx_r
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1407c:
.L1371c:
    mov rax, [rbp-40]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1415c
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-280], al
    mov rax, [rbp-32]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    mov [rbp-288], al
    movzx eax, byte [rbp-280]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1417
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1417
    mov eax, 1
    jmp .L1418
.L1417:
    xor eax, eax
.L1418:
    test rax, rax
    jz .L1419c
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 3
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 4
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_shift_cl
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1419c:
    movzx eax, byte [rbp-280]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1421
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 92
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1421
    mov eax, 1
    jmp .L1422
.L1421:
    xor eax, eax
.L1422:
    test rax, rax
    jz .L1423c
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 3
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov eax, [rbp-224]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1425c
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_shift_cl
    jmp .L1426e
.L1425c:
    mov rax, [rbp-24]
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_shift_cl
.L1426e:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1423c:
    mov rax, [rbp-24]
    push rax
    mov rax, 57
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, 148
    mov [rbp-296], al
    movzx eax, byte [rbp-280]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1427
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1427
    mov eax, 1
    jmp .L1428
.L1427:
    xor eax, eax
.L1428:
    test rax, rax
    jz .L1429c
    mov rax, 148
    mov [rbp-296], al
    jmp .L1430e
.L1429c:
    movzx eax, byte [rbp-280]
    push rax
    mov rax, 33
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1431
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1431
    mov eax, 1
    jmp .L1432
.L1431:
    xor eax, eax
.L1432:
    test rax, rax
    jz .L1433c
    mov rax, 149
    mov [rbp-296], al
    jmp .L1434e
.L1433c:
    movzx eax, byte [rbp-280]
    push rax
    mov rax, 60
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1435
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 61
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1435
    mov eax, 1
    jmp .L1436
.L1435:
    xor eax, eax
.L1436:
    test rax, rax
    jz .L1437c
    mov eax, [rbp-224]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1439c
    mov rax, 158
    mov [rbp-296], al
    jmp .L1440e
.L1439c:
    mov rax, 150
    mov [rbp-296], al
.L1440e:
    jmp .L1438e
.L1437c:
    mov eax, [rbp-224]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1441c
    mov rax, 157
    mov [rbp-296], al
    jmp .L1442e
.L1441c:
    mov rax, 147
    mov [rbp-296], al
.L1442e:
.L1438e:
.L1434e:
.L1430e:
    mov rax, [rbp-24]
    push rax
    movzx eax, byte [rbp-296]
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_setcc_al
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movzx_r
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
.L1415c:
    lea rax, [rel zera_str146]
    mov [rbp-304], rax
    mov rax, 22
    mov [rbp-312], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-304]
    push rax
    mov rax, [rbp-312]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-320]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-320]
    leave
    ret
zera_codegen__ifade_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 432
    mov [rbp-424], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 30
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1443
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 31
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1443
    xor eax, eax
    jmp .L1444
.L1443:
    mov eax, 1
.L1444:
    test rax, rax
    jz .L1445c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1445c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 33
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1447c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, 1
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1447c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 32
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1449c
    mov rax, 0
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    lea rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__metin_havuzuna_ekle
    mov [rbp-40], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_lea_rel
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, 1
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, [rbp-8]
    lea rax, [rax+225]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+232]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1449c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1451c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1453c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__deger_yukle_yerel
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+25]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, [rbp-8]
    lea rax, [rax+225]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+48]
    movzx eax, byte [rax]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    lea rax, [rax+232]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+56]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1453c:
    mov rax, 0
    mov [rbp-64], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    lea rax, [rbp-64]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__sabit_bul
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1455c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1455c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__global_bul
    mov [rbp-72], rax
    mov rax, [rbp-72]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1457c
    mov rax, 8
    mov [rbp-80], rax
    mov rax, [rbp-72]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1459c
    mov rax, [rbp-72]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-80], rax
.L1459c:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-80]
    and eax, 255
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldgzx
    mov [rbp-88], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-88]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-72]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-72]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-72]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-72]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1457c:
    lea rax, [rel zera_str147]
    mov [rbp-96], rax
    mov rax, 17
    mov [rbp-104], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1451c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 35
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1461c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1463c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1463c:
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1465
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1465
    mov eax, 1
    jmp .L1466
.L1465:
    xor eax, eax
.L1466:
    test rax, rax
    jz .L1467c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_neg_r
    jmp .L1468e
.L1467c:
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1469
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 126
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1469
    mov eax, 1
    jmp .L1470
.L1469:
    xor eax, eax
.L1470:
    test rax, rax
    jz .L1471c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_not_r
    jmp .L1472e
.L1471c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 148
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_setcc_al
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movzx_r
.L1472e:
.L1468e:
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1461c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 36
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1473c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ikili_uret
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1473c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 42
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1475c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1477c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1477c:
    mov rax, 0
    mov [rbp-112], al
    mov rax, 0
    mov [rbp-120], rax
    mov rax, 0
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-112]
    push rax
    lea rax, [rbp-120]
    push rax
    lea rax, [rbp-128]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1479c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1479c:
    movzx eax, byte [rbp-112]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1481c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-120]
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_mask_bn
.L1481c:
    mov rax, [rbp-8]
    push rax
    movzx eax, byte [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1475c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 43
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1483c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1485c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1485c:
    mov rax, [rbp-16]
    lea rax, [rax+8]
    mov eax, [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1487c
    mov rax, [rbp-8]
    lea rax, [rax+224]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], al
    jmp .L1488e
.L1487c:
    mov rax, [rbp-8]
    lea rax, [rax+224]
    push rax
    mov rax, 2
    pop rbx
    mov [rbx], al
.L1488e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1483c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 40
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1489c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1491c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1491c:
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__bn_bayt
    mov [rbp-136], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-136]
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-136]
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1489c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 39
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1493c
    lea rax, [rel zera_str148]
    mov [rbp-144], rax
    mov rax, 7
    mov [rbp-152], rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 32
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1495
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1495
    mov eax, 1
    jmp .L1496
.L1495:
    xor eax, eax
.L1496:
    test rax, rax
    jz .L1497c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__metin_cozulmus_uzunluk
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1497c:
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1499c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    mov [rbp-160], rax
    mov rax, [rbp-160]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1503
    mov rax, [rbp-160]
    lea rax, [rax+48]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1503
    mov eax, 1
    jmp .L1504
.L1503:
    xor eax, eax
.L1504:
    test rax, rax
    jz .L1501
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__str_esit
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1501
    mov eax, 1
    jmp .L1502
.L1501:
    xor eax, eax
.L1502:
    test rax, rax
    jz .L1505c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-160]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1505c:
    mov rax, [rbp-160]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1507c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__kume_bul
    mov [rbp-168], rax
    mov rax, [rbp-168]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1509c
    mov rax, 0
    mov [rbp-176], rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    lea rax, [rbp-176]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__kume_uye_bul
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1511c
    lea rax, [rel zera_str149]
    mov [rbp-184], rax
    mov rax, 21
    mov [rbp-192], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-184]
    push rax
    mov rax, [rbp-192]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1511c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-176]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1509c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__modul_bul
    mov [rbp-200], rax
    mov rax, [rbp-200]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1513c
    mov rax, 0
    mov [rbp-208], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    lea rax, [rbp-208]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__sabit_bul
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1515c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-208]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, 8
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1515c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__global_bul
    mov [rbp-216], rax
    mov rax, [rbp-216]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1517c
    mov rax, 8
    mov [rbp-224], rax
    mov rax, [rbp-216]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1519c
    mov rax, [rbp-216]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-224], rax
.L1519c:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-224]
    and eax, 255
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldgzx
    mov [rbp-232], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-232]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-216]
    lea rax, [rax+48]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-216]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-216]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-216]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1517c:
.L1513c:
.L1507c:
.L1499c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1521c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1521c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1523
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1523
    mov eax, 1
    jmp .L1524
.L1523:
    xor eax, eax
.L1524:
    test rax, rax
    jz .L1525c
    lea rax, [rel zera_str150]
    mov [rbp-240], rax
    mov rax, 39
    mov [rbp-248], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-240]
    push rax
    mov rax, [rbp-248]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1525c:
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__alan_bul
    mov [rbp-256], rax
    mov rax, [rbp-256]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1527c
    lea rax, [rel zera_str151]
    mov [rbp-264], rax
    mov rax, 21
    mov [rbp-272], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-264]
    push rax
    mov rax, [rbp-272]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1527c:
    mov rax, 8
    mov [rbp-280], rax
    mov rax, [rbp-256]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1529c
    mov rax, [rbp-256]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-280], rax
.L1529c:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-280]
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-256]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-256]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-256]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-256]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1493c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 38
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1531c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1533c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1533c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    mov [rbp-288], al
    mov rax, [rbp-8]
    lea rax, [rax+208]
    mov rax, [rax]
    mov [rbp-296], rax
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    mov [rbp-304], rax
    mov rax, 1
    mov [rbp-312], rax
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1535c
    mov rax, [rbp-296]
    mov [rbp-312], rax
    jmp .L1536e
.L1535c:
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1537
    mov rax, [rbp-304]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1537
    mov eax, 1
    jmp .L1538
.L1537:
    xor eax, eax
.L1538:
    test rax, rax
    jz .L1539c
    mov rax, [rbp-304]
    lea rax, [rax+32]
    mov rax, [rax]
    mov [rbp-312], rax
    jmp .L1540e
.L1539c:
    lea rax, [rel zera_str152]
    mov [rbp-320], rax
    mov rax, 29
    mov [rbp-328], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-320]
    push rax
    mov rax, [rbp-328]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1540e:
.L1536e:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1541c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1541c:
    mov rax, [rbp-312]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1543c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-312]
    and eax, 4294967295
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_imul_i
.L1543c:
    mov rax, [rbp-24]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, 3
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    movzx eax, byte [rbp-288]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1545c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-312]
    and eax, 255
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-312]
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    jmp .L1546e
.L1545c:
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-312]
    push rax
    mov rax, [rbp-304]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
.L1546e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1531c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1547c
    mov rax, 0
    mov [rbp-336], al
    mov rax, 0
    mov [rbp-344], rax
    mov rax, 0
    mov [rbp-352], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-336]
    push rax
    lea rax, [rbp-344]
    push rax
    lea rax, [rbp-352]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1549c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1549c:
    mov rax, [rbp-344]
    mov [rbp-360], rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1551c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1553c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1553c:
    mov rax, [rbp-360]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1555c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-360]
    and eax, 4294967295
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_imul_i
.L1555c:
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    jmp .L1552e
.L1551c:
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, [rbp-360]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
.L1552e:
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_call_f
    mov [rbp-368], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-368]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+128]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    movzx eax, byte [rbp-336]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1557c
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, [rbp-344]
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    jmp .L1558e
.L1557c:
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, 8
    push rax
    mov rax, [rbp-352]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
.L1558e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1547c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 41
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1559c
    mov rax, 0
    mov [rbp-376], rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-384], rax
.L1561s:
    mov rax, [rbp-384]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1563c
    jmp .L1562e
.L1563c:
    mov rax, [rbp-376]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-376], rax
    mov rax, [rbp-384]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-384], rax
    jmp .L1561s
.L1562e:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-376]
    push rax
    mov rax, 8
    push rax
    pop rsi
    pop rdi
    call zera_codegen__hizala_yukari
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-392], rax
    mov rax, 0
    mov [rbp-400], rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-384], rax
.L1565s:
    mov rax, [rbp-384]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1567c
    jmp .L1566e
.L1567c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-384]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1569c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1569c:
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-392]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, [rbp-400]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, [rbp-400]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-400], rax
    mov rax, [rbp-384]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-384], rax
    jmp .L1565s
.L1566e:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-392]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_lea_b
    mov rax, [rbp-8]
    push rax
    mov rax, 2
    push rax
    mov rax, 1
    push rax
    xor eax, eax
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_son_ayarla
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1559c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 37
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1571c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__cagri_uret
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
.L1571c:
    lea rax, [rel zera_str153]
    mov [rbp-408], rax
    mov rax, 27
    mov [rbp-416], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-408]
    push rax
    mov rax, [rbp-416]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-424]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-424]
    leave
    ret
zera_codegen__blok_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-48], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+96]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-8]
    lea rax, [rax+168]
    mov rax, [rax]
    mov [rbp-32], rax
    mov rax, [rbp-16]
    mov [rbp-40], rax
.L1573s:
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1575c
    jmp .L1574e
.L1575c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__deyim_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1577c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
.L1577c:
    mov rax, [rbp-40]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-40], rax
    jmp .L1573s
.L1574e:
    mov rax, [rbp-8]
    lea rax, [rax+96]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+168]
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-48]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-48]
    leave
    ret
zera_codegen__deyim_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 304
    mov [rbp-304], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 10
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1579c
    mov rax, 0
    mov [rbp-32], al
    mov rax, 0
    mov [rbp-40], rax
    mov rax, 0
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-32]
    push rax
    lea rax, [rbp-40]
    push rax
    lea rax, [rbp-48]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__tip_dugum_coz
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1581c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1581c:
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1583c
    mov rax, [rbp-48]
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-64], rax
    mov rax, 0
    mov [rbp-72], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
.L1585s:
    mov rax, [rbp-72]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+32]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1587c
    jmp .L1586e
.L1587c:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-64]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, [rbp-72]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, [rbp-72]
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-72], rax
    jmp .L1585s
.L1586e:
.L1589s:
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-56]
    lea rax, [rax+32]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1591c
    jmp .L1590e
.L1591c:
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-64]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, [rbp-72]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, [rbp-72]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-72], rax
    jmp .L1589s
.L1590e:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-64]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_codegen__yerel_ekle
    add rsp, 16
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1583c:
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-80]
    push rax
    movzx eax, byte [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_codegen__yerel_ekle
    add rsp, 16
    mov [rbp-88], rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1593c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1595c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1595c:
    movzx eax, byte [rbp-32]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1597c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-40]
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_mask_bn
.L1597c:
    mov rax, [rbp-88]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+225]
    movzx eax, byte [rax]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-88]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+232]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    jmp .L1594e
.L1593c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
.L1594e:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-80]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1579c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 11
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1599c
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 34
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1601c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yerel_bul
    mov [rbp-96], rax
    mov rax, [rbp-96]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1603
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+112]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__global_bul
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1603
    mov eax, 1
    jmp .L1604
.L1603:
    xor eax, eax
.L1604:
    test rax, rax
    jz .L1605c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1607c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1607c:
    mov rax, [rbp-8]
    lea rax, [rax+200]
    movzx eax, byte [rax]
    mov [rbp-104], al
    mov rax, [rbp-8]
    lea rax, [rax+208]
    mov rax, [rax]
    mov [rbp-112], rax
    mov rax, [rbp-8]
    lea rax, [rax+216]
    mov rax, [rax]
    mov [rbp-120], rax
    mov rax, [rbp-8]
    lea rax, [rax+225]
    movzx eax, byte [rax]
    mov [rbp-128], al
    mov rax, [rbp-8]
    lea rax, [rax+232]
    mov rax, [rax]
    mov [rbp-136], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-144], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-144]
    push rax
    movzx eax, byte [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_codegen__yerel_ekle
    add rsp, 16
    mov [rbp-152], rax
    mov rax, [rbp-152]
    lea rax, [rax+48]
    push rax
    movzx eax, byte [rbp-128]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-152]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-136]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-144]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1605c:
    mov rax, [rbp-96]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1609c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1611c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1611c:
    mov rax, [rbp-96]
    lea rax, [rax+25]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1613c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-96]
    lea rax, [rax+32]
    mov rax, [rax]
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_mask_bn
.L1613c:
    mov rax, [rbp-96]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+225]
    movzx eax, byte [rax]
    pop rbx
    mov [rbx], al
    mov rax, [rbp-96]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+232]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-96]
    lea rax, [rax+24]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1615c
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, [rbp-96]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    jmp .L1616e
.L1615c:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-96]
    lea rax, [rax+16]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
.L1616e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1609c:
.L1601c:
    mov rax, 8
    mov [rbp-160], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    lea rax, [rbp-160]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__lvalue_adres_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1617c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1617c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1619c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1619c:
    mov rax, [rbp-24]
    push rax
    mov rax, 3
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-160]
    and eax, 255
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1599c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 12
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1621c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-168], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-176], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1623c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1623c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 132
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-184], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-184]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-168]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__blok_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1625c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1625c:
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1627c
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_jmp_l
    mov [rbp-192], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-192]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-176]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__blok_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1629c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1629c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    jmp .L1628e
.L1627c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
.L1628e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1621c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 13
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1631c
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-200], rax
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__yeni_etiket
    mov [rbp-208], rax
    mov rdi, 24
    call __zera_alloc
    mov [rbp-216], rax
    mov rax, [rbp-216]
    lea rax, [rax]
    push rax
    mov rax, [rbp-200]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-216]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-208]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-216]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+104]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+104]
    push rax
    mov rax, [rbp-216]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__blok_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1633c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1633c:
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_jmp_l
    mov [rbp-224], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-224]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-200]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-208]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__etiket_tanimla
    mov rax, [rbp-8]
    lea rax, [rax+104]
    push rax
    mov rax, [rbp-216]
    lea rax, [rax+16]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1631c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 14
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1635c
    mov rax, [rbp-8]
    lea rax, [rax+104]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1637c
    lea rax, [rel zera_str154]
    mov [rbp-232], rax
    mov rax, 38
    mov [rbp-240], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-232]
    push rax
    mov rax, [rbp-240]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1637c:
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_jmp_l
    mov [rbp-248], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-248]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+104]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1635c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 15
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1639c
    mov rax, [rbp-8]
    lea rax, [rax+104]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1641c
    lea rax, [rel zera_str155]
    mov [rbp-256], rax
    mov rax, 40
    mov [rbp-264], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-256]
    push rax
    mov rax, [rbp-264]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1641c:
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_jmp_l
    mov [rbp-272], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-272]
    push rax
    xor eax, eax
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+104]
    mov rax, [rax]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1639c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 16
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1643c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1645c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1645c:
    mov rax, [rbp-8]
    lea rax, [rax+120]
    mov rax, [rax]
    lea rax, [rax+32]
    movzx eax, byte [rax]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1647c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+120]
    mov rax, [rax]
    lea rax, [rax+40]
    mov rax, [rax]
    and eax, 255
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_mask_bn
.L1647c:
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 3
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+184]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_leave
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_ret
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1643c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 17
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1649c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1651c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1651c:
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_call_f
    mov [rbp-280], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-280]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+136]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fn_fix_ekle
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1649c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 18
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1653c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__blok_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1653c:
    mov rax, [rbp-16]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 19
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1655c
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__ifade_uret
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
.L1655c:
    lea rax, [rel zera_str156]
    mov [rbp-288], rax
    mov rax, 27
    mov [rbp-296], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    mov rax, [rbp-288]
    push rax
    mov rax, [rbp-296]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-304]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-304]
    leave
    ret
zera_codegen__fonk_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 112
    mov [rbp-112], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax+112]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+120]
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+80]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+88]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+96]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+104]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+168]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+176]
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-24], rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-32], rax
.L1657s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1659c
    jmp .L1658e
.L1659c:
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L1661c
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    mov [rbp-40], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_codegen__yerel_ekle
    add rsp, 16
    jmp .L1662e
.L1661c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 16
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    imul rax, rbx
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+16]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-32]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+40]
    mov rdx, [rsp+32]
    mov rcx, [rsp+24]
    mov r8, [rsp+16]
    mov r9, [rsp+8]
    mov rax, [rsp]
    mov [rsp+40], rax
    add rsp, 40
    call zera_codegen__yerel_ekle
    add rsp, 16
    mov [rbp-48], rax
    mov rax, [rbp-48]
    lea rax, [rax+24]
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], al
.L1662e:
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-24], rax
    mov rax, [rbp-32]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L1657s
.L1658e:
    mov rax, [rbp-8]
    lea rax, [rax+184]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 8
    push rax
    mov rax, 8
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__yuva_ayir
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    lea rax, [rax+24]
    mov rax, [rax]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__blok_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1663c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-112]
    leave
    ret
.L1663c:
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, 8
    push rax
    mov rax, 3
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+184]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldzx
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_enc__enc_leave
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_enc__enc_ret
    mov rax, [rbp-8]
    lea rax, [rax+176]
    mov rax, [rax]
    push rax
    mov rax, 16
    push rax
    pop rsi
    pop rdi
    call zera_codegen__hizala_yukari
    mov [rbp-56], rax
    mov rax, [rbp-16]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, 5
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, 5
    push rax
    mov rax, 4
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1665c
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, 5
    push rax
    mov rax, 4
    push rax
    mov rax, [rbp-56]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_i
.L1665c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+184]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, 3
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, 0
    mov [rbp-64], rax
    mov rax, [rbp-16]
    lea rax, [rax+56]
    mov rax, [rax]
    mov [rbp-32], rax
.L1667s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1669
    mov rax, [rbp-64]
    push rax
    mov rax, 6
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jnz .L1669
    xor eax, eax
    jmp .L1670
.L1669:
    mov eax, 1
.L1670:
    test rax, rax
    jz .L1671c
    jmp .L1668e
.L1671c:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, 8
    push rax
    mov rax, 5
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 8
    mov rbx, rax
    pop rax
    imul rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    mov rax, [rbp-64]
    push rax
    pop rdi
    call zera_codegen__arg_reg
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_str
    mov rax, [rbp-64]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-64], rax
    mov rax, [rbp-32]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L1667s
.L1668e:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-72], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yaz_baytlar
    mov rax, [rbp-8]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-80], rax
.L1673s:
    mov rax, [rbp-80]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1675c
    jmp .L1674e
.L1675c:
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+8]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-88], rax
    mov rax, [rbp-80]
    lea rax, [rax]
    movzx eax, byte [rax]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1677c
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__etiket_ofset_bul
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-96], rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-104], rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    jmp .L1678e
.L1677c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax]
    movzx eax, byte [rax]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
.L1678e:
    mov rax, [rbp-80]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-80], rax
    jmp .L1673s
.L1674e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-112]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-112]
    leave
    ret
zera_codegen__runtime_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 160
    mov [rbp-152], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    mov [rbp-24], rax
    mov rax, [rbp-8]
    lea rax, [rax+128]
    mov rax, [rax]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 7
    push rax
    mov rax, 15
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_i
    mov rax, [rbp-24]
    push rax
    mov rax, 4
    push rax
    mov rax, 7
    push rax
    mov rax, 0
    push rax
    mov rax, 16
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_i
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 133
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-32], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, 16
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-40], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-32]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    mov rax, [rbp-24]
    push rax
    mov rax, 10
    push rax
    mov rax, 7
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldgzx
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+144]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 11
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_ldgzx
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-56]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+152]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 132
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-64], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 10
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-24]
    push rax
    mov rax, 57
    push rax
    mov rax, 1
    push rax
    mov rax, 11
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-24]
    push rax
    mov rax, 135
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-72], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_stg
    mov [rbp-80], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-80]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+144]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_ret
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-88], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    push rax
    mov rax, 1048576
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-24]
    push rax
    mov rax, 57
    push rax
    mov rax, 10
    push rax
    mov rax, 6
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-24]
    push rax
    mov rax, 134
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-96], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    push rax
    mov rax, 10
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-104], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    mov rax, [rbp-24]
    push rax
    mov rax, 10
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_push_r
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 9
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov32_i
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, 7
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-24]
    push rax
    mov rax, 2
    push rax
    mov rax, 3
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov32_i
    mov rax, [rbp-24]
    push rax
    mov rax, 10
    push rax
    mov rax, 34
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov32_i
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_mov_i
    mov rax, [rbp-24]
    push rax
    mov rax, 9
    push rax
    mov rax, 9
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_syscall
    mov rax, [rbp-24]
    push rax
    mov rax, 6
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov rax, [rbp-24]
    push rax
    mov rax, 10
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_pop_r
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_test_r
    mov rax, [rbp-24]
    push rax
    mov rax, 140
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_jcc_l
    mov [rbp-112], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 10
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-24]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 1
    push rax
    mov rax, 2
    push rax
    mov rax, 6
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_alu_rr
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_stg
    mov [rbp-120], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-120]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+144]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
    mov rax, [rbp-24]
    push rax
    mov rax, 8
    push rax
    mov rax, 2
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_stg
    mov [rbp-128], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 3
    push rax
    mov rax, [rbp-128]
    push rax
    xor eax, eax
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+152]
    mov rax, [rax]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_ret
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    mov [rbp-136], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    sub rax, rbx
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__yama_i32
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_xor32
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_ret
    mov rax, [rbp-8]
    lea rax, [rax+136]
    mov rax, [rax]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_ret
    mov rax, [rbp-8]
    lea rax, [rax+160]
    push rax
    mov rax, [rbp-24]
    lea rax, [rax+8]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_call_f
    mov [rbp-144], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__dis_fix_ekle
    mov rax, [rbp-24]
    push rax
    mov rax, 7
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_enc__enc_movrr
    mov rax, [rbp-24]
    push rax
    mov rax, 60
    push rax
    pop rsi
    pop rdi
    call zera_enc__enc_mov_eax_i
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_enc__enc_syscall
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-152]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-152]
    leave
    ret
zera_codegen__cg_derle:
    push rbp
    mov rbp, rsp
    sub rsp, 144
    mov [rbp-136], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    pop rdi
    call zera_codegen__pass1_envanter
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1679c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-136]
    leave
    ret
.L1679c:
    lea rax, [rel zera_str157]
    mov [rbp-24], rax
    mov rax, 3
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__fonk_bul
    mov [rbp-40], rax
    mov rax, [rbp-40]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1681c
    lea rax, [rel zera_str158]
    mov [rbp-48], rax
    mov rax, 27
    mov [rbp-56], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__hata_ver
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-136]
    leave
    ret
.L1681c:
    mov rax, [rbp-8]
    lea rax, [rax+64]
    mov rax, [rax]
    mov [rbp-64], rax
.L1683s:
    mov rax, [rbp-64]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1685c
    jmp .L1684e
.L1685c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-64]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__fonk_uret
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1687c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-136]
    leave
    ret
.L1687c:
    mov rax, [rbp-64]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-64], rax
    jmp .L1683s
.L1684e:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__runtime_uret
    mov qword [rbp-112], 0
    mov qword [rbp-104], 0
    mov qword [rbp-96], 0
    mov qword [rbp-88], 0
    mov qword [rbp-80], 0
    mov qword [rbp-72], 0
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+160]
    mov rax, [rax]
    push rax
    lea rax, [rbp-112]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_elf__yerlesim_hesapla
    mov rax, [rbp-8]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-120], rax
.L1689s:
    mov rax, [rbp-120]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1691c
    jmp .L1690e
.L1691c:
    mov rax, 0
    mov [rbp-128], rax
    mov rax, [rbp-120]
    lea rax, [rax]
    movzx eax, byte [rax]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1693c
    lea rax, [rbp-112]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-120]
    lea rax, [rax+24]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-128], rax
    jmp .L1694e
.L1693c:
    lea rax, [rbp-112]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-120]
    lea rax, [rax+16]
    mov rax, [rax]
    lea rax, [rax+72]
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-128], rax
.L1694e:
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-120]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    lea rax, [rbp-112]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_elf__yama_rip32
    mov rax, [rbp-120]
    lea rax, [rax+40]
    mov rax, [rax]
    mov [rbp-120], rax
    jmp .L1689s
.L1690e:
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-136]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-136]
    leave
    ret
zera_codegen__cg_elf_uret:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+160]
    mov rax, [rax]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_elf__elf_olustur
    leave
    ret
    xor eax, eax
    leave
    ret
zera_zera__yaz_err:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1695
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1695
    mov eax, 1
    jmp .L1696
.L1695:
    xor eax, eax
.L1696:
    test rax, rax
    jz .L1697c
    mov rax, 2
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
.L1697c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_zera__yaz_err_nl:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    lea rax, [rel zera_str159]
    mov [rbp-8], rax
    mov rax, 1
    mov [rbp-16], rax
    mov rax, 2
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_zera__yaz_err_sayi:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi
    mov rax, 24
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-16], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_string__sayi_yaz
    mov [rbp-24], rax
    mov rax, 2
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
    mov rax, [rbp-16]
    mov rdi, rax
    call __zera_free
    mov rax, 0
    and eax, 4294967295
    leave
    ret
    xor eax, eax
    leave
    ret
zera_zera__cstr_kopya:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-32], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-24], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1699c
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
.L1699c:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    mov rbx, [rbp-32]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-32]
    leave
    ret
zera_zera__zr_ile_biter:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L1701c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
.L1701c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    sub rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 46
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1705
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    sub rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 122
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1705
    mov eax, 1
    jmp .L1706
.L1705:
    xor eax, eax
.L1706:
    test rax, rax
    jz .L1703
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 114
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1703
    mov eax, 1
    jmp .L1704
.L1703:
    xor eax, eax
.L1704:
    test rax, rax
    jz .L1707c
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
.L1707c:
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_zera__dosya_var_mi:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-24], rbx
    mov [rbp-8], rdi
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__ac
    mov [rbp-16], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setl al
    movzx eax, al
    test rax, rax
    jz .L1709c
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
.L1709c:
    mov rax, [rbp-16]
    push rax
    pop rdi
    call zera_io__kapat
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-24]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-24]
    leave
    ret
zera_zera__dosya_oku:
    push rbp
    mov rbp, rsp
    sub rsp, 96
    mov [rbp-88], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__ac
    mov [rbp-24], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setl al
    movzx eax, al
    test rax, rax
    jz .L1711c
    xor eax, eax
    mov rbx, [rbp-88]
    leave
    ret
.L1711c:
    mov rax, 4096
    mov [rbp-32], rax
    mov rax, [rbp-32]
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-40], rax
    mov rax, 0
    mov [rbp-48], rax
    mov rax, 8192
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-56], rax
.L1713s:
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, 8192
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__oku
    mov [rbp-64], rax
    mov rax, [rbp-64]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setl al
    movzx eax, al
    test rax, rax
    jz .L1715c
    mov rax, [rbp-56]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-40]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_io__kapat
    xor eax, eax
    mov rbx, [rbp-88]
    leave
    ret
.L1715c:
    mov rax, [rbp-64]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1717c
    jmp .L1714e
.L1717c:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-64]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1719c
    mov rax, [rbp-32]
    mov [rbp-72], rax
.L1721s:
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-64]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1723c
    jmp .L1722e
.L1723c:
    mov rax, [rbp-72]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    imul rax, rbx
    mov [rbp-72], rax
    jmp .L1721s
.L1722e:
    mov rax, [rbp-72]
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-80], rax
    mov rax, [rbp-48]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1725c
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
.L1725c:
    mov rax, [rbp-40]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-80]
    mov [rbp-40], rax
    mov rax, [rbp-72]
    mov [rbp-32], rax
.L1719c:
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-64]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-48], rax
    jmp .L1713s
.L1714e:
    mov rax, [rbp-56]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-24]
    push rax
    pop rdi
    call zera_io__kapat
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-40]
    mov rbx, [rbp-88]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-88]
    leave
    ret
zera_zera__cwd_al:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov rax, 4096
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-16], rax
    mov rax, 79
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 4096
    push rax
    pop rsi
    pop rdi
    pop rax
    syscall
    mov [rbp-24], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setle al
    movzx eax, al
    test rax, rax
    jz .L1727c
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 46
    pop rbx
    mov [rbx], al
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    mov rbx, [rbp-40]
    leave
    ret
.L1727c:
    mov rax, [rbp-16]
    push rax
    pop rdi
    call zera_io__uzunluk_sifira
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-16]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_zera__yol_normalize:
    push rbp
    mov rbp, rsp
    sub rsp, 160
    mov [rbp-160], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov [rbp-32], rcx
    mov [rbp-40], r8
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 0
    mov [rbp-56], rax
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1729
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1729
    mov eax, 1
    jmp .L1730
.L1729:
    xor eax, eax
.L1730:
    test rax, rax
    jz .L1731c
    mov rax, [rbp-32]
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-48], rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
    jmp .L1732e
.L1731c:
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-48], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1733c
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
.L1733c:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 47
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1735c
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
.L1735c:
.L1732e:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-56]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, 256
    imul rax, 8
    mov rdi, rax
    call __zera_alloc
    mov [rbp-64], rax
    mov rax, 256
    imul rax, 8
    mov rdi, rax
    call __zera_alloc
    mov [rbp-72], rax
    mov rax, 0
    mov [rbp-80], rax
    mov rax, 0
    mov [rbp-88], rax
.L1737s:
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-56]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1739c
    jmp .L1738e
.L1739c:
.L1741s:
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-56]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1743c
    jmp .L1742e
.L1743c:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-88]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1745c
    jmp .L1742e
.L1745c:
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-88], rax
    jmp .L1741s
.L1742e:
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-56]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1747c
    jmp .L1738e
.L1747c:
    mov rax, [rbp-88]
    mov [rbp-96], rax
.L1749s:
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-56]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1751c
    jmp .L1750e
.L1751c:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-88]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1753c
    jmp .L1750e
.L1753c:
    mov rax, [rbp-88]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-88], rax
    jmp .L1749s
.L1750e:
    mov rax, [rbp-88]
    push rax
    mov rax, [rbp-96]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-104], rax
    mov rax, [rbp-104]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1755
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-96]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 46
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1755
    mov eax, 1
    jmp .L1756
.L1755:
    xor eax, eax
.L1756:
    test rax, rax
    jz .L1757c
    jmp .L1737s
.L1757c:
    mov rax, [rbp-104]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1761
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-96]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 46
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1761
    mov eax, 1
    jmp .L1762
.L1761:
    xor eax, eax
.L1762:
    test rax, rax
    jz .L1759
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 46
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1759
    mov eax, 1
    jmp .L1760
.L1759:
    xor eax, eax
.L1760:
    test rax, rax
    jz .L1763c
    mov rax, [rbp-80]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1765c
    mov rax, [rbp-80]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-80], rax
.L1765c:
    jmp .L1737s
.L1763c:
    mov rax, [rbp-80]
    push rax
    mov rax, 256
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L1767c
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-80]
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-96]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-80]
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-104]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-80]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-80], rax
.L1767c:
    jmp .L1737s
.L1738e:
    mov rax, [rbp-80]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1769c
    mov rax, [rbp-64]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-72]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-48]
    mov rdi, rax
    call __zera_free
    mov rax, 2
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-112], rax
    mov rax, [rbp-112]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 47
    pop rbx
    mov [rbx], al
    mov rax, [rbp-112]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-112]
    mov rbx, [rbp-160]
    leave
    ret
.L1769c:
    mov rax, 0
    mov [rbp-120], rax
    mov rax, 0
    mov [rbp-128], rax
.L1771s:
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-80]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1773c
    jmp .L1772e
.L1773c:
    mov rax, [rbp-120]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-128]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-120], rax
    mov rax, [rbp-128]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-128], rax
    jmp .L1771s
.L1772e:
    mov rax, [rbp-120]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-136], rax
    mov rax, 0
    mov [rbp-144], rax
    mov rax, 0
    mov [rbp-128], rax
.L1775s:
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-80]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1777c
    jmp .L1776e
.L1777c:
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-144]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 47
    pop rbx
    mov [rbx], al
    mov rax, [rbp-144]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-144], rax
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-128]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov [rbp-152], rax
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-144]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-128]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-152]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-144], rax
    mov rax, [rbp-128]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-128], rax
    jmp .L1775s
.L1776e:
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-144]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-40]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-144]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-72]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-48]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-136]
    mov rbx, [rbp-160]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-160]
    leave
    ret
zera_zera__dizin_al:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-32], rax
    mov rax, 0
    mov [rbp-40], rax
.L1779s:
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1781c
    jmp .L1780e
.L1781c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1783c
    mov rax, [rbp-40]
    mov [rbp-32], rax
.L1783c:
    mov rax, [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-40], rax
    jmp .L1779s
.L1780e:
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setl al
    movzx eax, al
    test rax, rax
    jz .L1785c
    mov rax, 2
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-48], rax
    mov rax, [rbp-48]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 46
    pop rbx
    mov [rbx], al
    mov rax, [rbp-48]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    mov rbx, [rbp-64]
    leave
    ret
.L1785c:
    mov rax, [rbp-32]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1787c
    mov rax, 2
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 47
    pop rbx
    mov [rbx], al
    mov rax, [rbp-56]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, 1
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    mov rbx, [rbp-64]
    leave
    ret
.L1787c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_zera__modul_adi_al:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-64], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, 0
    mov [rbp-32], rax
    mov rax, 0
    mov [rbp-40], rax
.L1789s:
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-16]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1791c
    jmp .L1790e
.L1791c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-40]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1793c
    mov rax, [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-32], rax
.L1793c:
    mov rax, [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-40], rax
    jmp .L1789s
.L1790e:
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-48], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-56], rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rsi
    pop rdi
    call zera_zera__zr_ile_biter
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1795c
    mov rax, [rbp-48]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-48], rax
.L1795c:
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    mov rbx, [rbp-64]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-64]
    leave
    ret
zera_zera__ekle_zr_ekle:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_zera__zr_ile_biter
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1797c
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    mov rbx, [rbp-40]
    leave
    ret
.L1797c:
    mov rax, [rbp-16]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-32], rax
    mov rax, [rbp-16]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1799c
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
.L1799c:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 46
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 122
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 114
    pop rbx
    mov [rbx], al
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_zera__varsayilan_cikti:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-56], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1801
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rsi
    pop rdi
    call zera_zera__zr_ile_biter
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1801
    mov eax, 1
    jmp .L1802
.L1801:
    xor eax, eax
.L1802:
    test rax, rax
    jz .L1803c
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-32], rax
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-32]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-32]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    mov rbx, [rbp-56]
    leave
    ret
.L1803c:
    mov rax, [rbp-16]
    push rax
    mov rax, 4
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-40], rax
    mov rax, [rbp-40]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    mov rdi, rax
    call __zera_alloc
    mov [rbp-48], rax
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_memory__kop
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-16]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 46
    pop rbx
    mov [rbx], al
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 111
    pop rbx
    mov [rbx], al
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 117
    pop rbx
    mov [rbx], al
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, 3
    mov rbx, rax
    pop rax
    add rax, rbx
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 116
    pop rbx
    mov [rbx], al
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-40]
    imul rax, 1
    pop rbx
    add rax, rbx
    push rax
    mov rax, 0
    pop rbx
    mov [rbx], al
    mov rax, [rbp-24]
    push rax
    mov rax, 0
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-48]
    mov rbx, [rbp-56]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-56]
    leave
    ret
zera_zera__yuklu_bul:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-40], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    mov [rbp-32], rax
.L1805s:
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1807c
    jmp .L1806e
.L1807c:
    mov rax, [rbp-32]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1809
    mov rax, [rbp-32]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_string__esit_uzunluk
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1809
    mov eax, 1
    jmp .L1810
.L1809:
    xor eax, eax
.L1810:
    test rax, rax
    jz .L1811c
    mov rax, [rbp-32]
    mov rbx, [rbp-40]
    leave
    ret
.L1811c:
    mov rax, [rbp-32]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-32], rax
    jmp .L1805s
.L1806e:
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-40]
    leave
    ret
zera_zera__modul_yukle:
    push rbp
    mov rbp, rsp
    sub rsp, 304
    mov [rbp-296], rbx
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    mov [rbp-24], rdx
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__yuklu_bul
    mov [rbp-32], rax
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1813c
    mov rax, [rbp-32]
    mov rbx, [rbp-296]
    leave
    ret
.L1813c:
    mov rax, 0
    mov [rbp-40], rax
    mov rax, [rbp-16]
    push rax
    lea rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_zera__dosya_oku
    mov [rbp-48], rax
    mov rax, [rbp-48]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1815c
    lea rax, [rel zera_str160]
    mov [rbp-56], rax
    mov rax, 23
    mov [rbp-64], rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-64]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    call zera_zera__yaz_err_nl
    xor eax, eax
    mov rbx, [rbp-296]
    leave
    ret
.L1815c:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-40]
    push rax
    pop rsi
    pop rdi
    call zera_lexer__lexer_olustur
    mov [rbp-72], rax
    mov rax, [rbp-72]
    push rax
    pop rdi
    call zera_parser__parser_olustur
    mov [rbp-80], rax
    mov rax, [rbp-80]
    push rax
    pop rdi
    call zera_parser__program_coz
    mov [rbp-88], rax
    mov rax, [rbp-80]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jnz .L1817
    mov rax, [rbp-88]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jnz .L1817
    xor eax, eax
    jmp .L1818
.L1817:
    mov eax, 1
.L1818:
    test rax, rax
    jz .L1819c
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    lea rax, [rel zera_str161]
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
    mov rax, [rbp-96]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-80]
    lea rax, [rax+28]
    mov eax, [rax]
    push rax
    pop rdi
    call zera_zera__yaz_err_sayi
    lea rax, [rel zera_str162]
    mov [rbp-112], rax
    mov rax, 8
    mov [rbp-120], rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-120]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-80]
    lea rax, [rax+24]
    mov eax, [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1821
    mov rax, [rbp-80]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1821
    mov eax, 1
    jmp .L1822
.L1821:
    xor eax, eax
.L1822:
    test rax, rax
    jz .L1823c
    mov rax, [rbp-80]
    lea rax, [rax+32]
    mov rax, [rax]
    push rax
    mov rax, [rbp-80]
    lea rax, [rax+40]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    jmp .L1824e
.L1823c:
    lea rax, [rel zera_str163]
    mov [rbp-128], rax
    mov rax, 16
    mov [rbp-136], rax
    mov rax, [rbp-128]
    push rax
    mov rax, [rbp-136]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
.L1824e:
    call zera_zera__yaz_err_nl
    xor eax, eax
    mov rbx, [rbp-296]
    leave
    ret
.L1819c:
    mov rax, 0
    mov [rbp-144], rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    lea rax, [rbp-144]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__modul_adi_al
    mov [rbp-152], rax
    mov rdi, 88
    call __zera_alloc
    mov [rbp-160], rax
    mov rax, [rbp-160]
    lea rax, [rax]
    push rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+8]
    push rax
    mov rax, [rbp-24]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-152]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-144]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+32]
    push rax
    mov rax, [rbp-48]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+40]
    push rax
    mov rax, [rbp-40]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+48]
    push rax
    mov rax, [rbp-72]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+56]
    push rax
    mov rax, [rbp-80]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+64]
    push rax
    mov rax, [rbp-88]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+72]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    lea rax, [rax+80]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    mov rax, [rax]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-8]
    lea rax, [rax+24]
    push rax
    mov rax, [rbp-160]
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-168], rax
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    lea rax, [rbp-168]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__dizin_al
    mov [rbp-176], rax
    mov rax, [rbp-88]
    lea rax, [rax+72]
    mov rax, [rax]
    mov [rbp-184], rax
.L1825s:
    mov rax, [rbp-184]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1827c
    jmp .L1826e
.L1827c:
    mov rax, [rbp-184]
    lea rax, [rax]
    mov eax, [rax]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1829c
    mov rax, 0
    mov [rbp-192], rax
    mov rax, [rbp-184]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-184]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    lea rax, [rbp-192]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__ekle_zr_ekle
    mov [rbp-200], rax
    mov rax, 0
    mov [rbp-208], rax
    xor eax, eax
    mov [rbp-216], rax
    mov rax, 0
    mov [rbp-224], rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-168]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-192]
    push rax
    lea rax, [rbp-224]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__yol_normalize
    mov [rbp-232], rax
    mov rax, [rbp-232]
    push rax
    pop rdi
    call zera_zera__dosya_var_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1831c
    mov rax, [rbp-232]
    mov [rbp-216], rax
    mov rax, [rbp-224]
    mov [rbp-208], rax
    jmp .L1832e
.L1831c:
    mov rax, [rbp-232]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-192]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1833
    mov rax, [rbp-200]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 47
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1833
    mov eax, 1
    jmp .L1834
.L1833:
    xor eax, eax
.L1834:
    test rax, rax
    jz .L1835c
    mov rax, 0
    mov [rbp-240], rax
    mov rax, [rbp-8]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-192]
    push rax
    lea rax, [rbp-240]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__yol_normalize
    mov [rbp-248], rax
    mov rax, [rbp-248]
    push rax
    pop rdi
    call zera_zera__dosya_var_mi
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1837c
    mov rax, [rbp-248]
    mov [rbp-216], rax
    mov rax, [rbp-240]
    mov [rbp-208], rax
    jmp .L1838e
.L1837c:
    mov rax, [rbp-248]
    mov rdi, rax
    call __zera_free
.L1838e:
.L1835c:
.L1832e:
    mov rax, [rbp-216]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1839c
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    lea rax, [rel zera_str164]
    mov [rbp-256], rax
    mov rax, 1
    mov [rbp-264], rax
    mov rax, [rbp-256]
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-184]
    lea rax, [rax+4]
    mov eax, [rax]
    push rax
    pop rdi
    call zera_zera__yaz_err_sayi
    lea rax, [rel zera_str165]
    mov [rbp-272], rax
    mov rax, 33
    mov [rbp-280], rax
    mov rax, [rbp-272]
    push rax
    mov rax, [rbp-280]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-200]
    push rax
    mov rax, [rbp-192]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    call zera_zera__yaz_err_nl
    mov rax, [rbp-200]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-176]
    mov rdi, rax
    call __zera_free
    xor eax, eax
    mov rbx, [rbp-296]
    leave
    ret
.L1839c:
    mov rax, [rbp-8]
    push rax
    mov rax, [rbp-216]
    push rax
    mov rax, [rbp-208]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__modul_yukle
    mov [rbp-288], rax
    mov rax, [rbp-216]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-200]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-288]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1841c
    mov rax, [rbp-176]
    mov rdi, rax
    call __zera_free
    xor eax, eax
    mov rbx, [rbp-296]
    leave
    ret
.L1841c:
.L1829c:
    mov rax, [rbp-184]
    lea rax, [rax+80]
    mov rax, [rax]
    mov [rbp-184], rax
    jmp .L1825s
.L1826e:
    mov rax, [rbp-176]
    mov rdi, rax
    call __zera_free
    mov rax, [rbp-160]
    lea rax, [rax+72]
    push rax
    mov rax, [rbp-8]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-160]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-160]
    lea rax, [rax+24]
    mov rax, [rax]
    push rax
    mov rax, [rbp-160]
    lea rax, [rax+64]
    mov rax, [rax]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_codegen__cg_modul_ekle
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-160]
    mov rbx, [rbp-296]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-296]
    leave
    ret
zera_zera__ana:
    push rbp
    mov rbp, rsp
    sub rsp, 368
    mov [rbp-368], rbx
    lea rax, [rel zera_str166]
    mov [rbp-8], rax
    mov rax, 18
    mov [rbp-16], rax
    mov rax, 0
    mov [rbp-24], rax
    mov rax, [rbp-8]
    push rax
    lea rax, [rbp-24]
    push rax
    pop rsi
    pop rdi
    call zera_zera__dosya_oku
    mov [rbp-32], rax
    mov rax, [rbp-32]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1843c
    lea rax, [rel zera_str167]
    mov [rbp-40], rax
    mov rax, 35
    mov [rbp-48], rax
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-48]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1843c:
    mov rax, 64
    imul rax, 8
    mov rdi, rax
    call __zera_alloc
    mov [rbp-56], rax
    mov rax, 64
    imul rax, 8
    mov rdi, rax
    call __zera_alloc
    mov [rbp-64], rax
    mov rax, 0
    mov [rbp-72], rax
    mov rax, 0
    mov [rbp-80], rax
.L1845s:
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1847c
    jmp .L1846e
.L1847c:
    mov rax, [rbp-80]
    mov [rbp-88], rax
.L1849s:
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-24]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1851c
    jmp .L1850e
.L1851c:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-80]
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1853c
    jmp .L1850e
.L1853c:
    mov rax, [rbp-80]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-80], rax
    jmp .L1849s
.L1850e:
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-88]
    mov rbx, rax
    pop rax
    sub rax, rbx
    mov [rbp-96], rax
    mov rax, [rbp-96]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    seta al
    movzx eax, al
    test rax, rax
    jz .L1855
    mov rax, [rbp-72]
    push rax
    mov rax, 64
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setb al
    movzx eax, al
    test rax, rax
    jz .L1855
    mov eax, 1
    jmp .L1856
.L1855:
    xor eax, eax
.L1856:
    test rax, rax
    jz .L1857c
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-72]
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-88]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    imul rax, 8
    pop rbx
    add rax, rbx
    push rax
    mov rax, [rbp-96]
    pop rbx
    mov [rbx], rax
    mov rax, [rbp-72]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-72], rax
.L1857c:
    mov rax, [rbp-80]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-80], rax
    jmp .L1845s
.L1846e:
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 0
    mov [rbp-112], rax
    xor eax, eax
    mov [rbp-120], rax
    mov rax, 0
    mov [rbp-128], rax
    mov rax, 1
    mov [rbp-136], rax
.L1859s:
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-72]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1861c
    jmp .L1860e
.L1861c:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-136]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-144], rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-136]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov [rbp-152], rax
    mov rax, [rbp-152]
    push rax
    mov rax, 2
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1865
    mov rax, [rbp-144]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1865
    mov eax, 1
    jmp .L1866
.L1865:
    xor eax, eax
.L1866:
    test rax, rax
    jz .L1863
    mov rax, [rbp-144]
    push rax
    mov rax, 1
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 111
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1863
    mov eax, 1
    jmp .L1864
.L1863:
    xor eax, eax
.L1864:
    test rax, rax
    jz .L1867c
    mov rax, [rbp-136]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-136], rax
    mov rax, [rbp-136]
    push rax
    mov rax, [rbp-72]
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setae al
    movzx eax, al
    test rax, rax
    jz .L1869c
    lea rax, [rel zera_str168]
    mov [rbp-160], rax
    mov rax, 41
    mov [rbp-168], rax
    mov rax, [rbp-160]
    push rax
    mov rax, [rbp-168]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1869c:
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-136]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov [rbp-128], rax
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-136]
    imul rax, 8
    pop rbx
    add rax, rbx
    mov rax, [rax]
    mov rbx, rax
    pop rax
    add rax, rbx
    push rax
    mov rax, [rbp-128]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    mov [rbp-120], rax
    jmp .L1868e
.L1867c:
    mov rax, [rbp-144]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 43
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1871c
    mov rax, [rbp-136]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-136], rax
    jmp .L1859s
.L1871c:
    mov rax, [rbp-144]
    push rax
    mov rax, 0
    imul rax, 1
    pop rbx
    add rax, rbx
    movzx eax, byte [rax]
    push rax
    mov rax, 45
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1873c
    lea rax, [rel zera_str169]
    mov [rbp-176], rax
    mov rax, 26
    mov [rbp-184], rax
    mov rax, [rbp-176]
    push rax
    mov rax, [rbp-184]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    call zera_zera__yaz_err_nl
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1873c:
    mov rax, [rbp-104]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1875c
    lea rax, [rel zera_str170]
    mov [rbp-192], rax
    mov rax, 41
    mov [rbp-200], rax
    mov rax, [rbp-192]
    push rax
    mov rax, [rbp-200]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1875c:
    mov rax, [rbp-152]
    mov [rbp-112], rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-152]
    push rax
    pop rsi
    pop rdi
    call zera_zera__cstr_kopya
    mov [rbp-104], rax
.L1868e:
    mov rax, [rbp-136]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp-136], rax
    jmp .L1859s
.L1860e:
    mov rax, [rbp-104]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1877c
    lea rax, [rel zera_str171]
    mov [rbp-208], rax
    mov rax, 49
    mov [rbp-216], rax
    mov rax, [rbp-208]
    push rax
    mov rax, [rbp-216]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1877c:
    mov rax, [rbp-120]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1879c
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    lea rax, [rbp-128]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__varsayilan_cikti
    mov [rbp-120], rax
.L1879c:
    mov qword [rbp-248], 0
    mov qword [rbp-240], 0
    mov qword [rbp-232], 0
    mov qword [rbp-224], 0
    lea rax, [rbp-248]
    lea rax, [rax]
    push rax
    call zera_codegen__cg_olustur
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-256], rax
    lea rax, [rbp-248]
    lea rax, [rax+8]
    push rax
    lea rax, [rbp-256]
    push rax
    pop rdi
    call zera_zera__cwd_al
    pop rbx
    mov [rbx], rax
    lea rax, [rbp-248]
    lea rax, [rax+16]
    push rax
    mov rax, [rbp-256]
    pop rbx
    mov [rbx], rax
    lea rax, [rbp-248]
    lea rax, [rax+24]
    push rax
    xor eax, eax
    pop rbx
    mov [rbx], rax
    mov rax, 0
    mov [rbp-264], rax
    lea rax, [rbp-248]
    lea rax, [rax+8]
    mov rax, [rax]
    push rax
    lea rax, [rbp-248]
    lea rax, [rax+16]
    mov rax, [rax]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-112]
    push rax
    lea rax, [rbp-264]
    push rax
    pop r8
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__yol_normalize
    mov [rbp-272], rax
    lea rax, [rbp-248]
    push rax
    mov rax, [rbp-272]
    push rax
    mov rax, [rbp-264]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_zera__modul_yukle
    mov [rbp-280], rax
    mov rax, [rbp-280]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1881c
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_codegen__cg_sil
    mov rax, 1
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1881c:
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    mov rax, [rbp-280]
    lea rax, [rax+72]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_codegen__cg_derle
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setz al
    movzx eax, al
    test rax, rax
    jz .L1883c
    lea rax, [rel zera_str172]
    mov [rbp-288], rax
    mov rax, 29
    mov [rbp-296], rax
    mov rax, [rbp-288]
    push rax
    mov rax, [rbp-296]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    lea rax, [rax+248]
    mov rax, [rax]
    push rax
    xor eax, eax
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1885c
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    lea rax, [rax+248]
    mov rax, [rax]
    push rax
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    lea rax, [rax+256]
    mov rax, [rax]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
.L1885c:
    call zera_zera__yaz_err_nl
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_codegen__cg_sil
    mov rax, 2
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1883c:
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_codegen__cg_elf_uret
    mov [rbp-304], rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-304]
    push rax
    pop rsi
    pop rdi
    call zera_elf__elf_dosyaya_yaz
    mov [rbp-312], rax
    mov rax, [rbp-304]
    push rax
    pop rdi
    call zera_enc__tampon_sil
    lea rax, [rbp-248]
    lea rax, [rax]
    mov rax, [rax]
    push rax
    pop rdi
    call zera_codegen__cg_sil
    mov rax, [rbp-312]
    push rax
    mov rax, 0
    mov rbx, rax
    pop rax
    cmp rax, rbx
    setnz al
    movzx eax, al
    test rax, rax
    jz .L1887c
    lea rax, [rel zera_str173]
    mov [rbp-320], rax
    mov rax, 32
    mov [rbp-328], rax
    mov rax, [rbp-320]
    push rax
    mov rax, [rbp-328]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rsi
    pop rdi
    call zera_zera__yaz_err
    call zera_zera__yaz_err_nl
    mov rax, 3
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
.L1887c:
    lea rax, [rel zera_str174]
    mov [rbp-336], rax
    mov rax, 18
    mov [rbp-344], rax
    mov rax, 1
    push rax
    mov rax, [rbp-336]
    push rax
    mov rax, [rbp-344]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
    mov rax, 1
    push rax
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-128]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
    lea rax, [rel zera_str175]
    mov [rbp-352], rax
    mov rax, 1
    mov [rbp-360], rax
    mov rax, 1
    push rax
    mov rax, [rbp-352]
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rsi
    pop rdi
    call zera_io__yaz
    mov rax, 0
    and eax, 4294967295
    mov rbx, [rbp-368]
    leave
    ret
    xor eax, eax
    mov rbx, [rbp-368]
    leave
    ret
_start:
    call zera_zera__ana
    mov rdi, rax
    mov rax, 60
    syscall
__zera_alloc:
    push rdi
    add rdi, 16
    push rdi
    xor eax, eax
    mov rcx, [rel __zera_fl]
za_fl:
    test rcx, rcx
    jz za_bump
    mov rdx, [rcx+8]
    cmp rdx, rdi
    jae za_take
    mov rax, rcx
    mov rcx, [rcx]
    jmp za_fl
za_take:
    mov rdx, [rcx]
    test rax, rax
    jz za_takehead
    mov [rax], rdx
    jmp za_got
za_takehead:
    mov [rel __zera_fl], rdx
    jmp za_got
za_bump:
    mov rcx, [rel __zera_cur]
    test rcx, rcx
    jz za_chunk
    mov rdx, rcx
    add rdx, rdi
    cmp rdx, [rel __zera_end]
    ja za_chunk
    mov [rel __zera_cur], rdx
    jmp za_got
za_chunk:
    mov rsi, 1048576
    cmp rdi, rsi
    jbe za_sz
    mov rsi, rdi
za_sz:
    mov rax, 9
    xor edi, edi
    mov edx, 3
    mov r10d, 34
    mov r8, -1
    xor r9d, r9d
    syscall
    push rax
    mov rsi, 1048576
    mov rdx, [rsp+8]
    cmp rdx, rsi
    jbe za_z2
    mov rsi, rdx
za_z2:
    add rsi, [rsp]
    mov [rel __zera_end], rsi
    mov rdx, [rsp+8]
    lea rsi, [rax+rdx]
    mov [rel __zera_cur], rsi
    mov rcx, [rsp]
    pop rax
    jmp za_got
za_got:
    mov rdx, [rsp]
    mov [rcx+8], rdx
    add rsp, 16
    lea rax, [rcx+16]
    ret
__zera_free:
    lea rax, [rdi-16]
    mov rdx, [rel __zera_fl]
    mov [rax], rdx
    mov [rel __zera_fl], rax
    ret

section .data
zera_str1: db 102,111,110,107,0
zera_str2: db 100,111,110,100,117,114,0
zera_str3: db 101,103,101,114,0
zera_str4: db 121,111,107,115,97,0
zera_str5: db 100,111,110,103,117,0
zera_str6: db 107,105,114,0
zera_str7: db 100,101,118,97,109,0
zera_str8: db 115,111,110,0
zera_str9: db 121,97,112,105,0
zera_str10: db 101,107,108,101,0
zera_str11: db 115,97,98,105,116,0
zera_str12: db 117,109,117,109,105,0
zera_str13: db 109,97,104,114,101,109,0
zera_str14: db 118,101,0
zera_str15: db 118,101,121,97,0
zera_str16: db 100,101,103,105,108,0
zera_str17: db 98,111,115,0
zera_str18: db 121,101,110,105,0
zera_str19: db 98,105,114,97,107,0
zera_str20: db 107,117,109,101,0
zera_str21: db 117,110,115,97,102,101,0
zera_str22: db 98,56,0
zera_str23: db 98,49,54,0
zera_str24: db 98,51,50,0
zera_str25: db 98,54,52,0
zera_str26: db 107,51,50,0
zera_str27: db 107,54,52,0
zera_str28: db 43,45,42,47,64,92,35,60,62,61,46,44,40,41,91,93,58,59,126,0
zera_str29: db 102,111,110,107,0
zera_str30: db 102,111,110,107,115,105,121,111,110,32,112,111,105,110,116,101,114,32,100,111,110,117,115,32,116,105,112,105,32,98,78,32,118,101,121,97,32,112,111,105,110,116,101,114,32,111,108,109,97,108,105,0
zera_str31: db 39,40,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str32: db 121,97,112,105,32,100,101,103,101,114,105,32,112,97,114,97,109,101,116,114,101,115,105,32,121,111,107,59,32,42,121,97,112,105,32,107,117,108,108,97,110,105,110,0
zera_str33: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str34: db 39,46,39,32,115,111,110,114,97,115,105,32,121,97,112,105,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str35: db 39,42,39,32,115,111,110,114,97,115,105,32,116,117,114,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str36: db 39,46,39,32,115,111,110,114,97,115,105,32,121,97,112,105,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str37: db 116,117,114,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str38: db 98,111,115,0
zera_str39: db 121,101,110,105,0
zera_str40: db 39,46,39,32,115,111,110,114,97,115,105,32,121,97,112,105,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str41: db 121,101,110,105,32,115,111,110,114,97,115,105,32,116,117,114,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str42: db 39,93,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str43: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str44: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str45: db 105,0
zera_str46: db 117,0
zera_str47: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str48: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str49: db 39,93,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str50: db 105,102,97,100,101,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str51: db 39,46,39,32,115,111,110,114,97,115,105,32,97,108,97,110,32,97,100,105,32,118,101,121,97,32,98,78,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str52: db 39,93,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str53: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str54: db 100,101,103,105,108,0
zera_str55: db 118,101,0
zera_str56: db 118,101,121,97,0
zera_str57: db 115,111,110,0
zera_str58: db 121,111,107,115,97,0
zera_str59: db 39,115,111,110,39,32,98,117,108,117,110,97,109,97,100,105,0
zera_str60: db 115,111,110,0
zera_str61: db 39,115,111,110,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str62: db 101,103,101,114,0
zera_str63: db 121,111,107,115,97,0
zera_str64: db 100,111,110,103,117,0
zera_str65: db 107,105,114,0
zera_str66: db 100,101,118,97,109,0
zera_str67: db 100,111,110,100,117,114,0
zera_str68: db 98,105,114,97,107,0
zera_str69: db 117,110,115,97,102,101,0
zera_str70: db 115,97,98,105,116,0
zera_str71: db 107,117,109,101,0
zera_str72: db 39,115,97,98,105,116,39,32,118,101,32,39,107,117,109,101,39,32,121,97,108,110,105,122,99,97,32,100,111,115,121,97,32,115,101,118,105,121,101,115,105,110,100,101,32,107,117,108,108,97,110,105,108,105,114,0
zera_str73: db 107,117,109,101,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str74: db 115,111,110,0
zera_str75: db 39,115,111,110,39,32,98,117,108,117,110,97,109,97,100,105,0
zera_str76: db 107,117,109,101,32,117,121,101,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str77: db 107,117,109,101,32,117,121,101,32,100,101,103,101,114,105,32,115,97,121,105,32,111,108,109,97,108,105,0
zera_str78: db 39,115,111,110,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str79: db 107,117,109,101,32,101,110,32,97,122,32,98,105,114,32,117,121,101,32,97,108,109,97,108,105,0
zera_str80: db 121,97,112,105,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str81: db 115,111,110,0
zera_str82: db 39,115,111,110,39,32,98,117,108,117,110,97,109,97,100,105,0
zera_str83: db 121,97,112,105,32,97,108,97,110,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str84: db 39,58,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str85: db 121,97,112,105,32,97,108,97,110,105,32,98,78,44,32,42,98,78,44,32,42,121,97,112,105,32,118,101,121,97,32,42,102,111,110,107,32,111,108,109,97,108,105,0
zera_str86: db 39,115,111,110,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str87: db 121,97,112,105,32,101,110,32,97,122,32,98,105,114,32,97,108,97,110,32,97,108,109,97,108,105,0
zera_str88: db 102,111,110,107,115,105,121,111,110,32,100,111,110,117,115,32,116,105,112,105,32,98,78,32,118,101,121,97,32,112,111,105,110,116,101,114,32,111,108,109,97,108,105,0
zera_str89: db 102,111,110,107,115,105,121,111,110,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str90: db 39,40,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str91: db 112,97,114,97,109,101,116,114,101,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str92: db 39,58,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str93: db 121,97,112,105,32,100,101,103,101,114,105,32,112,97,114,97,109,101,116,114,101,115,105,32,121,111,107,59,32,42,121,97,112,105,32,107,117,108,108,97,110,105,110,0
zera_str94: db 39,41,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str95: db 115,111,110,0
zera_str96: db 39,115,111,110,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str97: db 101,107,108,101,0
zera_str98: db 101,107,108,101,32,115,111,110,114,97,115,105,32,109,111,100,117,108,32,121,111,108,117,32,109,101,116,105,110,32,111,108,109,97,108,105,0
zera_str99: db 115,97,98,105,116,0
zera_str100: db 115,97,98,105,116,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str101: db 115,97,98,105,116,32,107,97,112,115,97,109,32,102,111,110,107,115,105,121,111,110,32,97,100,105,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str102: db 39,93,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str103: db 39,61,39,32,98,101,107,108,101,110,105,121,111,114,100,117,0
zera_str104: db 98,111,115,0
zera_str105: db 115,97,98,105,116,32,100,101,103,101,114,105,32,115,97,121,105,115,97,108,32,108,105,116,101,114,97,108,32,111,108,109,97,108,105,0
zera_str106: db 107,117,109,101,0
zera_str107: db 117,109,117,109,105,0
zera_str108: db 109,97,104,114,101,109,0
zera_str109: db 102,111,110,107,0
zera_str110: db 121,97,112,105,0
zera_str111: db 100,111,115,121,97,32,115,101,118,105,121,101,115,105,110,100,101,32,121,97,108,110,105,122,99,97,32,116,97,110,105,109,32,118,101,121,97,32,97,116,97,109,97,32,98,117,108,117,110,97,98,105,108,105,114,0
zera_str112: db 98,101,107,108,101,110,109,101,121,101,110,32,117,115,116,32,100,117,122,101,121,32,111,103,101,0
zera_str113: db 98,111,115,32,116,105,112,32,100,117,103,117,109,117,0
zera_str114: db 100,101,115,116,101,107,108,101,110,109,101,121,101,110,32,116,101,109,101,108,32,116,105,112,0
zera_str115: db 116,97,110,105,109,115,105,122,32,121,97,112,105,32,116,105,112,105,0
zera_str116: db 103,101,99,101,114,115,105,122,32,112,111,105,110,116,101,114,32,105,99,32,116,105,112,105,0
zera_str117: db 98,105,108,105,110,109,101,121,101,110,32,116,105,112,32,100,117,103,117,109,117,0
zera_str118: db 121,97,112,105,32,105,99,105,110,100,101,32,100,101,103,101,114,32,97,108,97,110,32,121,111,107,59,32,42,121,97,112,105,32,107,117,108,108,97,110,105,110,0
zera_str119: db 97,116,97,109,97,32,104,101,100,101,102,105,32,116,97,110,105,109,115,105,122,0
zera_str120: db 103,101,99,101,114,115,105,122,32,112,111,105,110,116,101,114,32,103,101,110,105,115,108,105,103,105,0
zera_str121: db 109,111,100,117,108,32,103,108,111,98,97,108,105,32,98,117,108,117,110,97,109,97,100,105,0
zera_str122: db 97,108,97,110,32,97,116,97,109,97,115,105,32,121,97,112,105,32,112,111,105,110,116,101,114,105,32,103,101,114,101,107,116,105,114,105,114,0
zera_str123: db 121,97,112,105,32,97,108,97,110,105,32,98,117,108,117,110,97,109,97,100,105,0
zera_str124: db 105,110,100,101,107,115,108,101,109,101,32,112,111,105,110,116,101,114,32,103,101,114,101,107,116,105,114,105,114,0
zera_str125: db 103,101,99,101,114,115,105,122,32,97,116,97,109,97,32,104,101,100,101,102,105,0
zera_str126: db 98,111,121,117,116,47,104,105,122,97,32,116,97,109,32,49,32,112,97,114,97,109,101,116,114,101,32,97,108,105,114,0
zera_str127: db 98,111,121,117,116,47,104,105,122,97,32,105,99,105,110,32,103,101,99,101,114,115,105,122,32,116,105,112,0
zera_str128: db 97,100,114,101,115,40,41,32,116,97,109,32,49,32,112,97,114,97,109,101,116,114,101,32,97,108,105,114,0
zera_str129: db 97,100,114,101,115,40,41,32,104,101,100,101,102,105,32,98,117,108,117,110,97,109,97,100,105,0
zera_str130: db 98,101,47,98,99,32,116,97,109,32,50,32,112,97,114,97,109,101,116,114,101,32,97,108,105,114,0
zera_str131: db 102,111,110,107,115,105,121,111,110,32,112,111,105,110,116,101,114,105,32,117,122,101,114,105,110,100,101,32,98,97,121,116,32,97,114,105,116,109,101,116,105,103,105,32,121,97,112,105,108,97,109,97,122,0
zera_str132: db 115,105,115,116,101,109,40,41,32,49,45,55,32,97,114,103,117,109,97,110,32,97,108,105,114,0
zera_str133: db 97,100,114,101,115,0
zera_str134: db 98,111,121,117,116,0
zera_str135: db 104,105,122,97,0
zera_str136: db 98,101,0
zera_str137: db 98,99,0
zera_str138: db 115,105,115,116,101,109,0
zera_str139: db 102,111,110,107,115,105,121,111,110,32,98,117,108,117,110,97,109,97,100,105,0
zera_str140: db 109,111,100,117,108,32,102,111,110,107,115,105,121,111,110,117,32,98,117,108,117,110,97,109,97,100,105,0
zera_str141: db 102,111,110,107,115,105,121,111,110,32,112,97,114,97,109,101,116,114,101,32,115,97,121,105,115,105,32,117,121,117,115,109,117,121,111,114,0
zera_str142: db 118,101,0
zera_str143: db 118,101,121,97,0
zera_str144: db 112,111,105,110,116,101,114,32,117,122,101,114,105,110,100,101,32,39,43,39,32,107,117,108,108,97,110,105,108,109,97,122,59,32,98,101,40,112,44,32,110,41,32,107,117,108,108,97,110,105,110,0
zera_str145: db 112,111,105,110,116,101,114,32,117,122,101,114,105,110,100,101,32,39,45,39,32,107,117,108,108,97,110,105,108,109,97,122,59,32,98,99,40,112,44,32,110,41,32,118,101,121,97,32,112,32,45,32,113,32,107,117,108,108,97,110,105,110,0
zera_str146: db 98,105,108,105,110,109,101,121,101,110,32,105,107,105,108,105,32,105,115,108,101,99,0
zera_str147: db 116,97,110,105,109,115,105,122,32,100,101,103,105,115,107,101,110,0
zera_str148: db 117,122,117,110,108,117,107,0
zera_str149: db 107,117,109,101,32,117,121,101,115,105,32,98,117,108,117,110,97,109,97,100,105,0
zera_str150: db 97,108,97,110,32,101,114,105,115,105,109,105,32,121,97,112,105,32,118,101,121,97,32,42,121,97,112,105,32,103,101,114,101,107,116,105,114,105,114,0
zera_str151: db 121,97,112,105,32,97,108,97,110,105,32,98,117,108,117,110,97,109,97,100,105,0
zera_str152: db 105,110,100,101,107,115,108,101,109,101,32,112,111,105,110,116,101,114,32,103,101,114,101,107,116,105,114,105,114,0
zera_str153: db 100,101,115,116,101,107,108,101,110,109,101,121,101,110,32,105,102,97,100,101,32,100,117,103,117,109,117,0
zera_str154: db 39,107,105,114,39,32,121,97,108,110,105,122,99,97,32,100,111,110,103,117,32,105,99,105,110,100,101,32,107,117,108,108,97,110,105,108,105,114,0
zera_str155: db 39,100,101,118,97,109,39,32,121,97,108,110,105,122,99,97,32,100,111,110,103,117,32,105,99,105,110,100,101,32,107,117,108,108,97,110,105,108,105,114,0
zera_str156: db 100,101,115,116,101,107,108,101,110,109,101,121,101,110,32,100,101,121,105,109,32,100,117,103,117,109,117,0
zera_str157: db 97,110,97,0
zera_str158: db 97,110,97,40,41,32,102,111,110,107,115,105,121,111,110,117,32,98,117,108,117,110,97,109,97,100,105,0
zera_str159: db 10,0
zera_str160: db 104,97,116,97,58,32,100,111,115,121,97,32,111,107,117,110,97,109,97,100,105,58,32,0
zera_str161: db 58,0
zera_str162: db 58,32,104,97,116,97,58,32,0
zera_str163: db 115,111,122,100,105,122,105,109,105,32,104,97,116,97,115,105,0
zera_str164: db 58,0
zera_str165: db 58,32,104,97,116,97,58,32,101,107,108,101,32,100,111,115,121,97,115,105,32,98,117,108,117,110,97,109,97,100,105,58,32,0
zera_str166: db 47,112,114,111,99,47,115,101,108,102,47,99,109,100,108,105,110,101,0
zera_str167: db 104,97,116,97,58,32,47,112,114,111,99,47,115,101,108,102,47,99,109,100,108,105,110,101,32,111,107,117,110,97,109,97,100,105,10,0
zera_str168: db 104,97,116,97,58,32,45,111,32,115,111,110,114,97,115,105,32,99,105,107,116,105,32,121,111,108,117,32,98,101,107,108,101,110,105,121,111,114,100,117,10,0
zera_str169: db 104,97,116,97,58,32,98,105,108,105,110,109,101,121,101,110,32,115,101,99,101,110,101,107,58,32,0
zera_str170: db 104,97,116,97,58,32,98,105,114,100,101,110,32,102,97,122,108,97,32,103,105,114,105,115,32,100,111,115,121,97,115,105,32,118,101,114,105,108,100,105,10,0
zera_str171: db 107,117,108,108,97,110,105,109,58,32,122,101,114,97,45,98,105,110,32,91,43,98,93,32,60,107,97,121,110,97,107,46,122,114,62,32,91,45,111,32,60,99,105,107,116,105,62,93,10,0
zera_str172: db 104,97,116,97,58,32,107,111,100,32,117,114,101,116,105,109,105,32,98,97,115,97,114,105,115,105,122,58,32,0
zera_str173: db 104,97,116,97,58,32,99,105,107,116,105,32,100,111,115,121,97,115,105,32,121,97,122,105,108,97,109,97,100,105,58,32,0
zera_str174: db 91,122,101,114,97,45,98,105,110,93,32,99,105,107,116,105,58,32,0
zera_str175: db 10,0
__zera_fl: dq 0
__zera_cur: dq 0
__zera_end: dq 0
