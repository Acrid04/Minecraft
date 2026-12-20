execute if score @s arc_t.fall.x0 matches 0 run return run function arc_t:mace/store
execute if score @s arc_t.fall.x0 matches 1..3 run scoreboard players add #Damage arc_t 4
execute if score @s arc_t.fall.x0 matches 4..8 run scoreboard players add #Damage arc_t 2
execute if score @s arc_t.fall.x0 matches 9.. run scoreboard players add #Damage arc_t 1
scoreboard players remove @s arc_t.fall.x0 1
function arc_t:mace/calculate