advancement revoke @s only arc_b:reset
scoreboard players reset @s arc_b.d
function arc_b:reset/get_items with entity @s

## Slots

data modify storage arc_b:temp Item set from storage arc_b:temp Items.0
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.1
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.2
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.3
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.4
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.5
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.6
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.7
function arc_b:reset/drop with storage arc_b:temp

data modify storage arc_b:temp Item set from storage arc_b:temp Items.8
function arc_b:reset/drop with storage arc_b:temp

## \Slots

function arc_b:reset/delete_items with entity @s