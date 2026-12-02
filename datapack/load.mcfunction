scoreboard objectives add vm dummy
execute unless score #run vm matches 0..1 run function mcvm:reset
scoreboard players set #fetch_page vm -1
execute unless data storage mcvm:vm fetch_args run data modify storage mcvm:vm fetch_args set value {}
