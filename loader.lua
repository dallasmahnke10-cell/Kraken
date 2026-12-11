local scripts = {
    [29437813830973] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Degrade.lua",
    [72920620366355] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/OperationOne.lua",
    [97410220632721] = "https://raw.githubusercontent.com/dallasmahnke10-cell/Kraken/main/Dropzone.lua",
}

local url = scripts[game.PlaceId]

if url then
    local ok, code = pcall(function()
        return game:HttpGet(url)
    end)
    
    if ok and code then
        local fn = loadstring(code)
        if fn then
            pcall(fn)
        end
    end
end
