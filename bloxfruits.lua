-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        MẪU GIAO DIỆN NHIỀU TAB GIỐNG REDZ
--        CHỈ MỤC ĐÍCH HỌC TẬP CÁ NHÂN
-- =============================================

local plr = game.Players.LocalPlayer
local playerGui = plr.PlayerGui

local oldGui = playerGui:FindFirstChild("NhatminhHubGui")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NhatminhHubGui"
ScreenGui.Parent = playerGui

-- Khung chính
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 380, 0, 520)
MainFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Parent = ScreenGui

-- Tiêu đề
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,55)
Title.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
Title.Text = "🍎 NHATMINH HUB"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 24
Title.Parent = MainFrame

-- Danh sách tên các Tab
local tabNames = {"🏠 Trang Chủ", "🌾 Auto Farm", "👁️ ESP & Fruit", "🔥 Raid", "⚙️ Cài Đặt"}
local currentTab = 1
local tabButtons = {}
local tabContents = {}

-- Tạo nút chọn Tab
for i, tabName in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.19,0,0,35)
    btn.Position = UDim2.new(0.01 + ((i-1)*0.195), 0, 0.12, 0)
    btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
    btn.Text = tabName
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 11
    btn.Parent = MainFrame
    tabButtons[i] = btn

    local content = Instance.new("Frame")
    content.Size = UDim2.new(0.96,0,0,390)
    content.Position = UDim2.new(0.02,0,0.18,0)
    content.BackgroundTransparency = 1
    content.Visible = (i == 1)
    content.Parent = MainFrame
    tabContents[i] = content

    btn.MouseButton1Click:Connect(function()
        currentTab = i
        for j = 1, #tabButtons do
            tabButtons[j].BackgroundColor3 = Color3.fromRGB(60,60,60)
            tabContents[j].Visible = (j == currentTab)
        end
        btn.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
    end)
end
tabButtons[1].BackgroundColor3 = Color3.fromRGB(220, 30, 30)

-- ========= TAB 1: TRANG CHỦ =========
local tab1 = tabContents[1]

local BtnNotify = Instance.new("TextButton")
BtnNotify.Size = UDim2.new(0.9,0,0,45)
BtnNotify.Position = UDim2.new(0.05,0,0.05,0)
BtnNotify.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnNotify.Text = "🔔 Kiểm Tra Menu"
BtnNotify.TextColor3 = Color3.new(1,1,1)
BtnNotify.Font = Enum.Font.SourceSans
BtnNotify.TextSize = 18
BtnNotify.Parent = tab1

BtnNotify.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "✅ Menu Hoạt Động Bình Thường!";
        Duration = 4;
    })
end)

-- ========= TAB 2: AUTO FARM =========
local tab2 = tabContents[2]

local BtnFarm1 = Instance.new("TextButton")
BtnFarm1.Size = UDim2.new(0.9,0,0,45)
BtnFarm1.Position = UDim2.new(0.05,0,0.05,0)
BtnFarm1.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnFarm1.Text = "🌾 Auto Farm Quái (Chưa Hoàn Thiện)"
BtnFarm1.TextColor3 = Color3.new(1,1,1)
BtnFarm1.Font = Enum.Font.SourceSans
BtnFarm1.TextSize = 15
BtnFarm1.Parent = tab2

local BtnFarm2 = Instance.new("TextButton")
BtnFarm2.Size = UDim2.new(0.9,0,0,45)
BtnFarm2.Position = UDim2.new(0.05,0,0.18,0)
BtnFarm2.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnFarm2.Text = "📜 Auto Quest (Chưa Hoàn Thiện)"
BtnFarm2.TextColor3 = Color3.new(1,1,1)
BtnFarm2.Font = Enum.Font.SourceSans
BtnFarm2.TextSize = 15
BtnFarm2.Parent = tab2

local BtnFarm3 = Instance.new("TextButton")
BtnFarm3.Size = UDim2.new(0.9,0,0,45)
BtnFarm3.Position = UDim2.new(0.05,0,0.31,0)
BtnFarm3.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnFarm3.Text = "⚔️ Auto Boss (Chưa Hoàn Thiện)"
BtnFarm3.TextColor3 = Color3.new(1,1,1)
BtnFarm3.Font = Enum.Font.SourceSans
BtnFarm3.TextSize = 15
BtnFarm3.Parent = tab2

BtnFarm1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Auto Farm Quái Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)
BtnFarm2.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Auto Quest Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)
BtnFarm3.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Auto Boss Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)

-- ========= TAB 3: ESP & FRUIT =========
local tab3 = tabContents[3]

local BtnEsp1 = Instance.new("TextButton")
BtnEsp1.Size = UDim2.new(0.9,0,0,45)
BtnEsp1.Position = UDim2.new(0.05,0,0.05,0)
BtnEsp1.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnEsp1.Text = "🍎 ESP Trái Cây (Chưa Hoàn Thiện)"
BtnEsp1.TextColor3 = Color3.new(1,1,1)
BtnEsp1.Font = Enum.Font.SourceSans
BtnEsp1.TextSize = 15
BtnEsp1.Parent = tab3

local BtnEsp2 = Instance.new("TextButton")
BtnEsp2.Size = UDim2.new(0.9,0,0,45)
BtnEsp2.Position = UDim2.new(0.05,0,0.18,0)
BtnEsp2.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnEsp2.Text = "👥 ESP Người Chơi (Chưa Hoàn Thiện)"
BtnEsp2.TextColor3 = Color3.new(1,1,1)
BtnEsp2.Font = Enum.Font.SourceSans
BtnEsp2.TextSize = 15
BtnEsp2.Parent = tab3

local BtnEsp3 = Instance.new("TextButton")
BtnEsp3.Size = UDim2.new(0.9,0,0,45)
BtnEsp3.Position = UDim2.new(0.05,0,0.31,0)
BtnEsp3.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnEsp3.Text = "🎯 Fruit Sniper (Chưa Hoàn Thiện)"
BtnEsp3.TextColor3 = Color3.new(1,1,1)
BtnEsp3.Font = Enum.Font.SourceSans
BtnEsp3.TextSize = 15
BtnEsp3.Parent = tab3

BtnEsp1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "ESP Trái Cây Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)
BtnEsp2.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "ESP Người Chơi Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)
BtnEsp3.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Fruit Sniper Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)

-- ========= TAB 4: AUTO RAID =========
local tab4 = tabContents[4]

local BtnRaid1 = Instance.new("TextButton")
BtnRaid1.Size = UDim2.new(0.9,0,0,45)
BtnRaid1.Position = UDim2.new(0.05,0,0.05,0)
BtnRaid1.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnRaid1.Text = "🔥 Auto Raid (Chưa Hoàn Thiện)"
BtnRaid1.TextColor3 = Color3.new(1,1,1)
BtnRaid1.Font = Enum.Font.SourceSans
BtnRaid1.TextSize = 15
BtnRaid1.Parent = tab4

BtnRaid1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Auto Raid Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)

-- ========= TAB 5: CÀI ĐẶT (ĐÃ CÓ ANTI AFK) =========
local tab5 = tabContents[5]

local antiAfkEnabled = false
local antiAfkLoop = nil

local BtnAntiAfk = Instance.new("TextButton")
BtnAntiAfk.Size = UDim2.new(0.9,0,0,45)
BtnAntiAfk.Position = UDim2.new(0.05,0,0.05,0)
BtnAntiAfk.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnAntiAfk.Text = "🔘 Bật Anti AFK"
BtnAntiAfk.TextColor3 = Color3.new(1,1,1)
BtnAntiAfk.Font = Enum.Font.SourceSans
BtnAntiAfk.TextSize = 18
BtnAntiAfk.Parent = tab5

BtnAntiAfk.MouseButton1Click:Connect(function()
    antiAfkEnabled = not antiAfkEnabled
    if antiAfkEnabled then
        BtnAntiAfk.BackgroundColor3 = Color3.fromRGB(20,180,60)
        BtnAntiAfk.Text = "🟢 Tắt Anti AFK"
        antiAfkLoop = task.spawn(function()
            while task.wait(25) do
                if plr.Character and plr.Character:FindFirstChild("Humanoid") then
                    plr.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end)
        print("✅ Anti AFK ĐÃ BẬT")
    else
        BtnAntiAfk.BackgroundColor3 = Color3.fromRGB(60,60,60)
        BtnAntiAfk.Text = "🔘 Bật Anti AFK"
        if antiAfkLoop then task.cancel(antiAfkLoop) end
        print("❌ Anti AFK ĐÃ TẮT")
    end
end)

print("✅ MENU NHATMINHHUB ĐÃ TẠO THÀNH CÔNG!")
