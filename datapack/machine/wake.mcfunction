scoreboard players set #sleep vm 0
execute if score #mie_soft vm matches 1 if score #msip vm matches 1 run return 0
execute if score #mie_timer vm matches 0 run return run scoreboard players set #sleep vm 1
execute if score #pending_timer vm matches 1 run return 0
scoreboard players operation #time vm = #cmp vm
scoreboard players operation #timeh vm = #cmph vm
scoreboard players operation #timebias vm = #cmphbias vm
scoreboard players set #pending_timer vm 1
