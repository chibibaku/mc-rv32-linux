execute unless score #f3 vm matches 0 run return run function mcvm:cpu/illegal
function mcvm:cpu/imm_i
scoreboard players operation #target vm = #a vm
scoreboard players operation #target vm += #imm vm
scoreboard players operation #target vm /= #c2 vm
scoreboard players operation #target vm *= #c2 vm
return run function mcvm:cpu/link
