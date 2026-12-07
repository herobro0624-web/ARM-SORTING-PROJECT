// x0=array, x1=from, x2=to; move [from,to) one slot right, copying backward.
.text
.global shift_right
.type shift_right, %function
shift_right:
    cmp x1, x2
    b.hs .Lsr_done              // from >= to -> nothing to do
.Lsr_loop:
    sub x2, x2, #1              // i = to-1, to-2, ..., from
    ldr x3, [x0, x2, lsl #3]    // x3 = array[i]
    add x4, x2, #1
    str x3, [x0, x4, lsl #3]    // array[i+1] = array[i]
    cmp x2, x1
    b.hi .Lsr_loop              // keep going while i > from
.Lsr_done:
    ret
.size shift_right, .-shift_right
.section .note.GNU-stack,"",@progbits