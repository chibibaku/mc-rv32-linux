function mcvm:csr/read_timeh
execute if score #csr_write vm matches 1 run function mcvm:csr/merge
scoreboard players operation #z vm = #csr_old vm
function mcvm:cpu/write_rd
