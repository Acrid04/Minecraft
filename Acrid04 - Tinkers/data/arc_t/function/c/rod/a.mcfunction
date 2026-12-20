execute store success score #MAreNotEqual arc_t run data modify storage arc_t:c M[0] set from storage arc_t:c M[1]
execute if score #MAreNotEqual arc_t matches 1 run return fail

data modify storage arc_t:c ReturnItem set value {is_unset:true}
$data modify storage arc_t:c ReturnItem set from storage arc_t:c RodB[{m:"$(m)"}].i
data modify storage arc_t:c ReturnItem.count set value 4b

execute if data storage arc_t:c ReturnItem.is_unset run return fail
tag @s add arc_t.c+
data modify block ~ ~ ~ Items[0] set from storage arc_t:c ReturnItem
item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.0
item replace block ~ ~ ~ container.0 with barrier[item_name="",item_model="air"]