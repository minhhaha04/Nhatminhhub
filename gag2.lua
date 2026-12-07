-- =============================================
--        NHATMINHHUB - GAG2
--        Tạo cho mục đích học tập cá nhân
-- =============================================

print("✅ NhatminhHub GAG2 Đã Khởi Động Thành Công!")

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xsotarok/RobloxUI/main/UI.lua"))()
local Window = Library:CreateWindow("🍎 NHATMINH HUB - GAG2")

local TabMain = Window:AddTab("🏠 Trang Chủ")

TabMain:AddLabel("Chào mừng đến với NhatminhHub GAG2!")
TabMain:AddButton("🔔 Thông Báo", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "NhatminhHub";
        Text = "Chúc bạn chơi vui vẻ tại GAG2!";
        Duration = 3;
    })
end)
