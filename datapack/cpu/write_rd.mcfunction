execute if score #rd vm matches 0 run return 0
execute store result storage mcvm:vm args.rd int 1 run scoreboard players get #rd vm
function mcvm:cpu/put_rd with storage mcvm:vm args
