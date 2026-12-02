scoreboard players operation #counter_index vm = #csr vm
scoreboard players operation #counter_index vm %= #c4 vm
execute if score #counter_index vm matches 0 run return run function mcvm:csr/check_counter_0
execute if score #counter_index vm matches 1 run return run function mcvm:csr/check_counter_1
execute if score #counter_index vm matches 2 run return run function mcvm:csr/check_counter_2
