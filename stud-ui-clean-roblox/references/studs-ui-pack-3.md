# Studs UI Pack 3: reference frames

The primary frame reference is [Studs-UI-Pack-3.rbxl](../assets/reference/Studs-UI-Pack-3.rbxl), provided by the user. Open it as a separate place in Studio to inspect the original interface. Its source UI is at `StarterGui.GameUI`; `Main` contains windows and `HUD` contains navigation and status elements. The place also supplies [button and modal feedback](pack3-feedback.md) through `StarterPlayer.StarterPlayerScripts.Animations` and `SoundService.SFX`.

Choose the closest frame by interaction and inspect its rendered appearance, hierarchy and constraints. Use the matching example to clone the relevant UI instances. Bind the clone to the target project's content and controller. Replace inherited icons with 256 px Gvesster icons from [icon-catalog.md](icon-catalog.md). Keep decorative textures when authorized and usable by the target experience. Existing project-specific content and explicit user instructions take precedence.

## Windows (`StarterGui.GameUI.Main`)

| Frame | Reference |
|---|---|
| `Store` | Store with scrollable offers |
| `Backpack` | Searchable collection, with bottom actions |
| `Inventory` | Bottom hotbar |
| `Daily` | Seven daily reward panels |
| `Rewards` | Special rewards and requirements |
| `Rebirth` | Rebirth panel |
| `Upgrades` | Upgrade comparison and controls |
| `Teleport`, `Teleport2` | Two destination-list designs |
| `Settings` | Scrollable settings controls |
| `Offline` | Compact modal with a single primary action and supporting content |
| `Trails` | Trail shop |
| `Trade` | Trade panel with two actions |
| `StarterPack` | Starter offer |
| `SystemMessage` | Incoming notification row with a sender avatar and message |

Most modal frames are hidden in the source. Inspect one at a time by temporarily setting its `Visible` property, then restore it. Window hierarchies commonly use `Header`, `Main`, `OuterStroke` and `UIAspectRatioConstraint`; `Backpack`, `Inventory` and `Trade` also have separate action areas.

## Assemble a screen from existing parts

1. Choose a window with the right interaction. Start with `Offline` for a compact form with a single primary action, `Settings` for a form with multiple rows, or `Trade` for paired actions. Find the nearest Pack 3 control for each new part, such as `Backpack.Main.Search` for a text field.
2. Clone the authorized window and controls, including their full visual subtrees. Preserve the content regions, relative placement and ordering from the donor. Adapt the layout where the new interaction or smaller viewport needs it. Keep the header, translucent body, close control and outer strokes. Preserve each button's outer edge, beveled face, studs, gradient and nested outlined labels together. Keep the donor's corner geometry, fill, transparency, gradient stops and rotation unless the user requests a change. Update both text layers when changing a layered label.
3. Inspect the finished clone. A replacement fill, corner, card layout or border after cloning can erase the donor's visible style. Compare the rendered result and the native donor at the same viewport size, including the silhouette, section arrangement, inner and outer strokes, and the default and selected states. If cloning is unavailable, inspect donor properties and reproduce the corresponding layers with authorized assets. Report missing references or renders.

The [admin announcement composer](../examples/pack3/AdminAnnouncement.luau) combines the `Offline` window and its `Main.Buttons.Claim` action with the `Backpack.Main.Search` field. Use it to compose a message. Use `SystemMessage` to present an incoming message.

For a selection-and-result interaction, inspect `Trade` for its split inventory layout and footer and `Upgrades.Main.Character` for a before-to-after comparison. Smaller cards can use the native `Trade` card's paired strokes. Choose the corner geometry according to the donor and visual requirements of each screen.

## Surface and text roles

Paths below start at `StarterGui.GameUI.Main`. Match the visual treatment at the surface or label level as you adapt a window.

| Role | Native example and treatment |
|---|---|
| Header face | `Upgrades.Header.Container.Texture.Studs` uses decorative texture `rbxassetid://113575816791250`. Keep the texture inside the header face with its gradient and bevel. |
| Action face | `Upgrades.Main.Buttons.Trophies.Container.Texture.Studs` uses `rbxassetid://76107695230391`. Use the chosen action donor's asset, face, gradient and bevel together. |
| Plain content well or slot | `Upgrades.Main.Character.From.Image`, `Settings.Main.Scrolling.Template` and `Backpack.Main.Scrolling.Template` use plain translucent dark surfaces with paired edges. Preserve the flat fill on the well or slot itself. A control inside it can retain its own native texture. |
| Section heading or item title | `Trade.Main.Container.Me.Inside.Text` and `Backpack.Main.Scrolling.Template.Title` use layered outlined text. Preserve the font, face, depth and strokes together. |
| Description, requirement, stat or tier | Inspect `Teleport2.Main.Scrolling.Template.Desc`, `Rewards.Main.Item.Desc`, `Rewards.Main.Req.Template.Text`, `Upgrades.Main.Character.From.Mult` or `Backpack.Main.Scrolling.Template.Rarity` for the matching role. Carry over font weight, glyph strokes and layered text where present. `Rebirth.Main.Container.Currency.BarFrame.Value` is a native single-outline progress value. |

Check each decorative image's own donor path and face. Some content components, such as `Rewards.Main.Req.Template`, have their own texture. Preserve it when adapting that component. For a custom shape with requested studs, reuse the original decorative image and clip it to the requested face. Keep stud tiles at the donor's visible motif proportions as the face changes size. Keep neighboring labels in separate regions with room for their outlines and longest expected content.

## Palette, accent and font choices

Start from the selected donor's fill, bevel and gradient keypoints, including their transparency and rotation. When adapting the palette, use related hues across related faces and lighter and darker tones for readable gradients. `Offline.Header.Container.UIGradient` runs from `#FFEA00` to `#FF6A00`, for example. Give contrasting colors a distinct role. The same window uses a lime Claim face and a pink-to-red Close face. Preserve authorized native multicolor gradients when their role fits, such as the featured last card at `Daily.Main.7` or the reward face at `Rewards.Main.Item.Main`.

When changing a header icon, compare its dominant hue with the inherited gradient. Usually choose a Pack 3 gradient in the same color family. Use a different family when a native reference and the rendered result show that it improves icon legibility or visual hierarchy. Review the opener in the same pass. When both surfaces use the same icon and identify the same window, default to sharing the gradient colors too. `StarterGui.GameUI.HUD.Left.Store` and `StarterGui.GameUI.Main.Store.Header.Container` use this pairing. Keep their respective native geometry, bevels and studs, and follow any pairing the user specifies.

Distribute vivid native colors across the layout. Use the reference to judge how much area the bright faces occupy and where they draw the eye. Give relevant section headings, active selections, notable states and primary actions enough color to stand out in the body as well as the header. `Daily.Main.1` uses a blue gradient across a labeled group, `Rewards.Main.Item.Rarity.InnerText` highlights a status label in gold and orange, and `Rebirth.Main.Container.Currency.BarFrame.Bar` uses a vivid inset fill for progress. Match the accent to the section, status or value being emphasized. Preserve the donor's plain reading surfaces and keep text and borders legible over brighter faces.

For colored button states and label bands, adapt a complete matching face. Keep its gradient, opacity, inner bevel, gloss and any original stud texture together. The amber and gray `Daily.Main.1.Claim.Container` and `Daily.Main.3.Claim.Container` faces retain the same native studs and inner bevel across their color treatments. Match each idle or selected state to its intended donor. Keep plain reading surfaces on their plain fill. Fit the original motif to short faces with clearance for the label, bevel and neighboring content.

When recoloring a face, inspect both the fill and its separately tinted layers. Trace the inner `UIStroke` and its own `UIGradient`, the depth lip, glow, shine and texture tint wherever present. `Offline.Main.Buttons.Claim.Container.InnerStroke.UIGradient` has its own white-to-yellow stops under a yellow-to-lime face. Coordinate the tinted layers with the new palette and retain intentionally neutral highlights and dark outlines. Review the rendered result in idle, hover and selected states where the control has them.

Choose typography by the label's role and copy its full native treatment. `Offline.Header.Container.Text` uses layered GothamSSm Heavy at weight 900 for a modal title. `Daily.Main.1.Day` uses GothamSSm ExtraBold at weight 800 and a single outline for a compact heading. `Teleport2.Main.Scrolling.Template.Desc` uses GothamSSm Bold at weight 700, outlined face and depth, and wrapping for longer body text. Keep the donor's font family, weight, scaling, line wrapping and glyph-layer structure where they suit the new label. Check the longest text at both desktop and phone sizes.

## HUD (`StarterGui.GameUI.HUD`)

`Left` is the six-button navigation grid; `Right` contains the starter offer and speed/wins controls; `BottomLeft` holds currencies, friends and rebirth statistics; `BottomRight` holds boost indicators. `Daily` is the reward shortcut and `Particles` holds floating gain templates. `TopV1`, `TopV2` and `TopV3` are alternate top displays, initially hidden. Choose one where appropriate instead of showing all three simultaneously.

The [Pack 3 examples](../examples/pack3/USAGE.md) clone these frame hierarchies and replace their source icons with Gvesster variants.
