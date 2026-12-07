-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        Tạo cho mục đích học tập cá nhân
-- =============================================

print("✅ NhatminhHub Đã Khởi Động Thành Công!")

-- === THAY LINK UI LIBRARY Ở ĐÂY BẰNG UI HOẠT ĐỘNG ===
local Library = loadstring(game:HttpGet("LINK_UI_LIBRARY_MỚI"))()

if not Library then
    warn("❌ KHÔNG TẢI ĐƯỢC UI LIBRARY")
    return
end

local Window = Library:CreateWindow("🍎 NHATMINH HUB")

local TabMain = Window:AddTab("🏠 Trang Chủ")
local TabFarm = Window:AddTab("🌾 Auto Farm")
local TabOther = Window:AddTab("⚙️ Cài Đặt Khác")

TabMain:AddLabel("Chào mừng bạn đến với NhatminhHub!")
TabMain:AddButton("🔔 Thông Báo", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "NhatminhHub";
        Text = "Chúc bạn chơi vui vẻ!";
        Duration = 3;
    })
end)

TabFarm:AddLabel("Các chức năng farm (Bạn tự thêm code vào đây sau)")
TabFarm:AddButton("Test Farm", function()
    print("🚀 Nút Test Farm Đã Được Nhấn")
end)

TabOther:AddLabel("Cài đặt phụ")
