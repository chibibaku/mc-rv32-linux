scoreboard players set #cause vm 6
execute if score #busfault vm matches 2 run scoreboard players set #cause vm 7
scoreboard players operation #tval vm = #address vm
return run function mcvm:machine/trap
