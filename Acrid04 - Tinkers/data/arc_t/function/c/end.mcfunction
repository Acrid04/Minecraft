kill @e[type=item,distance=..1]
kill @n[type=block_display,distance=..1,limit=2,tag=arc_t.c]
summon item ~ ~ ~ {Item:{components: {"minecraft:entity_data": {NoGravity: 1b, equipment: {chest: {components: {"minecraft:enchantments": {"arc_t:_c": 1b}}, count: 1b, id: "minecraft:poisonous_potato"}}, Marker: 1b, Invisible: 1b, id: "minecraft:armor_stand"}, "minecraft:item_name": "Tinker Table", "minecraft:item_model": "minecraft:crafting_table", "minecraft:enchantment_glint_override": 1b}, count: 1, id: "minecraft:armor_stand"}}
fill ~ ~ ~ ~ ~ ~ air replace barrel
kill @s