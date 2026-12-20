execute store result score #ModCount arc_t run data get block ~ ~ ~ Items[{Slot:13b}].components.minecraft:custom_data.arc_tM
scoreboard players remove #ModCount arc_t 2
execute store result block ~ ~ ~ Items[{Slot:13b}].components.minecraft:custom_data.arc_tM.# short 1 run scoreboard players get #ModCount arc_t
return 1