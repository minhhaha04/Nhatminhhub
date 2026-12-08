-- Nhatminhhub Loader (Chỉ cho mục đích học tập cá nhân)
print("✅ Nhatminhhub Loader Đã Khởi Động!")

pcall(function()
    local selectedLink = "https://raw.githubusercontent.com/minhhaha04/Nhatminhhub/refs/heads/main/bloxfruits.lua"
    local code = game:HttpGet(selectedLink)
    loadstring(code)()
    print("🚀 Đã tải thành công Blox Fruits Script")
end)
