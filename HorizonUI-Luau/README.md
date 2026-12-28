# HorizonUI-Luau

A lightweight, strictly-typed (`--!strict`) open-source Luau UI library for Roblox developers building modern action-adventure and anime-inspired experiences.

## Features
- **Clean Dark Modern Panels:** Zero heavy borders or legacy `NineSlice` clutter; uses crisp rounded corners (`UICorner`) and subtle `UIStroke` highlights.
- **Mobile Jump-Button Safe Zone:** Automatically positions radial action buttons away from Roblox's bottom-right mobile jump button (`140x140px` safe zone).
- **Zero-Setup 3D `ViewportFrame` Previews:** Clones any `Model` or `BasePart`, auto-frames the camera using its bounding box, and smoothly rotates the object.
- **Typewriter Dialogue Helper:** Non-blocking character-by-character text reveal for NPC dialogue boxes.
- **Smooth Modal Transitions:** `UIScale` + `TweenService` pop-in/out animations.

## Installation
1. Copy `src/HorizonUI.luau` into `ReplicatedStorage` as a `ModuleScript` named `HorizonUI`.
2. Require it from any `LocalScript` (see `examples/ExemploHUD.client.luau`).

## Quick Example
```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HorizonUI = require(ReplicatedStorage:WaitForChild("HorizonUI"))

local panel = HorizonUI.CreatePanel({
    Name = "MainCard",
    Size = UDim2.fromOffset(420, 260),
    Position = UDim2.fromScale(0.5, 0.5),
    Parent = playerGui,
})

HorizonUI.ToggleModal(panel, true)
```

## License
Distributed under the MIT License. See `LICENSE` for more information.
