scoreboard players set #size vm 4
function mcvm:bus/read
execute if score #busfault vm matches 1.. run return run function mcvm:cpu/load_fault
scoreboard players operation #z vm = #data vm
return run function mcvm:cpu/write_rd
