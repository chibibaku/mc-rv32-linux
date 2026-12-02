execute unless score #mode vm matches 3 run return run function mcvm:cpu/illegal
scoreboard players operation #mode vm = #status_pp vm
scoreboard players set #status_pp vm 0
scoreboard players operation #status_ie vm = #status_pie vm
scoreboard players set #status_pie vm 1
execute if score #mode vm matches 0 run scoreboard players set #status_prv vm 0
scoreboard players operation #next vm = #mepc vm
