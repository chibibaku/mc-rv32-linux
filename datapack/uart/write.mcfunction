execute if score #size vm matches 2.. run return run scoreboard players set #busfault vm 2
scoreboard players operation #data vm %= #c256 vm
execute if score #address vm matches 268435456 run return run function mcvm:uart/write_thr
execute if score #address vm matches 268435457 run return run function mcvm:uart/write_ier
execute if score #address vm matches 268435458 run return run function mcvm:uart/write_fcr
execute if score #address vm matches 268435459 run return run function mcvm:uart/write_lcr
execute if score #address vm matches 268435460 run return run function mcvm:uart/write_mcr
execute if score #address vm matches 268435463 run return run function mcvm:uart/write_scr
