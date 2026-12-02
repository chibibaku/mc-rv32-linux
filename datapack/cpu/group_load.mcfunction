function mcvm:cpu/imm_i
scoreboard players operation #address vm = #a vm
scoreboard players operation #address vm += #imm vm
execute if score #f3 vm matches 0 run return run function mcvm:cpu/load_1
execute if score #f3 vm matches 1 run return run function mcvm:cpu/load_2
execute if score #f3 vm matches 2 run return run function mcvm:cpu/load_4
execute if score #f3 vm matches 4 run return run function mcvm:cpu/load_1
execute if score #f3 vm matches 5 run return run function mcvm:cpu/load_2
return run function mcvm:cpu/illegal
