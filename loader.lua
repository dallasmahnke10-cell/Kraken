local oldHttpGet = game.HttpGet
game.HttpGet = function(self, url, ...)
    local res = oldHttpGet(self, url, ...)
    if type(res) == "table" and res.Body then
        return res.Body
    end
    return res
end

local oldHttpGetGlobal = HttpGet
if oldHttpGetGlobal then
    HttpGet = function(url, ...)
        local res = oldHttpGetGlobal(url, ...)
        if type(res) == "table" and res.Body then
            return res.Body
        end
        return res
    end
end

local scripts = {
    [29437813830973] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Degrade.lua",
    [72920620366355] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/OperationOne.lua",
    [97410220632721] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Dropzone.lua",
}

local url = scripts[game.PlaceId]

if url then
    local ok, res = pcall(game.HttpGet, game, url)
    if ok and res then
        if type(res) == "table" and res.Body then
            res = res.Body
        end
        local fn = loadstring(res)
        if fn then
            pcall(fn)
        end
    end
end
