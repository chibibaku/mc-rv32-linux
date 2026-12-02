function mcvm:ram/args
scoreboard players operation #reservation_check vm = #offset vm
scoreboard players operation #reservation_check vm /= #c4 vm
execute if score #reservation_check vm = #reservation vm run scoreboard players set #reservation vm -1
execute if score #size vm matches 4 run return run function mcvm:ram/put with storage mcvm:vm args
scoreboard players operation #incoming vm = #data vm
function mcvm:ram/get with storage mcvm:vm args
execute if score #lane vm matches 1 run return run function mcvm:ram/write_lane_1
execute if score #lane vm matches 2 run return run function mcvm:ram/write_lane_2
execute if score #lane vm matches 3 run return run function mcvm:ram/write_lane_3
return run function mcvm:ram/write_lane_0
