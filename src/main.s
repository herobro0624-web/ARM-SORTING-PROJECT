// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
    stp x29, x30, [sp, #-16]!   // save FP and LR (we make nested calls)
    mov x29, sp

    // x0 = insert(demo_array, demo_length, demo_capacity, 5)
    adrp x0, demo_array
    add x0, x0, :lo12:demo_array
    adrp x1, demo_length
    ldr x1, [x1, :lo12:demo_length]
    adrp x2, demo_capacity
    ldr x2, [x2, :lo12:demo_capacity]
    mov x3, #5
    bl insert
    tbnz x0, #63, .Lmain_del    // negative result = error -> don't update
    adrp x1, demo_length
    str x0, [x1, :lo12:demo_length]

.Lmain_del:
    // x0 = delete(demo_array, demo_length, 0)
    adrp x0, demo_array
    add x0, x0, :lo12:demo_array
    adrp x1, demo_length
    ldr x1, [x1, :lo12:demo_length]    // reload: it just changed
    mov x2, #0
    bl delete
    tbnz x0, #63, .Lmain_ret
    adrp x1, demo_length
    str x0, [x1, :lo12:demo_length]

.Lmain_ret:
    mov x0, #0                  // return 0
    ldp x29, x30, [sp], #16
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8