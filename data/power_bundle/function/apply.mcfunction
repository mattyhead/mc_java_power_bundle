# power_bundle - Apply
# Hold an undyed bundle in your mainhand, then run this function.
# Items in the bundle are read and their corresponding effects applied.
# One-and-done effects apply at a fixed level. Scalable effects use item count as amplifier.

# --- Validation ---
execute unless items entity @s weapon.mainhand minecraft:bundle run tellraw @s {"text":"Hold an undyed bundle in your mainhand first.","color":"red"}
execute unless items entity @s weapon.mainhand minecraft:bundle run return fail
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:dyed_color" run tellraw @s {"text":"Dyed bundles are cold (storage only). Use an undyed bundle.","color":"red"}
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:dyed_color" run return fail

# --- One-and-done effects (presence = apply at fixed level) ---
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:torch"}] run effect give @s minecraft:night_vision 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:pufferfish"}] run effect give @s minecraft:water_breathing 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:magma_cream"}] run effect give @s minecraft:fire_resistance 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:glass"}] run effect give @s minecraft:invisibility 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:feather"}] run effect give @s minecraft:slow_falling 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:nautilus_shell"}] run effect give @s minecraft:conduit_power 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:sea_pickle"}] run effect give @s minecraft:breath_of_the_nautilus 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:tropical_fish"}] run effect give @s minecraft:dolphins_grace 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:golden_carrot"}] run effect give @s minecraft:saturation 999999 0 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:poppy"}] run effect give @s minecraft:hero_of_the_village 999999 254 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:cod"}] run effect give @s minecraft:luck 999999 254 true
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:salmon"}] run effect give @s minecraft:luck 999999 254 true

# --- Scalable effects (item count = amplifier level) ---
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_copper"}] run function power_bundle:scalable/haste
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:copper_ingot"}] run function power_bundle:scalable/speed
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_iron"}] run function power_bundle:scalable/strength
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:iron_ingot"}] run function power_bundle:scalable/resistance
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_gold"}] run function power_bundle:scalable/regeneration
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:gold_ingot"}] run function power_bundle:scalable/absorption
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:diamond"}] run function power_bundle:scalable/health_boost
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:netherite_ingot"}] run function power_bundle:scalable/instant_health
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:string"}] run function power_bundle:scalable/jump_boost

tellraw @s {"text":"Effects applied from bundle.","color":"green"}
