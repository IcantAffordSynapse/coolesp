-- Services
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local hiddenUI = gethui or get_hidden_gui

getgenv().ToggleKey = Enum.KeyCode.K

local mainGui = Instance.new("ScreenGui")
mainGui.DisplayOrder = 9999999
if hiddenUI then
    mainGui.Parent = hiddenUI()
else
    mainGui.Parent = CoreGui
end

local lib = {}

function lib:Window(winName)
    local MainWindow
    if winName == "config" then
        MainWindow = Instance.new("CanvasGroup")
        MainWindow.Name = "MainWindow"
        MainWindow.Position = UDim2.new(0.006180469878017902, 0, 0.012484394945204258, 0)
        MainWindow.BorderColor3 = Color3.fromRGB(0, 0, 0)
        MainWindow.Size = UDim2.new(0, 337, 0, 430)
        MainWindow.BorderSizePixel = 0
        MainWindow.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        MainWindow.Parent = mainGui

        local TopBar = Instance.new("Frame")
        TopBar.Name = "TopBar"
        TopBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TopBar.Size = UDim2.new(0, 337, 0, 43)
        TopBar.BorderSizePixel = 0
        TopBar.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        TopBar.Parent = MainWindow

        local WindowTitle = Instance.new("TextLabel")
        WindowTitle.TextWrapped = true
        WindowTitle.Name = "WindowTitle"
        WindowTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        WindowTitle.BorderColor3 = Color3.fromRGB(0, 0, 0)
        WindowTitle.Text = "Config"
        WindowTitle.Size = UDim2.new(0, 253, 0, 24)
        WindowTitle.Position = UDim2.new(0.04516320675611496, 0, 0.5, 0)
        WindowTitle.AnchorPoint = Vector2.new(0, 0.5)
        WindowTitle.BorderSizePixel = 0
        WindowTitle.BackgroundTransparency = 1
        WindowTitle.TextXAlignment = Enum.TextXAlignment.Left
        WindowTitle.TextScaled = true
        WindowTitle.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        WindowTitle.TextSize = 14
        WindowTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        WindowTitle.Parent = TopBar

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = MainWindow

        local ElementsContainer = Instance.new("CanvasGroup")
        ElementsContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ElementsContainer.AnchorPoint = Vector2.new(0.5, 0.5)
        ElementsContainer.BackgroundTransparency = 1
        ElementsContainer.Position = UDim2.new(0.5, 0, 0.546999990940094, 0)
        ElementsContainer.Name = "ElementsContainer"
        ElementsContainer.Size = UDim2.new(0, 305, 0, 360)
        ElementsContainer.BorderSizePixel = 0
        ElementsContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ElementsContainer.Parent = MainWindow

        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = ElementsContainer
    elseif winName == "settings" then
        MainWindow = Instance.new("CanvasGroup")
        MainWindow.AnchorPoint = Vector2.new(0, 1)
        MainWindow.Name = "SettingsWindow"
        MainWindow.Position = UDim2.new(0.006000004708766937, 0, 0.9879999756813049, 0)
        MainWindow.BorderColor3 = Color3.fromRGB(0, 0, 0)
        MainWindow.Size = UDim2.new(0, 337, 0, 338)
        MainWindow.BorderSizePixel = 0
        MainWindow.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        MainWindow.Parent = mainGui

        local TopBar = Instance.new("Frame")
        TopBar.Name = "TopBar"
        TopBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TopBar.Size = UDim2.new(0, 337, 0, 43)
        TopBar.BorderSizePixel = 0
        TopBar.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        TopBar.Parent = SettingsWindow

        local WindowTitle = Instance.new("TextLabel")
        WindowTitle.TextWrapped = true
        WindowTitle.Name = "WindowTitle"
        WindowTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        WindowTitle.BorderColor3 = Color3.fromRGB(0, 0, 0)
        WindowTitle.Text = "Settings"
        WindowTitle.Size = UDim2.new(0, 253, 0, 24)
        WindowTitle.Position = UDim2.new(0.04516320675611496, 0, 0.5, 0)
        WindowTitle.AnchorPoint = Vector2.new(0, 0.5)
        WindowTitle.BorderSizePixel = 0
        WindowTitle.BackgroundTransparency = 1
        WindowTitle.TextXAlignment = Enum.TextXAlignment.Left
        WindowTitle.TextScaled = true
        WindowTitle.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        WindowTitle.TextSize = 14
        WindowTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        WindowTitle.Parent = TopBar

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = SettingsWindow

        local ElementsContainer = Instance.new("CanvasGroup")
        ElementsContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ElementsContainer.AnchorPoint = Vector2.new(0.5, 0.5)
        ElementsContainer.BackgroundTransparency = 1
        ElementsContainer.Position = UDim2.new(0.5, 0, 0.5603135824203491, 0)
        ElementsContainer.Name = "ElementsContainer"
        ElementsContainer.Size = UDim2.new(0, 305, 0, 269)
        ElementsContainer.BorderSizePixel = 0
        ElementsContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ElementsContainer.Parent = SettingsWindow

        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = ElementsContainer
    end

    UserInputService.InputBegan:Connect(function(key, gamep)
        if not gamep and key.KeyCode == getgenv().ToggleKey then
            mainGui.Enabled = not mainGui.Enabled
        end
    end)

    local elements = {}

    function elements:Label(elementTitle)
        local LabelElement = Instance.new("Frame")
        LabelElement.BackgroundTransparency = 1
        LabelElement.Name = "LabelElement"
        LabelElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
        LabelElement.Size = UDim2.new(0, 305, 0, 28)
        LabelElement.BorderSizePixel = 0
        LabelElement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        LabelElement.Parent = MainWindow.ElementsContainer

        local TextLabel = Instance.new("TextLabel")
        TextLabel.TextWrapped = true
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.Text = elementTitle
        TextLabel.Size = UDim2.new(0, 297, 0, 19)
        TextLabel.Position = UDim2.new(0.5, 0, 0, 0)
        TextLabel.AnchorPoint = Vector2.new(0.5, 0)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextScaled = true
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        TextLabel.TextSize = 14
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Parent = LabelElement
    end

    function elements:Button(elementTitle, cb)
        local ButtonElement = Instance.new("Frame")
        ButtonElement.Name = "ButtonElement"
        ButtonElement.BackgroundTransparency = 1
        ButtonElement.Position = UDim2.new(0, 0, 0.07777778059244156, 0)
        ButtonElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ButtonElement.Size = UDim2.new(0, 305, 0, 43)
        ButtonElement.BorderSizePixel = 0
        ButtonElement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ButtonElement.Parent = MainWindow.ElementsContainer

        local Btn = Instance.new("ImageButton")
        Btn.Name = "Btn"
        Btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Btn.Size = UDim2.new(0, 305, 0, 38)
        Btn.BorderSizePixel = 0
        Btn.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        Btn.Parent = ButtonElement

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = Btn

        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Transparency = 0.699999988079071
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Parent = Btn

        local TextLabel = Instance.new("TextLabel")
        TextLabel.TextWrapped = true
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.Text = elementTitle
        TextLabel.Size = UDim2.new(0, 283, 0, 19)
        TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextScaled = true
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        TextLabel.TextSize = 14
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Parent = Btn

        Btn.MouseButton1Click:Connect(function()
            pcall(cb)
        end)
    end

    function elements:Toggle(elementTitle, def, cb)
        local toggled = def

        local ToggleElement = Instance.new("Frame")
        ToggleElement.Name = "ToggleElement"
        ToggleElement.BackgroundTransparency = 1
        ToggleElement.Position = UDim2.new(0, 0, 0.07777778059244156, 0)
        ToggleElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ToggleElement.Size = UDim2.new(0, 305, 0, 43)
        ToggleElement.BorderSizePixel = 0
        ToggleElement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ToggleElement.Parent = MainWindow.ElementsContainer

        local Btn = Instance.new("ImageButton")
        Btn.Name = "Btn"
        Btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Btn.Size = UDim2.new(0, 305, 0, 38)
        Btn.BorderSizePixel = 0
        Btn.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        Btn.Parent = ToggleElement

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = Btn

        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Transparency = 0.699999988079071
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Parent = Btn

        local TextLabel = Instance.new("TextLabel")
        TextLabel.TextWrapped = true
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.Text = elementTitle
        TextLabel.Size = UDim2.new(0, 241, 0, 19)
        TextLabel.Position = UDim2.new(0.43150821328163147, 0, 0.5, 0)
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextScaled = true
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        TextLabel.TextSize = 14
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Parent = Btn

        local togstatus = Instance.new("TextLabel")
        togstatus.TextWrapped = true
        togstatus.Name = "togstatus"
        togstatus.TextColor3 = Color3.fromRGB(255, 255, 255)
        togstatus.BorderColor3 = Color3.fromRGB(0, 0, 0)
        togstatus.Text = toggled and "🟢" or "🔴"
        togstatus.Size = UDim2.new(0, 19, 0, 19)
        togstatus.Position = UDim2.new(0.9313278198242188, 0, 0.5, 0)
        togstatus.AnchorPoint = Vector2.new(0.5, 0.5)
        togstatus.BorderSizePixel = 0
        togstatus.BackgroundTransparency = 1
        togstatus.TextXAlignment = Enum.TextXAlignment.Right
        togstatus.TextScaled = true
        togstatus.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        togstatus.TextSize = 14
        togstatus.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        togstatus.Parent = Btn

        Btn.MouseButton1Click:Connect(function()
            toggled = not toggled
            togstatus.Text = toggled and "🟢" or "🔴"
            pcall(cb, toggled)
        end)
    end

    function elements:ColorPicker(elementTitle, def, cb)
        local ColorPickerElement = Instance.new("Frame")
        ColorPickerElement.Name = "ColorPickerElement"
        ColorPickerElement.BackgroundTransparency = 1
        ColorPickerElement.Position = UDim2.new(0, 0, 0.3166666626930237, 0)
        ColorPickerElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ColorPickerElement.Size = UDim2.new(0, 305, 0, 58)
        ColorPickerElement.BorderSizePixel = 0
        ColorPickerElement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ColorPickerElement.Parent = MainWindow.ElementsContainer

        local TextLabel = Instance.new("TextLabel")
        TextLabel.TextWrapped = true
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.Text = elementTitle
        TextLabel.Size = UDim2.new(0, 297, 0, 19)
        TextLabel.Position = UDim2.new(0.5, 0, 0, 0)
        TextLabel.AnchorPoint = Vector2.new(0.5, 0)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextScaled = true
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        TextLabel.TextSize = 14
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Parent = ColorPickerElement

        local Frame = Instance.new("Frame")
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BackgroundTransparency = 1
        Frame.Position = UDim2.new(0.5, 0, 0.6840000152587891, 0)
        Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Frame.Size = UDim2.new(0, 305, 0, 28)
        Frame.BorderSizePixel = 0
        Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Frame.Parent = ColorPickerElement

        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.Padding = UDim.new(0, 2)
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = Frame

        local ColBox = Instance.new("Frame")
        ColBox.Name = "ColBox"
        ColBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ColBox.Size = UDim2.new(0, 100, 0, 26)
        ColBox.BorderSizePixel = 0
        ColBox.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        ColBox.Parent = Frame

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = ColBox

        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Transparency = 0.699999988079071
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Parent = ColBox

        local htrt = Instance.new("TextLabel")
        htrt.TextWrapped = true
        htrt.TextColor3 = Color3.fromRGB(255, 255, 255)
        htrt.BorderColor3 = Color3.fromRGB(0, 0, 0)
        htrt.Text = "R:"
        htrt.Name = "htrt"
        htrt.Size = UDim2.new(0, 18, 0, 18)
        htrt.AnchorPoint = Vector2.new(0.5, 0.5)
        htrt.BorderSizePixel = 0
        htrt.BackgroundTransparency = 1
        htrt.Position = UDim2.new(0.20000000298023224, 0, 0.5, 0)
        htrt.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        htrt.TextSize = 14
        htrt.TextScaled = true
        htrt.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        htrt.Parent = ColBox

        local RInp = Instance.new("TextBox")
        RInp.TextWrapped = true
        RInp.Active = false
        RInp.Selectable = false
        RInp.AnchorPoint = Vector2.new(0.5, 0.5)
        RInp.PlaceholderText = "255"
        RInp.TextSize = 14
        RInp.Size = UDim2.new(0, 53, 0, 18)
        RInp.TextColor3 = Color3.fromRGB(255, 255, 255)
        RInp.BorderColor3 = Color3.fromRGB(0, 0, 0)
        RInp.Text = ""
        RInp.Name = "RInp"
        RInp.Position = UDim2.new(0.6150000095367432, 0, 0.5, 0)
        RInp.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        RInp.BackgroundTransparency = 1
        RInp.TextXAlignment = Enum.TextXAlignment.Left
        RInp.BorderSizePixel = 0
        RInp.ClearTextOnFocus = false
        RInp.TextScaled = true
        RInp.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        RInp.Parent = ColBox

        local ColBox = Instance.new("Frame")
        ColBox.Name = "ColBox"
        ColBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ColBox.Size = UDim2.new(0, 100, 0, 26)
        ColBox.BorderSizePixel = 0
        ColBox.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        ColBox.Parent = Frame

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = ColBox

        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Transparency = 0.699999988079071
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Parent = ColBox

        local htrt = Instance.new("TextLabel")
        htrt.TextWrapped = true
        htrt.TextColor3 = Color3.fromRGB(255, 255, 255)
        htrt.BorderColor3 = Color3.fromRGB(0, 0, 0)
        htrt.Text = "G:"
        htrt.Name = "htrt"
        htrt.Size = UDim2.new(0, 18, 0, 18)
        htrt.AnchorPoint = Vector2.new(0.5, 0.5)
        htrt.BorderSizePixel = 0
        htrt.BackgroundTransparency = 1
        htrt.Position = UDim2.new(0.20000000298023224, 0, 0.5, 0)
        htrt.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        htrt.TextSize = 14
        htrt.TextScaled = true
        htrt.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        htrt.Parent = ColBox

        local GInp = Instance.new("TextBox")
        GInp.TextWrapped = true
        GInp.Active = false
        GInp.Selectable = false
        GInp.AnchorPoint = Vector2.new(0.5, 0.5)
        GInp.PlaceholderText = "255"
        GInp.TextSize = 14
        GInp.Size = UDim2.new(0, 53, 0, 18)
        GInp.TextColor3 = Color3.fromRGB(255, 255, 255)
        GInp.BorderColor3 = Color3.fromRGB(0, 0, 0)
        GInp.Text = ""
        GInp.Name = "GInp"
        GInp.Position = UDim2.new(0.6150000095367432, 0, 0.5, 0)
        GInp.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        GInp.BackgroundTransparency = 1
        GInp.TextXAlignment = Enum.TextXAlignment.Left
        GInp.BorderSizePixel = 0
        GInp.ClearTextOnFocus = false
        GInp.TextScaled = true
        GInp.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        GInp.Parent = ColBox

        local ColBox = Instance.new("Frame")
        ColBox.Name = "ColBox"
        ColBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
        ColBox.Size = UDim2.new(0, 100, 0, 26)
        ColBox.BorderSizePixel = 0
        ColBox.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        ColBox.Parent = Frame

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = ColBox

        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Transparency = 0.699999988079071
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Parent = ColBox

        local htrt = Instance.new("TextLabel")
        htrt.TextWrapped = true
        htrt.TextColor3 = Color3.fromRGB(255, 255, 255)
        htrt.BorderColor3 = Color3.fromRGB(0, 0, 0)
        htrt.Text = "B:"
        htrt.Name = "htrt"
        htrt.Size = UDim2.new(0, 18, 0, 18)
        htrt.AnchorPoint = Vector2.new(0.5, 0.5)
        htrt.BorderSizePixel = 0
        htrt.BackgroundTransparency = 1
        htrt.Position = UDim2.new(0.20000000298023224, 0, 0.5, 0)
        htrt.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        htrt.TextSize = 14
        htrt.TextScaled = true
        htrt.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        htrt.Parent = ColBox

        local BInp = Instance.new("TextBox")
        BInp.TextWrapped = true
        BInp.Active = false
        BInp.Selectable = false
        BInp.AnchorPoint = Vector2.new(0.5, 0.5)
        BInp.PlaceholderText = "255"
        BInp.TextSize = 14
        BInp.Size = UDim2.new(0, 53, 0, 18)
        BInp.TextColor3 = Color3.fromRGB(255, 255, 255)
        BInp.BorderColor3 = Color3.fromRGB(0, 0, 0)
        BInp.Text = ""
        BInp.Name = "BInp"
        BInp.Position = UDim2.new(0.6150000095367432, 0, 0.5, 0)
        BInp.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        BInp.BackgroundTransparency = 1
        BInp.TextXAlignment = Enum.TextXAlignment.Left
        BInp.BorderSizePixel = 0
        BInp.ClearTextOnFocus = false
        BInp.TextScaled = true
        BInp.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        BInp.Parent = ColBox

        local function getColor()
            local r = tonumber(RInp.Text) or 255
            local g = tonumber(GInp.Text) or 255
            local b = tonumber(BInp.Text) or 255
            pcall(cb, Color3.fromRGB(r, g, b))
        end

        RInp:GetPropertyChangedSignal("Text"):Connect(getColor)
        GInp:GetPropertyChangedSignal("Text"):Connect(getColor)
        BInp:GetPropertyChangedSignal("Text"):Connect(getColor)

        if def then
            local r = math.round(def.R * 255)
            local g = math.round(def.G * 255)
            local b = math.round(def.B * 255)

            RInp.Text = tostring(r)
            GInp.Text = tostring(g)
            BInp.Text = tostring(b)
        end
    end

    function elements:KeyBind(elementTitle, def, cb)
        local KeyBindElement = Instance.new("Frame")
        KeyBindElement.Name = "KeyBindElement"
        KeyBindElement.BackgroundTransparency = 1
        KeyBindElement.Position = UDim2.new(0, 0, 0.07777778059244156, 0)
        KeyBindElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
        KeyBindElement.Size = UDim2.new(0, 305, 0, 43)
        KeyBindElement.BorderSizePixel = 0
        KeyBindElement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        KeyBindElement.Parent = MainWindow.ElementsContainer

        local Btn = Instance.new("ImageButton")
        Btn.Name = "Btn"
        Btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Btn.Size = UDim2.new(0, 305, 0, 38)
        Btn.BorderSizePixel = 0
        Btn.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
        Btn.Parent = KeyBindElement

        local UICorner = Instance.new("UICorner")
        UICorner.Parent = Btn

        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Transparency = 0.699999988079071
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Parent = Btn

        local TextLabel = Instance.new("TextLabel")
        TextLabel.TextWrapped = true
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.Text = elementTitle
        TextLabel.Size = UDim2.new(0, 241, 0, 19)
        TextLabel.Position = UDim2.new(0.43150821328163147, 0, 0.5, 0)
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextScaled = true
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        TextLabel.TextSize = 14
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Parent = Btn

        local keybindLbl = Instance.new("TextLabel")
        keybindLbl.TextWrapped = true
        keybindLbl.Name = "keybindLbl"
        keybindLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        keybindLbl.BorderColor3 = Color3.fromRGB(0, 0, 0)
        keybindLbl.Text = def.Name
        keybindLbl.Size = UDim2.new(0, 19, 0, 19)
        keybindLbl.Position = UDim2.new(0.9313278198242188, 0, 0.5, 0)
        keybindLbl.AnchorPoint = Vector2.new(0.5, 0.5)
        keybindLbl.BorderSizePixel = 0
        keybindLbl.BackgroundTransparency = 1
        keybindLbl.TextXAlignment = Enum.TextXAlignment.Right
        keybindLbl.TextScaled = true
        keybindLbl.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        keybindLbl.TextSize = 14
        keybindLbl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        keybindLbl.Parent = Btn

        local listening = false
        local currentKey = def

        local function setKey(key)
            currentKey = key
            keybindLbl.Text = key.Name
            pcall(cb, key)
        end

        Btn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            keybindLbl.Text = "..."

            local conn
            conn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    conn:Disconnect()
                    listening = false
                    setKey(input.KeyCode)
                end
            end)
        end)
    end

    return elements
end

return lib
