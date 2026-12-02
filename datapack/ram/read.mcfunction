function mcvm:ram/args
function mcvm:ram/get with storage mcvm:vm args
execute if score #size vm matches 4 run return 1
execute if score #lane vm matches 1 run scoreboard players operation #data vm /= #c256 vm
execute if score #lane vm matches 2 run scoreboard players operation #data vm /= #c65536 vm
execute if score #lane vm matches 3 run scoreboard players operation #data vm /= #c16777216 vm
execute if score #size vm matches 1 run scoreboard players operation #data vm %= #c256 vm
execute if score #size vm matches 2 run scoreboard players operation #data vm %= #c65536 vm
