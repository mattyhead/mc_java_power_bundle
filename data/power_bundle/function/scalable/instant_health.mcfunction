# instant_health is applied once at amplifier = count - 1
# Each additional netherite_ingot increases the heal amount
execute store result score #ec.amp power_bundle run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:netherite_ingot"}].count
scoreboard players remove #ec.amp power_bundle 1
execute store result storage power_bundle:call amp int 1 run scoreboard players get #ec.amp power_bundle
data modify storage power_bundle:call id set value "instant_health"
function power_bundle:apply_scalable with storage power_bundle:call
