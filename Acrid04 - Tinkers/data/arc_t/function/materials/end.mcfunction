data modify storage arc_t:c CrafterItems append value {m:"end_stone",id:"minecraft:end_stone",t:2b}
data modify storage arc_t:c CrafterItems append value {m:"end_stone",id:"arc_t:end_stone_rod",t:1b}
data modify storage arc_t:c RodA append value {m:"end_stone",i:{id:"minecraft:end_stone"}}
data modify storage arc_t:c RodB append value {m:"end_stone",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:end_stone_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;14409374]},"minecraft:item_name":{translate:"item.arc_t.rod",fallback:"%s Rod",with:[{translate:"arc_t.material.end_stone",fallback:"End Stone"}]},"minecraft:rarity":"common"}}}
data modify storage arc_t:c MaterialStats append value {m:"end_stone",n:"End Stone",c:14409374,tc:"#DBDE9E",armor:4,S:30,M:20b,T1:{d:420,ml:"#incorrect_for_iron_tool",t:"arc_t:alien",tl:2b,ms:3.23,ad:3.23},T2:{d:0,dm:0.85,t:"arc_t:alien",tl:1b},T3:{d:42,t:"arc_t:alien",tl:1b}}

data modify storage arc_t:c CrafterItems append value {m:"ender",id:"minecraft:ender_pearl",t:2b}
data modify storage arc_t:c CrafterItems append value {m:"ender",id:"arc_t:ender_rod",t:1b}
data modify storage arc_t:c RodA append value {m:"ender",i:{id:"minecraft:ender_pearl"}}
data modify storage arc_t:c RodB append value {m:"ender",i:{id:"minecraft:structure_block",components:{"minecraft:custom_data":{arc_tID:"arc_t:ender_rod"},"minecraft:item_model":"arc_t:rod","minecraft:custom_model_data":{colors:[I;2458740]},"minecraft:item_name":{translate:"item.arc_t.rod",fallback:"%s Rod",with:[{translate:"arc_t.material.ender",fallback:"Ender"}]},"minecraft:rarity":"common"}}}
data modify storage arc_t:c MaterialStats append value {m:"ender",n:"Ender",c:2458740,tc:"#61A69A",armor:5,S:45,M:30b,shiny:true,T1:{d:180,ml:"#incorrect_for_iron_tool",t:"arc_t:-/reach",tl:2b,ms:5.5,ad:3.5},T2:{d:40,dm:0.9,t:"arc_t:-/reach",tl:1b},T3:{d:45,t:"arc_t:-/reach",tl:1b}}