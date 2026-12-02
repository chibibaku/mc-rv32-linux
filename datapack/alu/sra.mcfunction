scoreboard players operation #z vm = #a vm
scoreboard players operation #shift vm = #b vm
scoreboard players operation #shift vm %= #c32 vm
execute if score #shift vm matches 0 run return 0
execute if score #shift vm matches 31 run return run function mcvm:alu/sra_sign
execute if score #shift vm matches 16.. run function mcvm:alu/sra_16
execute if score #shift vm matches 8.. run function mcvm:alu/sra_8
execute if score #shift vm matches 4.. run function mcvm:alu/sra_4
execute if score #shift vm matches 2.. run function mcvm:alu/sra_2
execute if score #shift vm matches 1.. run function mcvm:alu/sra_1
