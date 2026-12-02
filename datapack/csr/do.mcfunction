scoreboard players operation #csr vm = #insn vm
scoreboard players operation #csr vm /= #c1048576 vm
scoreboard players operation #csr vm %= #c4096 vm
execute if score #f3 vm matches 4 run return run function mcvm:cpu/illegal
scoreboard players operation #csr_value vm = #a vm
execute if score #f3 vm matches 5..7 run scoreboard players operation #csr_value vm = #r1 vm
scoreboard players operation #csr_kind vm = #f3 vm
scoreboard players operation #csr_kind vm %= #c4 vm
scoreboard players set #csr_write vm 1
execute if score #r1 vm matches 0 if score #csr_kind vm matches 2..3 run scoreboard players set #csr_write vm 0
execute if score #mode vm matches 0 if score #csr vm matches ..3071 run return run function mcvm:cpu/illegal
execute if score #mode vm matches 0 if score #csr vm matches 3200.. run return run function mcvm:cpu/illegal
execute if score #csr vm matches 3072.. if score #csr_write vm matches 1 run return run function mcvm:cpu/illegal
execute if score #mode vm matches 0 if score #csr vm matches 3072..3200 run function mcvm:csr/check_counter
execute if score #trapped vm matches 1 run return 0
execute if score #csr vm matches 768 run return run function mcvm:csr/access_status
execute if score #csr vm matches 769 run return run function mcvm:csr/access_isa
execute if score #csr vm matches 772 run return run function mcvm:csr/access_ie
execute if score #csr vm matches 773 run return run function mcvm:csr/access_mtvec
execute if score #csr vm matches 774 run return run function mcvm:csr/access_counteren
execute if score #csr vm matches 784 run return run function mcvm:csr/access_zero
execute if score #csr vm matches 800 run return run function mcvm:csr/access_inhibit
execute if score #csr vm matches 832 run return run function mcvm:csr/access_mscratch
execute if score #csr vm matches 833 run return run function mcvm:csr/access_mepc
execute if score #csr vm matches 834 run return run function mcvm:csr/access_mcause
execute if score #csr vm matches 835 run return run function mcvm:csr/access_mtval
execute if score #csr vm matches 836 run return run function mcvm:csr/access_ip
execute if score #csr vm matches 2816 run return run function mcvm:csr/access_cycle
execute if score #csr vm matches 2818 run return run function mcvm:csr/access_retired
execute if score #csr vm matches 2944 run return run function mcvm:csr/access_cycleh
execute if score #csr vm matches 2946 run return run function mcvm:csr/access_retiredh
execute if score #csr vm matches 3072 run return run function mcvm:csr/access_cycle
execute if score #csr vm matches 3073 run return run function mcvm:csr/access_time
execute if score #csr vm matches 3074 run return run function mcvm:csr/access_retired
execute if score #csr vm matches 3200 run return run function mcvm:csr/access_cycleh
execute if score #csr vm matches 3201 run return run function mcvm:csr/access_timeh
execute if score #csr vm matches 3202 run return run function mcvm:csr/access_retiredh
execute if score #csr vm matches 3857 run return run function mcvm:csr/access_zero
execute if score #csr vm matches 3858 run return run function mcvm:csr/access_zero
execute if score #csr vm matches 3859 run return run function mcvm:csr/access_zero
execute if score #csr vm matches 3860 run return run function mcvm:csr/access_zero
execute if score #csr vm matches 3861 run return run function mcvm:csr/access_zero
return run function mcvm:cpu/illegal
