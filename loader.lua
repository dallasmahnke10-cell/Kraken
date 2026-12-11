local p = game:GetService("Players")
local lp = p.LocalPlayer
local req = request or http_request or (syn and syn.request)
local ls = loadstring

local function fetch(url)
    local code = ""
    if req then
        local ok, res = pcall(req, {Url = url, Method = "GET"})
        if ok and type(res) == "table" and res.Body then
            code = res.Body
        end
    end
    if code == "" then
        local ok, res = pcall(game.HttpGet, game, url)
        if ok and type(res) == "string" then
            code = res
        end
    end
    return code
end

local repo = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/"
local gamesCode = fetch(repo .. "supportedGames.lua")

if gamesCode ~= "" then
    local fn = ls(gamesCode)
    if fn then
        local ok, games = pcall(fn)
        if ok and type(games) == "table" then
            for _, info in pairs(games) do
                if table.find(info.placeIDs, game.PlaceId) or table.find(info.placeIDs, game.GameId) then
                    
                    local path = info.gitPath
                    if not string.find(path, "%.lua$") then
                        path = path .. ".lua"
                    end
                    
                    local targetCode = fetch(repo .. path)
                    if targetCode ~= "" then
                        local targetFn = ls(targetCode)
                        if targetFn then pcall(targetFn) end
                    end
                    return
                end
            end
        end
    end
end

if lp then
    lp:Kick("[Kraken] Game is not supported.")
end
