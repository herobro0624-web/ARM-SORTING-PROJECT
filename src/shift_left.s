// x0=array, x1=from, x2=to; move [from,to) one slot left, copying forward.
.text
.global shift_left
.type shift_left, %function
shift_left:
    cmp x1, x2
    b.hs .Lsl_done              // from >= to -> nothing to do
.Lsl_loop:
    ldr x3, [x0, x1, lsl #3]    // x3 = array[i]   (i starts at from)
    sub x4, x1, #1
    str x3, [x0, x4, lsl #3]    // array[i-1] = array[i]
    add x1, x1, #1              // i++
    cmp x1, x2
    b.lo .Lsl_loop              // keep going while i < to
.Lsl_done:
    ret
.size shift_left, .-shift_left
.section .note.GNU-stack,"",@progbits