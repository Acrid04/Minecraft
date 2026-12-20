execute unless score @s PlayerID matches 0.. store result score @s PlayerID run scoreboard players add #PlayerIDMax PlayerID 1
$execute if entity @s[tag=arc_cards-te_start] run function arc_cards:te/_/$(arc_cards_te)/start
tag @s remove arc_cards-te_start
$function arc_cards:te/_/$(arc_cards_te)/tick