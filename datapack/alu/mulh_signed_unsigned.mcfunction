function mcvm:alu/mulh_unsigned
execute if score #a vm matches ..-1 run scoreboard players operation #z vm -= #b vm
