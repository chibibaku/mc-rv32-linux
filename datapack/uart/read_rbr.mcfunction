execute if score #dlab vm matches 1 run return run scoreboard players operation #data vm = #dll vm
execute if data storage mcvm:uart io.loop[0] run return run function mcvm:uart/pop_loop
execute store result score #data vm run data get storage mcvm:uart io.rx[0]
data remove storage mcvm:uart io.rx[0]
