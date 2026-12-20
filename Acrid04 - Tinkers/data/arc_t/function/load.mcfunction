data modify storage arc_cards:all Installed.arc_t set value true

scoreboard objectives add arc_t dummy
scoreboard players set 1 arc_t 1
scoreboard players set #MaceAv arc_t 10
scoreboard objectives add arc_t.fall.x0 dummy
scoreboard objectives add arc_t.fall.x1 dummy
scoreboard objectives add arc_t.g.c dummy

scoreboard objectives add arc_t.use.pickaxe dummy
scoreboard objectives add arc_t.use.axe dummy
scoreboard objectives add arc_t.use.shovele dummy

#Denke an t !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
data modify storage arc_t:c CrafterItems set value [\
    {m:"_t",id:"arc_t:mace",t:-1b},\
    {m:"_t",id:"arc_t:spear",t:-2b},\
    {m:"_t",id:"arc_t:sword",t:-3b},\
    {m:"_t",id:"arc_t:axe",t:-4b},\
    {m:"_t",id:"arc_t:pickaxe",t:-5b},\
    {m:"_t",id:"arc_t:shovel",t:-6b},\
    {m:"_t",id:"arc_t:hammer",t:-7b},\
    {m:"_t",id:"arc_t:lumberaxe",t:-8b},\
    {m:"_t",id:"arc_t:excavator",t:-9b},\
    {m:"_t",id:"arc_t:bow",t:-10b},\
    {m:"_t",id:"arc_t:revolver",t:-11b},\
    {m:"_t",id:"arc_t:rifle",t:-12b},\
    {m:"_t",id:"arc_t:helmet",t:-13b},\
    {m:"_t",id:"arc_t:chestplate",t:-14b},\
    {m:"_t",id:"arc_t:leggings",t:-15b},\
    {m:"_t",id:"arc_t:boots",t:-16b},\
    {m:"oak",id:"minecraft:oak_planks",t:2b},\
    {m:"oak",id:"minecraft:stick",t:1b},\
    {m:"iron",id:"minecraft:iron_ingot",t:2b},\
    {m:"iron",id:"arc_t:iron_rod",t:1b},\
    {m:"stone",id:"minecraft:cobblestone",t:2b},\
    {m:"stone",id:"arc_t:stone_rod",t:1b},\
    {m:"copper",id:"minecraft:copper_ingot",t:2b},\
    {m:"copper",id:"arc_t:copper_rod",t:1b},\
    {m:"gold",id:"minecraft:gold_ingot",t:2b},\
    {m:"gold",id:"arc_t:gold_rod",t:1b},\
    {m:"diamond",id:"minecraft:diamond",t:2b},\
    {m:"diamond",id:"arc_t:diamond_rod",t:1b},\
    {m:"obsidian",id:"minecraft:obsidian",t:2b},\
    {m:"obsidian",id:"arc_t:obsidian_rod",t:1b},\
]
data modify storage arc_t:c RodA set value [\
    {m:"oak",i:{id:"minecraft:oak_planks"}},\
    {m:"iron",i:{id:"minecraft:iron_ingot"}},\
    {m:"stone",i:{id:"minecraft:cobblestone"}},\
    {m:"copper",i:{id:"minecraft:copper_ingot"}},\
    {m:"gold",i:{id:"minecraft:gold_ingot"}},\
    {m:"diamond",i:{id:"minecraft:diamond"}},\
    {m:"obsidian",i:{id:"minecraft:obsidian"}},\
]
#{m:"stone",i:{id:"minecraft:cobblestone"}},

data modify storage arc_t:c RodB set value [\
    {m:"oak",i:{id:"minecraft:stick"}},\
    {m:"iron",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:iron_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;16777215]},"minecraft:item_name":"Iron Rod","minecraft:rarity":"common"}}},\
    {m:"stone",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:stone_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;9802125]},"minecraft:item_name":"Stone Rod","minecraft:rarity":"common"}}},\
    {m:"copper",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:copper_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;16554370]},"minecraft:item_name":"Copper Rod","minecraft:rarity":"common"}}},\
    {m:"gold",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:gold_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;15320598]},"minecraft:item_name":"Gold Rod","minecraft:rarity":"common"}}},\
    {m:"diamond",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:diamond_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;3402699]},"minecraft:item_name":"Diamond Rod","minecraft:rarity":"common"}}},\
    {m:"obsidian",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:obsidian_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;2563645]},"minecraft:item_name":"Obsidian Rod","minecraft:rarity":"common"}}},\
]
#167116 Kobalt
## T1 > T2 > T3
# S = Speed
data modify storage arc_t:c MaterialStats set value [\
    {m:"oak",n:"Oak",c:12096607,armor:3,S:40b,M:10b,T1:{d:35,ml:"#incorrect_for_wooden_tool",t:"arc_t:ecological",tl:1b,ms:2,ad:2},T2:{d:25,dm:1,t:"arc_t:ecological",tl:1b},T3:{d:15,t:"arc_t:ecological",tl:1b}},\
    {m:"iron",n:"Iron",c:15132390,armor:6,S:35,M:20b,shiny:true,T1:{d:204,ml:"#incorrect_for_iron_tool",t:"arc_t:magnetic",tl:1b,ms:6,ad:4},T2:{d:60,dm:0.85,t:"arc_t:magnetic",tl:1b},T3:{d:50,t:"arc_t:magnetic",tl:1b}},\
    {m:"stone",n:"Stone",c:9802125,armor:3.5,S:25,M:15b,T1:{d:120,ml:"#incorrect_for_stone_tool",t:"arc_t:cheap",tl:2b,ms:4,ad:3},T2:{d:-50,dm:0.5,t:"arc_t:cheap",tl:1b},T3:{d:20,t:"arc_t:cheap",tl:1b}},\
    {m:"copper",n:"Copper",c:16554370,armor:4,S:35,M:18b,shiny:true,T1:{d:180,ml:"#incorrect_for_copper_tool",t:"arc_t:well_established",tl:1b,ms:5.3,ad:4},T2:{d:30,dm:1.05,t:"arc_t:well_established",tl:1b},T3:{d:40,t:"arc_t:well_established",tl:1b}},\
    {m:"gold",n:"Golden",c:15320598,armor:5,S:30,M:40b,shiny:true,T1:{d:15,ml:"#incorrect_for_wooden_tool",t:"arc_t:fancy",tl:1b,ms:2,ad:2},T2:{d:15,dm:1,t:"arc_t:fancy",tl:1b},T3:{d:5,t:"arc_t:fancy",tl:1b}},\
    {m:"diamond",n:"Diamond",c:3402699,armor:8,S:40,M:15b,shiny:true,T1:{d:300,ml:"#incorrect_for_diamond_tool",t:"arc_t:fancy",tl:1b,ms:8,ad:6},T2:{d:80,dm:1,t:"arc_t:fancy",tl:1b},T3:{d:80,t:"arc_t:fancy",tl:1b}},\
    {m:"obsidian",n:"Obsidian",c:2563645,armor:7,S:60,M:40b,T1:{d:60,ml:"#incorrect_for_diamond_tool",t:"arc_t:stable",tl:3b,ms:7.07,ad:7},T2:{d:-100,dm:0.9,t:"arc_t:stable",tl:2b},T3:{d:90,t:"arc_t:stable",tl:1b}},\
]

# Für Erweiterungspakete
#,ArOv:{t:"arc_t:...",tl:0b} als optionale Überschreibungsanweisung für Rüstung
function #arc_t:materials
