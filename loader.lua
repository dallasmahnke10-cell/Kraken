local pink = Color3.fromRGB(255, 0, 127)
local black = Color3.fromRGB(0, 0, 0)

local scripts = {
    [29437813830973] = "https://raw.githubusercontent.com/yourname/repo/main/Degrade.lua",
    [72920620366355] = "https://raw.githubusercontent.com/yourname/repo/main/OperationOne.lua",
    [97410220632721] = "https://raw.githubusercontent.com/yourname/repo/main/Dropzone.lua",
}

local gui = Instance.new("ScreenGui")
gui.Name = "kraken"
gui.ResetOnSpawn = false
if gethui then gui.Parent = gethui() else gui.Parent = game.CoreGui end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 150)
frame.Position = UDim2.new(0.5, -130, 0.5, -75)
frame.BackgroundColor3 = black
frame.BorderSizePixel = 2
frame.BorderColor3 = pink
frame.Active = false
frame.Draggable = false
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 15)
title.BackgroundTransparency = 1
title.Text = "kraken"
title.TextColor3 = pink
title.Font = Enum.Font.Code
title.TextScaled = true
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 60)
status.Position = UDim2.new(0, 10, 0, 60)
status.BackgroundTransparency = 1
status.TextColor3 = pink
status.Font = Enum.Font.Code
status.TextScaled = true
status.TextWrapped = true
status.Parent = frame

local url = scripts[game.PlaceId]

if url then
    status.Text = "game id found"
    local ok, code = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and code then
        local fn, err = loadstring(code)
        if fn then
            pcall(fn)
        else
            status.Text = "script error: " .. tostring(err)
        end
    else
        status.Text = "download failed"
    end
else
    status.Text = "game is not supported"
end
    1[29437813830973] = "Degrade",
    [72920620366355] = "Operation One",
    [97410220632721] = "Dropzone",
