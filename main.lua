-- Nhatminhhub Loader (Chỉ cho mục đích học tập cá nhân)
print("✅ Nhatminhhub Đã Khởi Động!")

pcall(function()
    local selectedLink
    if game.GameId == 10200395747 then
        selectedLink = "🔗 LINK RAW gag2.lua CỦA BẠN"
    else
        selectedLink = "🔗 LINK RAW bloxfruits.lua CỦA BẠN"
    end
    local code = game:HttpGet(selectedLink)
    loadstring(code)()
    print("🚀 Đã tải thành công script game")
end)
