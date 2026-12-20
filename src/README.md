# Decompiler modules

Edit the `.luau` files here in the order defined by `modules.txt`. The header and footer share the main chunk; each module is a nested function, not a standalone `require` target. See [module rules](../docs/MODULES.md).

From the repository root, run `python build.py` and commit the regenerated `builds/LuauDecompiler_v17_wip.luau` with the source changes. Never hand-edit the bundle.
