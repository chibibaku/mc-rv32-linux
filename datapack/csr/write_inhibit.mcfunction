scoreboard players operation #inhibit_cycle vm = #csr_new vm
scoreboard players operation #inhibit_cycle vm %= #c2 vm
scoreboard players operation #inhibit_retired vm = #csr_new vm
scoreboard players operation #inhibit_retired vm /= #c4 vm
scoreboard players operation #inhibit_retired vm %= #c2 vm
scoreboard players operation #inhibit vm = #inhibit_retired vm
scoreboard players operation #inhibit vm *= #c4 vm
scoreboard players operation #inhibit vm += #inhibit_cycle vm
