# power_bundle - Tick
# Runs every tick. Throttled to once per second (20 ticks).
# Players holding an undyed bundle: check for changes, apply only if changed.
# Players NOT holding a bundle (or holding a dyed one): reset snapshots so
# re-equipping always triggers a fresh apply.

scoreboard players add #pb.timer power_bundle 1
execute if score #pb.timer power_bundle matches 100 run execute as @a if data entity @s Inventory[{id:"minecraft:bundle"}] run function power_bundle:check_changes
execute if score #pb.timer power_bundle matches 100 run execute as @a unless data entity @s Inventory[{id:"minecraft:bundle"}] run function power_bundle:reset_snapshots
execute if score #pb.timer power_bundle matches 100 run execute as @a if data entity @s Inventory[{id:"minecraft:bundle",components:{"minecraft:dyed_color":{}}}] run function power_bundle:reset_snapshots
execute if score #pb.timer power_bundle matches 100.. run scoreboard players set #pb.timer power_bundle 0
