function arc_b:baubles/d with storage arc_b:temp Item.components.minecraft:custom_data.arc_b
$summon item ~ ~ ~ {Item:$(Item)}
execute if items entity @n[distance=..1,type=item] contents barrier run kill @n[distance=..1,type=item]