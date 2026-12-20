execute store result score @s PlayerID run scoreboard players add #PlayerIDMax PlayerID 1
scoreboard players set @s arc_cards-mana 0
summon marker ~ ~ ~ {Tags:["arc_cards_player_id"]}
execute store result storage arc_cards:all temp int 1 run scoreboard players get @s PlayerID
scoreboard players set @s arc_cards-spell_c_max 10
function arc_cards:core/player_id_team with storage arc_cards:all

function arc_b:baubles/init/0
scoreboard players set @s arc_z.mana 0