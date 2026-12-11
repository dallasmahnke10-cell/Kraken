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

local games = {
    [29437813830973] = "Degrade.lua",
    [72920620366355] = "OperationOne.lua",
    [97410220632721] = "Dropzone.lua",
}

local targetFile = games[game.PlaceId]

if targetFile then
    local targetCode = fetch(repo .. targetFile)
    if targetCode ~= "" then
        local fn = ls(targetCode)
        if fn then
            pcall(fn)
        else
            if lp then lp:Kick("[Kraken] Script syntax error.") end
        end
    else
        if lp then lp:Kick("[Kraken] Failed to download script.") end
    end
else
    if lp then lp:Kick("[Kraken] Game is not supported.") end
end
