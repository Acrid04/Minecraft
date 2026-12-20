#All
data modify storage arc_t:_ Gun set from entity @s SelectedItem.components.minecraft:custom_data.arc_t_g
scoreboard players set #Gun arc_t 40
data modify storage arc_t:_ Gun._Rotation set value {x:0,y:0}
data modify storage arc_t:_ Gun._Rotation.x set compute default float {type:"uniform",min:{type:"negate",input:{type:"storage",storage:"arc_t:_",path:"Gun.Spread"}},max:{type:"storage",storage:"arc_t:_",path:"Gun.Spread"}}
data modify storage arc_t:_ Gun._Rotation.y set compute default float {type:"uniform",min:{type:"negate",input:{type:"storage",storage:"arc_t:_",path:"Gun.Spread"}},max:{type:"storage",storage:"arc_t:_",path:"Gun.Spread"}}
function arc_t:g/it/start with storage arc_t:_ Gun._Rotation
#Revolver
execute unless data entity @s SelectedItem.components.minecraft:custom_data.arc_t_g.is_rifle run return run function arc_t:g/in/revolver
#Rifle
playsound entity.generic.explode player @a[distance=..16] ~ ~ ~ 0.5 1.2
playsound item.crossbow.shoot player @a[distance=..16] ~ ~ ~ 1 1