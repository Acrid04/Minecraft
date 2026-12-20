##Lucky
##give @p bat_spawn_egg[entity_data={id:"minecraft:item_display",Tags:["arc_b-lucky_block_start"],brightness:{sky:15,block:0},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.005f,0f],scale:[2.01f,2.02f,2.01f]},item:{id:"minecraft:player_head",count:1,components:{"minecraft:profile":{"properties":[{"name":"textures","value":"e3RleHR1cmVzOntTS0lOOnt1cmw6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTMwZjk0MWQxYTIyMWQzY2VjMDgwZmRjNjI4MTM4YTVhZDFiNGM4MDVmN2E5YTY0OTBlZDdmYTA5NmE3ZDBiIn19fQ=="}]}}}},item_model="minecraft:player_head",item_name="Lucky Block",profile={"properties":[{"name":"textures","value":"e3RleHR1cmVzOntTS0lOOnt1cmw6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTMwZjk0MWQxYTIyMWQzY2VjMDgwZmRjNjI4MTM4YTVhZDFiNGM4MDVmN2E5YTY0OTBlZDdmYTA5NmE3ZDBiIn19fQ=="}]}] 1
#execute as @e[type=item_display,tag=arc_b-lucky_block_start] at @s run function arc_b:lucky/start
#execute as @e[type=item_display,tag=arc_b-lucky_block,tag=arc_b-lucky_block_a04magic] at @s run particle item{item:{id:"lapis_lazuli"}} ~ ~0.5 ~ 0.6 0.6 0.6 0.02 4 normal
#execute as @e[type=item_display,tag=arc_b-lucky_block] at @s unless block ~ ~ ~ gold_block run function arc_b:lucky/_

#Gun
#execute as @e[type=marker,tag=arc_b-bullet] at @s run function arc_b:gun/bullet/start

execute as @a at @s run function arc_b:player

#Sit
#execute as @e[type=minecraft:block_display,tag=arc_b-sit] at @s unless entity @a[distance=..1,nbt={RootVehicle:{Entity:{Tags:["arc_b-sit"]}}}] run kill @s

#Milit
#function arc_b:milit/tick

#Items
#execute as @e[tag=arc_b-item_morph,type=!player] at @s run function arc_b:items/morph/tick_entity_noplayer