scoreboard players operation #saved_reservation vm = #reservation vm
scoreboard players set #reservation vm -1
function mcvm:cpu/atomic_address
execute if score #busfault vm matches 1.. run return run function mcvm:cpu/store_fault
scoreboard players operation #requested_reservation vm = #address vm
scoreboard players operation #requested_reservation vm -= #c-2147483648 vm
scoreboard players operation #requested_reservation vm /= #c4 vm
scoreboard players set #z vm 1
execute unless score #requested_reservation vm = #saved_reservation vm run return run function mcvm:cpu/write_rd
scoreboard players operation #data vm = #b vm
function mcvm:ram/write
scoreboard players set #z vm 0
return run function mcvm:cpu/write_rd
