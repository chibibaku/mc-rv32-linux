execute if score #size vm matches 1..2 run return run scoreboard players set #busfault vm 2
execute if score #address vm matches 33554432 run return run function mcvm:clint/write_msip
execute if score #address vm matches 33570816 run return run function mcvm:clint/write_cmp
execute if score #address vm matches 33570820 run return run function mcvm:clint/write_cmph
execute if score #address vm matches 33603576 run return run function mcvm:clint/write_time
execute if score #address vm matches 33603580 run return run function mcvm:clint/write_timeh
scoreboard players set #busfault vm 2
