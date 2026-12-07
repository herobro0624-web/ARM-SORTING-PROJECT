// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
    // Prologue: 48-byte frame (multiple of 16), same layout as insert.
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    str x21, [sp, #32]          // slot at #40 unused; keeps the frame aligned

    mov x19, x0                 // array
    mov x20, x1                 // length
    mov x21, x2                 // value

    // idx = find_position(array, length, value)  (args already in place)
    bl find_position            // x0 = idx

    // Missing if idx == length or array[idx] != value.
    cmp x0, x20
    b.hs .Ldel_missing
    ldr x1, [x19, x0, lsl #3]
    cmp x1, x21
    b.ne .Ldel_missing

    // shift_left(array, idx+1, length): slides everything after idx over it.
    add x1, x0, #1
    mov x0, x19
    mov x2, x20
    bl shift_left

    sub x0, x20, #1             // return length - 1
    b .Ldel_ret

.Ldel_missing:
    mov x0, #-1

.Ldel_ret:
    ldr x21, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.size delete, .-delete
.section .note.GNU-stack,"",@progbits