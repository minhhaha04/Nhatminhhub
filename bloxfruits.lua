-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        KHUNG MENU THAM KHẢO
--        CHỈ MỤC ĐÍCH HỌC TẬP CÁ NHÂN
-- =============================================

local plr = game.Players.LocalPlayer
local playerGui = plr.PlayerGui

local oldGui = playerGui:FindFirstChild("NhatminhHubGui")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NhatminhHubGui"
ScreenGui.Parent = playerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 550)
MainFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 170, 255)
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,60)
Title.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
Title.Text = "🍎 NHATMINHHUB"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 26
Title.Parent = MainFrame

local tabNames = {
    "🌾 AUTO FARM",
    "👁️ ESP & FRUIT",
    "⚔️ BOSS & ELITE",
    "🔥 RAID",
    "⚙️ CÀI ĐẶT"
}
local currentTab = 1
local tabButtons = {}
local tabContents = {}

for i, tabName in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.19,0,0,38)
    btn.Position = UDim2.new(0.01 + ((i-1)*0.196), 0, 0.13, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
    btn.Text = tabName
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 10
    btn.Parent = MainFrame
    tabButtons[i] = btn

    local content = Instance.new("Frame")
    content.Size = UDim2.new(0.96,0,0,410)
    content.Position = UDim2.new(0.02,0,0.20,0)
    content.BackgroundTransparency = 1
    content.Visible = (i == 1)
    content.Parent = MainFrame
    tabContents[i] = content

    btn.MouseButton1Click:Connect(function()
        currentTab = i
        for j = 1, #tabButtons do
            tabButtons[j].BackgroundColor3 = Color3.fromRGB(45,45,45)
            tabContents[j].Visible = (j == currentTab)
        end
        btn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
    end)
end
tabButtons[1].BackgroundColor3 = Color3.fromRGB(0, 120, 200)

-- ========= TAB 1: AUTO FARM =========
local tab1 = tabContents[1]

local BtnFarm1 = Instance.new("TextButton")
BtnFarm1.Size = UDim2.new(0.9,0,0,42)
BtnFarm1.Position = UDim2.new(0.05,0,0.04,0)
BtnFarm1.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnFarm1.Text = "🌾 Auto Farm Quái"
BtnFarm1.TextColor3 = Color3.new(1,1,1)
BtnFarm1.Font = Enum.Font.SourceSans
BtnFarm1.TextSize = 16
BtnFarm1.Parent = tab1

local BtnFarm2 = Instance.new("TextButton")
BtnFarm2.Size = UDim2.new(0.9,0,0,42)
BtnFarm2.Position = UDim2.new(0.05,0,0.16,0)
BtnFarm2.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnFarm2.Text = "📜 Auto Nhiệm Vụ"
BtnFarm2.TextColor3 = Color3.new(1,1,1)
BtnFarm2.Font = Enum.Font.SourceSans
BtnFarm2.TextSize = 16
BtnFarm2.Parent = tab1

local BtnFarm3 = Instance.new("TextButton")
BtnFarm3.Size = UDim2.new(0.9,0,0,42)
BtnFarm3.Position = UDim2.new(0.05,0,0.28,0)
BtnFarm3.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnFarm3.Text = "⚒️ Auto Mastery"
BtnFarm3.TextColor3 = Color3.new(1,1,1)
BtnFarm3.Font = Enum.Font.SourceSans
BtnFarm3.TextSize = 16
BtnFarm3.Parent = tab1

BtnFarm1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Auto Farm Quái!";
        Duration = 3;
    })
end)
BtnFarm2.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Auto Nhiệm Vụ!";
        Duration = 3;
    })
end)
BtnFarm3.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Auto Mastery!";
        Duration = 3;
    })
end)

-- ========= TAB 2: ESP & FRUIT =========
local tab2 = tabContents[2]

local BtnEsp1 = Instance.new("TextButton")
BtnEsp1.Size = UDim2.new(0.9,0,0,42)
BtnEsp1.Position = UDim2.new(0.05,0,0.04,0)
BtnEsp1.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnEsp1.Text = "🍎 ESP Trái Cây"
BtnEsp1.TextColor3 = Color3.new(1,1,1)
BtnEsp1.Font = Enum.Font.SourceSans
BtnEsp1.TextSize = 16
BtnEsp1.Parent = tab2

local BtnEsp2 = Instance.new("TextButton")
BtnEsp2.Size = UDim2.new(0.9,0,0,42)
BtnEsp2.Position = UDim2.new(0.05,0,0.16,0)
BtnEsp2.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnEsp2.Text = "👥 ESP Người Chơi"
BtnEsp2.TextColor3 = Color3.new(1,1,1)
BtnEsp2.Font = Enum.Font.SourceSans
BtnEsp2.TextSize = 16
BtnEsp2.Parent = tab2

local BtnEsp3 = Instance.new("TextButton")
BtnEsp3.Size = UDim2.new(0.9,0,0,42)
BtnEsp3.Position = UDim2.new(0.05,0,0.28,0)
BtnEsp3.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnEsp3.Text = "🎯 Fruit Sniper"
BtnEsp3.TextColor3 = Color3.new(1,1,1)
BtnEsp3.Font = Enum.Font.SourceSans
BtnEsp3.TextSize = 16
BtnEsp3.Parent = tab2

BtnEsp1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code ESP Trái Cây!";
        Duration = 3;
    })
end)
BtnEsp2.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code ESP Người Chơi!";
        Duration = 3;
    })
end)
BtnEsp3.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Fruit Sniper!";
        Duration = 3;
    })
end)

-- ========= TAB 3: BOSS & ELITE =========
local tab3 = tabContents[3]

local BtnBoss1 = Instance.new("TextButton")
BtnBoss1.Size = UDim2.new(0.9,0,0,42)
BtnBoss1.Position = UDim2.new(0.05,0,0.04,0)
BtnBoss1.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnBoss1.Text = "👹 Auto Boss"
BtnBoss1.TextColor3 = Color3.new(1,1,1)
BtnBoss1.Font = Enum.Font.SourceSans
BtnBoss1.TextSize = 16
BtnBoss1.Parent = tab3

local BtnBoss2 = Instance.new("TextButton")
BtnBoss2.Size = UDim2.new(0.9,0,0,42)
BtnBoss2.Position = UDim2.new(0.05,0,0.16,0)
BtnBoss2.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnBoss2.Text = "⚔️ Auto Elite Pirate"
BtnBoss2.TextColor3 = Color3.new(1,1,1)
BtnBoss2.Font = Enum.Font.SourceSans
BtnBoss2.TextSize = 16
BtnBoss2.Parent = tab3

BtnBoss1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Auto Boss!";
        Duration = 3;
    })
end)
BtnBoss2.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Auto Elite Pirate!";
        Duration = 3;
    })
end)

-- ========= TAB 4: RAID =========
local tab4 = tabContents[4]

local BtnRaid1 = Instance.new("TextButton")
BtnRaid1.Size = UDim2.new(0.9,0,0,42)
BtnRaid1.Position = UDim2.new(0.05,0,0.04,0)
BtnRaid1.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnRaid1.Text = "🔥 Auto Raid"
BtnRaid1.TextColor3 = Color3.new(1,1,1)
BtnRaid1.Font = Enum.Font.SourceSans
BtnRaid1.TextSize = 16
BtnRaid1.Parent = tab4

BtnRaid1.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 Nhatminhhub";
        Text = "Cần thêm code Auto Raid!";
        Duration = 3;
    })
end)

-- ========= TAB 5: CÀI ĐẶT =========
local tab5 = tabContents[5]

local antiAfkEnabled = false
local antiAfkLoop = nil

local BtnAntiAfk = Instance.new("TextButton")
BtnAntiAfk.Size = UDim2.new(0.9,0,0,42)
BtnAntiAfk.Position = UDim2.new(0.05,0,0.04,0)
BtnAntiAfk.BackgroundColor3 = Color3.fromRGB(55,55,55)
BtnAntiAfk.Text = "🔘 Bật Anti AFK"
BtnAntiAfk.TextColor3 = Color3.new(1,1,1)
BtnAntiAfk.Font = Enum.Font.SourceSans
BtnAntiAfk.TextSize = 16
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
        BtnAntiAfk.BackgroundColor3 = Color3.fromRGB(55,55,55)
        BtnAntiAfk.Text = "🔘 Bật Anti AFK"
        if antiAfkLoop then task.cancel(antiAfkLoop) end
        print("❌ Anti AFK ĐÃ TẮT")
    end
end)

print("✅ MENU NHATMINHHUB ĐÃ TẠO THÀNH CÔNG!")
