execute on attacker unless score @s arc_t.fall.x0 matches -64.. run return run say fail
scoreboard players set #Damage arc_t 0
execute on attacker store result score @s arc_t.fall.x1 run data get entity @s Pos[1]
execute on attacker run scoreboard players operation @s arc_t.fall.x0 -= @s arc_t.fall.x1
execute on attacker store result score #Level arc_t run data get entity @s SelectedItem.components.minecraft:enchantments.arc_t:weight
#execute on attacker if score @s arc_tinker.fall.x0 < #MaceMin arc_tinker run return fail
execute on attacker run function arc_t:mace/calculate