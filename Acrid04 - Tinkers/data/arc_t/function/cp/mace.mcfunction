execute store success score #Check arc_t run data modify storage arc_t:c M[1] set from storage arc_t:c M[0]
execute if score #Check arc_t matches 1 run return fail

execute store success score #Check arc_t run data modify storage arc_t:c M[2] set from storage arc_t:c M[0]
execute if score #Check arc_t matches 1 run return fail

execute store success score #Check arc_t run data modify storage arc_t:c M[3] set from storage arc_t:c M[0]
execute if score #Check arc_t matches 1 run return fail

execute store success score #Check arc_t run data modify storage arc_t:c M[5] set from storage arc_t:c M[0]
execute if score #Check arc_t matches 1 run return fail

data modify storage arc_t:c ReturnItem set value {id:"minecraft:copper_sword",count:1,components:{"minecraft:max_damage":1,"max_stack_size":1,"!minecraft:consumable":{},"minecraft:custom_model_data":{strings:[],colors:[I;16711680,16711680,16711680]},"minecraft:item_model":"arc_t:mace","minecraft:item_name":"","minecraft:custom_name":[{"italic":false,"text":"?",color:"white"}," ",{fallback:"Mace",translate:"arc_t.tool.mace"}],"minecraft:enchantment_glint_override":false,\
"minecraft:attribute_modifiers":[{id:"base_attack_damage",type:"attack_damage",amount:1,operation:"add_value",slot:"mainhand"},{id:"base_attack_speed",type:"attack_speed",amount:-2.4,operation:"add_value",slot:"mainhand"}],\
"minecraft:custom_data":{arc_tID:"arc_t:mace",arc_tM:{"#":0b,"##":3b}}\
}}

data modify storage arc_t:c ReturnItem.components.minecraft:custom_name[0].text set from storage arc_t:c M[0].n

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[0] set from storage arc_t:c M[0].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[1] set from storage arc_t:c M[4].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[2] set from storage arc_t:c M[6].c

## Attribute
data modify storage arc_t:c ReturnItem.components.minecraft:max_damage set compute default integer {type:"mul",inputs:[{type:"storage",storage:"arc_t:c",path:"M[1].T2.dm"},{type:"add",inputs:[{type:"storage",storage:"arc_t:c",path:"M[0].T1.d"},{type:"storage",storage:"arc_t:c",path:"M[1].T2.d"},{type:"storage",storage:"arc_t:c",path:"M[2].T3.d"}]}]}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"attack_damage"}].amount set compute default float {type:"div",left:{type:"mul",inputs:[5,{type:"storage",storage:"arc_t:c",path:"M[0].T1.ad"}]},right:11}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"attack_speed"}].amount set compute default float \
{type:"add",inputs:[\
    -3.82,\
    {type:"mul",inputs:[0.0092,{type:"storage",storage:"arc_t:c",path:"M[6].S"}]},\
    {type:"mul",inputs:[0.0092,{type:"storage",storage:"arc_t:c",path:"M[0].S"}]},\
    {type:"mul",inputs:[0.0016,{type:"storage",storage:"arc_t:c",path:"M[1].S"}]}\
]}

data modify storage arc_t:c ReturnItem.components.minecraft:enchantments."arc_t:weight" set compute default float {type:"mul",inputs:[0.1,{type:"storage",storage:"arc_t:c",path:"M[0].M"}]}

function arc_t:cp/_t with storage arc_t:c M[6].T3
function arc_t:cp/_t with storage arc_t:c M[4].T2
function arc_t:cp/_t with storage arc_t:c M[0].T1

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[0].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[4].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[6].m

execute if data storage arc_t:c M[0].shiny run data modify storage arc_t:c ReturnItem.components.minecraft:enchantments."arc_t:shiny" set value 1b

function arc_t:cp/_end