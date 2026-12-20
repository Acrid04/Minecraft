data modify storage arc_t:c ReturnItem set value {components: {"minecraft:enchantments":{"arc_t:_g":1},"minecraft:use_effects": {speed_multiplier: 1.0f, can_sprint: 1b},\
    "minecraft:custom_model_data":{strings:[],colors:[I;0,0,0]},"minecraft:item_model":"arc_t:revolver", \
    "minecraft:consumable": {sound: "minecraft:intentionally_empty", consume_seconds: 10E10f, has_consume_particles: 0b, animation:"bow"},"!food":{},enchantments:{"arc_t:_g":1},"max_stack_size":1,\
    "minecraft:custom_data":{arc_t_g:{Cooldown:10b,Recharge:10f,DamageType:"arc_t:gun",Damage:0,Spread:8},arc_tID:"arc_t:rifle"},\
    "minecraft:attribute_modifiers":[{amount: 7.0d, id: "arc_t:g", slot: "armor", type: "minecraft:attack_damage", operation: "add_value"},{amount: 7.0d, id: "arc_t:g", slot: "armor", type: "minecraft:attack_speed", operation: "add_value"}],\
    "minecraft:custom_name":[{"italic":false,"text":"?",color:"white"}," ",{fallback:"Revolver",translate:"arc_t.tool.revolver"}],"enchantment_glint_override":false},\
    count: 1, id: "minecraft:poisonous_potato"}
#,Ammo:[]
data modify storage arc_t:c ReturnItem.components.minecraft:custom_name[0].text set from storage arc_t:c M[1].n

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[0] set from storage arc_t:c M[0].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[1] set from storage arc_t:c M[1].c
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.colors[2] set from storage arc_t:c M[2].c

## Attribute
data modify storage arc_t:c ReturnItem.components.minecraft:max_damage set compute default float \
{type:"add",inputs:[\
    {type:"mul",inputs:[0.1,{type:"storage",storage:"arc_t:c",path:"M[1].T1.d"}]},\
    {type:"storage",storage:"arc_t:c",path:"M[2].T2.dm"}\
]}
data modify storage arc_t:c ReturnItem.components.minecraft:damage set from storage arc_t:c ReturnItem.components.minecraft:max_damage

data modify storage arc_t:c ReturnItem.components.minecraft:custom_data.arc_t_g.Damage set compute default float {type:"mul",inputs:[1,{type:"storage",storage:"arc_t:c",path:"M[1].T1.ad"}]}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"minecraft:attack_damage"}].amount set from storage arc_t:c ReturnItem.components.minecraft:custom_data.arc_t_g.Damage

data modify storage arc_t:c ReturnItem.components.minecraft:custom_data.arc_t_g.Cooldown set compute default float \
{type:"div",\
    left:4096,\
    right:{type:"add",inputs:[ \
        {type:"mul",inputs:[5,{type:"storage",storage:"arc_t:c",path:"M[1].S"}]},\
        {type:"mul",inputs:[5,{type:"storage",storage:"arc_t:c",path:"M[0].S"}]},\
        {type:"mul",inputs:[3,{type:"storage",storage:"arc_t:c",path:"M[2].S"}]}\
        ]\
    }\
}
data modify storage arc_t:c ReturnItem.components.minecraft:custom_data.arc_t_g.Recharge set compute default float \
{type:"div",\
    left:300,\
    right:{type:"storage",storage:"arc_t:c",path:"M[2].S"}\
}
data modify storage arc_t:c ReturnItem.components.minecraft:attribute_modifiers[{type:"minecraft:attack_speed"}].amount set compute default float {type:"div",left:10,right:{type:"storage",storage:"arc_t:c",path:"ReturnItem.components.minecraft:custom_data.arc_t_g.Cooldown"}}
#
data modify storage arc_t:c ReturnItem.components.minecraft:custom_data.arc_t_g.Spread set compute default float {type:"div",left:20,right:{type:"storage",storage:"arc_t:c",path:"M[2].M"}}

function arc_t:cp/_t with storage arc_t:c M[1].T1
function arc_t:cp/_t with storage arc_t:c M[0].T2
function arc_t:cp/_t with storage arc_t:c M[2].T3

data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[0].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[1].m
data modify storage arc_t:c ReturnItem.components.minecraft:custom_model_data.strings append from storage arc_t:c M[2].m

execute if data storage arc_t:c M[0].shiny run data modify storage arc_t:c ReturnItem.components.minecraft:enchantments."arc_t:shiny" set value 1b

function arc_t:cp/_end