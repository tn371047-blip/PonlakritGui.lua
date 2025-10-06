-- Ponlakrit GUI Script
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HRP = Character:WaitForChild("HumanoidRootPart")
local UserInputService = game:GetService("UserInputService")

-- GUI
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 300, 0, 450)
Frame.Position = UDim2.new(0, 20, 0, 50)
Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

-- WalkSpeed Slider
local WalkSpeedSlider = Instance.new("TextBox", Frame)
WalkSpeedSlider.Size = UDim2.new(0, 200, 0, 30)
WalkSpeedSlider.Position = UDim2.new(0, 50, 0, 30)
WalkSpeedSlider.PlaceholderText = "WalkSpeed (16-500)"
WalkSpeedSlider.Text = tostring(Humanoid.WalkSpeed)
WalkSpeedSlider.FocusLost:Connect(function()
    local val = tonumber(WalkSpeedSlider.Text)
    if val and val >= 16 and val <= 500 then
        Humanoid.WalkSpeed = val
    else
        WalkSpeedSlider.Text = tostring(Humanoid.WalkSpeed)
    end
end)

-- JumpPower Slider
local JumpSlider = Instance.new("TextBox", Frame)
JumpSlider.Size = UDim2.new(0, 200, 0, 30)
JumpSlider.Position = UDim2.new(0, 50, 0, 70)
JumpSlider.PlaceholderText = "JumpPower (50-500)"
JumpSlider.Text = tostring(Humanoid.JumpPower)
JumpSlider.FocusLost:Connect(function()
    local val = tonumber(JumpSlider.Text)
    if val and val >= 50 and val <= 500 then
        Humanoid.JumpPower = val
    else
        JumpSlider.Text = tostring(Humanoid.JumpPower)
    end
end)

-- Fly Toggle
local FlyToggle = Instance.new("TextButton", Frame)
FlyToggle.Size = UDim2.new(0, 200, 0, 30)
FlyToggle.Position = UDim2.new(0, 50, 0, 110)
FlyToggle.Text = "Fly: OFF"
local Flying = false
FlyToggle.MouseButton1Click:Connect(function()
    Flying = not Flying
    FlyToggle.Text = "Fly: "..(Flying and "ON" or "OFF")
end)

-- Fly Speed Slider
local FlySpeedSlider = Instance.new("TextBox", Frame)
FlySpeedSlider.Size = UDim2.new(0, 200, 0, 30)
FlySpeedSlider.Position = UDim2.new(0, 50, 0, 150)
FlySpeedSlider.PlaceholderText = "FlySpeed (10-500)"
FlySpeedSlider.Text = "50"

-- God Mode Toggle
local GodToggle = Instance.new("TextButton", Frame)
GodToggle.Size = UDim2.new(0, 200, 0, 30)
GodToggle.Position = UDim2.new(0, 50, 0, 190)
GodToggle.Text = "God Mode: OFF"
local GodMode = false
GodToggle.MouseButton1Click:Connect(function()
    GodMode = not GodMode
    GodToggle.Text = "God Mode: "..(GodMode and "ON" or "OFF")
    if GodMode then
        Humanoid.MaxHealth = math.huge
        Humanoid.Health = math.huge
    else
        Humanoid.MaxHealth = 100
        Humanoid.Health = 100
    end
end)

-- Lighting Slider
local LightSlider = Instance.new("TextBox", Frame)
LightSlider.Size = UDim2.new(0, 200, 0, 30)
LightSlider.Position = UDim2.new(0, 50, 0, 230)
LightSlider.PlaceholderText = "Brightness (0-10)"
LightSlider.Text = tostring(Lighting.Brightness)
LightSlider.FocusLost:Connect(function()
    local val = tonumber(LightSlider.Text)
    if val and val >= 0 and val <= 10 then
        Lighting.Brightness = val
    else
        LightSlider.Text = tostring(Lighting.Brightness)
    end
end)

-- Fly mechanics
RunService.RenderStepped:Connect(function()
    if Flying then
        local vel = Vector3.new()
        local cam = workspace.CurrentCamera
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then vel = vel + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then vel = vel - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then vel = vel - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then vel = vel + cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then vel = vel + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then vel = vel - Vector3.new(0,1,0) end
        if vel.Magnitude > 0 then
            local speed = tonumber(FlySpeedSlider.Text) or 50
            HRP.Velocity = vel.Unit * speed
        else
            HRP.Velocity = Vector3.new(0,0,0)
        end
    end
end)
