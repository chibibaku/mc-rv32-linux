scoreboard players operation #fetch_page vm = #page vm
scoreboard players operation #shard vm = #page vm
scoreboard players operation #shard vm /= #c512 vm
execute store result storage mcvm:vm fetch_args.p int 1 run scoreboard players get #page vm
execute store result storage mcvm:vm fetch_args.s int 1 run scoreboard players get #shard vm
