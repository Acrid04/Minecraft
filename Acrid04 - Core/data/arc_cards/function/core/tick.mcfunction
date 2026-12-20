#Spieler
execute as @a at @s run function arc_cards:core/player_tick
#te
execute as @e[tag=arc_cards-te] at @s run function arc_cards:te/_tag with entity @s data