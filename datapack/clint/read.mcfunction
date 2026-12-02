execute if score #size vm matches 1..2 run return run scoreboard players set #busfault vm 2
execute if score #address vm matches 33554432 run return run scoreboard players operation #data vm = #msip vm
execute if score #address vm matches 33570816 run return run scoreboard players operation #data vm = #cmp vm
execute if score #address vm matches 33570820 run return run scoreboard players operation #data vm = #cmph vm
execute if score #address vm matches 33603576 run return run scoreboard players operation #data vm = #time vm
execute if score #address vm matches 33603580 run return run scoreboard players operation #data vm = #timeh vm
scoreboard players set #busfault vm 2
