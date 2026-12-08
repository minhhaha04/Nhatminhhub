-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        CHỈ MỤC ĐÍCH HỌC TẬP CÁ NHÂN
-- =============================================

print("✅ NhatminhHub Đã Khởi Động!")

-- Sử dụng UI Library phổ biến
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/kyomaru05/UI-Library/main/Source.lua"))()

local Window = Library:CreateWindow("🍎 NHATMINH HUB BLOX FRUITS")

local TabHome = Window:AddTab("🏠 Trang Chủ")
local TabFarm = Window:AddTab("🌾 Auto Farm")
local TabOther = Window:AddTab("⚙️ Khác")

TabHome:AddLabel("Chào mừng đến với NhatminhHub!")
TabHome:AddButton("🔔 Kiểm tra", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "NhatminhHub";
        Text = "Menu hoạt động bình thường!";
        Duration = 3;
    })
end)

TabFarm:AddLabel("Các chức năng Farm (Chưa kích hoạt)")
TabFarm:AddButton("Test Auto Farm", function()
    print("🚀 Nút Test Auto Farm đã được nhấn")
end)

TabOther:AddLabel("Cài đặt phụ")
