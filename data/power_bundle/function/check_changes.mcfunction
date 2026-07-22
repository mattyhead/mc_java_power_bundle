# power_bundle - Check Changes
# Runs as each player every 100 ticks.
# Reads the first undyed bundle in inventory, compares contents to last-known snapshot.
# Only clears and reapplies if something changed.
# Dyed bundles are skipped (treated as storage only).

# If the only bundle is dyed, reset and bail
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:dyed_color" run function power_bundle:reset_snapshots
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:dyed_color" run return fail

scoreboard players set @s pb.dirty 0

# torch
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:torch"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:torch"}].count
execute unless score @s pb.cur = @s pb.l.torch run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.torch = @s pb.cur

# pufferfish
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:pufferfish"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:pufferfish"}].count
execute unless score @s pb.cur = @s pb.l.puffer run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.puffer = @s pb.cur

# magma_cream
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:magma_cream"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:magma_cream"}].count
execute unless score @s pb.cur = @s pb.l.magma run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.magma = @s pb.cur

# glass
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:glass"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:glass"}].count
execute unless score @s pb.cur = @s pb.l.glass run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.glass = @s pb.cur

# feather
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:feather"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:feather"}].count
execute unless score @s pb.cur = @s pb.l.feather run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.feather = @s pb.cur

# nautilus_shell
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:nautilus_shell"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:nautilus_shell"}].count
execute unless score @s pb.cur = @s pb.l.nautilus run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.nautilus = @s pb.cur

# sea_pickle
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:sea_pickle"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:sea_pickle"}].count
execute unless score @s pb.cur = @s pb.l.seapickle run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.seapickle = @s pb.cur

# tropical_fish
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:tropical_fish"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:tropical_fish"}].count
execute unless score @s pb.cur = @s pb.l.tropfish run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.tropfish = @s pb.cur

# golden_carrot
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:golden_carrot"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:golden_carrot"}].count
execute unless score @s pb.cur = @s pb.l.gcarrot run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.gcarrot = @s pb.cur

# poppy
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:poppy"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:poppy"}].count
execute unless score @s pb.cur = @s pb.l.poppy run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.poppy = @s pb.cur

# cod
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:cod"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:cod"}].count
execute unless score @s pb.cur = @s pb.l.cod run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.cod = @s pb.cur

# salmon
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:salmon"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:salmon"}].count
execute unless score @s pb.cur = @s pb.l.salmon run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.salmon = @s pb.cur

# raw_copper
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_copper"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_copper"}].count
execute unless score @s pb.cur = @s pb.l.rawcopper run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.rawcopper = @s pb.cur

# copper_ingot
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:copper_ingot"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:copper_ingot"}].count
execute unless score @s pb.cur = @s pb.l.copper run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.copper = @s pb.cur

# raw_iron
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_iron"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_iron"}].count
execute unless score @s pb.cur = @s pb.l.rawiron run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.rawiron = @s pb.cur

# iron_ingot
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:iron_ingot"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:iron_ingot"}].count
execute unless score @s pb.cur = @s pb.l.iron run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.iron = @s pb.cur

# raw_gold
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_gold"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:raw_gold"}].count
execute unless score @s pb.cur = @s pb.l.rawgold run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.rawgold = @s pb.cur

# gold_ingot
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:gold_ingot"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:gold_ingot"}].count
execute unless score @s pb.cur = @s pb.l.gold run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.gold = @s pb.cur

# diamond
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:diamond"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:diamond"}].count
execute unless score @s pb.cur = @s pb.l.diamond run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.diamond = @s pb.cur

# netherite_ingot
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:netherite_ingot"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:netherite_ingot"}].count
execute unless score @s pb.cur = @s pb.l.netherite run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.netherite = @s pb.cur

# string
scoreboard players set @s pb.cur 0
execute if data entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:string"}] run execute store result score @s pb.cur run data get entity @s Inventory[{id:"minecraft:bundle"}].components."minecraft:bundle_contents"[{id:"minecraft:string"}].count
execute unless score @s pb.cur = @s pb.l.string run scoreboard players set @s pb.dirty 1
scoreboard players operation @s pb.l.string = @s pb.cur

# Apply only if something changed — clear first, then reapply current contents
execute if score @s pb.dirty matches 1 run function power_bundle:clear_silent
execute if score @s pb.dirty matches 1 run function power_bundle:apply_silent
