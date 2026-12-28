# HorizonUI-Luau

![Luau](https://shields.io)
![License](https://shields.io)
![Platform](https://shields.io)

A lightweight, strictly-typed (`--!strict`) open-source Luau UI library designed for Roblox developers building modern action-adventure, RPG, and anime-inspired experiences.

---

## ✨ Key Features

- **Clean Dark Modern Panels (`CreatePanel`):** Eliminates legacy `NineSlice` clutter and heavy borders in favor of sleek dark surfaces (`RGB(14, 16, 24)`), crisp `UICorner` radii, and subtle `UIStroke` highlights.
- **Mobile Jump-Button Safe Zone (`ApplyMobileSafePosition`):** Automatically arranges radial action buttons on the right side of the screen while keeping a `140x140px` safe zone clear in the bottom-right corner so Roblox's native mobile jump button is never obstructed.
- **Zero-Setup 3D `ViewportFrame` Previews (`Create3DPreview`):** Clones any `Model` or `BasePart`, calculates its bounding box to auto-frame a dedicated `Camera`, and smoothly rotates the object for shops, inventories, and NPC dialogue portraits.
- **Non-Blocking Typewriter Dialogue (`TypewriteText`):** Smooth character-by-character text reveal for NPC dialogue boxes with automatic cleanup when the UI closes.
- **Smooth Modal Transitions (`ToggleModal`):** Hardware-accelerated `UIScale` and `TweenService` pop-in/out animations for menus and popups.

---

## 📦 Installation

### Method 1: Manual (Roblox Studio)
1. Download `src/HorizonUI.luau` from this repository.
2. Inside **Roblox Studio**, create a `ModuleScript` inside `ReplicatedStorage` named `HorizonUI`.
3. Paste the contents of `HorizonUI.luau` into the module.

### Method 2: Rojo / File Sync
Place `src/HorizonUI.luau` into your project's `ReplicatedStorage` source folder and sync via Rojo.

---

## 🚀 Quick Start

```lua
--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HorizonUI = require(ReplicatedStorage:WaitForChild("HorizonUI"))

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HorizonHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- 1. Create a clean dark modern dialogue card
local dialoguePanel = HorizonUI.CreatePanel({
	Name = "DialogueBox",
	Size = UDim2.fromOffset(520, 150),
	Position = UDim2.new(0.5, 0, 0.85, 0),
	AccentColor = Color3.fromRGB(212, 175, 55),
	Parent = screenGui,
})

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, -32, 1, -24)
textLabel.Position = UDim2.fromOffset(16, 12)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = Color3.fromRGB(240, 244, 255)
textLabel.TextWrapped = true
textLabel.TextXAlignment = Enum.TextXAlignment.Left
textLabel.TextYAlignment = Enum.TextYAlignment.Top
textLabel.Font = Enum.Font.GothamMedium
textLabel.TextSize = 16
textLabel.Parent = dialoguePanel

-- 2. Animate modal opening and stream dialogue text
HorizonUI.ToggleModal(dialoguePanel, true)
HorizonUI.TypewriteText(textLabel, "Welcome aboard! Ready to chart the open seas and test your skills?", 50)
```

---

## 📖 API Reference

| Function | Parameters | Description |
| :--- | :--- | :--- |
| `HorizonUI.CreatePanel(config)` | `PanelConfig` (`Name`, `Size`, `Position`, `AnchorPoint`, `CornerRadius`, `AccentColor`, `Parent`) | Creates a flat dark modern `Frame` with `UICorner` and `UIStroke`. |
| `HorizonUI.ApplyMobileSafePosition(button, slotIndex)` | `button: GuiObject`, `slotIndex: number` | Places action buttons in an ergonomic arc outside the `140x140px` mobile jump safe zone. |
| `HorizonUI.Create3DPreview(parent, targetModel, rotateSpeed?)` | `parent: Instance`, `targetModel: Instance`, `rotateSpeed: number?` | Creates an auto-framed rotating 3D `ViewportFrame` preview and returns `(ViewportFrame, RBXScriptConnection)`. |
| `HorizonUI.TypewriteText(label, fullText, charsPerSecond?)` | `label: TextLabel`, `fullText: string`, `charsPerSecond: number?` | Reveals `fullText` progressively inside `label`. |
| `HorizonUI.ToggleModal(modal, isOpen)` | `modal: GuiObject`, `isOpen: boolean` | Smoothly animates modal visibility using `UIScale` and `TweenService`. |

---

## 🤝 Contributing

Contributions, bug reports, and feature requests are welcome! Feel free to open an issue or submit a pull request to expand the library with new Luau UI components.

---

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for more information.
