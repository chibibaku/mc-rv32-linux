scoreboard players operation #align vm = #address vm
scoreboard players operation #align vm %= #size vm
execute if score #align vm matches 1.. run scoreboard players set #busfault vm 1
