scoreboard players operation #q vm = #n vm
scoreboard players operation #q vm /= #c2 vm
scoreboard players operation #q vm += #c-2147483648 vm
scoreboard players operation #q vm /= #d vm
scoreboard players operation #q vm *= #c2 vm
scoreboard players operation #product vm = #q vm
scoreboard players operation #product vm *= #d vm
scoreboard players operation #r vm -= #product vm
execute if score #r vm matches ..-1 run return run function mcvm:alu/div_correct
execute if score #r vm >= #d vm run return run function mcvm:alu/div_correct
