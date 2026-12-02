execute if score #mode vm matches 3 if score #status_ie vm matches 0 run return 0
scoreboard players set #tval vm 0
execute if score #mie_soft vm matches 1 if score #msip vm matches 1 run return run function mcvm:machine/irq_3
execute if score #mie_timer vm matches 1 if score #pending_timer vm matches 1 run return run function mcvm:machine/irq_7
