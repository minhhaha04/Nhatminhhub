-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        CHỈ MỤC ĐÍCH HỌC TẬP CÁ NHÂN
-- =============================================

print("✅ NhatminhHub Đã Khởi Động!")

local success, Scarce = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/Scarce.lua"))()
end)

if not success or not Scarce then
    warn("❌ LỖI TẢI SCARCE UI LIBRARY")
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Lỗi tải UI Library!";
        Duration = 4;
    })
    return
end

local Window = Scarce:CreateWindow({
    Name = "🍎 NHATMINH HUB BLOX FRUITS"
})

-- TAB AUTO FARM
local TabFarm = Window:AddTab("🌾 AUTO FARM")
TabFarm:AddLabel("⚙️ Cài đặt tự động farm")

TabFarm:AddToggle("Auto Farm Quái", false, function(value)
    print("Auto Farm Quái: "..tostring(value))
end)

TabFarm:AddToggle("Auto Quest", false, function(value)
    print("Auto Quest: "..tostring(value))
end)

TabFarm:AddToggle("Auto Boss", false, function(value)
    print("Auto Boss: "..tostring(value))
end)

TabFarm:AddToggle("Auto Elite Pirate", false, function(value)
    print("Auto Elite Pirate: "..tostring(value))
end)

TabFarm:AddToggle("Auto Mastery", false, function(value)
    print("Auto Mastery: "..tostring(value))
end)

-- TAB ESP & FRUIT
local TabESP = Window:AddTab("👁️ ESP / FRUIT")
TabESP:AddLabel("🍏 Tìm và thu hoạch trái cây")

TabESP:AddToggle("ESP Trái Cây", false, function(value)
    print("ESP Trái Cây: "..tostring(value))
end)

TabESP:AddToggle("ESP Người Chơi", false, function(value)
    print("ESP Người Chơi: "..tostring(value))
end)

TabESP:AddToggle("ESP Quái Vật", false, function(value)
    print("ESP Quái Vật: "..tostring(value))
end)

TabESP:AddToggle("Fruit Sniper", false, function(value)
    print("Fruit Sniper: "..tostring(value))
end)

-- TAB RAID
local TabRaid = Window:AddTab("🔥 AUTO RAID")
TabRaid:AddLabel("⚔️ Cài đặt tự động raid")

TabRaid:AddToggle("Auto Raid", false, function(value)
    print("Auto Raid: "..tostring(value))
end)

-- TAB KHÁC (Anti AFK)
local TabOther = Window:AddTab("⚙️ CÀI ĐẶT KHÁC")
TabOther:AddLabel("🔧 Các tùy chọn phụ")

local antiAfkLoop = nil
TabOther:AddToggle("Anti AFK", false, function(value)
    local plr = game.Players.LocalPlayer
    local char = plr.Character or plr.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")
    if value then
        antiAfkLoop = task.spawn(function()
            while task.wait(25) do
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
        print("✅ Anti AFK ĐÃ BẬT")
    else
        if antiAfkLoop then
            task.cancel(antiAfkLoop)
        end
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
