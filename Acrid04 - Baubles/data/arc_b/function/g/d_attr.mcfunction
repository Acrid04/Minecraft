$execute if score @s Baubles matches 2 run attribute @s $(type) modifier remove arc_b:g/0
$execute if score @s Baubles matches 3 run attribute @s $(type) modifier remove arc_b:g/1
$execute if score @s Baubles matches 4 run attribute @s $(type) modifier remove arc_b:g/2
$execute if score @s Baubles matches 5 run attribute @s $(type) modifier remove arc_b:g/3
$execute if score @s Baubles matches 6 run attribute @s $(type) modifier remove arc_b:g/4
$execute if score @s Baubles matches 7 run attribute @s $(type) modifier remove arc_b:g/5
$execute if score @s Baubles matches 8 run attribute @s $(type) modifier remove arc_b:g/6
$execute if score @s Baubles matches 9 run attribute @s $(type) modifier remove arc_b:g/7
$execute if score @s Baubles matches 10 run attribute @s $(type) modifier remove arc_b:g/8
data remove storage arc_b:temp Item.components.minecraft:attribute_modifiers[0]
function arc_b:g/d_attr with storage arc_b:temp Item.components.minecraft:attribute_modifiers[0]