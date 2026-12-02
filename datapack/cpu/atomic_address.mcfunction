scoreboard players operation #address vm = #a vm
scoreboard players set #size vm 4
scoreboard players set #busfault vm 0
function mcvm:bus/alignment
execute if score #busfault vm matches 1 run return 0
execute unless score #address vm matches -2147483648..-2113929217 run scoreboard players set #busfault vm 2
