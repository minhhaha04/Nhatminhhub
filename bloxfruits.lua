-- =============================================
--        NHATMINHHUB - BLOX FRUITS
--        CHỈ MỤC ĐÍCH HỌC TẬP CÁ NHÂN
-- =============================================

print("✅ NhatminhHub Đã Khởi Động!")

game.StarterGui:SetCore("SendNotification", {
    Title = "🍎 NhatminhHub";
    Text = "Script đã chạy thành công!";
    Duration = 4;
})

local antiAfkLoop = nil
local plr = game.Players.LocalPlayer

antiAfkLoop = task.spawn(function()
    while task.wait(25) do
        if plr.Character and plr.Character:FindFirstChild("Humanoid") then
            plr.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)
print("✅ Anti AFK ĐÃ BẬT")
