# power_bundle - Load
# Creates all scoreboard objectives used for state tracking.
scoreboard objectives add power_bundle dummy
scoreboard players set #pb.timer power_bundle 0
# Per-player state
scoreboard objectives add pb.cur dummy
scoreboard objectives add pb.dirty dummy
# Per-player snapshots (last known item count per mapped item)
scoreboard objectives add pb.l.torch dummy
scoreboard objectives add pb.l.puffer dummy
scoreboard objectives add pb.l.magma dummy
scoreboard objectives add pb.l.glass dummy
scoreboard objectives add pb.l.feather dummy
scoreboard objectives add pb.l.nautilus dummy
scoreboard objectives add pb.l.seapickle dummy
scoreboard objectives add pb.l.tropfish dummy
scoreboard objectives add pb.l.gcarrot dummy
scoreboard objectives add pb.l.poppy dummy
scoreboard objectives add pb.l.cod dummy
scoreboard objectives add pb.l.salmon dummy
scoreboard objectives add pb.l.rawcopper dummy
scoreboard objectives add pb.l.copper dummy
scoreboard objectives add pb.l.rawiron dummy
scoreboard objectives add pb.l.iron dummy
scoreboard objectives add pb.l.rawgold dummy
scoreboard objectives add pb.l.gold dummy
scoreboard objectives add pb.l.diamond dummy
scoreboard objectives add pb.l.netherite dummy
scoreboard objectives add pb.l.string dummy
