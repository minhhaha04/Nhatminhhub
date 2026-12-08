-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        CHỈ MỤC ĐÍCH HỌC TẬP CÁ NHÂN
-- =============================================

print("✅ NhatminhHub Đã Khởi Động!")

-- === LƯU Ý: NẾU LINK NÀY BỊ LỖI THÌ BẠN PHẢI TÌM UI LIBRARY KHÁC THAY THẾ ===
local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/kyomaru05/UI-Library/main/Source.lua"))()
end)

if not success or not Library then
    warn("❌ LỖI TẢI UI LIBRARY")
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Lỗi tải UI Library!";
        Duration = 4;
    })
    return
end

local Window = Library:CreateWindow("🍎 NHATMINH HUB BLOX FRUITS")

-- TAB AUTO FARM
local TabFarm = Window:AddTab("🌾 AUTO FARM")
TabFarm:AddLabel("⚙️ Cài đặt tự động farm")

TabFarm:AddToggle("Auto Farm Quái", function(value)
    print("Auto Farm Quái: "..tostring(value))
end)

TabFarm:AddToggle("Auto Quest", function(value)
    print("Auto Quest: "..tostring(value))
end)

TabFarm:AddToggle("Auto Boss", function(value)
    print("Auto Boss: "..tostring(value))
end)

TabFarm:AddToggle("Auto Elite Pirate", function(value)
    print("Auto Elite Pirate: "..tostring(value))
end)

TabFarm:AddToggle("Auto Mastery", function(value)
    print("Auto Mastery: "..tostring(value))
end)

-- TAB ESP & FRUIT
local TabESP = Window:AddTab("👁️ ESP / FRUIT")
TabESP:AddLabel("🍏 Tìm và thu hoạch trái cây")

TabESP:AddToggle("ESP Trái Cây", function(value)
    print("ESP Trái Cây: "..tostring(value))
end)

TabESP:AddToggle("ESP Người Chơi", function(value)
    print("ESP Người Chơi: "..tostring(value))
end)

TabESP:AddToggle("ESP Quái Vật", function(value)
    print("ESP Quái Vật: "..tostring(value))
end)

TabESP:AddToggle("Fruit Sniper", function(value)
    print("Fruit Sniper: "..tostring(value))
end)

-- TAB RAID
local TabRaid = Window:AddTab("🔥 AUTO RAID")
TabRaid:AddLabel("⚔️ Cài đặt tự động raid")

TabRaid:AddToggle("Auto Raid", function(value)
    print("Auto Raid: "..tostring(value))
end)

-- TAB KHÁC (ĐÃ CÓ CHỨC NĂNG ANTI AFK CHẠY ĐƯỢC)
local TabOther = Window:AddTab("⚙️ CÀI ĐẶT KHÁC")
TabOther:AddLabel("🔧 Các tùy chọn phụ")

local antiAfkLoop = nil
TabOther:AddToggle("Anti AFK", function(value)
    if value then
        antiAfkLoop = task.spawn(function()
            while task.wait(25) do
                game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
        print("✅ Anti AFK ĐÃ BẬT")
    else
        task.cancel(antiAfkLoop)
        print("❌ Anti AFK ĐÃ TẮT")
    end
end)

TabOther:AddButton("🔔 Kiểm Tra Menu", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "✅ Menu Hoạt Động Bình Thường!";
        Duration = 4;
    })
end)
