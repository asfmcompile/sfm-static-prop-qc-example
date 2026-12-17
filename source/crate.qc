// Minimal QC for a static prop: compiled and tested on this PC
$modelname "asfmcompile/crate.mdl"
$body "body" "crate_ref.smd"
$cdmaterials "models/asfmcompile/"
$surfaceprop "wood"
$staticprop
$sequence "idle" "crate_idle.smd"
$collisionmodel "crate_ref.smd"
{
	$mass 20
}
