local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FPSPingGui"
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local fredoka = Font.new(
    "rbxasset://fonts/families/FredokaOne.json",
    Enum.FontWeight.Regular,
    Enum.FontStyle.Normal
)


local helloLabel = Instance.new("TextLabel")
helloLabel.Name = "HelloLabel"
helloLabel.Size = UDim2.new(0, 138, 0, 59)
helloLabel.Position = UDim2.new(0, 0, 0, 0)  
helloLabel.BackgroundTransparency = 1
helloLabel.TextColor3 = Color3.new(0, 0, 0)
helloLabel.TextSize = 25
helloLabel.Text = "Hello"  
helloLabel.FontFace = fredoka
helloLabel.TextXAlignment = Enum.TextXAlignment.Left
helloLabel.TextYAlignment = Enum.TextYAlignment.Top
helloLabel.Parent = screenGui


local meMayLabel = Instance.new("TextLabel")
meMayLabel.Name = "MeMayLabel"
meMayLabel.Position = UDim2.new(0, 0, 0.0730198, 0)  
meMayLabel.Size = UDim2.new(0, 138, 0, 53)
meMayLabel.BackgroundTransparency = 1
meMayLabel.TextColor3 = Color3.new(0, 0, 0)
meMayLabel.TextSize = 25
meMayLabel.Text = "MeMay"  
meMayLabel.FontFace = fredoka
meMayLabel.TextXAlignment = Enum.TextXAlignment.Left
meMayLabel.TextYAlignment = Enum.TextYAlignment.Top
meMayLabel.Parent = screenGui


local frameCount = 0
local lastTime = tick()
local connection

connection = RunService.Heartbeat:Connect(function()
    frameCount = frameCount + 1
end)

task.spawn(function()
    while true do
        task.wait(1)  
        
        local currentTime = tick()
        local deltaTime = currentTime - lastTime
        local currentFPS = math.floor(frameCount / deltaTime + 0.5)
        
        local pingSeconds = player:GetNetworkPing()
        local pingMs = math.floor(pingSeconds * 1000 + 0.5)
        local pingText = (pingMs > 0) and pingMs .. "ms" or "Local"
        
        helloLabel.Text = "FPS: " .. currentFPS
        meMayLabel.Text = "Ping: " .. pingText
        
        frameCount = 0
        lastTime = currentTime
    end
end)

player.AncestryChanged:Connect(function()
    if connection then connection:Disconnect() end
end)