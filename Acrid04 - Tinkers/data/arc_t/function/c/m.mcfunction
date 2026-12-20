$data modify storage arc_t:c M append from storage arc_t:c MaterialStats[{m:"$(m)"}]
data remove storage arc_t:c Materials[0]
execute if data storage arc_t:c Materials[0] run function arc_t:c/m with storage arc_t:c Materials[0]