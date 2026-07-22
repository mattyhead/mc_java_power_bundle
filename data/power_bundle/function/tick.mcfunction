# power_bundle - Tick
# Runs every tick. Throttled to every 100 ticks (5 seconds).
# Calls check_changes for all players, which handles:
#   - undyed bundle present: reads contents, applies if changed
#   - dyed bundle: resets snapshots and clears effects
#   - no bundle: clears effects via snapshot mismatch

scoreboard players add #pb.timer power_bundle 1
execute if score #pb.timer power_bundle matches 100 run execute as @a run function power_bundle:check_changes
execute if score #pb.timer power_bundle matches 100.. run scoreboard players set #pb.timer power_bundle 0
