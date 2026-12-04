---
name: stud-ui-clean-roblox
description: Build, restyle, or fix Roblox simulator interfaces in the chunky Stud UI style using the bundled Pack 3 frames and interaction feedback. Use for HUDs, shops, inventory, hotbars, collection grids, fusion and upgrade panels, reward menus, and buttons when the user requests this style or wants to match an existing Stud UI.
license: MIT
---

# Stud UI Clean Roblox

Use the kit for beveled, stud-textured buttons, heavy outlined labels, translucent windows, angled sticker icons, and dark item slots. The primary visual and structural reference is [Studs UI Pack 3](references/studs-ui-pack-3.md), including the user-provided Studio place. Design a layout for the user's game and use its own content and authorized assets. Match a reference screen exactly only when the user owns the design or has permission to reproduce it.

Keep skill references limited to source material supplied or explicitly selected by the user.

## Build or integrate

1. Inspect the target interface and controller. Reuse project paths, data bindings and server-confirmed actions.
2. Open the bundled reference in Studio and choose the [Pack 3 frame](references/studs-ui-pack-3.md) that matches the interaction. Adapt its matching example. Preserve native layout, fills, bevels, outlines and each label's font treatment. Plan a vivid palette across the header and relevant controls, states and sections inside the frame. Keep plain content wells plain and reuse the whole native face for colored selections and label bands, including its original studs where present. When recoloring, review every separately tinted layer, including the inner bevel and its gradient. When changing a header icon, review its gradient and the opener together. Follow [the native palette and typography guidance](references/studs-ui-pack-3.md#palette-accent-and-font-choices) and [example usage](examples/pack3/USAGE.md).
3. Use only 256 px Gvesster icons from the [icon catalog](references/icon-catalog.md). For each icon, identify the ability, object, currency or state it represents and any requested variant or tier. Look up that exact path, including for icons inherited from a clone. Preview the mounted icon beside its label and across its states. If no suitable Gvesster icon exists, leave it empty and tell the user. Handle decorative textures and dynamic avatars separately.
4. Adapt layout and inputs for the target devices. Wire game actions and values to the existing controller and real server results. Apply the [Pack 3 motion and sounds](references/pack3-feedback.md) to buttons and modal transitions, reusing equivalent project bindings when present. Keep the game visible at its normal brightness when the window opens, stays open and closes. Use no dimming overlay or dark backdrop behind the window. Keep the Pack 3 fill within the window itself.
5. Compare the rendered native and adapted screens side by side in Studio. Check the arrangement, corners, fills, inner bevel, outer outline and the X's proportions within the header. Verify texture placement and scale, native primary and secondary text treatment, and distinct label bounds at desktop and phone widths. Run the [verification checklist](references/checklist.md) in Play to exercise motion, audio, icons and controls. Report the checks you could not perform.

## Pack 3 examples

The examples clone native frames and controls from the bundled Studio place, replace known original icon IDs with Gvesster icons, and warn when they clear an unclassified image. Inspect each created or changed frame even when using an example. For mounting the UI and attaching navigation, see [example usage](examples/pack3/USAGE.md).

**Windows and panels**

- [Starter offer](examples/pack3/Main_StarterPack.luau)
- [Incoming system message](examples/pack3/Main_SystemMessage.luau)
- [Admin announcement composer](examples/pack3/AdminAnnouncement.luau)
- [Inventory hotbar](examples/pack3/Main_Inventory.luau)
- [Special rewards](examples/pack3/Main_Rewards.luau)
- [Daily rewards](examples/pack3/Main_Daily.luau)
- [Rebirth](examples/pack3/Main_Rebirth.luau)
- [Backpack](examples/pack3/Main_Backpack.luau)
- [Upgrades](examples/pack3/Main_Upgrades.luau)
- [Teleport alternate](examples/pack3/Main_Teleport2.luau)
- [Settings](examples/pack3/Main_Settings.luau)
- [Offline rewards](examples/pack3/Main_Offline.luau)
- [Teleport](examples/pack3/Main_Teleport.luau)
- [Store](examples/pack3/Main_Store.luau)
- [Trails shop](examples/pack3/Main_Trails.luau)
- [Trade](examples/pack3/Main_Trade.luau)

**HUD**

- [Top HUD version 1](examples/pack3/HUD_TopV1.luau)
- [Left navigation](examples/pack3/HUD_Left.luau)
- [Right HUD](examples/pack3/HUD_Right.luau)
- [Boost indicators](examples/pack3/HUD_BottomRight.luau)
- [Floating gains](examples/pack3/HUD_Particles.luau)
- [Top HUD version 2](examples/pack3/HUD_TopV2.luau)
- [Top HUD version 3](examples/pack3/HUD_TopV3.luau)
- [Currency and stats](examples/pack3/HUD_BottomLeft.luau)
- [Daily shortcut](examples/pack3/HUD_Daily.luau)

- [Basic navigation controller](examples/pack3/NavigationController.luau)

## References

- [Pack 3 frames](references/studs-ui-pack-3.md) for frame and HUD structure.
- [Pack 3 motion and sounds](references/pack3-feedback.md) for interactive feedback and Play testing.
- [Icons and assets](references/icons-and-assets.md) and the [Gvesster icon catalog](references/icon-catalog.md) for icon selection and availability.
