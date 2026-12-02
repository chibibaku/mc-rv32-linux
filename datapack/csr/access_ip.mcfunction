function mcvm:csr/read_ip
execute if score #csr_write vm matches 1 run function mcvm:csr/merge
execute if score #csr_write vm matches 1 run function mcvm:csr/write_ip
scoreboard players operation #z vm = #csr_old vm
function mcvm:cpu/write_rd
