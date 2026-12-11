local s = {
    Players = game:GetService("Players"),
    TweenService = game:GetService("TweenService"),
    UserInputService = game:GetService("UserInputService")
}

local p = s.Players.LocalPlayer
local pg = p:WaitForChild("PlayerGui")

local c = {
    bg = Color3.fromRGB(10, 10, 10),
    surface = Color3.fromRGB(18, 18, 18),
    primary = Color3.fromRGB(255, 0, 127),
    secondary = Color3.fromRGB(25, 25, 25),
    text = Color3.fromRGB(255, 255, 255),
    subtext = Color3.fromRGB(150, 150, 150),
    error = Color3.fromRGB(255, 50, 50)
}

local ui = {}

ui.gui = Instance.new("ScreenGui")
ui.gui.Name = "kraken"
ui.gui.ResetOnSpawn = false
ui.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ui.gui.IgnoreGuiInset = true
ui.gui.DisplayOrder = 100
ui.gui.Parent = pg

ui.back = Instance.new("Frame")
ui.back.Size = UDim2.new(1, 0, 1, 0)
ui.back.BackgroundColor3 = Color3.new(0, 0, 0)
ui.back.BackgroundTransparency = 0.3
ui.back.BorderSizePixel = 0
ui.back.ZIndex = 100
ui.back.Parent = ui.gui

ui.frame = Instance.new("Frame")
ui.frame.Size = UDim2.new(0, 400, 0, 400)
ui.frame.Position = UDim2.new(0.5, -200, 0.5, -200)
ui.frame.BackgroundColor3 = c.bg
ui.frame.BorderSizePixel = 0
ui.frame.ZIndex = 110
ui.frame.Parent = ui.gui

local cr = Instance.new("UICorner")
cr.CornerRadius = UDim.new(0, 16)
cr.Parent = ui.frame

local st = Instance.new("UIStroke")
st.Color = c.primary
st.Thickness = 2
st.Transparency = 0.2
st.Parent = ui.frame

local ttl = Instance.new("TextLabel")
ttl.Size = UDim2.new(1, 0, 0, 50)
ttl.Position = UDim2.new(0, 0, 0, 30)
ttl.BackgroundTransparency = 1
ttl.Text = "kraken"
ttl.TextColor3 = c.primary
ttl.Font = Enum.Font.GothamBold
ttl.TextSize = 32
ttl.ZIndex = 111
ttl.Parent = ui.frame

local ib = Instance.new("Frame")
ib.Size = UDim2.new(0, 300, 0, 45)
ib.Position = UDim2.new(0.5, -150, 0.5, -50)
ib.BackgroundColor3 = c.surface
ib.ZIndex = 111
ib.Parent = ui.frame

local icr = Instance.new("UICorner")
icr.CornerRadius = UDim.new(0, 8)
icr.Parent = ib

local ist = Instance.new("UIStroke")
ist.Color = c.primary
ist.Thickness = 1
ist.Transparency = 0.5
ist.Parent = ib

local tb = Instance.new("TextBox")
tb.Size = UDim2.new(1, -20, 1, 0)
tb.Position = UDim2.new(0, 10, 0, 0)
tb.BackgroundTransparency = 1
tb.Text = ""
tb.PlaceholderText = "paste your key"
tb.PlaceholderColor3 = c.subtext
tb.TextColor3 = c.text
tb.Font = Enum.Font.GothamMedium
tb.TextSize = 16
tb.ZIndex = 112
tb.Parent = ib

local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(1, 0, 0, 30)
lbl.Position = UDim2.new(0, 0, 0.5, 10)
lbl.BackgroundTransparency = 1
lbl.Text = "waiting for key"
lbl.TextColor3 = c.subtext
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 14
lbl.ZIndex = 111
lbl.Parent = ui.frame

local sb = Instance.new("TextButton")
sb.Size = UDim2.new(0, 140, 0, 40)
sb.Position = UDim2.new(0.5, -150, 1, -70)
sb.BackgroundColor3 = c.primary
sb.Text = "submit"
sb.TextColor3 = Color3.new(0, 0, 0)
sb.Font = Enum.Font.GothamBold
sb.TextSize = 16
sb.ZIndex = 111
sb.Parent = ui.frame

local scr = Instance.new("UICorner")
scr.CornerRadius = UDim.new(0, 8)
scr.Parent = sb

local gb = Instance.new("TextButton")
gb.Size = UDim2.new(0, 140, 0, 40)
gb.Position = UDim2.new(0.5, 10, 1, -70)
gb.BackgroundColor3 = c.secondary
gb.Text = "get key"
gb.TextColor3 = c.primary
gb.Font = Enum.Font.GothamBold
gb.TextSize = 16
gb.ZIndex = 111
gb.Parent = ui.frame

local gcr = Instance.new("UICorner")
gcr.CornerRadius = UDim.new(0, 8)
gcr.Parent = gb

local gst = Instance.new("UIStroke")
gst.Color = c.primary
gst.Thickness = 1
gst.Parent = gb

gb.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("https://flowauth.net/reward/99231685e0032e36bce3b1b6268a78f5")
        gb.Text = "copied"
        task.wait(1)
        gb.Text = "get key"
    end
end)

sb.MouseButton1Click:Connect(function()
    if tb.Text ~= "" then
        lbl.Text = "checking key"
        lbl.TextColor3 = c.primary
        
        task.wait(1)
        
        local url = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/OperationOne.lua"
        local ok, code = pcall(function()
            return game:HttpGet(url)
        end)
        
        if ok and code then
            local fn, err = loadstring(code)
            if fn then
                pcall(fn)
                ui.gui:Destroy()
            else
                lbl.Text = "script error"
                lbl.TextColor3 = c.error
            end
        else
            lbl.Text = "download failed"
            lbl.TextColor3 = c.error
        end
    end
end)

tb.Focused:Connect(function()
    s.TweenService:Create(ib, TweenInfo.new(0.2), {BackgroundColor3 = c.primary}):Play()
end)

tb.FocusLost:Connect(function()
    s.TweenService:Create(ib, TweenInfo.new(0.2), {BackgroundColor3 = c.surface}):Play()
end)
