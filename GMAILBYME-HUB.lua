
-- GMAILBYME HUB v1.2 PREMIUM
-- Created by GMAILBYME
-- Minimal Edition
-- For authorized Roblox Studio use

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- COLORS
local BG = Color3.fromRGB(17, 17, 20)
local PANEL = Color3.fromRGB(25, 25, 29)
local BUTTON = Color3.fromRGB(35, 35, 40)
local ACTIVE = Color3.fromRGB(65, 65, 75)
local WHITE = Color3.fromRGB(245, 245, 245)
local GRAY = Color3.fromRGB(155, 155, 165)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "GMAILBYME"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(420, 300)
main.Position = UDim2.new(0.5, -210, 0.5, -150)
main.BackgroundColor3 = BG
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(65, 65, 75)
stroke.Thickness = 1
stroke.Parent = main

-- TOP BAR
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
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "GMAILBYME HUB"
title.TextColor3 = WHITE
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local function makeButton(parent, name, text, size, position)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = BUTTON
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 14
    button.Font = Enum.Font.GothamMedium
    button.AutoButtonColor = false
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = ACTIVE
        }):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = BUTTON
        }):Play()
    end)

    return button
end

local close = makeButton(
    top, "Close", "X",
    UDim2.fromOffset(34, 30),
    UDim2.new(1, -42, 0, 9)
)

local minimize = makeButton(
    top, "Minimize", "-",
    UDim2.fromOffset(34, 30),
    UDim2.new(1, -82, 0, 9)
)

-- BODY
local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, 0, 1, -48)
body.Position = UDim2.fromOffset(0, 48)
body.BackgroundTransparency = 1
body.Parent = main

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.fromOffset(110, 235)
sidebar.Position = UDim2.fromOffset(10, 8)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = body

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 9)
sideCorner.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 7)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 10)
sidePadding.Parent = sidebar

-- CONTENT
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -140, 1, -16)
content.Position = UDim2.fromOffset(130, 8)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.Parent = body

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 9)
contentCorner.Parent = content

local pages = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, -20, 1, -20)
    page.Position = UDim2.fromOffset(10, 10)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
    return page
end

local function makeLabel(parent, text, y, size)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, size or 30)
    label.Position = UDim2.fromOffset(0, y)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 15
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

-- MAIN PAGE
local home = createPage("Main")
makeLabel(home, "Welcome to GMAILBYME", 5, 30)
makeLabel(home, "Hub version 1.2 Premium", 42, 25)
makeLabel(home, "Creator: GMAILBYME", 75, 25)
makeLabel(home, "Status: Ready", 108, 25)

-- FUNCTIONS PAGE
local functionsPage = createPage("Functions")
makeLabel(functionsPage, "FUNCTIONS", 0, 30)

local function functionButton(text, y)
    local button = makeButton(
        functionsPage,
        text,
        text,
        UDim2.new(1, 0, 0, 36),
        UDim2.fromOffset(0, y)
    )

    button.MouseButton1Click:Connect(function()
        print("[GMAILBYME] Selected:", text)
    end)

    return button
end

functionButton("Function 1", 40)
functionButton("Function 2", 84)
functionButton("Function 3", 128)

-- SETTINGS PAGE
local settingsPage = createPage("Settings")
makeLabel(settingsPage, "SETTINGS", 0, 30)

local animationsEnabled = true
local soundEnabled = false

local animationButton = makeButton(
    settingsPage, "Animations", "Animations: ON",
    UDim2.new(1, 0, 0, 36),
    UDim2.fromOffset(0, 45)
)

animationButton.MouseButton1Click:Connect(function()
    animationsEnabled = not animationsEnabled
    animationButton.Text = "Animations: " ..
        (animationsEnabled and "ON" or "OFF")
end)

local soundButton = makeButton(
    settingsPage, "Sound", "Sound: OFF",
    UDim2.new(1, 0, 0, 36),
    UDim2.fromOffset(0, 90)
)

soundButton.MouseButton1Click:Connect(function()
    soundEnabled = not soundEnabled
    soundButton.Text = "Sound: " ..
        (soundEnabled and "ON" or "OFF")
end)

-- ABOUT PAGE
local about = createPage("About")
makeLabel(about, "ABOUT", 0, 30)
makeLabel(about, "GMAILBYME HUB", 42, 25)
makeLabel(about, "Version: 1.2 PREMIUM", 75, 25)
makeLabel(about, "Design: Minimal", 108, 25)
makeLabel(about, "Created by GMAILBYME", 141, 25)

-- NAVIGATION
local tabs = {}
local currentPage = "Main"

local function showPage(name)
    currentPage = name

    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end

    for tabName, button in pairs(tabs) do
        button.BackgroundColor3 =
            tabName == name and ACTIVE or BUTTON
    end
end

local tabNames = {
    "Main",
    "Functions",
    "Settings",
    "About"
}

for index, name in ipairs(tabNames) do
    local button = makeButton(
        sidebar,
        name .. "Tab",
        name,
        UDim2.fromOffset(94, 38),
        UDim2.new()
    )

    button.LayoutOrder = index
    tabs[name] = button

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

showPage("Main")

-- MINIMIZE
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized

    main.Size = minimized
        and UDim2.fromOffset(420, 48)
        or UDim2.fromOffset(420, 300)

    minimize.Text = minimized and "+" or "-"
end)

-- CLOSE
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- DRAG WINDOW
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

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("GMAILBYME HUB v1.2 PREMIUM loaded!")
