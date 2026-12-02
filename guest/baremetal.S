/* Self-checking RV32IMA machine-mode smoke test. Result is emitted over UART. */
.option norvc
.section .text
.globl _start
_start:
    la t0, trap
    csrw mtvec, t0
    li s0, 0x10000000
    li s1, 0

    /* ALU wrap, signed and unsigned comparison, shifts, and M extension. */
    li t0, -1
    addi t1, t0, 1
    bnez t1, fail
    sltiu t1, t0, 1
    bnez t1, fail
    srai t1, t0, 31
    bne t0, t1, fail
    srli t1, t0, 31
    li t2, 1
    bne t1, t2, fail
    li t0, -123
    li t1, 7
    div t2, t0, t1
    li t3, -17
    bne t2, t3, fail
    rem t2, t0, t1
    li t3, -4
    bne t2, t3, fail
    mulh t2, t0, t1
    li t3, -1
    bne t2, t3, fail
    divu t2, t0, zero
    bne t2, t3, fail
    li t0, 0x80000000
    div t2, t0, t3
    bne t2, t0, fail

    /* Subword accesses, sign extension, atomic memory operations and LR/SC. */
    la s2, scratch
    li t0, 0x80ff7f01
    sw t0, 0(s2)
    lb t1, 3(s2)
    li t2, -128
    bne t1, t2, fail
    lhu t1, 2(s2)
    li t2, 0x80ff
    bne t1, t2, fail
    li t1, 0x55
    sb t1, 1(s2)
    lw t1, 0(s2)
    li t2, 0x80ff5501
    bne t1, t2, fail
    li t0, 3
    sw t0, 0(s2)
    li t1, 5
    amoadd.w t2, t1, (s2)
    bne t2, t0, fail
    lw t2, 0(s2)
    li t3, 8
    bne t2, t3, fail
    lr.w t2, (s2)
    sc.w t3, t1, (s2)
    bnez t3, fail
    sc.w t3, t1, (s2)
    li t4, 1
    bne t3, t4, fail

    /* CSR read/write and synchronous traps, advancing the exception PC. */
    li t0, 0x1234
    csrw mscratch, t0
    csrr t1, mscratch
    bne t0, t1, fail
    li s3, 11
    ecall
    li t0, 1
    bne s1, t0, fail
    li s3, 4
#ifndef MCVM_QEMU_REFERENCE
    lw t0, 1(s2)
#else
    /* QEMU implements misaligned loads instead of raising an exception. */
    addi s1, s1, 1
#endif
    li t0, 2
    bne s1, t0, fail

    /* CLINT software interrupt while global machine interrupts are enabled. */
    li t0, 0x02000000
    li t1, 1
    sw t1, 0(t0)
    li s3, 0x80000003
    li t0, 8
    csrs mie, t0
    csrs mstatus, t0
    nop
    nop
    li t0, 3
    bne s1, t0, fail

    /* Program a future machine timer interrupt and wait for it. */
    li t0, 0x02000000
    li t1, -1
    li t3, 0x4000
    add t3, t0, t3
    sw t1, 4(t3)
    li t2, 0xbff8
    add t2, t0, t2
    lw t2, 0(t2)
    addi t2, t2, 500
    sw t2, 0(t3)
    sw zero, 4(t3)
    li s3, 0x80000007
    li t0, 128
    csrs mie, t0
    wfi
    li t0, 4
    bne s1, t0, fail

    /* 16550 loopback exercises THR, receive-ready and RBR. */
    li t0, 16
    sb t0, 4(s0)
    li t0, 0x5a
    sb t0, 0(s0)
    lbu t1, 5(s0)
    andi t1, t1, 1
    beqz t1, fail
    lbu t1, 0(s0)
    bne t0, t1, fail
    sb zero, 4(s0)

    la a0, ok_message
    j print
fail:
    la a0, fail_message
print:
    lbu t0, 0(a0)
    beqz t0, done
    sb t0, 0(s0)
    addi a0, a0, 1
    j print
done:
    j done

trap:
    csrr t4, mcause
    bne t4, s3, fail
    addi s1, s1, 1
    bltz t4, interrupt
    csrr t4, mepc
    addi t4, t4, 4
    csrw mepc, t4
    mret
interrupt:
    li t4, 0x80000007
    beq s3, t4, timer_interrupt
    li t4, 0x02000000
    sw zero, 0(t4)
    mret
timer_interrupt:
    li t4, 0x02004004
    li t5, -1
    sw t5, 0(t4)
    mret

.balign 4
scratch: .word 0
ok_message: .asciz "MCVM BAREMETAL PASS\n"
fail_message: .asciz "MCVM BAREMETAL FAIL\n"
