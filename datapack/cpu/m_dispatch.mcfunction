execute if score #f3 vm matches 0 run return run function mcvm:cpu/result_mul
execute if score #f3 vm matches 1 run return run function mcvm:cpu/result_mulh_signed
execute if score #f3 vm matches 2 run return run function mcvm:cpu/result_mulh_signed_unsigned
execute if score #f3 vm matches 3 run return run function mcvm:cpu/result_mulh_unsigned
execute if score #f3 vm matches 4 run return run function mcvm:cpu/result_div
execute if score #f3 vm matches 5 run return run function mcvm:cpu/result_divu
execute if score #f3 vm matches 6 run return run function mcvm:cpu/result_rem
execute if score #f3 vm matches 7 run return run function mcvm:cpu/result_remu
