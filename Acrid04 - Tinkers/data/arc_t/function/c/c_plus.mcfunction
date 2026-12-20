execute store result score @s arc_t.fall.x1 run data get block ~ ~ ~ Items[{Slot:16b}].count
execute if score @s arc_t.fall.x1 < @s arc_t.fall.x0 run function arc_t:c/clear
scoreboard players operation @s arc_t.fall.x0 = @s arc_t.fall.x1