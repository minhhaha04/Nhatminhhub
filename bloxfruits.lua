-- =============================================
--        NHATMINHHUB - BLOX FRUITS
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
MainFrame.Size = UDim2.new(0, 340, 0, 460)
MainFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,50)
Title.BackgroundColor3 = Color3.fromRGB(40,120,255)
Title.Text = "🍎 NHATMINH HUB"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 22
Title.Parent = MainFrame

local antiAfkEnabled = false
local antiAfkLoop = nil

local BtnAntiAfk = Instance.new("TextButton")
BtnAntiAfk.Size = UDim2.new(0.9,0,0,45)
BtnAntiAfk.Position = UDim2.new(0.05,0,0.15,0)
BtnAntiAfk.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnAntiAfk.Text = "🔘 Bật Anti AFK"
BtnAntiAfk.TextColor3 = Color3.new(1,1,1)
BtnAntiAfk.Font = Enum.Font.SourceSans
BtnAntiAfk.TextSize = 18
BtnAntiAfk.Parent = MainFrame

local BtnNotify = Instance.new("TextButton")
BtnNotify.Size = UDim2.new(0.9,0,0,45)
BtnNotify.Position = UDim2.new(0.05,0,0.27,0)
BtnNotify.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnNotify.Text = "🔔 Kiểm Tra Menu"
BtnNotify.TextColor3 = Color3.new(1,1,1)
BtnNotify.Font = Enum.Font.SourceSans
BtnNotify.TextSize = 18
BtnNotify.Parent = MainFrame

local BtnTest1 = Instance.new("TextButton")
BtnTest1.Size = UDim2.new(0.9,0,0,45)
BtnTest1.Position = UDim2.new(0.05,0,0.39,0)
BtnTest1.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnTest1.Text = "🌾 Test Auto Farm (Chưa Hoàn Thiện)"
BtnTest1.TextColor3 = Color3.new(1,1,1)
BtnTest1.Font = Enum.Font.SourceSans
BtnTest1.TextSize = 16
BtnTest1.Parent = MainFrame

local BtnTest2 = Instance.new("TextButton")
BtnTest2.Size = UDim2.new(0.9,0,0,45)
BtnTest2.Position = UDim2.new(0.05,0,0.51,0)
BtnTest2.BackgroundColor3 = Color3.fromRGB(60,60,60)
BtnTest2.Text = "👁️ Test ESP (Chưa Hoàn Thiện)"
BtnTest2.TextColor3 = Color3.new(1,1,1)
BtnTest2.Font = Enum.Font.SourceSans
BtnTest2.TextSize = 16
BtnTest2.Parent = MainFrame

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

BtnNotify.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "✅ Menu Hoạt Động Bình Thường!";
        Duration = 4;
    })
end)

BtnTest1.MouseButton1Click:Connect(function()
    print("🌾 Nút Test Auto Farm Đã Được Nhấn (Chưa có chức năng thực tế)")
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "Auto Farm Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)

BtnTest2.MouseButton1Click:Connect(function()
    print("👁️ Nút Test ESP Đã Được Nhấn (Chưa có chức năng thực tế)")
    game.StarterGui:SetCore("SendNotification", {
        Title = "🍎 NhatminhHub";
        Text = "ESP Chưa Được Hoàn Thiện!";
        Duration = 3;
    })
end)

print("✅ MENU NHATMINHHUB ĐÃ TẠO THÀNH CÔNG!")
