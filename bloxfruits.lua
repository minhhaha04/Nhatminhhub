-- Nhatminhtweak Loader (Chỉ mục đích học tập cá nhân)
print("✅ Nhatminhtweak Đã Khởi Động, Đang Tải Redz Hub...")

pcall(function()
    local linkRedz = "https://raw.githubusercontent.com/bloxfruitsnokey/Redz-Hub/refs/heads/main/Redz/v6.1.luau"
    local code = game:HttpGet(linkRedz)
    loadstring(code)()
    print("🚀 Đã tải thành công Redz Hub")
end)

