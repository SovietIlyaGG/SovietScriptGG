--[[
    IlyaHacker Script Menu v7.0 - STAR BUTTON
    Кнопка: Красный круг + Жёлтая звезда ⭐ | 600x300 | Чекбоксы
    GitHub: SovietScriptGG
    Для Delta Exploit Android
--]]

-- Сервисы
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

-- Цвета
local C = {
    BG = Color3.fromRGB(12, 12, 12),
    Frame = Color3.fromRGB(22, 22, 22),
    Frame2 = Color3.fromRGB(30, 30, 30),
    Red = Color3.fromRGB(220, 30, 30),
    RedDark = Color3.fromRGB(160, 20, 20),
    RedLight = Color3.fromRGB(255, 60, 60),
    Yellow = Color3.fromRGB(255, 215, 0),
    White = Color3.fromRGB(235, 235, 235),
    Gray = Color3.fromRGB(130, 130, 130),
    Green = Color3.fromRGB(50, 210, 50),
    TabActive = Color3.fromRGB(220, 30, 30),
    TabInactive = Color3.fromRGB(35, 35, 35),
    CheckOn = Color3.fromRGB(220, 30, 30),
    CheckOff = Color3.fromRGB(50, 50, 50)
}

-- Флаги
local Flags = {
    Carousel = false, AntiBan = false, AntiKick = false,
    InfJump = false, Speed = false, Fly = false,
    ESP = false, Aimbot = false, FullBright = false, NoClip = false,
    DupeWoods = false, DupeItem = false, InfCampfire = false,
    AutoCollectWoods = false, AutoCollectChests = false,
    NightVision = false, GhostMode = false, GodMode = false,
    KillAura = false, ESPMonsters = false,
    AutoSteal = false, AntiStun = false, TeleportItems = false,
    NoCatch = false, GrabAll = false, NoHit = false, WallHack = false,
    AutoGrow = false, AutoWater = false, CollectAll = false
}

-- Переменные для Carousel
local carouselBV, carouselBAV
local menuVisible = false

-- ==================== ФУНКЦИИ ====================

local function ToggleCarousel(val)
    Flags.Carousel = val
    if val then
        spawn(function()
            while Flags.Carousel do
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    local hrp = char.HumanoidRootPart
                    if not carouselBAV or not carouselBAV.Parent then
                        carouselBAV = Instance.new("BodyAngularVelocity")
                        carouselBAV.AngularVelocity = Vector3.new(0, 30, 0)
                        carouselBAV.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                        carouselBAV.P = 100000
                        carouselBAV.Parent = hrp
                    end
                    if not carouselBV or not carouselBV.Parent then
                        carouselBV = Instance.new("BodyVelocity")
                        carouselBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                        carouselBV.P = 50000
                        carouselBV.Parent = hrp
                    end
                    local t = tick() * 10
                    carouselBV.Velocity = Vector3.new(math.sin(t) * 15, math.cos(t * 1.5) * 10, math.cos(t) * 15)
                    local hum = char:FindFirstChild("Humanoid")
                    if hum then hum.PlatformStand = true end
                end
                task.wait()
            end
            if carouselBV then carouselBV:Destroy() carouselBV = nil end
            if carouselBAV then carouselBAV:Destroy() carouselBAV = nil end
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.PlatformStand = false
            end
        end)
    end
end

local function ToggleAntiBan(val) Flags.AntiBan = val end

local function ToggleAntiKick(val)
    Flags.AntiKick = val
    if val then
        local mt = getrawmetatable(game)
        local old = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local m = getnamecallmethod()
            if m == "FireServer" and tostring(self):lower():find("kick") then return nil end
            if self == LocalPlayer and m == "Kick" then return nil end
            return old(self, ...)
        end)
        setreadonly(mt, true)
    end
end

local function ToggleInfJump(val)
    Flags.InfJump = val
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.AutoJumpEnabled = val
    end
end

local function ToggleSpeed(val)
    Flags.Speed = val
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = val and 50 or 16
    end
end

local function ToggleFly(val)
    Flags.Fly = val
    if val then
        spawn(function()
            local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local bv = Instance.new("BodyVelocity", hrp)
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            local bg = Instance.new("BodyGyro", hrp)
            bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bg.CFrame = hrp.CFrame
            while Flags.Fly and hrp.Parent do
                bg.CFrame = Workspace.CurrentCamera.CFrame
                local dir = Vector3.zero
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += Workspace.CurrentCamera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= Workspace.CurrentCamera.CFrame.LookVector end
                bv.Velocity = dir * 60
                task.wait()
            end
            bv:Destroy() bg:Destroy()
        end)
    end
end

local function ToggleFullBright(val)
    Flags.FullBright = val
    Lighting.Brightness = val and 2 or 1
    Lighting.ClockTime = val and 12 or 14
    Lighting.FogEnd = val and 100000 or 1000
    Lighting.GlobalShadows = not val
end

local function ToggleESP(val) Flags.ESP = val end
local function ToggleAimbot(val) Flags.Aimbot = val end

local function ToggleNoClip(val)
    Flags.NoClip = val
    spawn(function()
        while Flags.NoClip do
            local char = LocalPlayer.Character
            if char then
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
            task.wait()
        end
    end)
end

-- 99 Nights
local function ToggleDupeWoods(val) Flags.DupeWoods = val end
local function ToggleDupeItem(val) Flags.DupeItem = val end
local function ToggleInfCampfire(val) Flags.InfCampfire = val end
local function ToggleAutoCollectWoods(val) Flags.AutoCollectWoods = val end
local function ToggleAutoCollectChests(val) Flags.AutoCollectChests = val end
local function ToggleNightVision(val) Flags.NightVision = val; Lighting.Brightness = val and 3 or 1 end
local function ToggleGhostMode(val) Flags.GhostMode = val end
local function ToggleGodMode(val) Flags.GodMode = val end
local function ToggleKillAura(val) Flags.KillAura = val end
local function ToggleESPMonsters(val) Flags.ESPMonsters = val end

-- Brainrot
local function ToggleAutoSteal(val) Flags.AutoSteal = val end
local function ToggleAntiStun(val) Flags.AntiStun = val end
local function ToggleTeleportItems(val) Flags.TeleportItems = val end
local function ToggleNoCatch(val) Flags.NoCatch = val end
local function ToggleGrabAll(val) Flags.GrabAll = val end

local function ToggleNoHit(val)
    Flags.NoHit = val
    if val then
        spawn(function()
            while Flags.NoHit do
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("Humanoid") then
                    char.Humanoid.Health = char.Humanoid.MaxHealth
                    if not char:FindFirstChild("ForceField") then
                        Instance.new("ForceField", char).Visible = false
                    end
                end
                task.wait(0.1)
            end
        end)
    end
end

local function ToggleWallHack(val)
    Flags.WallHack = val
    spawn(function()
        while Flags.WallHack do
            local char = LocalPlayer.Character
            if char then
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
            task.wait()
        end
    end)
end

-- Garden
local function ToggleAutoGrow(val) Flags.AutoGrow = val end
local function ToggleAutoWater(val) Flags.AutoWater = val end
local function ToggleCollectAll(val) Flags.CollectAll = val end

-- ==================== ИНТЕРФЕЙС ====================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "IlyaHackerMenu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ===== КРУГЛАЯ КНОПКА ⭐ =====
local StarButton = Instance.new("TextButton")
StarButton.Name = "StarButton"
StarButton.Size = UDim2.new(0, 55, 0, 55)
StarButton.Position = UDim2.new(1, -70, 0, 100)
StarButton.BackgroundColor3 = C.Red
StarButton.BorderSizePixel = 0
StarButton.Text = "⭐"
StarButton.TextSize = 28
StarButton.Font = Enum.Font.GothamBold
StarButton.TextColor3 = C.Yellow
StarButton.Parent = ScreenGui
StarButton.ZIndex = 10

-- Делаем кнопку круглой
local starCorner = Instance.new("UICorner", StarButton)
starCorner.CornerRadius = UDim.new(1, 0)

-- Красная обводка
local starStroke = Instance.new("UIStroke", StarButton)
starStroke.Thickness = 2
starStroke.Color = Color3.fromRGB(180, 10, 10)

-- Тень
local starShadow = Instance.new("ImageLabel", StarButton)
starShadow.Size = UDim2.new(1, 10, 1, 10)
starShadow.Position = UDim2.new(0, -5, 0, -5)
starShadow.BackgroundTransparency = 1
starShadow.Image = "rbxassetid://6014261993"
starShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
starShadow.ImageTransparency = 0.6
starShadow.ScaleType = Enum.ScaleType.Slice
starShadow.SliceCenter = Rect.new(49, 49, 49, 49)
starShadow.ZIndex = 9

-- ===== ГЛАВНОЕ МЕНЮ 600x300 =====
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 600, 0, 300)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -150)
MainFrame.BackgroundColor3 = C.BG
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.ZIndex = 5
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", MainFrame)
stroke.Thickness = 2
stroke.Color = C.Red

-- ===== ЗАГОЛОВОК =====
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = C.Frame
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local line = Instance.new("Frame")
line.Size = UDim2.new(1, -20, 0, 2)
line.Position = UDim2.new(0, 10, 1, -3)
line.BackgroundColor3 = C.Red
line.BorderSizePixel = 0
line.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 300, 1, -5)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "IlyaHacker Script Menu"
Title.TextColor3 = C.Yellow
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(0, 150, 1, -5)
Version.Position = UDim2.new(1, -160, 0, 0)
Version.BackgroundTransparency = 1
Version.Text = "v7.0 ⭐ SovietScriptGG"
Version.TextColor3 = C.Gray
Version.TextSize = 11
Version.Font = Enum.Font.Gotham
Version.TextXAlignment = Enum.TextXAlignment.Right
Version.Parent = Header

-- ===== ВКЛАДКИ (слева) =====
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(0, 130, 1, -45)
TabBar.Position = UDim2.new(0, 0, 0, 45)
TabBar.BackgroundColor3 = C.Frame
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame

local tabSeparator = Instance.new("Frame")
tabSeparator.Size = UDim2.new(0, 1, 1, -10)
tabSeparator.Position = UDim2.new(1, 0, 0, 5)
tabSeparator.BackgroundColor3 = C.RedDark
tabSeparator.BorderSizePixel = 0
tabSeparator.Parent = TabBar

local TabList = Instance.new("UIListLayout")
TabList.Parent = TabBar
TabList.SortOrder = Enum.SortOrder.LayoutOrder
TabList.Padding = UDim.new(0, 3)

-- ===== КОНТЕНТ =====
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -135, 1, -50)
ContentArea.Position = UDim2.new(0, 135, 0, 50)
ContentArea.BackgroundTransparency = 1
ContentArea.BorderSizePixel = 0
ContentArea.Parent = MainFrame

-- ===== ЧЕКБОКС =====
local function CreateCheckbox(parent, text, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 35)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Parent = parent
    
    local checkbox = Instance.new("Frame")
    checkbox.Size = UDim2.new(0, 22, 0, 22)
    checkbox.Position = UDim2.new(0, 5, 0.5, -11)
    checkbox.BackgroundColor3 = C.CheckOff
    checkbox.BorderSizePixel = 0
    checkbox.Parent = container
    Instance.new("UICorner", checkbox).CornerRadius = UDim.new(0, 4)
    
    local checkmark = Instance.new("TextLabel")
    checkmark.Size = UDim2.new(1, 0, 1, 0)
    checkmark.BackgroundTransparency = 1
    checkmark.Text = "✓"
    checkmark.TextColor3 = C.White
    checkmark.TextSize = 16
    checkmark.Font = Enum.Font.GothamBold
    checkmark.Visible = false
    checkmark.Parent = checkbox
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -35, 1, 0)
    label.Position = UDim2.new(0, 35, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = C.White
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local enabled = false
    local function toggle()
        enabled = not enabled
        if enabled then
            checkbox.BackgroundColor3 = C.CheckOn
            checkmark.Visible = true
            checkmark.TextTransparency = 1
            TweenService:Create(checkmark, TweenInfo.new(0.15), {TextTransparency = 0}):Play()
        else
            checkbox.BackgroundColor3 = C.CheckOff
            checkmark.Visible = false
        end
        callback(enabled)
    end
    
    checkbox.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then toggle() end
    end)
    container.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then toggle() end
    end)
    
    return container
end

-- ===== ВКЛАДКИ =====
local Tabs = {}
local TabData = {
    {name = "🏠  Main", funcs = {
        {"🎡  Carousel", ToggleCarousel},
        {"🛡️  Anti-Ban", ToggleAntiBan},
        {"🚫  Anti-Kick", ToggleAntiKick},
        {"🦘  Inf Jump", ToggleInfJump},
        {"⚡  Speed Hack", ToggleSpeed},
        {"🕊️  Fly", ToggleFly},
        {"👁️  ESP", ToggleESP},
        {"🎯  Aimbot", ToggleAimbot},
        {"💡  FullBright", ToggleFullBright},
        {"👻  NoClip", ToggleNoClip},
    }},
    {name = "🌲  99 Nights", funcs = {
        {"🪵  Dupe Woods", ToggleDupeWoods},
        {"📦  Dupe Item", ToggleDupeItem},
        {"🔥  Inf Campfire", ToggleInfCampfire},
        {"🌲  Auto Collect Woods", ToggleAutoCollectWoods},
        {"📦  Auto Collect Chests", ToggleAutoCollectChests},
        {"👁️  Night Vision", ToggleNightVision},
        {"👻  Ghost Mode", ToggleGhostMode},
        {"🛡️  God Mode", ToggleGodMode},
        {"⚔️  Kill Aura", ToggleKillAura},
        {"👹  ESP Monsters", ToggleESPMonsters},
    }},
    {name = "🧠  Brainrot", funcs = {
        {"🎒  Auto Steal", ToggleAutoSteal},
        {"💪  Anti Stun", ToggleAntiStun},
        {"📍  Teleport Items", ToggleTeleportItems},
        {"🛡️  No Catch", ToggleNoCatch},
        {"🤲  Grab All", ToggleGrabAll},
        {"❤️  No Hit", ToggleNoHit},
        {"🧱  WallHack", ToggleWallHack},
    }},
    {name = "🌻  Garden", funcs = {
        {"🌱  Auto Grow", ToggleAutoGrow},
        {"💧  Auto Water", ToggleAutoWater},
        {"🧺  Collect All", ToggleCollectAll},
    }}
}

for i, tab in ipairs(TabData) do
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(1, -10, 0, 36)
    tabBtn.Position = UDim2.new(0, 5, 0, 0)
    tabBtn.BackgroundColor3 = C.TabInactive
    tabBtn.BorderSizePixel = 0
    tabBtn.Text = tab.name
    tabBtn.TextColor3 = C.White
    tabBtn.TextSize = 13
    tabBtn.Font = Enum.Font.GothamBold
    tabBtn.TextXAlignment = Enum.TextXAlignment.Left
    tabBtn.Parent = TabBar
    Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 5)
    
    local tabContent = Instance.new("ScrollingFrame")
    tabContent.Size = UDim2.new(1, 0, 1, 0)
    tabContent.BackgroundTransparency = 1
    tabContent.BorderSizePixel = 0
    tabContent.CanvasSize = UDim2.new(0, 0, 0, #tab.funcs * 40)
    tabContent.ScrollBarThickness = 3
    tabContent.ScrollBarImageColor3 = C.Red
    tabContent.Visible = (i == 1)
    tabContent.Parent = ContentArea
    
    local contentList = Instance.new("UIListLayout")
    contentList.Parent = tabContent
    contentList.SortOrder = Enum.SortOrder.LayoutOrder
    contentList.Padding = UDim.new(0, 3)
    
    for _, func in ipairs(tab.funcs) do
        CreateCheckbox(tabContent, func[1], func[2])
    end
    
    table.insert(Tabs, {btn = tabBtn, content = tabContent})
    
    tabBtn.MouseButton1Click:Connect(function()
        for j, t in ipairs(Tabs) do
            t.content.Visible = (j == i)
            t.btn.BackgroundColor3 = (j == i) and C.TabActive or C.TabInactive
        end
    end)
end

if Tabs[1] then
    Tabs[1].btn.BackgroundColor3 = C.TabActive
    Tabs[1].content.Visible = true
end

-- ===== ФУТЕР =====
local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, -270, 0, 20)
Footer.Position = UDim2.new(0, 140, 1, -25)
Footer.BackgroundTransparency = 1
Footer.BorderSizePixel = 0
Footer.Parent = MainFrame

local FooterText = Instance.new("TextLabel")
FooterText.Size = UDim2.new(1, 0, 1, 0)
FooterText.BackgroundTransparency = 1
FooterText.Text = "Made by IlyaHacker | SovietScriptGG"
FooterText.TextColor3 = C.Gray
FooterText.TextSize = 10
FooterText.Font = Enum.Font.Gotham
FooterText.TextXAlignment = Enum.TextXAlignment.Left
FooterText.Parent = Footer

-- ===== ЛОГИКА КНОПКИ ⭐ =====
StarButton.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    if menuVisible then
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 600, 0, 300),
            Position = UDim2.new(0.5, -300, 0.5, -150)
        }):Play()
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        task.wait(0.2)
        MainFrame.Visible = false
    end
end)

-- ===== DRAG КНОПКИ =====
local dragging = false
local dragStart = nil
local startPos = nil

StarButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = StarButton.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        StarButton.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ===== УВЕДОМЛЕНИЕ =====
StarterGui:SetCore("SendNotification", {
    Title = "IlyaHacker Script Menu",
    Text = "v7.0 загружен! Нажми ⭐",
    Duration = 3,
    Icon = "rbxassetid://0"
})

print("IlyaHacker Script Menu v7.0 - Loaded!")
print("GitHub: SovietScriptGG")
print("Нажми на красную кнопку ⭐ чтобы открыть меню!")
