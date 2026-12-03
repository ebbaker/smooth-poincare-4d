# Reflected double cobordisms and marked restoration in dimension five

Research draft for Edward B. Baker III, 3 December 2026. [Editable LaTeX manuscript](double_cobordisms_and_reflections.tex)

- §§1–2 give the whole-trace equivalence, fixed-boundary disk lemma and boundary Morse meridian proof. [Equivariant annulus](../notes/E21_EQUIVARIANT_ANNULUS.md) · [Restricted maxima](../notes/E17_NATIVE_COCORE_MAXIMA.md)
- §§3–4 treat the filled bands, the conditional framed genus-two gluing, the fundamental-group repair and the first physical inverse. [Terminal framed pair](../notes/E60_TERMINAL_FRAMED_PAIR.md) · [Returning bands](../notes/E70_SELF_BANDS_AND_THE_TERMINAL_GROUP.md) · [Clean comparison](../notes/E97_SLICING_THE_COMPARISON_BODY.md)
- §5 follows the actual restored frontier and its peripheral obstructions. [Belt exteriors](../notes/E107_THE_REPAIRED_BELT_ON_THE_ATTAINED_EXIT.md) · [Angular spheres](../notes/E119_BOUNDARY_DISKS_AND_THE_ANGULAR_SPHERES.md) · [Joined sphere](../notes/E123_THE_JOINED_ROW_ONE_SPHERE.md)

The [source record](../references/README.md) identifies the primary passages. The [sole register](../research-progress/REGISTER.md#the-actual-belt-exteriors-at-r46) gives status through R46. The [current continuation](../continuation-notes/RESUME_AFTER_THE_ANGULAR_SPHERE_OBSTRUCTION_20261202.md) gives the remaining geometric conditions.

To build using `latexmk`, run from this directory.

```sh
build_dir=$(mktemp -d)
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$build_dir" double_cobordisms_and_reflections.tex
```
