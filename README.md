# Dear ReGui

Dear ReGui is a retained-mode remake of Dear ImGui for Roblox. Great for beginners and performance-friendly.

This is a fork/repack: the whole library is bundled into a **single file** `ReGui.lua` and loads with one `loadstring`, with no loading from external repositories.

## Installation / loading

​
local ReGui = loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_LOGIN/REPO/main/ReGui.lua"))()
-- Prefabs (GUI templates) are a separate asset
local prefabs = game:GetObjects("rbxassetid://118102203292835")[1]
ReGui:Init({ Prefabs = prefabs })

> ReGui requires prefabs — without them the base elements (windows, etc.) are not generated.
> Prefabs asset: https://create.roblox.com/store/asset/118102203292835

## Usage

​
local Window = ReGui:Window({
Title = "Hello world!",
Size = UDim2.fromOffset(300, 200)
}):Center()
Window:Label({ Text = "Hello, world!" })
Window:Button({
Text = "Save",
Callback = function()
print("clicked")
end,
})
Window:InputText({ Label = "string" })
Window:SliderFloat({ Label = "float", Minimum = 0.0, Maximum = 1.0 })

## Documentation

The best way to learn ReGui is the demo window, which showcases every element and flag:

- Demo source: https://github.com/myethg/Dear-ReGui/blob/main/src/Demo%20Window.lua
- Run the full demo:
​
local demo = loadstring(game:HttpGet("https://raw.githubusercontent.com/myethg/Dear-ReGui/main/src/Demo%20Window.lua"))()
demo(ReGui)
- Readable module sources: the `src/` folder

## License

MIT, © 2025 Depso. See the [LICENSE](LICENSE) file.
