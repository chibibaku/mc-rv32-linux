execute unless score #f3 vm matches 2 run return run function mcvm:cpu/illegal
scoreboard players operation #f5 vm = #insn vm
scoreboard players operation #f5 vm /= #c134217728 vm
scoreboard players operation #f5 vm %= #c32 vm
execute if score #f5 vm matches 2 run return run function mcvm:cpu/lr_decode
execute if score #f5 vm matches 3 run return run function mcvm:cpu/sc
execute if score #f5 vm matches 0 run return run function mcvm:cpu/amo_add
execute if score #f5 vm matches 1 run return run function mcvm:cpu/amo_swap
execute if score #f5 vm matches 4 run return run function mcvm:cpu/amo_xor
execute if score #f5 vm matches 8 run return run function mcvm:cpu/amo_or
execute if score #f5 vm matches 12 run return run function mcvm:cpu/amo_and
execute if score #f5 vm matches 16 run return run function mcvm:cpu/amo_min
execute if score #f5 vm matches 20 run return run function mcvm:cpu/amo_max
execute if score #f5 vm matches 24 run return run function mcvm:cpu/amo_minu
execute if score #f5 vm matches 28 run return run function mcvm:cpu/amo_maxu
return run function mcvm:cpu/illegal
