execute store success score #MAreNotEqual arc_t run data modify storage arc_t:c M[0] set from storage arc_t:c M[1]
execute if score #MAreNotEqual arc_t matches 1 run return fail
execute store success score #MAreNotEqual arc_t run data modify storage arc_t:c M[0] set from storage arc_t:c M[2]
execute if score #MAreNotEqual arc_t matches 1 run return fail

$data modify storage arc_t:c ReturnItem set value {id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"...",arc_t_shaft:true},"minecraft:item_model":"arc_t:shaft","minecraft:custom_model_data":{colors:[I;$(c)]},"minecraft:item_name":"$(n) Shaft","minecraft:rarity":"common"}}
$data modify storage arc_t:c ReturnItem.components.minecraft:custom_data.arc_tID set from storage arc_t:c CrafterItems[{t:2b,m:"$(m)"}].id
data modify storage arc_t:c ReturnItem.is_shaft set value true
data modify storage arc_t:c ReturnItem.count set value 1b

tag @s add arc_t.c+
data modify block ~ ~ ~ Items[0] set from storage arc_t:c ReturnItem
item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.0
item replace block ~ ~ ~ container.0 with barrier[item_name="",item_model="air"]