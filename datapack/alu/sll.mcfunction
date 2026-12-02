scoreboard players operation #z vm = #a vm
scoreboard players operation #shift vm = #b vm
scoreboard players operation #shift vm %= #c32 vm
execute if score #shift vm matches 0 run return 0
execute if score #shift vm matches 31 run return run scoreboard players operation #z vm *= #c-2147483648 vm
execute if score #shift vm matches 16.. run function mcvm:alu/sll_16
execute if score #shift vm matches 8.. run function mcvm:alu/sll_8
execute if score #shift vm matches 4.. run function mcvm:alu/sll_4
execute if score #shift vm matches 2.. run function mcvm:alu/sll_2
execute if score #shift vm matches 1.. run function mcvm:alu/sll_1
