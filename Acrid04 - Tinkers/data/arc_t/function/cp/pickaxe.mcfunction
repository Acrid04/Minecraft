execute store success score #Check arc_t run data modify storage arc_t:c M[2] set from storage arc_t:c M[0]
execute if score #Check arc_t matches 1 run return fail

execute store success score #Check arc_t run data modify storage arc_t:c M[4] set from storage arc_t:c M[3]
execute if score #Check arc_t matches 1 run return fail

data modify storage arc_t:c ReturnItem set value {id:"minecraft:copper_pickaxe",count:1,components:{"minecraft:max_damage":1,"max_stack_size":1,"!minecraft:consumable":{},"minecraft:custom_model_data":{strings:[],colors:[I;16711680,16711680,16711680]},"minecraft:item_model":"arc_t:pickaxe","minecraft:item_name":"","minecraft:custom_name":[{"italic":false,"text":"?",color:"white"}," ",{fallback:"Pickaxe",translate:"arc_t.tool.pickaxe"}],"minecraft:enchantment_glint_override":false,\
"minecraft:attribute_modifiers":[{id:"base_attack_damage",type:"attack_damage",amount:1,operation:"add_value",slot:"mainhand"},{id:"base_attack_speed",type:"attack_speed",amount:-2.4,operation:"add_value",slot:"mainhand"}],\
"minecraft:tool":{default_mining_speed:1,rules:[{speed:1,correct_for_drops:false,blocks:"#incorrect_for_wooden_tool"},{speed:99,correct_for_drops:true,blocks:"#mineable/pickaxe"}]},\
"minecraft:custom_data":{arc_tID:"arc_t:pickaxe",arc_tM:{"#":0b,"##":3b}}\
}}

data modify storage arc_t:c ReturnItem.components.minecraft:custom_name[0].text set from storage arc_t:c M[0].n

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[0] set from storage arc_t:c M[0].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[1] set from storage arc_t:c M[1].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[2] set from storage arc_t:c M[3].c

## Attribute
data modify storage arc_t:c ReturnItem.components.minecraft:max_damage set compute default integer {type:"mul",inputs:[{type:"storage",storage:"arc_t:c",path:"M[3].T2.dm"},{type:"add",inputs:[{type:"storage",storage:"arc_t:c",path:"M[0].T1.d"},{type:"storage",storage:"arc_t:c",path:"M[3].T2.d"},{type:"storage",storage:"arc_t:c",path:"M[1].T3.d"}]}]}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"attack_damage"}].amount set compute default float {type:"add",inputs:[-2,{type:"storage",storage:"arc_t:c",path:"M[0].T1.ad"}]}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"attack_speed"}].amount set compute default float \
{type:"add",inputs:[\
    -3.6,\
    {type:"mul",inputs:[0.0092,{type:"storage",storage:"arc_t:c",path:"M[3].S"}]},\
    {type:"mul",inputs:[0.0092,{type:"storage",storage:"arc_t:c",path:"M[0].S"}]},\
    {type:"mul",inputs:[0.0016,{type:"storage",storage:"arc_t:c",path:"M[1].S"}]}\
]}
data modify storage arc_t:c ReturnItem.components.minecraft:tool.rules[0].blocks set from storage arc_t:c M[0].T1.ml
data modify storage arc_t:c ReturnItem.components.minecraft:tool.rules[1].speed set from storage arc_t:c M[0].T1.ms

function arc_t:cp/_t with storage arc_t:c M[0].T1
function arc_t:cp/_t with storage arc_t:c M[3].T2
function arc_t:cp/_t with storage arc_t:c M[1].T3

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[0].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[1].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[3].m

execute if data storage arc_t:c M[0].shiny run data modify storage arc_t:c ReturnItem.components.minecraft:enchantments."arc_t:shiny" set value 1b

function arc_t:cp/_end