
--[[
    GMAILBYME HUB v1.4
    Created by GMAILBYME (Trigonal)
    Mobile GUI Edition
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем предыдущую копию GUI
local oldGui = playerGui:FindFirstChild("GMAILBYME_v14")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "GMAILBYME_v14"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local GOLD = Color3.fromRGB(255, 190, 55)
local DARK = Color3.fromRGB(20, 20, 25)
local PANEL = Color3.fromRGB(30, 30, 37)
local WHITE = Color3.fromRGB(245, 245, 245)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 330, 0, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = GOLD
stroke.Thickness = 1.5
stroke.Parent = main

-- Верхняя панель
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = PANEL
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = top

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "GMAILBYME HUB"
title.TextColor3 = GOLD
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 36, 0, 32)
minimize.Position = UDim2.new(1, -82, 0, 8)
minimize.BackgroundColor3 = DARK
minimize.Text = "—"
minimize.TextColor3 = WHITE
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 36, 0, 32)
close.Position = UDim2.new(1, -42, 0, 8)
close.BackgroundColor3 = Color3.fromRGB(130, 40, 40)
close.Text = "X"
close.TextColor3 = WHITE
close.TextSize = 15
close.Font = Enum.Font.GothamBold
close.Parent = top

-- Перетаскивание окна мышью и касанием
local dragging = false
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

top.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Уведомление
local notice = Instance.new("TextLabel")
notice.Size = UDim2.new(1, -20, 0, 35)
notice.Position = UDim2.new(0, 10, 1, -43)
notice.BackgroundColor3 = PANEL
notice.TextColor3 = WHITE
notice.TextSize = 12
notice.Font = Enum.Font.Gotham
notice.Text = "GMAILBYME HUB v1.4"
notice.Parent = main

local noticeCorner = Instance.new("UICorner")
noticeCorner.CornerRadius = UDim.new(0, 7)
noticeCorner.Parent = notice

local function notify(message)
    notice.Text = message
end

-- Навигация
local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(0, 92, 1, -105)
tabs.Position = UDim2.new(0, 10, 0, 58)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding = UDim.new(0, 7)
tabLayout.Parent = tabs

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -115, 1, -105)
content.Position = UDim2.new(0, 105, 0, 58)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 9)
contentCorner.Parent = content

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        child:Destroy()
    end
end

local function addButton(label, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -16, 0, 39)
    button.BackgroundColor3 = DARK
    button.TextColor3 = WHITE
    button.TextSize = 12
    button.Font = Enum.Font.GothamSemibold
    button.Text = label
    button.AutoButtonColor = true
    button.Parent = content

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local function showPage(name)
    clearContent()

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 7)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = content

    if name == "Main" then
        addButton("RESPAWN", function()
            notify("Respawn: требуется серверный обработчик")
        end)

        addButton("LEVEL / XP FARM", function()
            notify("XP: требуется разрешённая серверная логика")
        end)

        addButton("BLACKHOLE GAMEPASS", function()
            notify("Blackhole: требуется проверка владельца игры")
        end)

    elseif name == "Servers" then
        addButton("PRO SERVER", function()
            notify("Pro Server: серверная интеграция не подключена")
        end)

        addButton("TEAMS SERVER", function()
            notify("Teams Server: серверная интеграция не подключена")
        end)

        addButton("CLASSIC SERVER", function()
            notify("Classic Server: серверная интеграция не подключена")
        end)

    elseif name == "Settings" then
        addButton("GOLD THEME: ON", function()
            if stroke.Color == GOLD then
                stroke.Color = WHITE
                notify("Белая тема включена")
            else
                stroke.Color = GOLD
                notify("Золотая тема включена")
            end
        end)

    elseif name == "About" then
        local about = Instance.new("TextLabel")
        about.Size = UDim2.new(1, -16, 0, 100)
        about.BackgroundTransparency = 1
        about.TextColor3 = WHITE
        about.TextSize = 14
        about.Font = Enum.Font.GothamBold
        about.TextWrapped = true
        about.Text = "GMAILBYME HUB v1.4\nCreated by GMAILBYME\n(Trigonal)"
        about.Parent = content
    end
end

local function addTab(name, label)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 40)
    button.BackgroundColor3 = PANEL
    button.TextColor3 = WHITE
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Text = label
    button.Parent = tabs

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    button.MouseButton1Click:Connect(function()
        showPage(name)
        notify(name .. " opened")
    end)
end

addTab("Main", "MAIN")
addTab("Servers", "SERVERS")
addTab("Settings", "SETTINGS")
addTab("About", "ABOUT")

-- Сворачивание
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    tabs.Visible = not minimized
    content.Visible = not minimized
    notice.Visible = not minimized
    main.Size = minimized and UDim2.new(0, 330, 0, 48)
        or UDim2.new(0, 330, 0, 390)
    minimize.Text = minimized and "+" or "—"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

showPage("Main")
notify("Welcome to GMAILBYME HUB v1.4")
