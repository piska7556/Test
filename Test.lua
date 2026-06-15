-- Симулятор падения в подвал для Delta Lua
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local rootPart = char:WaitForChild("HumanoidRootPart")

-- Функция падения
local function fallIntoBasement()
    -- Отключаем гравитацию на секунду, чтобы упасть резко
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    rootPart.Velocity = Vector3.new(0, -150, 0) -- резкий рывок вниз
    wait(0.2)
    rootPart.Velocity = Vector3.new(0, -80, 0) -- продолжаем падение
    wait(1.5)
    
    -- Эффект удара
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://912038643" -- звук удара
    sound.Parent = rootPart
    sound.Volume = 0.7
    sound:Play()
    
    -- Визуальный эффект (тряска камеры)
    local cam = workspace.CurrentCamera
    local originalCF = cam.CFrame
    for i = 1, 10 do
        cam.CFrame = cam.CFrame * CFrame.new(math.random(-2,2)/10, math.random(-2,2)/10, 0)
        wait(0.02)
    end
    cam.CFrame = originalCF
    
    -- Сообщение
    game.StarterGui:SetCore("SendNotification", {
        Title = "Подвал",
        Text = "Ты упал в подвал! 🕳️",
        Duration = 2
    })
end

-- Горячая клавиша: нажми P для падения
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.P then
        fallIntoBasement()
    end
end)

-- Вывод в консоль
print("Скрипт загружен! Нажми P для падения в подвал")
game.StarterGui:SetCore("SendNotification", {
    Title = "Симулятор падения",
    Text = "Нажми P, чтобы упасть в подвал",
    Duration = 3
})
