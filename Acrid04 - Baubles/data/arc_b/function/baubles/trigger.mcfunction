$data modify storage arc_b:temp Items set from storage arc_b:slots Players[{UUID:$(UUID)}]
execute if score @s Baubles matches 2 run function arc_b:baubles/swap/0
execute if score @s Baubles matches 3 run function arc_b:baubles/swap/1
execute if score @s Baubles matches 4 run function arc_b:baubles/swap/2
execute if score @s Baubles matches 5 run function arc_b:baubles/swap/3
execute if score @s Baubles matches 6 run function arc_b:baubles/swap/4
execute if score @s Baubles matches 7 run function arc_b:baubles/swap/5
execute if score @s Baubles matches 8 run function arc_b:baubles/swap/6
execute if score @s Baubles matches 9 run function arc_b:baubles/swap/7
execute if score @s Baubles matches 10 run function arc_b:baubles/swap/8

execute if score @s Baubles matches 1.. run function arc_b:baubles/show/0

$data modify storage arc_b:slots Players[{UUID:$(UUID)}] set from storage arc_b:temp Items

scoreboard players reset @s Baubles