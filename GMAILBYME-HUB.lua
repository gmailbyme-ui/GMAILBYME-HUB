
-- GMAILBYME HUB v1.1 NEON EDITION
-- Created by GMAILBYME

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- SCREEN GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GMAILBYME"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- MAIN WINDOW
local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(420, 300)
frame.Position = UDim2.new(0.5, -210, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(13, 17, 27)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(0, 200, 255)
frameStroke.Thickness = 2
frameStroke.Parent = frame

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 0, 50)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "GMAILBYME HUB"
title.TextColor3 = Color3.fromRGB(50, 220, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Active = true
title.Parent = frame

-- CLOSE BUTTON
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(35, 35)
closeButton.Position = UDim2.new(1, -42, 0, 7)
closeButton.BackgroundColor3 = Color3.fromRGB(170, 45, 55)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- MINIMIZE BUTTON
local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.fromOffset(35, 35)
minimizeButton.Position = UDim2.new(1, -84, 0, 7)
minimizeButton.BackgroundColor3 = Color3.fromRGB(35, 75, 100)
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.new(1, 1, 1)
minimizeButton.TextSize = 22
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.Parent = frame

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minimizeButton

-- BODY
local body = Instance.new("Frame")
body.Name = "Body"
body.Position = UDim2.fromOffset(10, 58)
body.Size = UDim2.new(1, -20, 1, -68)
body.BackgroundTransparency = 1
body.Parent = frame

-- SIDE MENU
local menu = Instance.new("Frame")
menu.Size = UDim2.fromOffset(112, 220)
menu.BackgroundTransparency = 1
menu.Parent = body

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(122, 0)
content.Size = UDim2.new(1, -122, 1, 0)
content.BackgroundColor3 = Color3.fromRGB(20, 27, 40)
content.BorderSizePixel = 0
content.Parent = body

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 10)
contentCorner.Parent = content

local contentStroke = Instance.new("UIStroke")
contentStroke.Color = Color3.fromRGB(0, 160, 220)
contentStroke.Thickness = 1.5
contentStroke.Parent = content

-- PAGES
local function createPage(name, message)
    local page = Instance.new("TextLabel")
    page.Name = name
    page.Size = UDim2.new(1, -20, 1, -20)
    page.Position = UDim2.fromOffset(10, 10)
    page.BackgroundTransparency = 1
    page.Text = message
    page.TextColor3 = Color3.fromRGB(225, 240, 255)
    page.TextSize = 17
    page.Font = Enum.Font.Gotham
    page.TextWrapped = true
    page.Visible = false
    page.Parent = content
    return page
end

local pages = {
    Main = createPage("Main", "Welcome, " .. player.Name .. "!"),
    Functions = createPage("Functions", "Your functions will be here."),
    Settings = createPage("Settings", "GMAILBYME HUB Settings"),
    About = createPage("About", "GMAILBYME HUB v1.1\nNEON EDITION")
}

pages.Main.Visible = true

-- TAB BUTTONS
local tabs = {}
local selectedTab = "Main"

local function createTab(name, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(112, 42)
    button.Position = UDim2.fromOffset(0, position)
    button.BackgroundColor3 = Color3.fromRGB(30, 38, 52)
    button.BorderSizePixel = 0
    button.Text = name
    button.TextColor3 = Color3.fromRGB(180, 210, 225)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = menu

    local tabCorner = Instance.new("UICorner")
    tabCorner.CornerRadius = UDim.new(0, 8)
    tabCorner.Parent = button

    local tabStroke = Instance.new("UIStroke")
    tabStroke.Color = Color3.fromRGB(0, 170, 220)
    tabStroke.Thickness = 1
    tabStroke.Transparency = 0.4
    tabStroke.Parent = button

    tabs[name] = button

    button.MouseButton1Click:Connect(function()
        selectedTab = name

        for tabName, tab in pairs(tabs) do
            local active = tabName == name

            TweenService:Create(
                tab,
                TweenInfo.new(0.2),
                {
                    BackgroundColor3 = active
                        and Color3.fromRGB(0, 110, 155)
                        or Color3.fromRGB(30, 38, 52)
                }
            ):Play()

            pages[tabName].Visible = active
        end
    end)

    return button
end

createTab("Main", 0)
createTab("Functions", 50)
createTab("Settings", 100)
createTab("About", 150)

-- INITIAL TAB
tabs.Main.BackgroundColor3 = Color3.fromRGB(0, 110, 155)

-- MINIMIZE / RESTORE
local minimized = false

minimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized

    body.Visible = not minimized

    if minimized then
        frame.Size = UDim2.fromOffset(420, 50)
        minimizeButton.Text = "+"
    else
        frame.Size = UDim2.fromOffset(420, 300)
        minimizeButton.Text = "-"
    end
end)

-- DRAG WINDOW
local dragging = false
local dragInput
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart

        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

print("GMAILBYME HUB v1.1 NEON EDITION LOADED")
