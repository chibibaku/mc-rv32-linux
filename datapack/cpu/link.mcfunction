scoreboard players operation #z vm = #next vm
function mcvm:cpu/check_target
execute if score #trapped vm matches 0 run function mcvm:cpu/write_rd
