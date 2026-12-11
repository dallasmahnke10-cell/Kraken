local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local executor = identifyexecutor and identifyexecutor() or "Unknown"
local request = request or http_request or (syn and syn.request)
local loadstring = loadstring

if not request or not loadstring then
    return LocalPlayer:Kick(`[Kraken] Unsupported executor: {executor}`)
end

local function protectedLoad(url)
    local success, response = pcall(request, { Url = url, Method = "GET" })
    
    if not success or type(response) ~= "table" or type(response.Body) ~= "string" then
        return LocalPlayer:Kick(`[Kraken] Failed to download: {url}`)
    end
    
    local loader = loadstring(response.Body)
    if not loader then
        return LocalPlayer:Kick(`[Kraken] Syntax error in: {url}`)
    end
    
    return loader()
end

local REPO = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/"

local supportedGames = protectedLoad(REPO .. "supportedGames.lua")

local function runGame(gameInfo)
    if type(gameInfo) ~= "table" then return false end
    
    if not table.find(gameInfo.placeIDs, game.PlaceId) and not table.find(gameInfo.placeIDs, game.GameId) then
        return false
    end
    
    protectedLoad(REPO .. gameInfo.gitPath .. "/main.lua")
    return true
end

for _, gameInfo in pairs(supportedGames) do
    if runGame(gameInfo) then
        return
    end
end

LocalPlayer:Kick("[Kraken] This game is not supported.")
