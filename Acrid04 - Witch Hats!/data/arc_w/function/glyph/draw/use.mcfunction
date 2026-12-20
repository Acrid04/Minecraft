advancement revoke @s only arc_w:glyph/draw
execute if predicate arc_w:is_sneaking run return run function arc_w:glyph/draw/save

execute if score @s arc_w.g.d.sx matches 0 if score @s arc_w.g.d.sy matches 0 run return run posteffect add @s arc_w:f/00
execute if score @s arc_w.g.d.sx matches 0 if score @s arc_w.g.d.sy matches 1 run return run posteffect add @s arc_w:f/01
execute if score @s arc_w.g.d.sx matches 0 if score @s arc_w.g.d.sy matches 2 run return run posteffect add @s arc_w:f/02
execute if score @s arc_w.g.d.sx matches 0 if score @s arc_w.g.d.sy matches 3 run return run posteffect add @s arc_w:f/03
execute if score @s arc_w.g.d.sx matches 0 if score @s arc_w.g.d.sy matches 4 run return run posteffect add @s arc_w:f/04
execute if score @s arc_w.g.d.sx matches 1 if score @s arc_w.g.d.sy matches 0 run return run posteffect add @s arc_w:f/10
execute if score @s arc_w.g.d.sx matches 1 if score @s arc_w.g.d.sy matches 1 run return run posteffect add @s arc_w:f/11
execute if score @s arc_w.g.d.sx matches 1 if score @s arc_w.g.d.sy matches 2 run return run posteffect add @s arc_w:f/12
execute if score @s arc_w.g.d.sx matches 1 if score @s arc_w.g.d.sy matches 3 run return run posteffect add @s arc_w:f/13
execute if score @s arc_w.g.d.sx matches 1 if score @s arc_w.g.d.sy matches 4 run return run posteffect add @s arc_w:f/14
execute if score @s arc_w.g.d.sx matches 2 if score @s arc_w.g.d.sy matches 0 run return run posteffect add @s arc_w:f/20
execute if score @s arc_w.g.d.sx matches 2 if score @s arc_w.g.d.sy matches 1 run return run posteffect add @s arc_w:f/21
execute if score @s arc_w.g.d.sx matches 2 if score @s arc_w.g.d.sy matches 2 run return run posteffect add @s arc_w:f/22
execute if score @s arc_w.g.d.sx matches 2 if score @s arc_w.g.d.sy matches 3 run return run posteffect add @s arc_w:f/23
execute if score @s arc_w.g.d.sx matches 2 if score @s arc_w.g.d.sy matches 4 run return run posteffect add @s arc_w:f/24
execute if score @s arc_w.g.d.sx matches 3 if score @s arc_w.g.d.sy matches 0 run return run posteffect add @s arc_w:f/30
execute if score @s arc_w.g.d.sx matches 3 if score @s arc_w.g.d.sy matches 1 run return run posteffect add @s arc_w:f/31
execute if score @s arc_w.g.d.sx matches 3 if score @s arc_w.g.d.sy matches 2 run return run posteffect add @s arc_w:f/32
execute if score @s arc_w.g.d.sx matches 3 if score @s arc_w.g.d.sy matches 3 run return run posteffect add @s arc_w:f/33
execute if score @s arc_w.g.d.sx matches 3 if score @s arc_w.g.d.sy matches 4 run return run posteffect add @s arc_w:f/34
execute if score @s arc_w.g.d.sx matches 4 if score @s arc_w.g.d.sy matches 0 run return run posteffect add @s arc_w:f/40
execute if score @s arc_w.g.d.sx matches 4 if score @s arc_w.g.d.sy matches 1 run return run posteffect add @s arc_w:f/41
execute if score @s arc_w.g.d.sx matches 4 if score @s arc_w.g.d.sy matches 2 run return run posteffect add @s arc_w:f/42
execute if score @s arc_w.g.d.sx matches 4 if score @s arc_w.g.d.sy matches 3 run return run posteffect add @s arc_w:f/43
execute if score @s arc_w.g.d.sx matches 4 if score @s arc_w.g.d.sy matches 4 run return run posteffect add @s arc_w:f/44