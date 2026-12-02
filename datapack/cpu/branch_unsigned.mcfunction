function mcvm:alu/unsigned_order
execute if score #f3 vm matches 6 if score #a_order vm < #b_order vm run return run function mcvm:cpu/take_branch
execute if score #f3 vm matches 7 if score #a_order vm >= #b_order vm run return run function mcvm:cpu/take_branch
