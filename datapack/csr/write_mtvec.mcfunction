scoreboard players operation #tvec_mode vm = #csr_new vm
scoreboard players operation #tvec_mode vm %= #c4 vm
execute if score #tvec_mode vm matches 2.. run scoreboard players set #tvec_mode vm 0
scoreboard players operation #tvec_base vm = #csr_new vm
scoreboard players operation #tvec_base vm /= #c4 vm
scoreboard players operation #tvec_base vm *= #c4 vm
scoreboard players operation #mtvec vm = #tvec_base vm
scoreboard players operation #mtvec vm += #tvec_mode vm
