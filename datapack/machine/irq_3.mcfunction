scoreboard players set #cause vm -2147483645
function mcvm:machine/trap
execute if score #tvec_mode vm matches 1 run scoreboard players add #next vm 12
