execute unless score @s PlayerID matches 1.. run function arc_cards:core/player_id
#Enchanta
execute if score @s arc_cards-c_cd_attack matches 1.. run scoreboard players remove @s arc_cards-c_cd_attack 1
execute if score @s arc_cards-c_cd_swap matches 1.. run scoreboard players remove @s arc_cards-c_cd_swap 1
execute if score @s arc_cards-c_cd_use matches 1.. run scoreboard players remove @s arc_cards-c_cd_use 1