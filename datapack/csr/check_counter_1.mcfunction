scoreboard players operation #allowed vm = #counteren vm
scoreboard players operation #allowed vm /= #c2 vm
scoreboard players operation #allowed vm %= #c2 vm
execute if score #allowed vm matches 0 run function mcvm:cpu/illegal
