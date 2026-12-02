scoreboard players operation #offset vm = #address vm
scoreboard players operation #offset vm -= #c-2147483648 vm
scoreboard players operation #page vm = #offset vm
scoreboard players operation #page vm /= #c1024 vm
execute unless score #page vm = #fetch_page vm run function mcvm:ram/fetch_page
scoreboard players operation #word vm = #offset vm
scoreboard players operation #word vm /= #c4 vm
scoreboard players operation #word vm %= #c256 vm
execute store result storage mcvm:vm fetch_args.w int 1 run scoreboard players get #word vm
function mcvm:ram/get with storage mcvm:vm fetch_args
