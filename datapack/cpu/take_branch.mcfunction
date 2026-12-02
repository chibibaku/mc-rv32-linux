scoreboard players operation #imm vm = #insn vm
scoreboard players operation #imm vm /= #c256 vm
scoreboard players operation #imm vm %= #c16 vm
scoreboard players operation #imm vm *= #c2 vm
scoreboard players operation #tmp vm = #insn vm
scoreboard players operation #tmp vm /= #c33554432 vm
scoreboard players operation #tmp vm %= #c64 vm
scoreboard players operation #tmp vm *= #c32 vm
scoreboard players operation #imm vm += #tmp vm
scoreboard players operation #tmp vm = #insn vm
scoreboard players operation #tmp vm /= #c128 vm
scoreboard players operation #tmp vm %= #c2 vm
execute if score #tmp vm matches 1 run scoreboard players add #imm vm 2048
execute if score #insn vm matches ..-1 run scoreboard players operation #imm vm -= #c4096 vm
scoreboard players operation #target vm = #pc vm
scoreboard players operation #target vm += #imm vm
return run function mcvm:cpu/check_target
