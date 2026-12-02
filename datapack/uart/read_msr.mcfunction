scoreboard players set #data vm 0
scoreboard players operation #loopback vm = #mcr vm
scoreboard players operation #loopback vm /= #c16 vm
scoreboard players operation #loopback vm %= #c2 vm
execute if score #loopback vm matches 0 run return 0
scoreboard players operation #bit vm = #mcr vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run scoreboard players add #data vm 32
scoreboard players operation #bit vm = #mcr vm
scoreboard players operation #bit vm /= #c2 vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run scoreboard players add #data vm 16
scoreboard players operation #bit vm = #mcr vm
scoreboard players operation #bit vm /= #c4 vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run scoreboard players add #data vm 64
scoreboard players operation #bit vm = #mcr vm
scoreboard players operation #bit vm /= #c8 vm
scoreboard players operation #bit vm %= #c2 vm
execute if score #bit vm matches 1 run scoreboard players add #data vm 128
