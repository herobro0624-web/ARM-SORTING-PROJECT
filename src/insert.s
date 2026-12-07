// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
    // Prologue: 48-byte frame (multiple of 16), save FP/LR and callee-saved regs.
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    // Keep arguments in callee-saved registers so they survive the bl calls.
    mov x19, x0                 // array
    mov x20, x1                 // length
    mov x21, x2                 // capacity
    mov x22, x3                 // value

    // idx = find_position(array, length, value)   (x0, x1 already set)
    mov x2, x3
    bl find_position            // x0 = idx

    // Duplicate check first, but only if idx < length (else nothing to read).
    cmp x0, x20
    b.hs .Lins_cap
    ldr x1, [x19, x0, lsl #3]   // array[idx]
    cmp x1, x22
    b.eq .Lins_dup

.Lins_cap:
    // Full check: length >= capacity -> error, buffer untouched.
    cmp x20, x21
    b.hs .Lins_full

    // Capacity no longer needed, so x21 now holds idx.
    mov x21, x0

    // shift_right(array, idx, length): opens slot idx.
    mov x1, x0
    mov x0, x19
    mov x2, x20
    bl shift_right

    str x22, [x19, x21, lsl #3] // array[idx] = value
    add x0, x20, #1             // return length + 1
    b .Lins_ret

.Lins_dup:
    mov x0, #-1
    b .Lins_ret
.Lins_full:
    mov x0, #-2

.Lins_ret:
    // Epilogue: restore in reverse order, pop the frame.
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits