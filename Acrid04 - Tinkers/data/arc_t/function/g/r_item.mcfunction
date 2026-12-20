item replace entity @s contents from entity @p[distance=..1] weapon.mainhand
data modify entity @s Item.components.minecraft:custom_data.arc_t_g.Ammo prepend value true
#data modify entity @s Item.components.minecraft:custom_data.arc_t_g.Ammo[0] set from entity @p[distance=..1] equipment.offhand.components.minecraft:fireworks.explosions
item modify entity @p[distance=..1] weapon.offhand {type:"minecraft:set_count",count:-1,add:1b}
execute store result score #D arc_t run data get entity @s Item.components.minecraft:damage
scoreboard players remove #D arc_t 1
execute store result entity @s Item.components.minecraft:damage short 1 run scoreboard players get #D arc_t
execute if score #D arc_t matches 0 run data remove entity @s Item.components.minecraft:damage
item replace entity @p[distance=..1] weapon.mainhand from entity @s contents
kill @s