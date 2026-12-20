$data modify storage arc_t:c ReturnItem set value {id:"$(arc_tID)",count:3b}

tag @s add arc_t.c+
data modify block ~ ~ ~ Items[0] set from storage arc_t:c ReturnItem
item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.0
item replace block ~ ~ ~ container.0 with barrier[item_name="",item_model="air"]