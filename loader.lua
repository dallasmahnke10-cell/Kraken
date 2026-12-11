local oldLoad = loadstring
loadstring = function(code, name)
    if type(code) == "table" and code.Body then
        code = code.Body
    end
    return oldLoad(code, name)
end

local oldHttpGet = game.HttpGet
game.HttpGet = function(self, url, ...)
    local res = oldHttpGet(self, url, ...)
    if type(res) == "table" and res.Body then
        return res.Body
    end
    return res
end

local req = request or http_request or (syn and syn.request)
if req then
    local oldReq = req
    req = function(options)
        local res = oldReq(options)
        if type(res) == "table" and res.Body then
            return res.Body
        end
        return res
    end
end

local repo = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/"
local games = {
    [29437813830973] = "Degrade.lua",
    [72920620366355] = "OperationOne.lua",
    [97410220632721] = "Dropzone.lua",
}

local file = games[game.PlaceId]

if file then
    local ok, code = pcall(function()
        return game:HttpGet(repo .. file)
    end)
    
    if ok and code then
        if type(code) == "table" and code.Body then
            code = code.Body
        end
        
        local fn = loadstring(code)
        if fn then 
            pcall(fn) 
        else
            game.Players.LocalPlayer:Kick("Failed to load " .. file)
        end
    else
        game.Players.LocalPlayer:Kick("Download failed.")
    end
else
    game.Players.LocalPlayer:Kick("Game is not supported.")
end
