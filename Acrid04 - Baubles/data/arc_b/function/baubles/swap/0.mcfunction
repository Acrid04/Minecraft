execute if items entity @s weapon.mainhand * unless data entity @s SelectedItem.components.minecraft:custom_data.arc_b.charm run return run tellraw @s [{text:"Item does not fit into Slot.",color:"red"}]

data modify storage arc_b:temp Item set from storage arc_b:temp Items.0
function arc_b:baubles/d with storage arc_b:temp Item.components.minecraft:custom_data.arc_b
data modify storage arc_b:temp Item set value {id:"air"}
data modify storage arc_b:temp Item set from entity @s SelectedItem
function arc_b:baubles/a with storage arc_b:temp Item.components.minecraft:custom_data.arc_b

summon item ~ ~ ~ {Item:{id:"stick"},Tags:["arc_b"]}
data modify entity @n[distance=..1,type=item,tag=arc_b] Item set from storage arc_b:temp Items.0
execute if items entity @n[distance=..1,type=item,tag=arc_b] contents barrier run kill @n[distance=..1,type=item,tag=arc_b]
execute unless items entity @s weapon.mainhand * run return run data modify storage arc_b:temp Items.0 set value {id:"minecraft:barrier"}
data modify storage arc_b:temp Items.0 set from entity @s SelectedItem
item replace entity @s weapon.mainhand with air