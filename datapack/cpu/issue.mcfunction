scoreboard players operation #address vm = #pc vm
scoreboard players set #size vm 4
function mcvm:bus/alignment
execute if score #align vm matches 1.. run return run function mcvm:cpu/fetch_align
execute unless score #address vm matches -2147483648..-2113929217 run return run function mcvm:cpu/fetch_access
function mcvm:ram/fetch
scoreboard players operation #insn vm = #data vm
scoreboard players add #next vm 4
function mcvm:cpu/decode
execute if score #trapped vm matches 0 if score #inhibit_retired vm matches 0 run function mcvm:machine/inc_retired
