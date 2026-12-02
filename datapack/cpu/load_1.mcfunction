scoreboard players set #size vm 1
function mcvm:bus/read
execute if score #busfault vm matches 1.. run return run function mcvm:cpu/load_fault
scoreboard players operation #z vm = #data vm
execute if score #f3 vm matches 0..1 run execute if score #z vm matches 128.. run scoreboard players operation #z vm -= #c256 vm
return run function mcvm:cpu/write_rd
