execute store result score #ModCount arc_t run data get block ~ ~ ~ Items[{Slot:13b}].components.minecraft:custom_data.arc_tM.#
execute store result score #ModCountMax arc_t run data get block ~ ~ ~ Items[{Slot:13b}].components.minecraft:custom_data.arc_tM.##
execute if score #ModCount arc_t >= #ModCountMax arc_t run return fail

execute \
    if items block ~ ~ ~ container.4 quartz \
    if items block ~ ~ ~ container.12 quartz \
    \
    if items block ~ ~ ~ container.14 quartz \
    if items block ~ ~ ~ container.22 quartz \
    run return run function arc_t:cp/-/quartz

execute \
    if items block ~ ~ ~ container.4 fermented_spider_eye \
    if items block ~ ~ ~ container.12 iron_nugget \
    \
    if items block ~ ~ ~ container.14 iron_nugget \
    if items block ~ ~ ~ container.22 fermented_spider_eye \
    run return run function arc_t:cp/-/arthropod

execute \
    if items block ~ ~ ~ container.4 piston \
    unless items block ~ ~ ~ container.12 * \
    \
    unless items block ~ ~ ~ container.14 * \
    unless items block ~ ~ ~ container.22 * \
    run return run function arc_t:cp/-/knockback

execute \
    if items block ~ ~ ~ container.4 slime_ball \
    if items block ~ ~ ~ container.12 honeycomb \
    \
    if items block ~ ~ ~ container.14 honeycomb \
    if items block ~ ~ ~ container.22 slime_ball \
    run return run function arc_t:cp/-/silk_touch


execute \
    if items block ~ ~ ~ container.4 end_rod \
    if items block ~ ~ ~ container.12 poisonous_potato[item_name="Baby Oil"] \
    \
    if items block ~ ~ ~ container.14 poisonous_potato[item_name="Baby Oil"] \
    if items block ~ ~ ~ container.22 poisonous_potato[item_name="Baby Oil"] \
    run return run function arc_t:cp/-/oiled_up

return fail