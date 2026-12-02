scoreboard players set #pending_timer vm 0
execute if score #timebias vm > #cmphbias vm run return run scoreboard players set #pending_timer vm 1
execute if score #timebias vm < #cmphbias vm run return 0
scoreboard players operation #lowbias vm = #time vm
scoreboard players operation #lowbias vm += #c-2147483648 vm
execute if score #lowbias vm >= #cmpbias vm run scoreboard players set #pending_timer vm 1
