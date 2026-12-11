local url = "https://flowauth.net/v1/loaders/420e57cc79bb7dcaa613a7e0b9cba7d1.lua"

local function getSource(targetUrl)
    local ok, body = pcall(function() return game:HttpGet(targetUrl) end)
    if ok and type(body) == "string" and body ~= "" then
        return body
    end
    
    local req = request or http_request or (syn and syn.request)
    if req then
        local reqOk, res = pcall(req, { Url = targetUrl, Method = "GET" })
        if reqOk and type(res) == "table" then
            return res.Body
        end
    end
    return nil
end

local source = getSource(url)
if source then
    local fn = loadstring(source)
    if fn then
        fn()
    end
end
