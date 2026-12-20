#$data modify storage arc_t:c ReturnItem.components.minecraft:enchantments."$(t)" set value $(tl)
$execute store result score #Level arc_t run data get storage arc_t:c ReturnItem.components.minecraft:enchantments."$(t)"
$execute unless score #Level arc_t matches $(tl).. run scoreboard players set #Level arc_t $(tl)
$execute store result storage arc_t:c ReturnItem.components.minecraft:enchantments."$(t)" byte 1 run scoreboard players get #Level arc_t