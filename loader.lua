local repo = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/"
local games = {
    [29437813830973] = "Degrade.lua",
    [72920620366355] = "OperationOne.lua",
    [97410220632721] = "Dropzone.lua",
}

local file = games[game.PlaceId]

if file then
    local code = game:HttpGet(repo .. file)
    local fn = loadstring(code)
    if fn then 
        pcall(fn) 
    else
        game.Players.LocalPlayer:Kick("Failed to load " .. file)
    end
else
    game.Players.LocalPlayer:Kick("Game is not supported.")
end
