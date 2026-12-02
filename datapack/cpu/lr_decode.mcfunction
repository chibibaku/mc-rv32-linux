execute unless score #r2 vm matches 0 run return run function mcvm:cpu/illegal
function mcvm:cpu/atomic_address
execute if score #busfault vm matches 1.. run return run function mcvm:cpu/load_fault
function mcvm:ram/read
scoreboard players operation #reservation vm = #offset vm
scoreboard players operation #reservation vm /= #c4 vm
scoreboard players operation #z vm = #data vm
return run function mcvm:cpu/write_rd
