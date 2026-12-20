setblock ~ ~ ~ barrel{CustomName:"Tinker Table"}
function arc_t:c/barrier
summon block_display ~ ~ ~ {Tags:["arc_t.c"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.55f,-0.05f,-0.55f],scale:[1.1f,1.1f,1.1f]},block_state:{id:"minecraft:note_block"},brightness:{block:15,sky:0}}
summon block_display ~ ~ ~ {Tags:["arc_t.c"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.525f,0.9f,-0.525f],scale:[1.05f,0.2f,1.05f]},block_state:{id:"minecraft:crafting_table"},brightness:{block:15,sky:0}}
item replace entity @s armor.feet with barrier[custom_data={CrafterUpdate:{},CrafterUpdateOld:{}},equippable={slot:"feet"}]
scoreboard players set @s arc_t.fall.x0 0
scoreboard players set @s arc_t.fall.x1 0
tag @s add arc_t.c