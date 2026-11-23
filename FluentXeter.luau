setclipboard("https://discord.com/invite/E2N7w35zkt")

local L0 = Instance.new("BlurEffect")
L0.Size = 100
L0.Enabled = true
L0.Parent = game.Lighting

if not game.CoreGui:FindFirstChild("L1") then
    local L1 = Instance.new("ScreenGui")
    L1.Name = "L1"
    L1.Parent = game.CoreGui
    L1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local L5 = Instance.new("TextLabel")
    L5.Parent = L1
    L5.AnchorPoint = Vector2.new(0.5, 0.5)
    L5.Position = UDim2.new(0.5, 0, 0.25, 0)
    L5.Size = UDim2.new(0, 700, 0, 50)
    L5.BackgroundTransparency = 1
    L5.Font = Enum.Font.GothamBold
    L5.Text = "English: Script outdated. Join Discord to get new scripts."
    L5.TextColor3 = Color3.fromRGB(255, 255, 255)
    L5.TextSize = 26
    L5.TextWrapped = true

    local L6 = Instance.new("TextLabel")
    L6.Parent = L1
    L6.AnchorPoint = Vector2.new(0.5, 0.5)
    L6.Position = UDim2.new(0.5, 0, 0.40, 0)
    L6.Size = UDim2.new(0, 700, 0, 50)
    L6.BackgroundTransparency = 1
    L6.Font = Enum.Font.GothamBold
    L6.Text = "Việt: Script đã lỗi thời. Vui lòng vào Discord để nhận script mới."
    L6.TextColor3 = Color3.fromRGB(255, 255, 255)
    L6.TextSize = 26
    L6.TextWrapped = true

    local L2 = Instance.new("TextButton")
    L2.Parent = L1
    L2.AnchorPoint = Vector2.new(0.5, 0)
    L2.Position = UDim2.new(0.5, 0, 0.52, 0)
    L2.Size = UDim2.new(0, 260, 0, 55)
    L2.BackgroundColor3 = Color3.fromRGB(255, 221, 51)
    L2.Font = Enum.Font.GothamBold
    L2.Text = "📋 Copy Discord Link"
    L2.TextColor3 = Color3.fromRGB(0, 0, 0)
    L2.TextSize = 24

    local L3 = Instance.new("UICorner", L2)
    L3.CornerRadius = UDim.new(0, 14)

    L2.MouseEnter:Connect(function()
        L2.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
    end)
    L2.MouseLeave:Connect(function()
        L2.BackgroundColor3 = Color3.fromRGB(255, 221, 51)
    end)

    L2.MouseButton1Click:Connect(function()
        setclipboard("https://discord.com/invite/E2N7w35zkt")
        L2.Text = "✅ Copied!"
        task.wait(1.2)
        L2.Text = "📋 Copy Discord Link"
    end)
end

repeat task.wait() until game:IsLoaded()
for _, v in next, getconnections(game:GetService("Players").LocalPlayer.Idled) do
    v:Disable()
end