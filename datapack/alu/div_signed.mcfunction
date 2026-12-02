scoreboard players operation #n vm = #a vm
scoreboard players operation #d vm = #b vm
execute if score #d vm matches 0 run return run function mcvm:alu/div_unsigned
execute if score #n vm matches ..-1 run scoreboard players operation #n vm *= #c-1 vm
execute if score #d vm matches ..-1 run scoreboard players operation #d vm *= #c-1 vm
function mcvm:alu/div_unsigned
execute if score #a vm matches ..-1 if score #b vm matches 0.. run scoreboard players operation #q vm *= #c-1 vm
execute if score #a vm matches 0.. if score #b vm matches ..-1 run scoreboard players operation #q vm *= #c-1 vm
execute if score #a vm matches ..-1 run scoreboard players operation #r vm *= #c-1 vm
