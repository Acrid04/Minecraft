execute unless entity @s[tag=arc_w.g.d] run function arc_w:glyph/draw/init

execute store result score x2 arc_w run data get entity @s Rotation[0]
scoreboard players operation x2 arc_w -= @s arc_w.g.d.x1
execute if score x2 arc_w matches -50..-30 run scoreboard players set sx arc_w 0
execute if score x2 arc_w matches -29..-10 run scoreboard players set sx arc_w 1
execute if score x2 arc_w matches -9..9 run scoreboard players set sx arc_w 2
execute if score x2 arc_w matches 10..29 run scoreboard players set sx arc_w 3
execute if score x2 arc_w matches 30..50 run scoreboard players set sx arc_w 4

execute store result score y2 arc_w run data get entity @s Rotation[1]
scoreboard players operation y2 arc_w -= @s arc_w.g.d.y1
execute if score y2 arc_w matches -50..-30 run scoreboard players set sy arc_w 4
execute if score y2 arc_w matches -29..-10 run scoreboard players set sy arc_w 3
execute if score y2 arc_w matches -9..9 run scoreboard players set sy arc_w 2
execute if score y2 arc_w matches 10..29 run scoreboard players set sy arc_w 1
execute if score y2 arc_w matches 30..50 run scoreboard players set sy arc_w 0

execute if score sx arc_w = @s arc_w.g.d.sx if score sy arc_w = @s arc_w.g.d.sy run return fail

scoreboard players operation @s arc_w.g.d.sx = sx arc_w
scoreboard players operation @s arc_w.g.d.sy = sy arc_w

function arc_w:glyph/draw/reset/s

execute if score sx arc_w matches 0 if score sy arc_w matches 0 run return run posteffect add @s arc_w:s/00
execute if score sx arc_w matches 0 if score sy arc_w matches 1 run return run posteffect add @s arc_w:s/01
execute if score sx arc_w matches 0 if score sy arc_w matches 2 run return run posteffect add @s arc_w:s/02
execute if score sx arc_w matches 0 if score sy arc_w matches 3 run return run posteffect add @s arc_w:s/03
execute if score sx arc_w matches 0 if score sy arc_w matches 4 run return run posteffect add @s arc_w:s/04
execute if score sx arc_w matches 1 if score sy arc_w matches 0 run return run posteffect add @s arc_w:s/10
execute if score sx arc_w matches 1 if score sy arc_w matches 1 run return run posteffect add @s arc_w:s/11
execute if score sx arc_w matches 1 if score sy arc_w matches 2 run return run posteffect add @s arc_w:s/12
execute if score sx arc_w matches 1 if score sy arc_w matches 3 run return run posteffect add @s arc_w:s/13
execute if score sx arc_w matches 1 if score sy arc_w matches 4 run return run posteffect add @s arc_w:s/14
execute if score sx arc_w matches 2 if score sy arc_w matches 0 run return run posteffect add @s arc_w:s/20
execute if score sx arc_w matches 2 if score sy arc_w matches 1 run return run posteffect add @s arc_w:s/21
execute if score sx arc_w matches 2 if score sy arc_w matches 2 run return run posteffect add @s arc_w:s/22
execute if score sx arc_w matches 2 if score sy arc_w matches 3 run return run posteffect add @s arc_w:s/23
execute if score sx arc_w matches 2 if score sy arc_w matches 4 run return run posteffect add @s arc_w:s/24
execute if score sx arc_w matches 3 if score sy arc_w matches 0 run return run posteffect add @s arc_w:s/30
execute if score sx arc_w matches 3 if score sy arc_w matches 1 run return run posteffect add @s arc_w:s/31
execute if score sx arc_w matches 3 if score sy arc_w matches 2 run return run posteffect add @s arc_w:s/32
execute if score sx arc_w matches 3 if score sy arc_w matches 3 run return run posteffect add @s arc_w:s/33
execute if score sx arc_w matches 3 if score sy arc_w matches 4 run return run posteffect add @s arc_w:s/34
execute if score sx arc_w matches 4 if score sy arc_w matches 0 run return run posteffect add @s arc_w:s/40
execute if score sx arc_w matches 4 if score sy arc_w matches 1 run return run posteffect add @s arc_w:s/41
execute if score sx arc_w matches 4 if score sy arc_w matches 2 run return run posteffect add @s arc_w:s/42
execute if score sx arc_w matches 4 if score sy arc_w matches 3 run return run posteffect add @s arc_w:s/43
execute if score sx arc_w matches 4 if score sy arc_w matches 4 run return run posteffect add @s arc_w:s/44