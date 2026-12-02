scoreboard players operation #rd vm = #insn vm
scoreboard players operation #rd vm /= #c128 vm
scoreboard players operation #rd vm %= #c32 vm
function mcvm:cpu/imm_u
return run function mcvm:cpu/write_rd
