execute unless data entity @s SelectedItem.components.minecraft:damage run return fail
execute store result score @s arc_t.g.c run data get entity @s SelectedItem.components.minecraft:custom_data.arc_t_g.Recharge
playsound block.iron_trapdoor.close player @a[distance=..8] ~ ~ ~ 0.8 1
execute summon item run function arc_t:g/r_item