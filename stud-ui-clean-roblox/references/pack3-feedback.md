# Pack 3 motion and sounds

The bundled place implements button feedback in `StarterPlayer.StarterPlayerScripts.Animations`, modal travel in its `OpenManager` child, and sound playback in `ClientSoundsManager` using `SoundService.SFX`. The reusable [Pack3Feedback](../src/Pack3Feedback.luau) module applies the relevant feedback to the interface being built. Reuse the target project's equivalent bindings if those controls already have them.

| Interaction | Pack 3 reference behavior |
| --- | --- |
| Mouse hover | Scale to 1.05 over 0.125 seconds, Quad Out, and play `Hover`. |
| Press | Scale to 0.95 over 0.10 seconds, Quad Out, and play `Click`. |
| Release and pointer exit | Restore the hover scale while the pointer is over the control. Return to 1 over 0.10 seconds on exit, or on release when there is no hover. |
| Open modal | Slide from below the screen to the panel's resting position over 0.35 seconds, Quad Out. |
| Close modal | Slide below the screen over 0.30 seconds, Quad Out, and hide it on completion. |

| Cue | Pack 3 asset ID | Sound volume | Usage |
| --- | --- | --- | --- |
| `Hover` | `10066942189` | 0.25 | Pointer enters an enabled control |
| `Click` | `5852470908` | 0.50 | Press feedback |
| `Success` | `3450794184` | 0.30 | A confirmed action |
| `Error` | `550209561` | 0.50 | A refused or failed action |

All four source sounds use a playback speed of 1 and belong to the source's 0.5-volume sound group. The opening and closing controls use the same button sounds as other controls. Construct the module with `Pack3Feedback.new(screen, sfxGroup)` to use a project-specific `SoundGroup`. With only the screen argument, it uses the existing `SoundService.SFX` group when available. Without a group, it applies the source's 0.5 multiplier to each cue.

Create one feedback instance for the screen. Use `BindButton(button, visualTarget)` for each control. The visual target is optional and lets a card with a fixed layout animate a centered face. Use the target controller's open and close paths to call `SetOpen(panel, visible, onComplete, animate)`. The callback is optional and runs after the active transition finishes. Animation is enabled by default. Play `Success` or `Error` after receiving the actual outcome. Call `Destroy()` when unmounting the view. Keep the motion attached to this view and the existing controller in charge of actions.

Apply responsive position changes while the panel is at rest. The next transition uses the updated resting position. Nested panels travel below the screen, using the source's Y scale of 1.5 where it clears the viewport. If the screen grows during a close, the panel continues below the new viewport edge before hiding. Destroying a panel releases its transition and callback.

In Studio Play, verify that enabled controls animate and play the right cues, that release restores the correct scale, and that rapid open and close returns the modal to the correct position and visibility. Check asset loading, the project's effects volume, and result sounds. Report any cue whose asset or playback could not be verified.
