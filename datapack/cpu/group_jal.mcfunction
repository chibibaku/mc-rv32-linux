scoreboard players operation #rd vm = #insn vm
scoreboard players operation #rd vm /= #c128 vm
scoreboard players operation #rd vm %= #c32 vm
scoreboard players operation #imm vm = #insn vm
scoreboard players operation #imm vm /= #c2097152 vm
scoreboard players operation #imm vm %= #c1024 vm
scoreboard players operation #imm vm *= #c2 vm
scoreboard players operation #tmp vm = #insn vm
scoreboard players operation #tmp vm /= #c1048576 vm
scoreboard players operation #tmp vm %= #c2 vm
execute if score #tmp vm matches 1 run scoreboard players add #imm vm 2048
scoreboard players operation #tmp vm = #insn vm
scoreboard players operation #tmp vm /= #c4096 vm
scoreboard players operation #tmp vm %= #c256 vm
scoreboard players operation #tmp vm *= #c4096 vm
scoreboard players operation #imm vm += #tmp vm
execute if score #insn vm matches ..-1 run scoreboard players operation #imm vm -= #c1048576 vm
scoreboard players operation #target vm = #pc vm
scoreboard players operation #target vm += #imm vm
return run function mcvm:cpu/link
