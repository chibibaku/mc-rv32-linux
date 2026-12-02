scoreboard players operation #f3 vm = #insn vm
scoreboard players operation #f3 vm /= #c4096 vm
scoreboard players operation #f3 vm %= #c8 vm
execute if score #f3 vm matches 0..1 run return 0
return run function mcvm:cpu/illegal
