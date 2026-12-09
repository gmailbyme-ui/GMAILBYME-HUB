
-- GMAILBYME HUB v1.0
-- Created by GMAILBYME

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GMAILBYME"
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Active = true
frame.Name = "Main"
frame.Size = UDim2.fromOffset(300, 220)
frame.Position = UDim2.new(0.5, -150, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "GMAILBYME HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = frame

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(10, 65)
status.Size = UDim2.new(1, -20, 0, 35)
status.BackgroundTransparency = 1
status.Text = "Welcome, " .. player.Name
status.TextColor3 = Color3.fromRGB(180, 180, 190)
status.TextSize = 14
status.Parent = frame

screenGui.Parent = player:WaitForChild("PlayerGui")
-- CLOSE BUTTON
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(35, 35)
closeButton.Position = UDim2.new(1, -40, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = frame

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- MINIMIZE BUTTON
local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.fromOffset(35, 35)
minimizeButton.Position = UDim2.new(1, -80, 0, 5)
minimizeButton.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.new(1, 1, 1)
minimizeButton.TextSize = 22
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.Parent = frame

-- SIDE MENU
local menu = Instance.new("Frame")
menu.Name = "SideMenu"
menu.Size = UDim2.fromOffset(100, 165)
menu.Position = UDim2.fromOffset(10, 55)
menu.BackgroundTransparency = 1
menu.Parent = frame

local function createTab(name, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(95, 35)
    button.Position = UDim2.fromOffset(0, position)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.Gotham
    button.Parent = menu
    return button
end

local mainTab = createTab("Main", 0)
local functionsTab = createTab("Functions", 42)
local settingsTab = createTab("Settings", 84)
local aboutTab = createTab("About", 126)
-- CONTENT PAGES
local content = Instance.new("Frame")
content.Size = UDim2.fromOffset(175, 155)
content.Position = UDim2.fromOffset(115, 55)
content.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
content.Parent = frame

local function createPage(name, message)
    local page = Instance.new("TextLabel")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Text = message
    page.TextColor3 = Color3.new(1, 1, 1)
    page.TextSize = 16
    page.Font = Enum.Font.Gotham
    page.TextWrapped = true
    page.Visible = false
    page.Parent = content
    return page
end

local mainPage = createPage("Main", "Welcome to GMAILBYME HUB!")
local functionsPage = createPage("Functions", "Your functions will be here.")
local settingsPage = createPage("Settings", "Settings")
local aboutPage = createPage("About", "GMAILBYME HUB v1.0")

mainPage.Visible = true

local function showPage(selectedPage)
    mainPage.Visible = false
    functionsPage.Visible = false
    settingsPage.Visible = false
    aboutPage.Visible = false
    selectedPage.Visible = true
end

mainTab.MouseButton1Click:Connect(function()
    showPage(mainPage)
end)

functionsTab.MouseButton1Click:Connect(function()
    showPage(functionsPage)
end)

settingsTab.MouseButton1Click:Connect(function()
    showPage(settingsPage)
end)

aboutTab.MouseButton1Click:Connect(function()
    showPage(aboutPage)
end)
-- DRAG GUI
local UserInputService = game:GetService("UserInputService")

local dragging = false
local dragInput
local dragStart
local startPosition

title.Active = true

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

frame.InputChanged:Connect(function(input)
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
-- MINIMIZE FIX
local minimized = false

minimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized

    menu.Visible = not minimized
    content.Visible = not minimized
    status.Visible = not minimized

    if minimized then
        frame.Size = UDim2.fromOffset(300, 50)
        minimizeButton.Text = "+"
    else
        frame.Size = UDim2.fromOffset(300, 220)
        minimizeButton.Text = "-"
    end
end)
