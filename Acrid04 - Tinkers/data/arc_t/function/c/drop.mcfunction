data modify storage arc_t:c drop set value {id:"air"}
$data modify storage arc_t:c drop set from block ~ ~ ~ Items[{Slot:$(Slot)b}]
#$execute unless data block ~ ~ ~ Items[{Slot:$(Slot)b}] run tag @s add arc_t.c.empty_slot_found
summon item ~ ~ ~ {Item:{id:"barrier"}}
data modify entity @n[distance=..1,type=item] Item set from storage arc_t:c drop
tp @n[type=item,distance=..1] @p[distance=..8]
$item replace block ~ ~ ~ container.$(Slot) with barrier[item_name="",item_model="air"]