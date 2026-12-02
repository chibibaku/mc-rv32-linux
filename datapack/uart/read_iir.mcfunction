scoreboard players set #data vm 1
scoreboard players operation #bit vm = #ier vm
scoreboard players operation #bit vm /= #c2 vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run scoreboard players set #data vm 2
scoreboard players operation #bit vm = #ier vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 if data storage mcvm:uart io.rx[0] run scoreboard players set #data vm 4
execute if score #bit vm matches 1 if data storage mcvm:uart io.loop[0] run scoreboard players set #data vm 4
scoreboard players operation #bit vm = #fcr vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run scoreboard players add #data vm 192
