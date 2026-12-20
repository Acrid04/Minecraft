function arc_t:g/end/m with storage arc_t:_ Gun
#summon firework_rocket ~ ~ ~ {LifeTime:0,Tags:["arc_t.g.e"],Silent:true,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{}}},ShotAtAngle:true}
#data modify entity @n[distance=..1,type=firework_rocket,tag=arc_t.g.e] FireworksItem.components.minecraft:fireworks.explosions set from storage arc_t:_ Gun.Ammo[0]