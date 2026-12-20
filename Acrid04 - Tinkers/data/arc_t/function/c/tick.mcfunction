execute if block ~ ~ ~ barrel[open=true] run stopsound @a[distance=..8] * block.barrel.open
execute if block ~ ~ ~ barrel[open=false] run stopsound @a[distance=..8] * block.barrel.close

execute unless entity @s[tag=arc_t.c] run return run function arc_t:c/init

execute unless block ~ ~ ~ barrel run return run function arc_t:c/end
execute unless entity @a[distance=..8] run return fail

execute if entity @s[tag=arc_t.c+] run function arc_t:c/c_plus

execute if items entity @p[distance=..8] player.cursor barrier run return run function arc_t:c/barrier
execute if items entity @p[distance=..8] inventory.* barrier run return run function arc_t:c/barrier
execute if items entity @p[distance=..8] hotbar.* barrier run return run function arc_t:c/barrier

function arc_t:c/check
execute if score #CrafterUpdate arc_t matches 0 run return fail
particle explosion
tag @s remove arc_t.c+
item replace block ~ ~ ~ container.16 with barrier[item_name="",item_model="air"]

data modify storage arc_t:c Items set value [{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1},{id:"minecraft:air",count:1}]
data modify storage arc_t:c Items[0] set from block ~ ~ ~ Items[{Slot:3b}]
data modify storage arc_t:c Items[1] set from block ~ ~ ~ Items[{Slot:4b}]
data modify storage arc_t:c Items[2] set from block ~ ~ ~ Items[{Slot:5b}]
data modify storage arc_t:c Items[3] set from block ~ ~ ~ Items[{Slot:12b}]
data modify storage arc_t:c Items[4] set from block ~ ~ ~ Items[{Slot:13b}]
data modify storage arc_t:c Items[5] set from block ~ ~ ~ Items[{Slot:14b}]
data modify storage arc_t:c Items[6] set from block ~ ~ ~ Items[{Slot:21b}]
data modify storage arc_t:c Items[7] set from block ~ ~ ~ Items[{Slot:22b}]
data modify storage arc_t:c Items[8] set from block ~ ~ ~ Items[{Slot:23b}]

execute if data storage arc_t:c Items[0].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[0].id set from storage arc_t:c Items[0].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[1].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[1].id set from storage arc_t:c Items[1].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[2].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[2].id set from storage arc_t:c Items[2].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[3].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[3].id set from storage arc_t:c Items[3].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[4].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[4].id set from storage arc_t:c Items[4].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[5].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[5].id set from storage arc_t:c Items[5].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[6].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[6].id set from storage arc_t:c Items[6].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[7].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[7].id set from storage arc_t:c Items[7].components.minecraft:custom_data.arc_tID
execute if data storage arc_t:c Items[8].components.minecraft:custom_data.arc_tID run data modify storage arc_t:c Items[8].id set from storage arc_t:c Items[8].components.minecraft:custom_data.arc_tID

data modify storage arc_t:c Materials set value []
data modify storage arc_t:c Slots set value []

function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]
function arc_t:c/makro with storage arc_t:c Items[0]

execute store result score #0 arc_t run data get storage arc_t:c Slots[0]
execute store result score #1 arc_t run data get storage arc_t:c Slots[1]
execute store result score #2 arc_t run data get storage arc_t:c Slots[2]
execute store result score #3 arc_t run data get storage arc_t:c Slots[3]
execute store result score #4 arc_t run data get storage arc_t:c Slots[4]
execute store result score #5 arc_t run data get storage arc_t:c Slots[5]
execute store result score #6 arc_t run data get storage arc_t:c Slots[6]
execute store result score #7 arc_t run data get storage arc_t:c Slots[7]
execute store result score #8 arc_t run data get storage arc_t:c Slots[8]

# Gegenstände, die nicht im Datenspeicher verzeichnet sind
execute if score #0 arc_t matches 0 if items block ~ ~ ~ container.3 * run scoreboard players set #0 arc_t -99
execute if score #1 arc_t matches 0 if items block ~ ~ ~ container.4 * run scoreboard players set #1 arc_t -99
execute if score #2 arc_t matches 0 if items block ~ ~ ~ container.5 * run scoreboard players set #2 arc_t -99
execute if score #3 arc_t matches 0 if items block ~ ~ ~ container.12 * run scoreboard players set #3 arc_t -99
execute if score #4 arc_t matches 0 if items block ~ ~ ~ container.13 * run scoreboard players set #4 arc_t -99
execute if score #5 arc_t matches 0 if items block ~ ~ ~ container.14 * run scoreboard players set #5 arc_t -99
execute if score #6 arc_t matches 0 if items block ~ ~ ~ container.21 * run scoreboard players set #6 arc_t -99
execute if score #7 arc_t matches 0 if items block ~ ~ ~ container.22 * run scoreboard players set #7 arc_t -99
execute if score #8 arc_t matches 0 if items block ~ ~ ~ container.23 * run scoreboard players set #8 arc_t -99

data modify storage arc_t:c M set value []
function arc_t:c/m with storage arc_t:c Materials[0]

execute \
    unless items block ~ ~ ~ container.3 * \
    unless items block ~ ~ ~ container.5 * \
    if score #4 arc_t matches -9..-1 \
    unless items block ~ ~ ~ container.21 * \
    unless items block ~ ~ ~ container.23 * \
    run return run function arc_t:cp/-

execute \
    if score #0 arc_t matches 0 \
    if score #1 arc_t matches 0 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 0 \
    if score #4 arc_t matches 2 \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 2 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:c/rod/a with storage arc_t:c M[0]

execute \
    if score #0 arc_t matches 0 \
    if score #1 arc_t matches 0 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 0 \
    if score #4 arc_t matches 1 \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 1 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:c/rod/b with storage arc_t:c M[0]

execute \
    if score #0 arc_t matches 0 \
    if score #1 arc_t matches 0 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 2 \
    if score #4 arc_t matches 2 \
    if score #5 arc_t matches 2 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 0 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:c/rod/g with storage arc_t:c M[0]

execute \
    if score #0 arc_t matches 0 \
    if score #1 arc_t matches 0 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 0 \
    if score #4 arc_t matches 3 \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 0 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:c/rod/g_ with block ~ ~ ~ Items[{Slot:13b}].components.minecraft:custom_data

execute \
    if score #0 arc_t matches 0 \
    if score #1 arc_t matches 2 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 0 \
    if score #4 arc_t matches 2 \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 1 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:cp/sword

execute \
    if score #0 arc_t matches 2 \
    if score #1 arc_t matches 2 \
    if score #2 arc_t matches 2 \
    if score #3 arc_t matches 0 \
    if score #4 arc_t matches 1 \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 1 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:cp/pickaxe

execute \
    if score #0 arc_t matches 2 \
    if score #1 arc_t matches 2 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 2 \
    if score #4 arc_t matches 1 \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 1 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:cp/axe

execute \
    if score #0 arc_t matches 1 \
    if score #1 arc_t matches 3 \
    if score #2 arc_t matches 2 \
    if score #3 arc_t matches 3 \
    if items block ~ ~ ~ container.13 tripwire_hook \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 0 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:cp/rifle

execute \
    if score #0 arc_t matches 2 \
    if score #1 arc_t matches 3 \
    if score #2 arc_t matches 0 \
    if score #3 arc_t matches 1 \
    if items block ~ ~ ~ container.13 tripwire_hook \
    if score #5 arc_t matches 0 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 0 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:cp/revolver

execute \
    if score #0 arc_t matches 2 \
    if score #1 arc_t matches 2 \
    if score #2 arc_t matches 2 \
    if score #3 arc_t matches 2 \
    if score #4 arc_t matches 2 \
    if score #5 arc_t matches 2 \
    if score #6 arc_t matches 0 \
    if score #7 arc_t matches 1 \
    if score #8 arc_t matches 0 \
    run return run function arc_t:cp/mace