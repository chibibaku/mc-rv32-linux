scoreboard players set #q vm -1
scoreboard players operation #r vm = #n vm
execute if score #d vm matches 0 run return 0
execute if score #d vm matches ..-1 run return run function mcvm:alu/div_large_d
execute if score #n vm matches ..-1 run return run function mcvm:alu/div_large_n
scoreboard players operation #q vm = #n vm
scoreboard players operation #q vm /= #d vm
scoreboard players operation #r vm %= #d vm
