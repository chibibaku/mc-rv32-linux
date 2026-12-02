function mcvm:alu/mulh_signed_unsigned
execute if score #b vm matches ..-1 run scoreboard players operation #z vm -= #a vm
