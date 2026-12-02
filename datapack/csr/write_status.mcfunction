scoreboard players operation #status_ie vm = #csr_new vm
scoreboard players operation #status_ie vm /= #c8 vm
scoreboard players operation #status_ie vm %= #c2 vm
scoreboard players operation #status_pie vm = #csr_new vm
scoreboard players operation #status_pie vm /= #c128 vm
scoreboard players operation #status_pie vm %= #c2 vm
scoreboard players operation #status_pp vm = #csr_new vm
scoreboard players operation #status_pp vm /= #c2048 vm
scoreboard players operation #status_pp vm %= #c4 vm
scoreboard players operation #status_prv vm = #csr_new vm
scoreboard players operation #status_prv vm /= #c131072 vm
scoreboard players operation #status_prv vm %= #c2 vm
scoreboard players operation #status_tw vm = #csr_new vm
scoreboard players operation #status_tw vm /= #c2097152 vm
scoreboard players operation #status_tw vm %= #c2 vm
execute unless score #status_pp vm matches 3 run scoreboard players set #status_pp vm 0
