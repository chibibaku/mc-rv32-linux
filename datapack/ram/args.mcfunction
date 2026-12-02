scoreboard players operation #offset vm = #address vm
scoreboard players operation #offset vm -= #c-2147483648 vm
scoreboard players operation #lane vm = #offset vm
scoreboard players operation #lane vm %= #c4 vm
scoreboard players operation #word vm = #offset vm
scoreboard players operation #word vm /= #c4 vm
scoreboard players operation #word vm %= #c256 vm
scoreboard players operation #page vm = #offset vm
scoreboard players operation #page vm /= #c1024 vm
scoreboard players operation #shard vm = #page vm
scoreboard players operation #shard vm /= #c512 vm
execute store result storage mcvm:vm args.p int 1 run scoreboard players get #page vm
execute store result storage mcvm:vm args.w int 1 run scoreboard players get #word vm
execute store result storage mcvm:vm args.s int 1 run scoreboard players get #shard vm
