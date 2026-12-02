scoreboard players set #z vm 0
execute if score #b vm matches 0 run return 0
execute if score #a vm matches 0 run return 0
execute if score #b vm matches -1 run return run scoreboard players operation #z vm = #a vm
execute if score #a vm matches -1 run return run scoreboard players operation #z vm = #b vm
execute if score #b vm matches 1 run return run function mcvm:alu/mask_1
execute if score #b vm matches 3 run return run function mcvm:alu/mask_3
execute if score #b vm matches 7 run return run function mcvm:alu/mask_7
execute if score #b vm matches 15 run return run function mcvm:alu/mask_15
execute if score #b vm matches 31 run return run function mcvm:alu/mask_31
execute if score #b vm matches 63 run return run function mcvm:alu/mask_63
execute if score #b vm matches 127 run return run function mcvm:alu/mask_127
execute if score #b vm matches 255 run return run function mcvm:alu/mask_255
execute if score #b vm matches 511 run return run function mcvm:alu/mask_511
execute if score #b vm matches 1023 run return run function mcvm:alu/mask_1023
execute if score #b vm matches 2047 run return run function mcvm:alu/mask_2047
execute if score #b vm matches 4095 run return run function mcvm:alu/mask_4095
execute if score #b vm matches 65535 run return run function mcvm:alu/mask_65535
execute if score #b vm matches 2147483647 run return run function mcvm:alu/mask_2147483647
execute if score #b vm matches -2 run return run function mcvm:alu/align_2
execute if score #b vm matches -4 run return run function mcvm:alu/align_4
execute if score #b vm matches -8 run return run function mcvm:alu/align_8
execute if score #b vm matches -16 run return run function mcvm:alu/align_16
execute if score #b vm matches -32 run return run function mcvm:alu/align_32
execute if score #b vm matches -64 run return run function mcvm:alu/align_64
execute if score #b vm matches -128 run return run function mcvm:alu/align_128
execute if score #b vm matches -256 run return run function mcvm:alu/align_256
execute if score #b vm matches -4096 run return run function mcvm:alu/align_4096
execute if score #a vm = #b vm run return run scoreboard players operation #z vm = #a vm
scoreboard players operation #and_a vm = #a vm
scoreboard players operation #and_b vm = #b vm
# Normalize the sign bit while keeping the original operands intact.
execute if score #and_a vm matches ..-1 if score #and_b vm matches ..-1 run scoreboard players set #z vm -2147483648
execute if score #and_a vm matches ..-1 run scoreboard players operation #and_a vm += #c-2147483648 vm
execute if score #and_b vm matches ..-1 run scoreboard players operation #and_b vm += #c-2147483648 vm
# A normalized byte operand limits the remaining result to eight bits.
execute if score #and_a vm matches 0..255 run return run function mcvm:alu/and_byte_a
execute if score #and_b vm matches 0..255 run return run function mcvm:alu/and_byte_b
# Strip bits from most significant to least significant.
execute if score #and_a vm matches 1073741824.. if score #and_b vm matches 1073741824.. run scoreboard players add #z vm 1073741824
execute if score #and_a vm matches 1073741824.. run scoreboard players remove #and_a vm 1073741824
execute if score #and_b vm matches 1073741824.. run scoreboard players remove #and_b vm 1073741824
execute if score #and_a vm matches 536870912.. if score #and_b vm matches 536870912.. run scoreboard players add #z vm 536870912
execute if score #and_a vm matches 536870912.. run scoreboard players remove #and_a vm 536870912
execute if score #and_b vm matches 536870912.. run scoreboard players remove #and_b vm 536870912
execute if score #and_a vm matches 268435456.. if score #and_b vm matches 268435456.. run scoreboard players add #z vm 268435456
execute if score #and_a vm matches 268435456.. run scoreboard players remove #and_a vm 268435456
execute if score #and_b vm matches 268435456.. run scoreboard players remove #and_b vm 268435456
execute if score #and_a vm matches 134217728.. if score #and_b vm matches 134217728.. run scoreboard players add #z vm 134217728
execute if score #and_a vm matches 134217728.. run scoreboard players remove #and_a vm 134217728
execute if score #and_b vm matches 134217728.. run scoreboard players remove #and_b vm 134217728
execute if score #and_a vm matches 67108864.. if score #and_b vm matches 67108864.. run scoreboard players add #z vm 67108864
execute if score #and_a vm matches 67108864.. run scoreboard players remove #and_a vm 67108864
execute if score #and_b vm matches 67108864.. run scoreboard players remove #and_b vm 67108864
execute if score #and_a vm matches 33554432.. if score #and_b vm matches 33554432.. run scoreboard players add #z vm 33554432
execute if score #and_a vm matches 33554432.. run scoreboard players remove #and_a vm 33554432
execute if score #and_b vm matches 33554432.. run scoreboard players remove #and_b vm 33554432
execute if score #and_a vm matches 16777216.. if score #and_b vm matches 16777216.. run scoreboard players add #z vm 16777216
execute if score #and_a vm matches 16777216.. run scoreboard players remove #and_a vm 16777216
execute if score #and_b vm matches 16777216.. run scoreboard players remove #and_b vm 16777216
execute if score #and_a vm matches 8388608.. if score #and_b vm matches 8388608.. run scoreboard players add #z vm 8388608
execute if score #and_a vm matches 8388608.. run scoreboard players remove #and_a vm 8388608
execute if score #and_b vm matches 8388608.. run scoreboard players remove #and_b vm 8388608
execute if score #and_a vm matches 4194304.. if score #and_b vm matches 4194304.. run scoreboard players add #z vm 4194304
execute if score #and_a vm matches 4194304.. run scoreboard players remove #and_a vm 4194304
execute if score #and_b vm matches 4194304.. run scoreboard players remove #and_b vm 4194304
execute if score #and_a vm matches 2097152.. if score #and_b vm matches 2097152.. run scoreboard players add #z vm 2097152
execute if score #and_a vm matches 2097152.. run scoreboard players remove #and_a vm 2097152
execute if score #and_b vm matches 2097152.. run scoreboard players remove #and_b vm 2097152
execute if score #and_a vm matches 1048576.. if score #and_b vm matches 1048576.. run scoreboard players add #z vm 1048576
execute if score #and_a vm matches 1048576.. run scoreboard players remove #and_a vm 1048576
execute if score #and_b vm matches 1048576.. run scoreboard players remove #and_b vm 1048576
execute if score #and_a vm matches 524288.. if score #and_b vm matches 524288.. run scoreboard players add #z vm 524288
execute if score #and_a vm matches 524288.. run scoreboard players remove #and_a vm 524288
execute if score #and_b vm matches 524288.. run scoreboard players remove #and_b vm 524288
execute if score #and_a vm matches 262144.. if score #and_b vm matches 262144.. run scoreboard players add #z vm 262144
execute if score #and_a vm matches 262144.. run scoreboard players remove #and_a vm 262144
execute if score #and_b vm matches 262144.. run scoreboard players remove #and_b vm 262144
execute if score #and_a vm matches 131072.. if score #and_b vm matches 131072.. run scoreboard players add #z vm 131072
execute if score #and_a vm matches 131072.. run scoreboard players remove #and_a vm 131072
execute if score #and_b vm matches 131072.. run scoreboard players remove #and_b vm 131072
execute if score #and_a vm matches 65536.. if score #and_b vm matches 65536.. run scoreboard players add #z vm 65536
execute if score #and_a vm matches 65536.. run scoreboard players remove #and_a vm 65536
execute if score #and_b vm matches 65536.. run scoreboard players remove #and_b vm 65536
execute if score #and_a vm matches 32768.. if score #and_b vm matches 32768.. run scoreboard players add #z vm 32768
execute if score #and_a vm matches 32768.. run scoreboard players remove #and_a vm 32768
execute if score #and_b vm matches 32768.. run scoreboard players remove #and_b vm 32768
execute if score #and_a vm matches 16384.. if score #and_b vm matches 16384.. run scoreboard players add #z vm 16384
execute if score #and_a vm matches 16384.. run scoreboard players remove #and_a vm 16384
execute if score #and_b vm matches 16384.. run scoreboard players remove #and_b vm 16384
execute if score #and_a vm matches 8192.. if score #and_b vm matches 8192.. run scoreboard players add #z vm 8192
execute if score #and_a vm matches 8192.. run scoreboard players remove #and_a vm 8192
execute if score #and_b vm matches 8192.. run scoreboard players remove #and_b vm 8192
execute if score #and_a vm matches 4096.. if score #and_b vm matches 4096.. run scoreboard players add #z vm 4096
execute if score #and_a vm matches 4096.. run scoreboard players remove #and_a vm 4096
execute if score #and_b vm matches 4096.. run scoreboard players remove #and_b vm 4096
execute if score #and_a vm matches 2048.. if score #and_b vm matches 2048.. run scoreboard players add #z vm 2048
execute if score #and_a vm matches 2048.. run scoreboard players remove #and_a vm 2048
execute if score #and_b vm matches 2048.. run scoreboard players remove #and_b vm 2048
execute if score #and_a vm matches 1024.. if score #and_b vm matches 1024.. run scoreboard players add #z vm 1024
execute if score #and_a vm matches 1024.. run scoreboard players remove #and_a vm 1024
execute if score #and_b vm matches 1024.. run scoreboard players remove #and_b vm 1024
execute if score #and_a vm matches 512.. if score #and_b vm matches 512.. run scoreboard players add #z vm 512
execute if score #and_a vm matches 512.. run scoreboard players remove #and_a vm 512
execute if score #and_b vm matches 512.. run scoreboard players remove #and_b vm 512
execute if score #and_a vm matches 256.. if score #and_b vm matches 256.. run scoreboard players add #z vm 256
execute if score #and_a vm matches 256.. run scoreboard players remove #and_a vm 256
execute if score #and_b vm matches 256.. run scoreboard players remove #and_b vm 256
execute if score #and_a vm matches 128.. if score #and_b vm matches 128.. run scoreboard players add #z vm 128
execute if score #and_a vm matches 128.. run scoreboard players remove #and_a vm 128
execute if score #and_b vm matches 128.. run scoreboard players remove #and_b vm 128
execute if score #and_a vm matches 64.. if score #and_b vm matches 64.. run scoreboard players add #z vm 64
execute if score #and_a vm matches 64.. run scoreboard players remove #and_a vm 64
execute if score #and_b vm matches 64.. run scoreboard players remove #and_b vm 64
execute if score #and_a vm matches 32.. if score #and_b vm matches 32.. run scoreboard players add #z vm 32
execute if score #and_a vm matches 32.. run scoreboard players remove #and_a vm 32
execute if score #and_b vm matches 32.. run scoreboard players remove #and_b vm 32
execute if score #and_a vm matches 16.. if score #and_b vm matches 16.. run scoreboard players add #z vm 16
execute if score #and_a vm matches 16.. run scoreboard players remove #and_a vm 16
execute if score #and_b vm matches 16.. run scoreboard players remove #and_b vm 16
execute if score #and_a vm matches 8.. if score #and_b vm matches 8.. run scoreboard players add #z vm 8
execute if score #and_a vm matches 8.. run scoreboard players remove #and_a vm 8
execute if score #and_b vm matches 8.. run scoreboard players remove #and_b vm 8
execute if score #and_a vm matches 4.. if score #and_b vm matches 4.. run scoreboard players add #z vm 4
execute if score #and_a vm matches 4.. run scoreboard players remove #and_a vm 4
execute if score #and_b vm matches 4.. run scoreboard players remove #and_b vm 4
execute if score #and_a vm matches 2.. if score #and_b vm matches 2.. run scoreboard players add #z vm 2
execute if score #and_a vm matches 2.. run scoreboard players remove #and_a vm 2
execute if score #and_b vm matches 2.. run scoreboard players remove #and_b vm 2
execute if score #and_a vm matches 1.. if score #and_b vm matches 1.. run scoreboard players add #z vm 1
