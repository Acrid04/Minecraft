$damage @n[distance=..1] $(temp) arc_t:smash by @s from @s
particle gust_emitter_large
playsound item.mace.smash_ground player @a[distance=..8] ~ ~ ~ 1 1
execute unless data entity @s SelectedItem.components.minecraft:enchantments.arc_t:-/wind_charged run effect give @s slow_falling 1 0 true