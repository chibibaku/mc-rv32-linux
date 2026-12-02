function mcvm:alu/unsigned_order
scoreboard players set #z vm 0
execute if score #a_order vm < #b_order vm run scoreboard players set #z vm 1
