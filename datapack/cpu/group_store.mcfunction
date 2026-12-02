scoreboard players operation #imm vm = #insn vm
scoreboard players operation #imm vm /= #c128 vm
scoreboard players operation #imm vm %= #c32 vm
scoreboard players operation #tmp vm = #insn vm
scoreboard players operation #tmp vm /= #c33554432 vm
scoreboard players operation #tmp vm *= #c32 vm
scoreboard players operation #imm vm += #tmp vm
scoreboard players operation #address vm = #a vm
scoreboard players operation #address vm += #imm vm
execute if score #f3 vm matches 0 run return run function mcvm:cpu/store_1
execute if score #f3 vm matches 1 run return run function mcvm:cpu/store_2
execute if score #f3 vm matches 2 run return run function mcvm:cpu/store_4
return run function mcvm:cpu/illegal
