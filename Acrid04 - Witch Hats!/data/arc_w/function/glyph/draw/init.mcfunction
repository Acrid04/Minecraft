tag @s add arc_w.g.d
execute store result score @s arc_w.g.d.x1 run data get entity @s Rotation[0]
execute store result score @s arc_w.g.d.y1 run data get entity @s Rotation[1]
scoreboard players set @s arc_w.g.d.sx 2
scoreboard players set @s arc_w.g.d.sy 2
posteffect add @s arc_w:backdrop
posteffect add @s arc_w:s/22