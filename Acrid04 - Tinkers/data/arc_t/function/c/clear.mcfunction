playsound minecraft:block.anvil.use block @a[distance=..8] ~ ~ ~

execute if data block ~ ~ ~ Items[{Slot:16b}] run function arc_t:c/clear_drop

item modify block ~ ~ ~ container.3 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.4 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.5 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.12 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.13 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.14 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.21 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.22 {type:"minecraft:set_count",count:-1,add:1b}
item modify block ~ ~ ~ container.23 {type:"minecraft:set_count",count:-1,add:1b}

item replace block ~ ~ ~ container.16 with barrier[item_name="",item_model="air"]