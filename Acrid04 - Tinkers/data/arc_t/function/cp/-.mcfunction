item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.13

execute store success score #Mod arc_t run function arc_t:cp/-/_t

execute if score #Mod arc_t matches 0 run return run item replace block ~ ~ ~ container.16 with barrier[item_name="",item_model="air"]

tag @s add arc_t.c+