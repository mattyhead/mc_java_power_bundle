# power_bundle - Apply Scalable (macro function)
# Called with storage power_bundle:call containing {id:"<effect_id>", amp:<int>}
# Applies the named effect at the given amplifier with infinite duration.
$effect give @s minecraft:$(id) 999999 $(amp) true
