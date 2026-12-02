execute if score #dlab vm matches 1 run return run scoreboard players operation #dll vm = #data vm
execute store result storage mcvm:uart byte int 1 run scoreboard players get #data vm
scoreboard players operation #loopback vm = #mcr vm
scoreboard players operation #loopback vm /= #c16 vm
scoreboard players operation #loopback vm %= #c2 vm
execute if score #loopback vm matches 1 run return run data modify storage mcvm:uart io.loop append from storage mcvm:uart byte
data modify storage mcvm:uart io.tx append from storage mcvm:uart byte
