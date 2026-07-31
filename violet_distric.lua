-- ============================================================
-- VIOLENT DISTRICT — KILLER VEIL MODE [NyX]
-- Predictive AI Chase + Auto Hook + Lynx Hub GUI
-- ============================================================

local NyX = {
    Name = "Violent District Veil Mode",
    Version = "7.0"
}

print("════════════════════════════════════")
print("  VIOLENT DISTRICT — VEIL MODE")
print("  Predictive AI Chase + Auto Hook")
print("  Made by NyX")
print("════════════════════════════════════")

-- ============================================================
-- SERVICES
-- ============================================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Camera = workspace.CurrentCamera

-- ============================================================
-- CREATE GUI (LYNX HUB STYLE)
-- ============================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.Name = "NyX_VeilGUI"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ===== MAIN FRAME =====
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 25)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Position = UDim2.new(0.5, -320, 0.25, -200)
MainFrame.Size = UDim2.new(0, 640, 0, 480)
MainFrame.Active = true

-- ===== SHADOW =====
local Shadow = Instance.new("Frame")
Shadow.Parent = MainFrame
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.7
Shadow.BorderSizePixel = 0
Shadow.Position = UDim2.new(0, 10, 0, 10)
Shadow.Size = UDim2.new(1, 20, 1, 20)
Shadow.ZIndex = 0

local ShadowCorner = Instance.new("UICorner")
ShadowCorner.Parent = Shadow
ShadowCorner.CornerRadius = UDim.new(0, 16)

-- ===== CORNER =====
local MainCorner = Instance.new("UICorner")
MainCorner.Parent = MainFrame
MainCorner.CornerRadius = UDim.new(0, 16)

-- ===== STROKE =====
local Stroke = Instance.new("UIStroke")
Stroke.Parent = MainFrame
Stroke.Color = Color3.fromRGB(180, 60, 60)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.4

-- ============================================================
-- TITLE BAR
-- ============================================================

local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 20, 30)
TitleBar.BackgroundTransparency = 0.2
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.Position = UDim2.new(0, 0, 0, 0)

local TitleCorner = Instance.new("UICorner")
TitleCorner.Parent = TitleBar
TitleCorner.CornerRadius = UDim.new(0, 16)

-- ===== ICON =====
local Icon = Instance.new("TextLabel")
Icon.Parent = TitleBar
Icon.BackgroundTransparency = 1
Icon.Size = UDim2.new(0, 40, 1, 0)
Icon.Position = UDim2.new(0, 10, 0, 0)
Icon.Text = "👁️"
Icon.TextColor3 = Color3.fromRGB(255, 100, 100)
Icon.TextSize = 22
Icon.Font = Enum.Font.GothamBold

-- ===== TITLE =====
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TitleBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Size = UDim2.new(0, 250, 1, 0)
TitleLabel.Position = UDim2.new(0, 55, 0, 0)
TitleLabel.Text = "NyX | Veil Killer Mode"
TitleLabel.TextColor3 = Color3.fromRGB(255, 200, 200)
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Font = Enum.Font.GothamSemibold

-- ===== SUBTITLE =====
local SubLabel = Instance.new("TextLabel")
SubLabel.Parent = TitleBar
SubLabel.BackgroundTransparency = 1
SubLabel.Size = UDim2.new(0, 180, 1, 0)
SubLabel.Position = UDim2.new(0, 290, 0, 0)
SubLabel.Text = "| Predictive AI Chase"
SubLabel.TextColor3 = Color3.fromRGB(200, 150, 150)
SubLabel.TextSize = 12
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.Font = Enum.Font.Gotham

-- ===== MINIMIZE =====
local MinButton = Instance.new("TextButton")
MinButton.Parent = TitleBar
MinButton.BackgroundColor3 = Color3.fromRGB(60, 35, 45)
MinButton.BackgroundTransparency = 0.5
MinButton.BorderSizePixel = 0
MinButton.Size = UDim2.new(0, 30, 0, 30)
MinButton.Position = UDim2.new(1, -75, 0, 7)
MinButton.Text = "─"
MinButton.TextColor3 = Color3.fromRGB(200, 200, 230)
MinButton.TextSize = 20
MinButton.Font = Enum.Font.GothamBold

local MinCorner = Instance.new("UICorner")
MinCorner.Parent = MinButton
MinCorner.CornerRadius = UDim.new(1, 0)

-- ===== CLOSE =====
local CloseButton = Instance.new("TextButton")
CloseButton.Parent = TitleBar
CloseButton.BackgroundColor3 = Color3.fromRGB(100, 35, 35)
CloseButton.BackgroundTransparency = 0.5
CloseButton.BorderSizePixel = 0
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -38, 0, 7)
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.fromRGB(255, 180, 180)
CloseButton.TextSize = 16
CloseButton.Font = Enum.Font.GothamBold

local CloseCorner = Instance.new("UICorner")
CloseCorner.Parent = CloseButton
CloseCorner.CornerRadius = UDim.new(1, 0)

-- ============================================================
-- TAB SYSTEM
-- ============================================================

local TabBar = Instance.new("Frame")
TabBar.Parent = MainFrame
TabBar.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
TabBar.BackgroundTransparency = 0.3
TabBar.BorderSizePixel = 0
TabBar.Size = UDim2.new(1, 0, 0, 40)
TabBar.Position = UDim2.new(0, 0, 0, 45)

local TabLayout = Instance.new("UIListLayout")
TabLayout.Parent = TabBar
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local Tabs = {}
local CurrentTab = nil

-- ===== FUNCTION BUAT TAB =====
function CreateTab(name, icon)
    local btn = Instance.new("TextButton")
    btn.Parent = TabBar
    btn.BackgroundColor3 = Color3.fromRGB(35, 25, 45)
    btn.BackgroundTransparency = 0.3
    btn.BorderSizePixel = 0
    btn.Size = UDim2.new(0, 120, 0, 30)
    btn.Position = UDim2.new(0, 5, 0, 5)
    btn.Text = icon .. " " .. name
    btn.TextColor3 = Color3.fromRGB(200, 200, 230)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamSemibold
    btn.AutoButtonColor = false
    
    local corner = Instance.new("UICorner")
    corner.Parent = btn
    corner.CornerRadius = UDim.new(0, 8)
    
    return btn
end

-- ===== CONTENT FRAME =====
local ContentFrame = Instance.new("Frame")
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Size = UDim2.new(1, -20, 1, -95)
ContentFrame.Position = UDim2.new(0, 10, 0, 90)

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Parent = ContentFrame
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.Size = UDim2.new(1, 0, 1, 0)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 700)
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 40, 40)

local ListLayout = Instance.new("UIListLayout")
ListLayout.Parent = ScrollFrame
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Padding = UDim.new(0, 8)

-- ============================================================
-- UI FUNCTIONS
-- ============================================================

function CreateToggle(parent, text, default, desc, callback)
    local Frame = Instance.new("Frame")
    Frame.Parent = parent
    Frame.BackgroundColor3 = Color3.fromRGB(30, 22, 38)
    Frame.BackgroundTransparency = 0.2
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.new(1, 0, 0, 38)
    
    local Corner = Instance.new("UICorner")
    Corner.Parent = Frame
    Corner.CornerRadius = UDim.new(0, 8)
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Size = UDim2.new(0.65, 0, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(220, 210, 230)
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Font = Enum.Font.Gotham
    
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Parent = Frame
    ToggleBtn.BackgroundColor3 = default and Color3.fromRGB(180, 60, 80) or Color3.fromRGB(50, 38, 50)
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Size = UDim2.new(0, 50, 0, 26)
    ToggleBtn.Position = UDim2.new(1, -58, 0, 6)
    ToggleBtn.Text = default and "ON" or "OFF"
    ToggleBtn.TextColor3 = Color3.fromRGB(200, 200, 230)
    ToggleBtn.TextSize = 11
    ToggleBtn.Font = Enum.Font.GothamBold
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.Parent = ToggleBtn
    ToggleCorner.CornerRadius = UDim.new(1, 0)
    
    local state = default
    
    ToggleBtn.MouseButton1Click:Connect(function()
        state = not state
        ToggleBtn.BackgroundColor3 = state and Color3.fromRGB(180, 60, 80) or Color3.fromRGB(50, 38, 50)
        ToggleBtn.Text = state and "ON" or "OFF"
        callback(state)
    end)
    
    return { Frame = Frame, Toggle = ToggleBtn, SetState = function(s) state = s end }
end

function CreateSlider(parent, text, min, max, default, desc, callback)
    local Frame = Instance.new("Frame")
    Frame.Parent = parent
    Frame.BackgroundColor3 = Color3.fromRGB(30, 22, 38)
    Frame.BackgroundTransparency = 0.2
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.new(1, 0, 0, 52)
    
    local Corner = Instance.new("UICorner")
    Corner.Parent = Frame
    Corner.CornerRadius = UDim.new(0, 8)
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Size = UDim2.new(0.6, 0, 0, 20)
    Label.Position = UDim2.new(0, 12, 0, 4)
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(220, 210, 230)
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Font = Enum.Font.Gotham
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Parent = Frame
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Size = UDim2.new(0.3, 0, 0, 20)
    ValueLabel.Position = UDim2.new(0.7, 0, 0, 4)
    ValueLabel.Text = tostring(default)
    ValueLabel.TextColor3 = Color3.fromRGB(255, 150, 150)
    ValueLabel.TextSize = 13
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.Font = Enum.Font.Gotham
    
    local Slider = Instance.new("Frame")
    Slider.Parent = Frame
    Slider.BackgroundColor3 = Color3.fromRGB(40, 30, 50)
    Slider.BorderSizePixel = 0
    Slider.Size = UDim2.new(0.9, 0, 0, 6)
    Slider.Position = UDim2.new(0, 12, 0, 32)
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.Parent = Slider
    SliderCorner.CornerRadius = UDim.new(1, 0)
    
    local Fill = Instance.new("Frame")
    Fill.Parent = Slider
    Fill.BackgroundColor3 = Color3.fromRGB(180, 60, 80)
    Fill.BorderSizePixel = 0
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.Parent = Fill
    FillCorner.CornerRadius = UDim.new(1, 0)
    
    local value = default
    
    local function updateSlider(newVal)
        value = math.clamp(newVal, min, max)
        Fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
        ValueLabel.Text = tostring(math.round(value))
        callback(value)
    end
    
    Slider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local x = (input.Position.X - Slider.AbsolutePosition.X) / Slider.AbsoluteSize.X
            local newVal = min + (max - min) * math.clamp(x, 0, 1)
            updateSlider(newVal)
        end
    end)
    
    Slider.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            local x = (input.Position.X - Slider.AbsolutePosition.X) / Slider.AbsoluteSize.X
            local newVal = min + (max - min) * math.clamp(x, 0, 1)
            updateSlider(newVal)
        end
    end)
    
    return { Frame = Frame, SetValue = updateSlider }
end

function CreateLabel(parent, text, color)
    local Frame = Instance.new("Frame")
    Frame.Parent = parent
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(1, 0, 0, 24)
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Size = UDim2.new(1, 0, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.Text = text
    Label.TextColor3 = color or Color3.fromRGB(255, 200, 200)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Font = Enum.Font.Gotham
    
    return Frame
end

-- ============================================================
-- DRAGGABLE
-- ============================================================

local dragging = false
local dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- ============================================================
-- MINIMIZE / CLOSE
-- ============================================================

local minimized = false
local targetSize = 480

MinButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 640, 0, 45)
        }):Play()
        MinButton.Text = "□"
        ContentFrame.Visible = false
        TabBar.Visible = false
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 640, 0, targetSize)
        }):Play()
        MinButton.Text = "─"
        wait(0.3)
        ContentFrame.Visible = true
        TabBar.Visible = true
    end
end)

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ============================================================
-- TAB CREATION
-- ============================================================

local tab1 = CreateTab("Predator", "🎯")
local tab2 = CreateTab("Settings", "⚙️")
local tab3 = CreateTab("Stats", "📊")

local tabContents = {}

function SwitchTab(tab, frame)
    for _, v in pairs(tabContents) do
        v.Visible = false
    end
    frame.Visible = true
    for _, btn in pairs(Tabs) do
        btn.BackgroundColor3 = Color3.fromRGB(35, 25, 45)
        btn.TextColor3 = Color3.fromRGB(200, 200, 230)
    end
    tab.BackgroundColor3 = Color3.fromRGB(180, 60, 80)
    tab.TextColor3 = Color3.fromRGB(255, 255, 255)
end

-- ============================================================
-- TAB 1: PREDATOR (PREDICTION + CHASE)
-- ============================================================

local Tab1Frame = Instance.new("Frame")
Tab1Frame.Parent = ScrollFrame
Tab1Frame.BackgroundTransparency = 1
Tab1Frame.Size = UDim2.new(1, 0, 0, 700)
tabContents[tab1] = Tab1Frame

-- ===== PREDICTION INFO =====
CreateLabel(Tab1Frame, "══ PREDICTIVE AI CHASE ══", Color3.fromRGB(255, 150, 150))

CreateLabel(Tab1Frame, "Auto target survivor terdekat + prediksi pergerakan", Color3.fromRGB(180, 170, 200))

-- ===== TOGGLES =====
local ToggleAutoChase = CreateToggle(Tab1Frame, "🎯 Auto Chase Target", true, nil, function(state)
    Config.AutoChase = state
end)

local TogglePrediction = CreateToggle(Tab1Frame, "🔮 Predictive AI (Prediksi Gerak)", true, nil, function(state)
    Config.Prediction = state
end)

local ToggleAutoHook = CreateToggle(Tab1Frame, "🪝 Auto Hook (Smart Timing)", true, nil, function(state)
    Config.AutoHook = state
end)

local ToggleAutoLobi = CreateToggle(Tab1Frame, "🚪 Auto Lobi After Sweep", true, nil, function(state)
    Config.AutoLobi = state
end)

-- ===== SLIDERS =====
local SliderHookRange = CreateSlider(Tab1Frame, "🎯 Hook Range", 10, 50, 30, "Jarak hook", function(value)
    Config.HookRange = value
end)

local SliderChaseSpeed = CreateSlider(Tab1Frame, "🏃 Chase Speed Multiplier", 1, 3, 1.5, "Kecepatan ngejar", function(value)
    Config.ChaseSpeed = value
end)

local SliderPredictionTime = CreateSlider(Tab1Frame, "⏱️ Prediction Time (detik)", 0.5, 3, 1.5, "Prediksi ke depan", function(value)
    Config.PredictionTime = value
end)

-- ============================================================
-- TAB 2: SETTINGS
-- ============================================================

local Tab2Frame = Instance.new("Frame")
Tab2Frame.Parent = ScrollFrame
Tab2Frame.BackgroundTransparency = 1
Tab2Frame.Size = UDim2.new(1, 0, 0, 700)
Tab2Frame.Visible = false
tabContents[tab2] = Tab2Frame

CreateLabel(Tab2Frame, "══ KILLER SETTINGS ══", Color3.fromRGB(255, 150, 150))

local ToggleKillAura = CreateToggle(Tab2Frame, "💀 Kill Aura (Damage Radius)", false, nil, function(state)
    Config.KillAura = state
end)

local ToggleWallCheck = CreateToggle(Tab2Frame, "🧱 Wall Check (Hindari Tembok)", true, nil, function(state)
    Config.WallCheck = state
end)

local ToggleAutoParry = CreateToggle(Tab2Frame, "🛡️ Auto Parry (Block Attack)", true, nil, function(state)
    Config.AutoParry = state
end)

local SliderDamageRange = CreateSlider(Tab2Frame, "💥 Kill Aura Range", 5, 20, 10, "Radius damage", function(value)
    Config.DamageRange = value
end)

-- ============================================================
-- TAB 3: STATS
-- ============================================================

local Tab3Frame = Instance.new("Frame")
Tab3Frame.Parent = ScrollFrame
Tab3Frame.BackgroundTransparency = 1
Tab3Frame.Size = UDim2.new(1, 0, 0, 700)
Tab3Frame.Visible = false
tabContents[tab3] = Tab3Frame

CreateLabel(Tab3Frame, "══ STATS & INFO ══", Color3.fromRGB(255, 150, 150))

local StatsLabels = {}

for i, text in ipairs({
    "📊 Total Target Killed: 0",
    "⚡ Bolts Collected: 0",
    "📈 Level: 0",
    "🎯 Hook Accuracy: 0%",
    "⏱️ Match Time: 0s"
}) do
    local lbl = CreateLabel(Tab3Frame, text, Color3.fromRGB(200, 190, 220))
    table.insert(StatsLabels, lbl)
end

-- ============================================================
-- TAB SWITCH
-- ============================================================

Tabs = {tab1, tab2, tab3}
SwitchTab(tab1, Tab1Frame)

tab1.MouseButton1Click:Connect(function() SwitchTab(tab1, Tab1Frame) end)
tab2.MouseButton1Click:Connect(function() SwitchTab(tab2, Tab2Frame) end)
tab3.MouseButton1Click:Connect(function() SwitchTab(tab3, Tab3Frame) end)

-- ============================================================
-- CONFIG
-- ============================================================

local Config = {
    AutoChase = true,
    Prediction = true,
    AutoHook = true,
    AutoLobi = true,
    KillAura = false,
    WallCheck = true,
    AutoParry = true,
    HookRange = 30,
    ChaseSpeed = 1.5,
    PredictionTime = 1.5,
    DamageRange = 10
}

-- ============================================================
-- 🔥 PREDICTIVE AI CHASE CORE
-- ============================================================

local target = nil
local lastPositions = {}

-- ===
