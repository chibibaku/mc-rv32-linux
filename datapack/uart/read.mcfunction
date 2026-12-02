execute if score #size vm matches 2.. run return run scoreboard players set #busfault vm 2
execute if score #address vm matches 268435456 run return run function mcvm:uart/read_rbr
execute if score #address vm matches 268435457 run return run function mcvm:uart/read_ier
execute if score #address vm matches 268435458 run return run function mcvm:uart/read_iir
execute if score #address vm matches 268435459 run return run function mcvm:uart/read_lcr
execute if score #address vm matches 268435460 run return run function mcvm:uart/read_mcr
execute if score #address vm matches 268435461 run return run function mcvm:uart/read_lsr
execute if score #address vm matches 268435462 run return run function mcvm:uart/read_msr
execute if score #address vm matches 268435463 run return run function mcvm:uart/read_scr
