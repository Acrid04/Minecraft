execute store result score #Level arc_t run data get block ~ ~ ~ Items[{Slot:16b}].components.minecraft:enchantments.arc_t:-/oiled_up
execute if score #Level arc_t matches 20.. run return fail
item modify block ~ ~ ~ container.16 [{"type": "minecraft:set_enchantments","enchantments": {"arc_t:-/oiled_up": 1},"add": true,"conditions": []},{type:"minecraft:set_custom_data",tag:"{arc_tM:{oiled_up:true}}"},{type:"set_components",components:{damage_type:"arc_t:crack"}}]
return run function arc_t:cp/-/_c