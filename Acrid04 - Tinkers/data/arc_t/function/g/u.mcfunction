advancement revoke @s only arc_t:g/u

execute if score @s arc_t.g.c matches 1.. run return fail

execute if data entity @s equipment.offhand.components.minecraft:custom_data.arc_t_gb run return run function arc_t:g/r

execute store result score #D arc_t run data get entity @s SelectedItem.components.minecraft:damage
execute store result score #MD arc_t run data get entity @s SelectedItem.components.minecraft:max_damage

execute if score #D arc_t >= #MD arc_t run return fail

#execute unless data entity @s SelectedItem.components.minecraft:custom_data.arc_t_g.Ammo[0] run return fail

tag @s add arc_t.g.u
function arc_t:g/in/selection
tag @s remove arc_t.g.u

execute store result score @s arc_t.g.c run data get entity @s SelectedItem.components.minecraft:custom_data.arc_t_g.Cooldown

execute summon item run function arc_t:g/d