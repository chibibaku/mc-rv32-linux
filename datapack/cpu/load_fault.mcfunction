scoreboard players set #cause vm 4
execute if score #busfault vm matches 2 run scoreboard players set #cause vm 5
scoreboard players operation #tval vm = #address vm
return run function mcvm:machine/trap
