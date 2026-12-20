item replace entity @s contents from entity @p[distance=..1] weapon.mainhand
item modify entity @s contents {type:"set_components",components:{enchantments:{"arc_w:glyph/use":1},item_model:"arc_w:glyph",custom_model_data:{flags:[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]}}}

execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/00']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[0] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/01']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[5] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/02']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[10] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/03']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[15] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/04']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[20] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/10']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[1] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/11']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[6] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/12']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[11] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/13']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[16] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/14']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[21] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/20']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[2] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/21']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[7] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/22']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[12] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/23']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[17] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/24']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[22] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/30']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[3] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/31']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[8] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/32']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[13] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/33']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[18] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/34']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[23] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/40']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[4] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/41']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[9] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/42']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[14] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/43']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[19] \
set value true
execute if entity @p[distance=..1,nbt={post_effects:['arc_w:f/44']}] run \ 
data modify entity @s Item.components.'minecraft:custom_model_data'.flags[24] \
set value true

data remove entity @s Item.components.minecraft:consumable

item replace entity @p[distance=..1] weapon.mainhand from entity @s contents
kill @s