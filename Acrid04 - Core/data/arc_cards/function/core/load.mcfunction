data modify storage arc_cards:all Installed.arc set value true


scoreboard objectives add arc_z dummy
scoreboard objectives add PlayerID dummy
scoreboard objectives add Constant dummy
scoreboard players set #-1 Constant -1
scoreboard players set #2 Constant 2
scoreboard players set #3 Constant 3
scoreboard players set #4 Constant 4
scoreboard players set #8 Constant 8
scoreboard players set #10 Constant 10
scoreboard players set #16 Constant 16
scoreboard players set #20 Constant 20
scoreboard players set #32 Constant 32
scoreboard players set #45 Constant 45
scoreboard players set #48 Constant 48
scoreboard players set #64 Constant 64
scoreboard players set #100 Constant 100
scoreboard players set #1000 Constant 1000
scoreboard players set #Temp Constant 0

data modify storage arc_cards:all use set value true

###Enchanta
scoreboard objectives add arc_cards-enchanta_sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add arc_cards-enchanta_shield minecraft.used:minecraft.shield
scoreboard objectives add arc_cards-enchanta_jump minecraft.custom:minecraft.jump
#c
scoreboard objectives add arc_cards-c_cd_attack dummy
scoreboard objectives add arc_cards-c_cd_swap dummy
scoreboard objectives add arc_cards-c_cd_use dummy