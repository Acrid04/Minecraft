#execute if entity @s[tag=arc_t.c.empty_slot_found] run return fail
data modify storage arc_t:c drop set value {id:"air"}
data modify storage arc_t:c drop set from block ~ ~ ~ Items[{Slot:16b}]
summon item ~ ~ ~ {Item:{id:"barrier"}}
data modify entity @n[distance=..1,type=item] Item set from storage arc_t:c drop
tp @n[type=item,distance=..1] @p[distance=..8]
#item replace block ~ ~ ~ container.16 with barrier[item_name="",item_model="air"]