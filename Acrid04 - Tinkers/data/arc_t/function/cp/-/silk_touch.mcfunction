execute if data block ~ ~ ~ Items[{Slot:16b}].components.minecraft:enchantments.arc_t:-/silk_touch run return fail
item modify block ~ ~ ~ container.16 [{"type": "minecraft:set_enchantments","enchantments": {"silk_touch": 1},"add": false,"conditions": []},{type:"minecraft:set_custom_data",tag:"{arc_tM:{silk_touch:true}}"}]
return run function arc_t:cp/-/_c