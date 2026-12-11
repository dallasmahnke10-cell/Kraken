local pink = Color3.fromRGB(255, 0, 127)
local black = Color3.fromRGB(20, 20, 20)

local scripts = {
    [29437813830973] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Degrade.lua",
    [72920620366355] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/OperationOne.lua",
    [97410220632721] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Dropzone.lua",
}

local repo = "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()

Library.AccentColor = pink
Library.BackgroundColor = black

local Window = Library:CreateWindow({
    Title = "kraken",
    Center = true,
    AutoShow = true,
})

local Main = Window:AddTab("Main")
local Group = Main:AddLeftGroupbox("Loader")

local Status = Group:AddLabel("checking game...")
local url = scripts[game.PlaceId]

task.delay(1, function()
    if url then
        Status:SetText("game id found")
        task.wait(1)
        
        local ok, code = pcall(function()
            return game:HttpGet(url)
        end)
        
        if ok and code then
            local fn, err = loadstring(code)
            if fn then
                pcall(fn)
                Status:SetText("loading script...")
            else
                Status:SetText("script error: " .. tostring(err))
            end
        else
            Status:SetText("download failed")
        end
    else
        Status:SetText("game is not supported")
    end
end)

Main:AddButton({
    Text = "unload",
    Func = function()
        Library:Unload()
    end
})
