// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
    mov x3, #0                  // i = 0
.Lfp_loop:
    cmp x3, x1                  // reached the end? (check BEFORE loading)
    b.hs .Lfp_done              // i >= length -> return length
    ldr x4, [x0, x3, lsl #3]    // x4 = array[i]  (address = base + i*8)
    cmp x4, x2                  // signed compare array[i] with value
    b.ge .Lfp_done              // array[i] >= value -> found the position
    add x3, x3, #1              // i++
    b .Lfp_loop
.Lfp_done:
    mov x0, x3                  // return i
    ret
.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits