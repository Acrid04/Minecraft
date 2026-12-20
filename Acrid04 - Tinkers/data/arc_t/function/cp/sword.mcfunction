data modify storage arc_t:c ReturnItem set value {id:"minecraft:copper_sword",count:1,components:{"minecraft:max_damage":1,"max_stack_size":1,"!minecraft:consumable":{},"minecraft:custom_model_data":{strings:[],colors:[I;16711680,16711680,16711680]},"minecraft:item_model":"arc_t:sword","minecraft:item_name":"","minecraft:custom_name":[{"italic":false,"text":"?",color:"white"}," ",{fallback:"Sword",translate:"arc_t.tool.sword"}],"minecraft:enchantment_glint_override":false,\
"minecraft:attribute_modifiers":[{id:"base_attack_damage",type:"attack_damage",amount:1,operation:"add_value",slot:"mainhand"},{id:"base_attack_speed",type:"attack_speed",amount:-2.4,operation:"add_value",slot:"mainhand"}],\
"minecraft:custom_data":{arc_tID:"arc_t:sword",arc_tM:{"#":0b,"##":3b}}\
}}

data modify storage arc_t:c ReturnItem.components.minecraft:custom_name[0].text set from storage arc_t:c M[0].n

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[0] set from storage arc_t:c M[0].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[1] set from storage arc_t:c M[1].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[2] set from storage arc_t:c M[2].c

## Attribute
data modify storage arc_t:c ReturnItem.components.minecraft:max_damage set compute default integer {type:"mul",inputs:[{type:"storage",storage:"arc_t:c",path:"M[1].T2.dm"},{type:"add",inputs:[{type:"storage",storage:"arc_t:c",path:"M[0].T1.d"},{type:"storage",storage:"arc_t:c",path:"M[1].T2.d"},{type:"storage",storage:"arc_t:c",path:"M[2].T3.d"}]}]}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"attack_damage"}].amount set from storage arc_t:c M[0].T1.ad
# Angriffsgeschwindigkeit vor allem durch den Griff [hier: dannach Klinge und Extra]
# (0.0104->)0.0092 + (0.008->)0.0092 + 0.0016 = 1/50; 50 ist die Geschwindigkeit von Diamant
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"attack_speed"}].amount set compute default float \
{type:"add",inputs:[\
    -3.2,\
    {type:"mul",inputs:[0.0092,{type:"storage",storage:"arc_t:c",path:"M[2].S"}]},\
    {type:"mul",inputs:[0.0092,{type:"storage",storage:"arc_t:c",path:"M[0].S"}]},\
    {type:"mul",inputs:[0.0016,{type:"storage",storage:"arc_t:c",path:"M[1].S"}]}\
]}

function arc_t:cp/_t with storage arc_t:c M[2].T3
function arc_t:cp/_t with storage arc_t:c M[1].T2
function arc_t:cp/_t with storage arc_t:c M[0].T1

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[0].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[1].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[2].m

execute if data storage arc_t:c M[0].shiny run data modify storage arc_t:c ReturnItem.components.minecraft:enchantments."arc_t:shiny" set value 1b

function arc_t:cp/_end