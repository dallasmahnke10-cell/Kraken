local pink = Color3.fromRGB(255, 0, 127)
local dark = Color3.fromRGB(18, 18, 18)

local games = {
    [29437813830973] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Degrade.lua",
    [72920620366355] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/OperationOne.lua",
    [97410220632721] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Dropzone.lua",
}

local gui = Instance.new("ScreenGui")
gui.Name = string.format("%08x", math.random(1, 99999999))
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if gethui then gui.Parent = gethui() else gui.Parent = game.CoreGui end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(280, 110)
main.Position = UDim2.new(0.5, -140, 0.5, -55)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = pink
stroke.Thickness = 1.5
stroke.Transparency = 0.5
stroke.Parent = main

local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.AnchorPoint = Vector2.new(0.5, 0.5)
shadow.Position = UDim2.fromScale(0.5, 0.5)
shadow.Size = UDim2.new(1, 20, 1, 20)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://6014261993"
shadow.ImageColor3 = Color3.new(0, 0, 0)
shadow.ImageTransparency = 0.5
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(49, 49, 450, 450)
shadow.ZIndex = 0
shadow.Parent = main

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 15)
padding.PaddingBottom = UDim.new(0, 15)
padding.PaddingLeft = UDim.new(0, 15)
padding.PaddingRight = UDim.new(0, 15)
padding.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.BackgroundTransparency = 1
title.Text = "kraken"
title.TextColor3 = pink
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 1, -30)
status.Position = UDim2.new(0, 0, 0, 30)
status.BackgroundTransparency = 1
status.Text = "checking game..."
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.Font = Enum.Font.GothamMedium
status.TextSize = 14
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextWrapped = true
status.Parent = main

local url = games[game.PlaceId]

task.delay(1, function()
    if url then
        status.Text = "game id found"
        status.TextColor3 = pink
        
        task.wait(1.5)
        
        local ok, code = pcall(function()
            return game:HttpGet(url)
        end)
        
        if ok and code then
            local fn, err = loadstring(code)
            if fn then
                pcall(fn)
                gui:Destroy()
            else
                status.Text = "script error"
                status.TextColor3 = Color3.fromRGB(255, 80, 80)
            end
        else
            status.Text = "download failed"
            status.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    else
        status.Text = "game is not supported"
        status.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)
