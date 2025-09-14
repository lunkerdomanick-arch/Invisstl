local plr = game.Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()

-- Create GUI
local screenGui = Instance.new("ScreenGui", game.CoreGui)
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.new(0,0,0)
bg.Parent = screenGui

local button = Instance.new("TextButton")
button.Size = UDim2.new(0,200,0,50)
button.Position = UDim2.new(0.5,-100,0.5,-25)
button.Text = "Invisible"
button.Parent = screenGui

-- Make invisible when clicked
button.MouseButton1Click:Connect(function()
    char = plr.Character
    if char then
        for _,v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Transparency = 1
                v.CanCollide = false
            elseif v:IsA("Decal") then
                v.Transparency = 1
            end
        end
    end
end)
