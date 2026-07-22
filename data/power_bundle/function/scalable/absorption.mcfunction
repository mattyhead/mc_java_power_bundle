scoreboard players set #ec.amp power_bundle 1
execute store result score #ec.amp power_bundle run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:gold_ingot"}].count
execute unless score #ec.amp power_bundle matches 1.. run scoreboard players set #ec.amp power_bundle 1
scoreboard players remove #ec.amp power_bundle 1
execute store result storage power_bundle:call amp int 1 run scoreboard players get #ec.amp power_bundle
data modify storage power_bundle:call id set value "absorption"
function power_bundle:apply_scalable with storage power_bundle:call
