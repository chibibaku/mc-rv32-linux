scoreboard players operation #f7 vm = #insn vm
scoreboard players operation #f7 vm /= #c33554432 vm
scoreboard players operation #f7 vm %= #c128 vm
execute if score #f7 vm matches 0 run return run function mcvm:cpu/alu_dispatch
execute if score #f7 vm matches 1 run return run function mcvm:cpu/m_dispatch
execute if score #f7 vm matches 32 if score #f3 vm matches 0 run return run function mcvm:cpu/result_sub
execute if score #f7 vm matches 32 if score #f3 vm matches 5 run return run function mcvm:cpu/result_sra
return run function mcvm:cpu/illegal
