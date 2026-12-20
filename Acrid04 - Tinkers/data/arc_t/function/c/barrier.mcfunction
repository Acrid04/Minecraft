clear @p[distance=..8] barrier

execute unless items block ~ ~ ~ container.0 barrier run function arc_t:c/drop {Slot:0b}
execute unless items block ~ ~ ~ container.1 barrier run function arc_t:c/drop {Slot:1b}
execute unless items block ~ ~ ~ container.2 barrier run function arc_t:c/drop {Slot:2b}
execute unless items block ~ ~ ~ container.9 barrier run function arc_t:c/drop {Slot:9b}
execute unless items block ~ ~ ~ container.10 barrier run function arc_t:c/drop {Slot:10b}
execute unless items block ~ ~ ~ container.11 barrier run function arc_t:c/drop {Slot:11b}
execute unless items block ~ ~ ~ container.18 barrier run function arc_t:c/drop {Slot:18b}
item replace block ~ ~ ~ container.18 with barrier[item_name="",item_model="arc_t:_gui"]
execute unless items block ~ ~ ~ container.19 barrier run function arc_t:c/drop {Slot:19b}
execute unless items block ~ ~ ~ container.20 barrier run function arc_t:c/drop {Slot:20b}

execute unless items block ~ ~ ~ container.6 barrier run function arc_t:c/drop {Slot:6b}
execute unless items block ~ ~ ~ container.7 barrier run function arc_t:c/drop {Slot:7b}
execute unless items block ~ ~ ~ container.8 barrier run function arc_t:c/drop {Slot:8b}
execute unless items block ~ ~ ~ container.15 barrier run function arc_t:c/drop {Slot:15b}
#16
execute unless items block ~ ~ ~ container.17 barrier run function arc_t:c/drop {Slot:17b}
execute unless items block ~ ~ ~ container.24 barrier run function arc_t:c/drop {Slot:24b}
item replace block ~ ~ ~ container.24 with barrier[item_name="",item_model="arc_t:_guii"]
execute unless items block ~ ~ ~ container.25 barrier run function arc_t:c/drop {Slot:25b}
execute unless items block ~ ~ ~ container.26 barrier run function arc_t:c/drop {Slot:26b}

execute unless items block ~ ~ ~ container.16 * run item replace block ~ ~ ~ container.16 with barrier[item_name="",item_model="air"]
#execute unless items block ~ ~ ~ container.16 barrier run function arc_t:c/drop_16

#tag @s remove arc_t.c.empty_slot_found