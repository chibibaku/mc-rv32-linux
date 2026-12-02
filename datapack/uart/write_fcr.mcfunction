scoreboard players operation #fcr vm = #data vm
scoreboard players operation #bit vm = #fcr vm
scoreboard players operation #bit vm /= #c2 vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run data modify storage mcvm:uart io.rx set value []
execute if score #bit vm matches 1 run data modify storage mcvm:uart io.loop set value []
