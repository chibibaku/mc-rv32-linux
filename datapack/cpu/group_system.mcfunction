execute unless score #f3 vm matches 0 run return run function mcvm:csr/do
execute if score #insn vm matches 115 run return run function mcvm:machine/ecall
execute if score #insn vm matches 1048691 run return run function mcvm:machine/break
execute if score #insn vm matches 807403635 run return run function mcvm:machine/mret
execute if score #insn vm matches 273678451 run return run function mcvm:machine/wfi
return run function mcvm:cpu/illegal
