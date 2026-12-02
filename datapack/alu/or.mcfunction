function mcvm:alu/and
scoreboard players operation #z vm *= #c-1 vm
scoreboard players operation #z vm += #a vm
scoreboard players operation #z vm += #b vm
