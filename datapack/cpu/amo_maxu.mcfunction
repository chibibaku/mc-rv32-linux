function mcvm:cpu/atomic_address
execute if score #busfault vm matches 1.. run return run function mcvm:cpu/store_fault
function mcvm:ram/read
scoreboard players operation #amo_old vm = #data vm
scoreboard players operation #a vm = #data vm
function mcvm:alu/maxu
scoreboard players operation #data vm = #z vm
function mcvm:ram/write
scoreboard players operation #z vm = #amo_old vm
return run function mcvm:cpu/write_rd
