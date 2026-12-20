item replace entity @s contents from entity @p[distance=..1] weapon.mainhand
scoreboard players add #D arc_t 1
execute store result entity @s Item.components.minecraft:damage short 1 run scoreboard players get #D arc_t
#data remove entity @s Item.components.minecraft:custom_data.arc_t_g.Ammo[0]
item replace entity @p[distance=..1] weapon.mainhand from entity @s contents
kill @s