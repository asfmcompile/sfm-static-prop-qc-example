# SFM static prop QC example (wooden crate)

A tiny, working Source Filmmaker static prop: the source files, the QC that compiles them, and the compiled result. Use it to check your own compile setup or as a starting template for your first prop.

**Tested on 6 Dec 2026** with SFM's bundled `studiomdl.exe`, then opened in HLMV, the SFM Model Browser and a scene. Recompiled from this exact `source/` folder on 17 Dec 2026.

![Crate loaded in an SFM scene](preview/09-sfm-crate-in-scene.png)

## What is inside

| Folder | Files |
|---|---|
| `source/` | `crate.qc`, `crate_ref.smd` (box mesh), `crate_idle.smd` (one-frame idle), `compile.bat`, `materialsrc/.../crate.tga` |
| `usermod/` | compiled `crate.mdl` (+ `.vvd`, `.dx90.vtx`, `.phy`) and `crate.vmt` + `crate.vtf` |
| `preview/` | HLMV, Model Browser and in-scene screenshots |

Everything is also in one download: [`sfm-static-prop-qc-example-cc0.zip`](sfm-static-prop-qc-example-cc0.zip).

## The QC

```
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
```

`$cdmaterials` must match the folder the VMT sits in under `materials/`, otherwise the model loads purple and black.

## Install the compiled model

Copy the contents of `usermod/` into `...\SourceFilmmaker\game\usermod\`, then open the Model Browser in SFM and look for `asfmcompile/crate.mdl`.

## Compile it yourself

1. Copy `source/` anywhere.
2. Check the SFM path at the top of `compile.bat`, then run it.
3. The model files are written to `usermod\models\asfmcompile\`.
4. Convert `crate.tga` to `crate.vtf` (VTFEdit or vtex) in `usermod\materials\models\asfmcompile\` and put `crate.vmt` next to it.

## Further reading

- [QC file tutorial: every line explained](https://asfmcompile.com/qc-file-tutorial/)
- [studiomdl guide: compiling from the command line](https://asfmcompile.com/studiomdl-guide/)
- [Fixing purple and black missing textures](https://asfmcompile.com/sfm-missing-textures-fix/)

## License

[CC0 1.0](LICENSE): public domain, no credit needed. Made by [SFM Compile](https://asfmcompile.com/).
