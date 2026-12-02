execute if score #f3 vm matches 0 run return run function mcvm:cpu/branch_cmp_0
execute if score #f3 vm matches 1 run return run function mcvm:cpu/branch_cmp_1
execute if score #f3 vm matches 4 run return run function mcvm:cpu/branch_cmp_4
execute if score #f3 vm matches 5 run return run function mcvm:cpu/branch_cmp_5
execute if score #f3 vm matches 6..7 run return run function mcvm:cpu/branch_unsigned
return run function mcvm:cpu/illegal
