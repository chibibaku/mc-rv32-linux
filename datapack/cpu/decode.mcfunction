scoreboard players operation #opcode vm = #insn vm
scoreboard players operation #opcode vm %= #c128 vm
execute if score #opcode vm matches 55 run return run function mcvm:cpu/group_lui
execute if score #opcode vm matches 23 run return run function mcvm:cpu/group_auipc
execute if score #opcode vm matches 111 run return run function mcvm:cpu/group_jal
execute if score #opcode vm matches 15 run return run function mcvm:cpu/group_fence
scoreboard players operation #rd vm = #insn vm
scoreboard players operation #rd vm /= #c128 vm
scoreboard players operation #rd vm %= #c32 vm
scoreboard players operation #f3 vm = #insn vm
scoreboard players operation #f3 vm /= #c4096 vm
scoreboard players operation #f3 vm %= #c8 vm
scoreboard players operation #r1 vm = #insn vm
scoreboard players operation #r1 vm /= #c32768 vm
scoreboard players operation #r1 vm %= #c32 vm
function mcvm:cpu/read_r1
execute if score #opcode vm matches 19 run return run function mcvm:cpu/group_immediate
execute if score #opcode vm matches 3 run return run function mcvm:cpu/group_load
execute if score #opcode vm matches 103 run return run function mcvm:cpu/group_jalr
execute if score #opcode vm matches 115 run return run function mcvm:cpu/group_system
scoreboard players operation #r2 vm = #insn vm
scoreboard players operation #r2 vm /= #c1048576 vm
scoreboard players operation #r2 vm %= #c32 vm
function mcvm:cpu/read_r2
execute if score #opcode vm matches 51 run return run function mcvm:cpu/group_register
execute if score #opcode vm matches 35 run return run function mcvm:cpu/group_store
execute if score #opcode vm matches 99 run return run function mcvm:cpu/group_branch
execute if score #opcode vm matches 47 run return run function mcvm:cpu/group_atomic
return run function mcvm:cpu/illegal
