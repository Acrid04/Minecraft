data modify storage arc_cards:all Installed.arc_b set value true
#execute in minecraft:overworld run forceload add 0 0
#execute in minecraft:overworld run fill -1 -1 -1 1 1 1 minecraft:bedrock hollow
#kill @e[type=marker,tag=arc_b_core]
#execute in minecraft:overworld run summon marker 0 0 0 {Tags:["arc_b_core"]}
#execute unless data storage arc_b:slots_a 0 run data merge storage arc_b:slots_a {0:{}}
#execute unless data storage arc_b:slots_b 0 run data merge storage arc_b:slots_b {0:{}}
#execute unless data storage arc_b:slots_t t run data merge storage arc_b:slots_t {t:[{},{},{},{},{},{},{},{},{}]}
data modify storage arc_b:temp _ set value 0
scoreboard objectives add Baubles trigger
scoreboard objectives add arc_b dummy
scoreboard objectives add arc_b.d deathCount
#scoreboard objectives add arc_b-toggle dummy
#scoreboard objectives add arc_b-toggle_cooldown dummy
#Nicht immer aktualisiert
#scoreboard objectives add arc_b-selected_item_slot dummy
#scoreboard objectives add arc_b-used_slots dummy

#scoreboard objectives add arc_b.jump.cooldown dummy
#scoreboard objectives add arc_b.jump.count dummy
#scoreboard objectives add arc_b.jump.level dummy

#scoreboard objectives add arc_b.glow_charm.slot dummy

#scoreboard objectives add arc_b.levitation_necklace.slot dummy

#scoreboard objectives add arc_b.dragon_band.slot dummy
#scoreboard objectives add arc_b.dragon_band.cooldown dummy

#scoreboard objectives add arc_b.black_flash.level dummy
#scoreboard objectives add arc_b.black_flash.range dummy
#scoreboard objectives add arc_b.black_flash.damage minecraft.custom:minecraft.damage_dealt
#scoreboard objectives add arc_b.black_flash.damage_old dummy

#scoreboard objectives add arc_b.instant_transmission.slot dummy
#scoreboard objectives add arc_b.instant_transmission.range dummy

#scoreboard objectives add arc_b.laser.range dummy
#scoreboard objectives add arc_b.laser.slot dummy


#scoreboard objectives add Sit trigger

#team add NoCollision
#team modify NoCollision collisionRule never

#scoreboard objectives add arc_b-slot dummy

#scoreboard objectives add arc_tinker.gun_damage dummy
#scoreboard objectives add arc_tinker.gun_damage_max dummy

#scoreboard objectives add arc_tinker.gun_bullets minecraft.used:minecraft.test_block
#scoreboard objectives add arc_tinker.gun_stat_damage dummy
#scoreboard objectives add arc_tinker.gun_spread_yaw dummy
#scoreboard objectives add arc_tinker.gun_spread_pitch dummy

#scoreboard objectives add arc_tinker.gun_c0 dummy
#scoreboard objectives add arc_tinker.gun_c1 dummy
#scoreboard objectives add arc_tinker.gun_c2 dummy
#scoreboard objectives add arc_tinker.gun_c3 dummy
#scoreboard objectives add arc_tinker.gun_c4 dummy
#scoreboard objectives add arc_tinker.gun_c5 dummy
#scoreboard objectives add arc_tinker.gun_c6 dummy
#scoreboard objectives add arc_tinker.gun_c7 dummy
#scoreboard objectives add arc_tinker.gun_c8 dummy

#scoreboard objectives add arc_b-milit dummy