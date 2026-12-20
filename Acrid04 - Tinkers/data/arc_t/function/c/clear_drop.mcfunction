summon item ~ ~ ~ {Item:{id:"barrier"}}
data modify entity @n[distance=..1,type=item] Item set from block ~ ~ ~ Items[{Slot:16b}]
tp @n[type=item,distance=..1] @p[distance=..8]