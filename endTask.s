.section .data
    Numbers:
        .long 1
        .long 15
        .long 4
        .long 2
        .long 7
        .long 9
        .long 23
        .long 7
        .long 3
        .long 11

    Array_length:   .long 10

.section .text
    .globl endTask
        endTask:
            movl $0, %edi             # establish a counter
            movl $0, %eax             # this will be our sum

        beginLoop:
            cmpl Array_length, %edi
            je endLoop
            
            addl Numbers(, %edi, 4), %eax   # add to sum
            
            incl %edi
            jmp beginLoop

        endLoop:
            ret
        
