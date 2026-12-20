$execute if score @s Baubles matches 2 run attribute @s $(type) modifier add arc_b:g/0 $(amount) $(operation)
$execute if score @s Baubles matches 3 run attribute @s $(type) modifier add arc_b:g/1 $(amount) $(operation)
$execute if score @s Baubles matches 4 run attribute @s $(type) modifier add arc_b:g/2 $(amount) $(operation)
$execute if score @s Baubles matches 5 run attribute @s $(type) modifier add arc_b:g/3 $(amount) $(operation)
$execute if score @s Baubles matches 6 run attribute @s $(type) modifier add arc_b:g/4 $(amount) $(operation)
$execute if score @s Baubles matches 7 run attribute @s $(type) modifier add arc_b:g/5 $(amount) $(operation)
$execute if score @s Baubles matches 8 run attribute @s $(type) modifier add arc_b:g/6 $(amount) $(operation)
$execute if score @s Baubles matches 9 run attribute @s $(type) modifier add arc_b:g/7 $(amount) $(operation)
$execute if score @s Baubles matches 10 run attribute @s $(type) modifier add arc_b:g/8 $(amount) $(operation)
data remove storage arc_b:temp Item.components.minecraft:attribute_modifiers[0]
function arc_b:g/a_attr with storage arc_b:temp Item.components.minecraft:attribute_modifiers[0]