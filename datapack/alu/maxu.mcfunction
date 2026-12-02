function mcvm:alu/unsigned_order
scoreboard players operation #z vm = #a vm
execute if score #a_order vm < #b_order vm run scoreboard players operation #z vm = #b vm
