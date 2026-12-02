scoreboard players set #size vm 4
scoreboard players operation #data vm = #b vm
function mcvm:bus/write
execute if score #busfault vm matches 1.. run return run function mcvm:cpu/store_fault
