# Pack 3 examples

The included [Studio place](../../assets/reference/Studs-UI-Pack-3.rbxl) supplies the templates for the examples. Open it separately and copy `StarterGui.GameUI` into `ReplicatedStorage` of a test place. Install `src/CheckUIIcons.luau` as `ReplicatedStorage.CheckUIIcons` and the builder files as ModuleScripts under `ReplicatedStorage.pack3`. Run the example from a LocalScript in `StarterPlayerScripts`. The cloned interface stays mounted when the character respawns.

```lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local examples = ReplicatedStorage:WaitForChild("pack3")
local source = ReplicatedStorage:WaitForChild("GameUI")
local Icons = require(ReplicatedStorage:WaitForChild("CheckUIIcons"))
local Screen = Instance.new("ScreenGui")
Screen.Name = "ExampleUI"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = source.IgnoreGuiInset
Screen.ScreenInsets = source.ScreenInsets
Screen.ZIndexBehavior = source.ZIndexBehavior

local store = require(examples.Main_Store)(source, Screen, Icons)
Screen.Parent = playerGui
```

The individual window and HUD examples take `(sourceGameUI, parent, Icons)` and return a clone. Use the HUD sections you need and choose at most one top bar. Cloning removes source scripts and replaces known original icons on the root and descendants, including ImageButton states. It retains Gvesster icons, the six bundled decorative textures, and Roblox `Avatar`, `AvatarBust` and `AvatarHeadShot` thumbnails. It clears sample avatar images. It warns when it removes an unclassified image, discards object-backed `ImageContent` such as an `EditableImage`, or cannot find a Gvesster replacement. Review warnings and add approved decorative images to the target UI after cloning if needed.

`NavigationController` takes a cloned `Left` HUD and a table of cloned panels keyed by button name. Matching buttons and standard Close buttons support pointer and gamepad navigation. Pressing an opener for the currently visible panel closes it. Several opener names may point to the same panel. The returned cleanup function disconnects handlers and restores the button properties changed by the controller. Binding the same HUD again closes the previous panels and replaces the previous controller. The previous cleanup function is safe to call after the replacement. Connect the mock values and game actions to the target game's controller and server results. Verify layout and asset loading on the target devices.

Use [Pack 3 motion and sounds](../../references/pack3-feedback.md) to bind native button feedback and modal transitions to the project controller.

## Admin announcement composer

[AdminAnnouncement](AdminAnnouncement.luau) builds a new screen from native Pack 3 parts. It uses the `Offline` window and Claim action, the `Backpack` search field styling, the Gvesster `UI/Message Box/Message Box Outline` icon and the reference's layered text X for Close. Use this pattern when a requested screen needs parts from several templates.

With the variables from the setup above, replace the store example and the line that mounts `Screen` with this snippet. The builder returns an unparented `Frame`.

```lua
local panel = require(examples.AdminAnnouncement)(source, Icons)
panel.Parent = Screen
panel.Visible = true
Screen.Parent = playerGui

local close = panel.Header.Container.Close
local content = panel.Main.Body.Content
local message = content.Message
local fieldLabel = content.FieldLabel
local count = content.Count
local status = content.Status
local send = content.Send
```

Bind these controls to the target project's existing controller. The builder creates the view and leaves Send disabled. Set `send.Interactable` when the controller can accept a message, update the count as input changes, and use the server result to update the status. Connect Close to the project's normal modal dismissal. If you rename the action, set the text on both `send.Container.Text` and `send.Container.Text.InnerText`. Check the rendered panel against `Main.Offline` and the `Main.Backpack.Main.Search` field using the [verification checklist](../../references/checklist.md).

