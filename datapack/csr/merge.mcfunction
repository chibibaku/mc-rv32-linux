scoreboard players operation #csr_new vm = #csr_value vm
execute if score #csr_kind vm matches 1 run return 0
scoreboard players operation #a vm = #csr_old vm
scoreboard players operation #b vm = #csr_value vm
execute if score #csr_kind vm matches 3 run function mcvm:csr/invert
execute if score #csr_kind vm matches 2 run function mcvm:alu/or
execute if score #csr_kind vm matches 3 run function mcvm:alu/and
scoreboard players operation #csr_new vm = #z vm
