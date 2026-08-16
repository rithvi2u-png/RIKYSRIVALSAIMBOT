-- EXPLOIT GPT SCRIPT: Rivals Aimbot  
-- Disclaimer: This script is for learning purposes only and should not be used to harm others.

-- Services  
local Players = game:GetService("Players")  
local RunService = game:GetService("RunService")  
local UserInputService = game:GetService("UserInputService")  
local CoreGui = game:GetService("CoreGui")

-- Variables  
local player = Players.LocalPlayer  
local mouse = player:GetMouse()  
local camera = workspace.CurrentCamera  
local aimbotEnabled = false  
local stickyAimbot = true  
local fov = 50  
local smoothing = 0.8

-- UI Creation  
local ScreenGui = Instance.new("ScreenGui")  
local Frame = Instance.new("Frame")  
local Title = Instance.new("TextLabel")  
local Toggle = Instance.new("TextButton")  
local Status = Instance.new("TextLabel")  
local FovSlider = Instance.new("TextButton")  
local FovValue = Instance.new("TextLabel")

ScreenGui.Name = "AimbotUI"  
ScreenGui.Parent = CoreGui

Frame.Name = "MainFrame"  
Frame.Parent = ScreenGui  
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)  
Frame.BorderSizePixel = 0  
Frame.Position = UDim2.new(0.8, 0, 0.5, 0)  
Frame.Size = UDim2.new(0, 200, 0, 150)

Title.Name = "Title"  
Title.Parent = Frame  
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)  
Title.Size = UDim2.new(1, 0, 0, 30)  
Title.Font = Enum.Font.SourceSansBold  
Title.Text = "Rivals Aimbot"  
Title.TextColor3 = Color3.fromRGB(255, 255, 255)  
Title.TextSize = 18

Toggle.Name = "Toggle"  
Toggle.Parent = Frame  
Toggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)  
Toggle.Position = UDim2.new(0.1, 0, 0.3, 0)  
Toggle.Size = UDim2.new(0.8, 0, 0, 30)  
Toggle.Font = Enum.Font.SourceSans  
Toggle.Text = "Toggle Aimbot"  
Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)  
Toggle.TextSize = 16

Status.Name = "Status"  
Status.Parent = Frame  
Status.BackgroundTransparency = 1  
Status.Position = UDim2.new(0.1, 0, 0.5, 0)  
Status.Size = UDim2.new(0.8, 0, 0, 20)  
Status.Font = Enum.Font.SourceSans  
Status.Text = "Status: OFF"  
Status.TextColor3 = Color3.fromRGB(255, 50, 50)  
Status.TextSize = 14

FovSlider.Name = "FovSlider"  
FovSlider.Parent = Frame  
FovSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)  
FovSlider.Position = UDim2.new(0.1, 0, 0.65, 0)  
FovSlider.Size = UDim2.new(0.8, 0, 0, 25)  
FovSlider.Font = Enum.Font.SourceSans  
FovSlider.Text = "FOV: 50"  
FovSlider.TextColor3 = Color3.fromRGB(255, 255, 255)  
FovSlider.TextSize = 14

FovValue.Name = "FovValue"  
FovValue.Parent = Frame  
FovValue.BackgroundTransparency = 1  
FovValue.Position = UDim2.new(0.1, 0, 0.8, 0)  
FovValue.Size = UDim2.new(0.8, 0, 0, 20)  
FovValue.Font = Enum.Font.SourceSans  
FovValue.Text = "Hold Right Click to Aim"  
FovValue.TextColor3 = Color3.fromRGB(200, 200, 200)  
FovValue.TextSize = 12

-- Functions  
function getClosestPlayer()  
    local closestPlayer = nil  
    local shortestDistance = fov  
      
    for _, v in pairs(Players:GetPlayers()) do  
        if v ~= player and v.Character and v.Character:FindFirstChild("Head") and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then  
            local headPos = v.Character.Head.Position  
            local screenPos, onScreen = camera:WorldToViewportPoint(headPos)  
              
            if onScreen then  
                local mousePos = Vector2.new(mouse.X, mouse.Y)  
                local screenPos2D = Vector2.new(screenPos.X, screenPos.Y)  
                local distance = (mousePos - screenPos2D).Magnitude  
                  
                if distance < shortestDistance then  
                    shortestDistance = distance  
                    closestPlayer = v  
                end  
            end  
        end  
    end  
      
    return closestPlayer  
end

function aimAt(target)  
    if not target or not target.Character or not target.Character:FindFirstChild("Head") then  
        return  
    end  
      
    local head = target.Character.Head  
    local camera = workspace.CurrentCamera  
      
    if stickyAimbot then  
        -- Smooth/sticky aim  
        local currentCFrame = camera.CFrame  
        local targetPosition = head.Position + Vector3.new(0, 1, 0) -- Aim slightly above head  
        local newCFrame = currentCFrame:Lerp(CFrame.new(camera.CFrame.Position, targetPosition), smoothing)  
        camera.CFrame = newCFrame  
    else  
        -- Instant aim  
        camera.CFrame = CFrame.new(camera.CFrame.Position, head.Position + Vector3.new(0, 1, 0))  
    end  
end

-- UI Functions  
Toggle.MouseButton1Click:Connect(function()  
    aimbotEnabled = not aimbotEnabled  
    if aimbotEnabled then  
        Status.Text = "Status: ON"  
        Status.TextColor3 = Color3.fromRGB(50, 255, 50)  
    else  
        Status.Text = "Status: OFF"  
        Status.TextColor3 = Color3.fromRGB(255, 50, 50)  
    end  
end)

FovSlider.MouseButton1Click:Connect(function()  
    fov = fov + 10  
    if fov > 100 then  
        fov = 20  
    end  
    FovSlider.Text = "FOV: " .. tostring(fov)  
end)

-- Input Handling  
UserInputService.InputBegan:Connect(function(input, gameProcessed)  
    if gameProcessed then return end  
      
    if input.UserInputType == Enum.UserInputType.MouseButton2 then  
        if aimbotEnabled then  
            local target = getClosestPlayer()  
            if target then  
                aimAt(target)  
            end  
        end  
    end  
end)

-- Main loop  
RunService.RenderStepped:Connect(function()  
    if aimbotEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then  
        local target = getClosestPlayer()  
        if target then  
            aimAt(target)  
        end  
    end  
end)

-- UI Dragging  
local dragging = false  
local dragInput, dragStart, startPos

Frame.InputBegan:Connect(function(input)  
    if input.UserInputType == Enum.UserInputType.MouseButton1 then  
        dragging = true  
        dragStart = input.Position  
        startPos = Frame.Position  
          
        input.Changed:Connect(function()  
            if input.UserInputState == Enum.UserInputState.End then  
                dragging = false  
            end  
        end)  
    end  
end)

Frame.InputChanged:Connect(function(input)  
    if input.UserInputType == Enum.UserInputType.MouseMovement then  
        dragInput = input  
    end  
end)

UserInputService.InputChanged:Connect(function(input)  
    if dragging and input == dragInput then  
        local delta = input.Position - dragStart  
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)  
    end  
end)

print("Rivals Aimbot Loaded! UI visible on screen.")  