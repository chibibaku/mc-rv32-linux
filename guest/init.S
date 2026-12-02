    .section .text
    .option norvc
    .option norelax
    .global _start
_start:
    li a0, 1
    lla a1, message
    li a2, 17
    li a7, 64
    ecall
    lla a0, shell
    addi sp, sp, -16
    lla t0, shell_name
    sw t0, 0(sp)
    lla t0, shell_flag
    sw t0, 4(sp)
    sw zero, 8(sp)
    mv a1, sp
    addi a2, sp, 8
    li a7, 221
    ecall
    li a0, 1
    lla a1, missing
    li a2, 28
    li a7, 64
    ecall
1:  li a7, 124
    ecall
    j 1b
message: .ascii "MCVM LINUX ALIVE\n"
missing: .ascii "MCVM: BusyBox execve failed\n"
shell: .asciz "/bin/busybox"
shell_name: .asciz "sh"
shell_flag: .asciz "-i"
