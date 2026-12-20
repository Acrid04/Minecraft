data modify storage arc_t:c Slots append value 0b
$data modify storage arc_t:c Materials append from storage arc_t:c CrafterItems[{id:"$(id)"}]
$data modify storage arc_t:c Slots[-1] set from storage arc_t:c CrafterItems[{id:"$(id)"}].t
execute if data storage arc_t:c Items[0].components.minecraft:custom_data.arc_t_shaft run data modify storage arc_t:c Slots[-1] set value 3b
data remove storage arc_t:c Items[0]