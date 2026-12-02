function mcvm:cpu/imm_i
scoreboard players operation #b vm = #imm vm
execute if score #f3 vm matches 1 run return run function mcvm:cpu/immediate_sll
execute if score #f3 vm matches 5 run return run function mcvm:cpu/shift_right
return run function mcvm:cpu/alu_dispatch
