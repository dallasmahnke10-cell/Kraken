local scripts = {
    [29437813830973] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Degrade.lua",
    [72920620366355] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/OperationOne.lua",
    [97410220632721] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Dropzone.lua",
}

local url = scripts[game.PlaceId]

if url then
    local fetch = request or http_request or (syn and syn.request) or function(o) return {Body = game:HttpGet(o.Url)} end
    
    local ok, res = pcall(function()
        return fetch({ Url = url, Method = "GET" })
    end)
    
    if ok and res and res.Body then
        local fn = loadstring(res.Body)
        if fn then
            pcall(fn)
        end
    end
end
