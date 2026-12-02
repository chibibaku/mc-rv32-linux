scoreboard players set #trapped vm 0
function mcvm:machine/pending
execute if score #sleep vm matches 1 run function mcvm:machine/wake
execute if score #sleep vm matches 1 run return 0
scoreboard players operation #next vm = #pc vm
function mcvm:machine/interrupt
execute if score #trapped vm matches 0 run function mcvm:cpu/issue
scoreboard players operation #pc vm = #next vm
function mcvm:machine/clock
