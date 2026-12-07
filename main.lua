-- Nhatminhhub Loader (Chỉ cho mục đích học tập cá nhân)
print("✅ Nhatminhhub Đã Khởi Động!")

pcall(function()
    local selectedLink
    if game.GameId == 10200395747 then
        selectedLink = "https://raw.githubusercontent.com/minhhaha04/Nhatminhhub/refs/heads/main/gag2.lua"
    else
        selectedLink = "https://raw.githubusercontent.com/minhhaha04/Nhatminhhub/refs/heads/main/bloxfruits.lua"
    end
    local code = game:HttpGet(selectedLink)
    loadstring(code)()
    print("🚀 Đã tải thành công script game")
end)
