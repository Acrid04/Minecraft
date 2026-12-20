scoreboard players operation #Damage arc_t *= #Level arc_t
scoreboard players operation #Damage arc_t /= #MaceAv arc_t
execute store result storage arc_t:_ temp float 1.5 run scoreboard players get #Damage arc_t
function arc_t:mace/damage with storage arc_t:_