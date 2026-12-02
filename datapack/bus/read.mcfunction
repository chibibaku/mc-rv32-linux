scoreboard players set #busfault vm 0
function mcvm:bus/alignment
execute if score #busfault vm matches 1 run return 0
execute if score #address vm matches -2147483648..-2113929217 run return run function mcvm:ram/read
execute if score #address vm matches 268435456..268435463 run return run function mcvm:uart/read
execute if score #address vm matches 33554432..33619967 run return run function mcvm:clint/read
scoreboard players set #busfault vm 2
