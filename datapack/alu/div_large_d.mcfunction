scoreboard players set #q vm 0
execute if score #n vm matches 0.. run return 0
execute if score #n vm < #d vm run return 0
scoreboard players set #q vm 1
scoreboard players operation #r vm -= #d vm
