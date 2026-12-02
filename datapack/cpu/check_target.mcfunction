scoreboard players operation #align vm = #target vm
scoreboard players operation #align vm %= #c4 vm
execute if score #align vm matches 0 run return run scoreboard players operation #next vm = #target vm
scoreboard players set #cause vm 0
scoreboard players operation #tval vm = #target vm
function mcvm:machine/trap
