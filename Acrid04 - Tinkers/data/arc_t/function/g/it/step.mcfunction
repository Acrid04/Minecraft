scoreboard players remove #Gun arc_t 1
execute if score #Gun arc_t matches 0 positioned ~ ~ ~ run return run function arc_t:g/end/s
execute unless block ^ ^ ^0.5 #arc_cards:flythrough positioned ~ ~ ~ run return run function arc_t:g/end/s
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @n[dx=0,type=!#arc_cards:noattack,tag=!arc_t.g.u] positioned ~ ~ ~ run return run function arc_t:g/end/s
particle dust_plume ~ ~-0.1 ~
execute positioned ^ ^ ^0.5 run function arc_t:g/it/step