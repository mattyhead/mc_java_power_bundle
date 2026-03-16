# power_bundle - Reset Snapshots
# Resets all per-player snapshots to -1 so that picking up a bundle always triggers apply.
# Also clears all composed effects since the bundle is gone.
function power_bundle:clear_silent
scoreboard players set @s pb.l.torch -1
scoreboard players set @s pb.l.puffer -1
scoreboard players set @s pb.l.magma -1
scoreboard players set @s pb.l.glass -1
scoreboard players set @s pb.l.feather -1
scoreboard players set @s pb.l.nautilus -1
scoreboard players set @s pb.l.seapickle -1
scoreboard players set @s pb.l.tropfish -1
scoreboard players set @s pb.l.gcarrot -1
scoreboard players set @s pb.l.poppy -1
scoreboard players set @s pb.l.cod -1
scoreboard players set @s pb.l.salmon -1
scoreboard players set @s pb.l.rawcopper -1
scoreboard players set @s pb.l.copper -1
scoreboard players set @s pb.l.rawiron -1
scoreboard players set @s pb.l.iron -1
scoreboard players set @s pb.l.rawgold -1
scoreboard players set @s pb.l.gold -1
scoreboard players set @s pb.l.diamond -1
scoreboard players set @s pb.l.netherite -1
scoreboard players set @s pb.l.string -1
