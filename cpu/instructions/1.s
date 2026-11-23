.section .text
.global _start

_start:
    addi s0, x0, 42       # Value to store
    addi s1, x0, 16       # Base memory address

    sb   s0, 3(s1)        # memory[16 + 3] = 42
    lb   s2, 3(s1)        # s2 = memory[19]

    beq  s0, s2, pass     # Loaded value should equal stored value

fail:
    addi s3, x0, 1        # s3 = 1 means failure
    beq  x0, x0, done

pass:
    addi s3, x0, 7        # s3 = 7 means success

done:
