execute store result score #Level arc_t run data get block ~ ~ ~ Items[{Slot:16b}].components.minecraft:enchantments.arc_t:-/arthropod
execute if score #Level arc_t matches 20.. run return fail
item modify block ~ ~ ~ container.16 [{"type": "minecraft:set_enchantments","enchantments": {"arc_t:-/arthropod": 1},"add": true,"conditions": []},{type:"minecraft:set_custom_data",tag:"{arc_tM:{arthropod:true}}"}]
return run function arc_t:cp/-/_c