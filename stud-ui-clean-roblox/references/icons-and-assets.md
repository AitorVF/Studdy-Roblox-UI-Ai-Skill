# Icons and image assets

The bundled [icon catalog](icon-catalog.md) lists 1104 Gvesster Icon Pack v9 images at 256 px and their Roblox asset IDs. Search for the requested subject and variant, then pass its exact path to `Icons.Get`:

```lua
local Icons = require(game.ReplicatedStorage.CheckUIIcons)
local image = Icons.Get("Main/Egg/Egg Outline")
local matches = Icons.Search("egg") -- array of {Path, AssetId}
```

The registry uses exact paths; missing paths return an empty string and warn. It also accepts three components with underscores in place of spaces. `Icons.Search` returns candidates. Open the artwork or preview it in Studio and check that the silhouette, color and variant convey the actual subject beside its label. Use outline variants for chunky sticker-like icons. Icon files and usage are subject to the included Gvesster license; the pack prohibits use in client commissions without the additional license.

Choose the icon from its role and bound data, including any requested symbol, currency and true gameplay tier. Catalog labels such as `v2` identify alternate artwork. Choose a different tier variant when the project defines that distinction. For example, a shoe symbol can use `Clothing/Shoe/Shoe Blue Outline` and a four-leaf clover can use `Main/Luck/Green Luck Outline`. For a project that calls for green, gold and purple cash, the corresponding paths are `Currency/Cash/Green Cash Outline`, `Currency/Cash/Golden Cash Outline` and `Currency/Cash/Purple Cash Outline`.

Place button icons as rotated stickers (about -8°), headers at about -10°, and use `ScaleType.Fit`. For missing subjects, leave the icon empty and tell the user; do not silently use icons from another library.

The Pack 3 source includes decorative textures separate from the Gvesster icons; verify their availability and authorization in the target experience.

Inspect all ImageLabels and ImageButtons in created or changed frames, including descendants and button state images. Recheck retained Gvesster icons when repurposing a donor. Verify each rendered asset loads and its ID matches the exact catalog entry chosen for the ability, item, currency, tier or state it represents. Decorative textures and dynamic player avatars are separate. If inspection is unavailable, report the unverified check.
