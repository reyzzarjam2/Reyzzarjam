local cloneref = cloneref or function(...) return ... end
local Services = setmetatable({}, {
    __index = function(self, name)
        local success, cache = pcall(function()
            return cloneref(game:GetService(name))
        end)
        if success and cache then
            rawset(self, name, cache)
            return cache
        else
            return nil 
        end
    end
})
local HttpService = Services.HttpService
local TweenService = Services.TweenService
local UserInputService = Services.UserInputService
local RunService = Services.RunService
local Library = {}
Library.Flags = {}
Library.Items = {}
Library.ConfigFolder = "TemplateLibraryReyzzHub"
Library.ConfigSystem = false
Library.NotifyFunc = nil
Library.IsLoadingConfig = false
local ProtectedGUIs = {} 
local function ProtectName(name)
    ProtectedGUIs[name] = true
end
local Themes = {
    Dark = {
        Background = Color3.fromRGB(10, 10, 10), 
        Sidebar    = Color3.fromRGB(15, 15, 15),
        ElementBG  = Color3.fromRGB(20, 20, 20),
        Accent     = Color3.fromRGB(255, 255, 255), 
        Text       = Color3.fromRGB(240, 240, 240), 
        TextDim    = Color3.fromRGB(150, 150, 150),
        Stroke     = Color3.fromRGB(0, 0, 0)  
    },
    Light = {
        Background = Color3.fromRGB(240, 240, 245),
        Sidebar = Color3.fromRGB(220, 220, 230),
        ElementBG = Color3.fromRGB(255, 255, 255),
        Accent = Color3.fromRGB(0, 120, 255),
        Text = Color3.fromRGB(30, 30, 30),
        TextDim = Color3.fromRGB(100, 100, 100),
        Stroke = Color3.fromRGB(200, 200, 200)
    },
    NeonCyan = {
        Background = Color3.fromRGB(10, 15, 20),
        Sidebar = Color3.fromRGB(5, 10, 15),
        ElementBG = Color3.fromRGB(20, 30, 40),
        Accent = Color3.fromRGB(0, 255, 255),
        Text = Color3.fromRGB(255, 255, 255),
        TextDim = Color3.fromRGB(100, 200, 200),
        Stroke = Color3.fromRGB(0, 100, 100)
    },
    NeonGreen = {
        Background = Color3.fromRGB(10, 20, 10),
        Sidebar = Color3.fromRGB(5, 15, 5),
        ElementBG = Color3.fromRGB(20, 35, 20),
        Accent = Color3.fromRGB(50, 255, 50),
        Text = Color3.fromRGB(220, 255, 220),
        TextDim = Color3.fromRGB(100, 180, 100),
        Stroke = Color3.fromRGB(20, 80, 20)
    },
    NeonRed = {
        Background = Color3.fromRGB(20, 10, 10),
        Sidebar = Color3.fromRGB(15, 5, 5),
        ElementBG = Color3.fromRGB(35, 20, 20),
        Accent = Color3.fromRGB(255, 50, 50),
        Text = Color3.fromRGB(255, 220, 220),
        TextDim = Color3.fromRGB(180, 100, 100),
        Stroke = Color3.fromRGB(80, 20, 20)
    }
}
function Library:CreateWindow(Settings)
    local SecureKey = "_7721_Rz_SECURE_LOAD_ID_919199" 
    local NotifName = "Msg_AlreadyActive_Rz"
    if false and getgenv()[SecureKey] then
        local Success, Parent = pcall(function() return (gethui and gethui()) or Services.CoreGui end)
        if not Success then Parent = Services.Players.LocalPlayer:WaitForChild("PlayerGui") end
        if Parent:FindFirstChild(NotifName) then
            return nil
        end
        task.spawn(function()
            local TweenService = Services.TweenService
            
            local Screen = Instance.new("ScreenGui")
            Screen.Name = NotifName 
            Screen.IgnoreGuiInset = true
            Screen.DisplayOrder = 100000 
            Screen.Parent = Parent
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.new(0, 350, 0, 60)
            Frame.Position = UDim2.new(0.5, -175, 0, -100) 
            Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
            Frame.BorderSizePixel = 0
            Frame.Parent = Screen
            
            local Corner = Instance.new("UICorner", Frame)
            Corner.CornerRadius = UDim.new(0, 10)
            
            local Stroke = Instance.new("UIStroke", Frame)
            Stroke.Color = Color3.fromRGB(255, 60, 60)
            Stroke.Thickness = 2
            Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            local Icon = Instance.new("ImageLabel", Frame)
            Icon.Size = UDim2.new(0, 35, 0, 35)
            Icon.Position = UDim2.new(0, 15, 0.5, -17.5)
            Icon.BackgroundTransparency = 1
            Icon.Image = "rbxassetid://10734950309" 
            Icon.ImageColor3 = Color3.fromRGB(255, 60, 60)
            
            local Title = Instance.new("TextLabel", Frame)
            Title.Text = "SYSTEM ALREADY LOADED"
            Title.Size = UDim2.new(1, -60, 0, 20)
            Title.Position = UDim2.new(0, 60, 0, 10)
            Title.BackgroundTransparency = 1
            Title.TextColor3 = Color3.fromRGB(255, 60, 60)
            Title.Font = Enum.Font.GothamBlack
            Title.TextSize = 13
            Title.TextXAlignment = Enum.TextXAlignment.Left
            
            local Msg = Instance.new("TextLabel", Frame)
            Msg.Text = "Script already active! Do not execute again."
            Msg.Size = UDim2.new(1, -60, 0, 20)
            Msg.Position = UDim2.new(0, 60, 0, 28)
            Msg.BackgroundTransparency = 1
            Msg.TextColor3 = Color3.fromRGB(200, 200, 200)
            Msg.Font = Enum.Font.GothamMedium
            Msg.TextSize = 11
            Msg.TextXAlignment = Enum.TextXAlignment.Left
            TweenService:Create(Frame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -175, 0, 30)}):Play()
            task.wait(3)
            local OutAnim = TweenService:Create(Frame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Position = UDim2.new(0.5, -175, 0, -100)})
            OutAnim:Play()
            OutAnim.Completed:Wait()
            Screen:Destroy()
        end)
        return nil
    end
    getgenv()[SecureKey] = true
    local WindowTitle = Settings.Name or "Library UI"
    local WindowFooter = Settings.Footer or "Universal Library"
    local ThemeName = Settings.Theme or "Dark"
    local ToggleBtnIcon = Settings.ToggleIcon or "" 
    local HeaderImage = Settings.HeaderIcon or ""
    local NotificationIcon = Settings.ToastIcon or ""
    local NotificationTitle = Settings.ToastTitle or "Notification"
    local CurrentTheme = Themes[ThemeName] or Themes.Dark
    Library.ConfigSystem = Settings.ConfigSystem or false
    Library.ConfigFolder = Settings.ConfigFolder or "ReyzzHubConfigs"
    local HttpService = Services.HttpService
    local TweenService = Services.TweenService
    local UserInputService = Services.UserInputService
    
    local function GetXY(GuiObject)
	local Max, May = GuiObject.AbsoluteSize.X, GuiObject.AbsoluteSize.Y
    local Px, Py = math.clamp(UserInputService:GetMouseLocation().X - GuiObject.AbsolutePosition.X, 0, Max), math.clamp(UserInputService:GetMouseLocation().Y - GuiObject.AbsolutePosition.Y, 0, May)
        return Px/Max, Py/May
    end
    local function ToColor3(col)
        local r, g, b = col.r * 255, col.g * 255, col.b * 255
        return Color3.fromRGB(r, g, b)
    end
    local function GetRandomName()
        return HttpService:GenerateGUID(false)
    end
    
    local MySafeName = GetRandomName()
    ProtectName(MySafeName)
    
    local function GetSafeGui()
        if gethui then return gethui() end
        if get_hidden_gui then return get_hidden_gui() end
        
        local CoreGui = Services.CoreGui
        local success, core = pcall(function() return CoreGui end)
        if success and core then 
            if syn and syn.protect_gui then
                return core
            elseif core:FindFirstChild("RobloxGui") then
                return core.RobloxGui
            else
                return core
            end
        end
        
        return Services.Players.LocalPlayer:WaitForChild("PlayerGui")
    end
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = MySafeName 
    if syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
    end
    ScreenGui.Parent = GetSafeGui()
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    ScreenGui.DisplayOrder = 2147483647
    local ToastContainer = Instance.new("Frame", ScreenGui)
    ToastContainer.Name = GetRandomName()
    ToastContainer.Size = UDim2.new(0, 350, 1, -20)
    ToastContainer.Position = UDim2.new(1, -360, 0, 0)
    ToastContainer.BackgroundTransparency = 1
    ToastContainer.ZIndex = 10000
    local ToastLayout = Instance.new("UIListLayout", ToastContainer)
    ToastLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ToastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    ToastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    ToastLayout.Padding = UDim.new(0, 8)
    local function ShowToast(text)
        local NewToast = Instance.new("Frame", ToastContainer)
        NewToast.Size = UDim2.new(0, 320, 0, 50) 
        NewToast.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        NewToast.BackgroundTransparency = 0.95
        NewToast.BackgroundColor3 = CurrentTheme.Background
        Instance.new("UICorner", NewToast).CornerRadius = UDim.new(0, 10)
        local Stroke = Instance.new("UIStroke", NewToast)
        Stroke.Color = Color3.fromRGB(0, 0, 0) 
        Stroke.Thickness = 0.5
        Stroke.Transparency = 1
        local Icon = Instance.new("ImageLabel", NewToast)
        Icon.Name = "ToastIcon"
        Icon.Size = UDim2.new(0, 35, 0, 35)
        Icon.Position = UDim2.new(0, 10, 0.5, -17.5)
        Icon.BackgroundTransparency = 1
        Icon.Image = NotificationIcon
        Icon.ImageTransparency = 1 
        local Title = Instance.new("TextLabel", NewToast)
        Title.Size = UDim2.new(1, -60, 0, 15)
        Title.Position = UDim2.new(0, 55, 0, 8) 
        Title.BackgroundTransparency = 1
        Title.Text = NotificationTitle
        Title.TextColor3 = CurrentTheme.Text
        Title.Font = Enum.Font.GothamBlack 
        Title.TextSize = 11
        Title.TextXAlignment = Enum.TextXAlignment.Left
        Title.TextTransparency = 1
        local Lbl = Instance.new("TextLabel", NewToast)
        Lbl.Size = UDim2.new(1, -60, 0, 20)
        Lbl.Position = UDim2.new(0, 55, 0, 22) 
        Lbl.BackgroundTransparency = 1
        Lbl.Text = text 
        Lbl.TextColor3 = CurrentTheme.Text
        Lbl.Font = Enum.Font.GothamBold 
        Lbl.TextSize = 10
        Lbl.TextWrapped = true 
        Lbl.TextXAlignment = Enum.TextXAlignment.Left
        Lbl.TextTransparency = 1
        Lbl.Font = Enum.Font.GothamBold 
        local ProgressBar = Instance.new("Frame", NewToast)
        ProgressBar.Name = "TimerBar"
        ProgressBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ProgressBar.BackgroundTransparency = 0
        ProgressBar.BorderSizePixel = 0
        ProgressBar.Position = UDim2.new(0, 55, 1, -8) 
        ProgressBar.Size = UDim2.new(1, -70, 0, 4) 
        ProgressBar.ZIndex = 100
        Instance.new("UICorner", ProgressBar).CornerRadius = UDim.new(1, 0)
        local BarGradient = Instance.new("UIGradient", ProgressBar)
        BarGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(80, 80, 80)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(80, 80, 80))
        }
        task.spawn(function()
            local TweenService = Services.TweenService
            while ProgressBar and ProgressBar.Parent do
                BarGradient.Offset = Vector2.new(-1, 0)
                local Tween = TweenService:Create(BarGradient, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {Offset = Vector2.new(1, 0)})
                Tween:Play()
                Tween.Completed:Wait()
            end
        end)
        NewToast.BackgroundTransparency = 0.2 
        TweenService:Create(Stroke, TweenInfo.new(0.3), {Transparency = 0}):Play()
        TweenService:Create(Icon, TweenInfo.new(0.3), {ImageTransparency = 0}):Play()
        TweenService:Create(Title, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
        TweenService:Create(Lbl, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
        local ProgressTweenInfo = TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
        TweenService:Create(ProgressBar, ProgressTweenInfo, {Size = UDim2.new(0, 0, 0, 4)}):Play()
        NewToast.Size = UDim2.new(0, 290, 0, 50)
        TweenService:Create(NewToast, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 320, 0, 50)}):Play()
        task.delay(3, function()
            if NewToast and NewToast.Parent then
                local outInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                TweenService:Create(NewToast, outInfo, {BackgroundTransparency = 1, Size = UDim2.new(0, 350, 0, 50)}):Play()
                TweenService:Create(Stroke, outInfo, {Transparency = 1}):Play()
                TweenService:Create(Icon, outInfo, {ImageTransparency = 1}):Play()
                TweenService:Create(Title, outInfo, {TextTransparency = 1}):Play()
                local outTween = TweenService:Create(Lbl, outInfo, {TextTransparency = 1})
                TweenService:Create(ProgressBar, outInfo, {BackgroundTransparency = 1}):Play()
                outTween:Play()
                outTween.Completed:Connect(function()
                    NewToast:Destroy()
                end)
            end
        end)
    end
    local IsMobile = Services.UserInputService.TouchEnabled
    local UIScale = {
        BaseSize = IsMobile and UDim2.new(0, 500, 0, 280) or UDim2.new(0, 700, 0, 450), 
        LargeSize = UDim2.new(0, 900, 0, 550), 
        FontSmall = IsMobile and 10 or 12, 
        FontNormal = IsMobile and 12 or 14, 
        FontHeader = IsMobile and 14 or 18
    }
    local ToggleButton = Instance.new("ImageButton", ScreenGui)
    ToggleButton.Size = UDim2.new(0, 50, 0, 50)
    if IsMobile then
        ToggleButton.Position = UDim2.new(0.5, -25, 0, 10) 
    else
        ToggleButton.Position = UDim2.new(0, 50, 0, 50) 
    end
    ToggleButton.Image = ToggleBtnIcon
    ToggleButton.ScaleType = Enum.ScaleType.Fit
    ToggleButton.BackgroundColor3 = CurrentTheme.Background
    ToggleButton.BackgroundTransparency = 0
    ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    ToggleButton.AutoButtonColor = false
    ToggleButton.Visible = true
    ToggleButton.ZIndex = 9999
    Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(0, 15)

    local ToggleLoaderRing = Instance.new("Frame", ToggleButton)
    ToggleLoaderRing.Name = "LogoLoaderRing"
    ToggleLoaderRing.Size = UDim2.new(1, 10, 1, 10)
    ToggleLoaderRing.AnchorPoint = Vector2.new(0.5, 0.5)
    ToggleLoaderRing.Position = UDim2.new(0.5, 0, 0.5, 0)
    ToggleLoaderRing.BackgroundTransparency = 1
    ToggleLoaderRing.ZIndex = 10000
    Instance.new("UICorner", ToggleLoaderRing).CornerRadius = UDim.new(1, 0)

    local LoaderStroke = Instance.new("UIStroke", ToggleLoaderRing)
    LoaderStroke.Thickness = 2.5
    LoaderStroke.Color = Color3.fromRGB(255, 255, 255)
    LoaderStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local LoaderGrad = Instance.new("UIGradient", LoaderStroke)
    LoaderGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CurrentTheme.Accent),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, CurrentTheme.Accent)
    })
    LoaderGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.65, 0.7),
        NumberSequenceKeypoint.new(1, 1)
    })

    local LogoLoaderConn = RunService.RenderStepped:Connect(function(dt)
        if ToggleLoaderRing and ToggleLoaderRing.Parent then
            ToggleLoaderRing.Rotation = (ToggleLoaderRing.Rotation + dt * 360) % 360
        end
    end)

    getgenv().StopLogoLoader = function()
        if LogoLoaderConn then
            LogoLoaderConn:Disconnect()
            LogoLoaderConn = nil
        end
        if ToggleLoaderRing and ToggleLoaderRing.Parent then
            local fade = TweenService:Create(LoaderStroke, TweenInfo.new(0.35), {Transparency = 1})
            fade:Play()
            fade.Completed:Connect(function()
                if ToggleLoaderRing then ToggleLoaderRing:Destroy() end
            end)
        end
    end
    local IconStroke = Instance.new("UIStroke", ToggleButton)
    IconStroke.Color = Color3.fromRGB(0, 0, 0)
    IconStroke.Thickness = 1
    IconStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    
    local Drag = ToggleButton
    local gsCoreGui = Services.CoreGui
    local gsTween = game:GetService("TweenService")
    local UserInputService = Services.UserInputService
    local dragging
    local dragInput
    local dragStart
    local startPos
    local function update(input)
        local delta = input.Position - dragStart
        Drag.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
    Drag.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Drag.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    Drag.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging and Drag.Size then
            update(input)
        end
    end)
    local MainFrame = Instance.new("Frame", ScreenGui)
    MainFrame.Size = UIScale.BaseSize 
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.BackgroundColor3 = CurrentTheme.Background
    MainFrame.BackgroundTransparency = 0.08
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    MainFrame.ClipsDescendants = true
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 7)
    local MainStroke = Instance.new("UIStroke", MainFrame)
    MainStroke.Name = "MainBorder"
    MainStroke.Thickness = 3
    MainStroke.Transparency = 0.2 
    MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    MainStroke.Color = Color3.fromRGB(0, 0, 0)
    MainStroke.Transparency = 0
    local Shadow = Instance.new("ImageLabel", MainFrame)
    Shadow.Name = "GlowShadow"
    Shadow.BackgroundTransparency = 1
    Shadow.Image = "rbxassetid://5028857472" 
    Shadow.ImageColor3 = CurrentTheme.Accent
    Shadow.Size = UDim2.new(1, 100, 1, 100)
    Shadow.Position = UDim2.new(0, -50, 0, -50)
    Shadow.BorderSizePixel = 0
    Shadow.ZIndex = -1 
    Shadow.ImageTransparency = 0.7 
    
    local DragMain = MainFrame
    local draggingM
    local dragInputM
    local dragStartM
    local startPosM
    local function updateM(input)
        local delta = input.Position - dragStartM
        DragMain.Position = UDim2.new(
            startPosM.X.Scale, startPosM.X.Offset + delta.X,
            startPosM.Y.Scale, startPosM.Y.Offset + delta.Y
        )
    end
    DragMain.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingM = true
            dragStartM = input.Position
            startPosM = DragMain.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    draggingM = false
                end
            end)
        end
    end)
    DragMain.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInputM = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInputM and draggingM and DragMain.Size then
            updateM(input)
        end
    end)
    local HeaderFrame = Instance.new("Frame", MainFrame)
    HeaderFrame.Size = UDim2.new(1, 0, 0, 40)
    HeaderFrame.BackgroundColor3 = CurrentTheme.Background
    HeaderFrame.BackgroundTransparency = 1
    HeaderFrame.BorderSizePixel = 0
    HeaderFrame.ZIndex = 200
    local HeaderIcon = Instance.new("ImageLabel", HeaderFrame)
    HeaderIcon.Name = "HeaderIcon"
    HeaderIcon.Size = UDim2.new(0, 30, 0, 30) 
    HeaderIcon.Position = UDim2.new(0, 10, 0, 5) 
    HeaderIcon.BackgroundTransparency = 1
    HeaderIcon.Image = HeaderImage 
    HeaderIcon.ScaleType = Enum.ScaleType.Fit
    
    local HeaderTitle = Instance.new("TextLabel", HeaderFrame)
    HeaderTitle.Name = "TitleHeader"
    HeaderTitle.Text = WindowTitle
    HeaderTitle.Size = UDim2.new(1, -160, 0.6, 0)
    HeaderTitle.TextTruncate = Enum.TextTruncate.AtEnd
    HeaderTitle.Position = UDim2.new(0, 50, 0, 2)
    HeaderTitle.BackgroundTransparency = 1
    HeaderTitle.Font = Enum.Font.GothamBlack
    HeaderTitle.TextSize = 14
    HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
    HeaderTitle.TextColor3 = Color3.fromRGB(255, 255, 255) 
    HeaderTitle.ZIndex = 2 
    HeaderTitle.Active = false
    local HeaderDesc = Instance.new("TextLabel", HeaderFrame)
    HeaderDesc.Name = "TitleDesc"
    HeaderDesc.Text = WindowFooter
    HeaderDesc.Size = UDim2.new(0.7, 0, 0.4, 0) 
    HeaderDesc.Position = UDim2.new(0, 50, 0.55, 0) 
    HeaderDesc.BackgroundTransparency = 1
    HeaderDesc.Font = Enum.Font.Gotham
    HeaderDesc.TextSize = 10
    HeaderDesc.TextXAlignment = Enum.TextXAlignment.Left
    HeaderDesc.TextColor3 = Color3.fromRGB(150, 150, 150)
    HeaderDesc.ZIndex = 2
    
    local ShineLabel = Instance.new("TextLabel", HeaderTitle)
    ShineLabel.Name = "ShineEffect"
    ShineLabel.Size = UDim2.new(1, 0, 1, 0)
    ShineLabel.BackgroundTransparency = 1
    ShineLabel.Text = HeaderTitle.Text
    ShineLabel.Font = HeaderTitle.Font
    ShineLabel.TextSize = HeaderTitle.TextSize
    ShineLabel.TextXAlignment = HeaderTitle.TextXAlignment
    ShineLabel.TextColor3 = Color3.fromRGB(255, 251, 0) 
    ShineLabel.ZIndex = 3
    ShineLabel.Active = false
    local GradientShine = Instance.new("UIGradient", ShineLabel)
    GradientShine.Rotation = 45 
    GradientShine.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0.00, 1),
        NumberSequenceKeypoint.new(0.40, 1),
        NumberSequenceKeypoint.new(0.50, 0),
        NumberSequenceKeypoint.new(0.60, 1),
        NumberSequenceKeypoint.new(1.00, 1)
    }
    
    task.spawn(function()
        local RunService = Services.RunService
        local SpeedShine = 1.5
        local Interval = 3.5
        while HeaderTitle and HeaderTitle.Parent do
            local time = os.clock()
            local shinePos = -1.5 + ((time * SpeedShine) % Interval)
            GradientShine.Offset = Vector2.new(shinePos, 0)
            if ShineLabel.Text ~= HeaderTitle.Text then
                ShineLabel.Text = HeaderTitle.Text
            end
            RunService.RenderStepped:Wait()
        end
    end)
    local WinControls = Instance.new("Frame", HeaderFrame)
    WinControls.Size = UDim2.new(0, 90, 1, -10)
    WinControls.Position = UDim2.new(1, -100, 0, 5) 
    WinControls.BackgroundTransparency = 1
    local WinLayout = Instance.new("UIListLayout", WinControls)
    WinLayout.FillDirection = Enum.FillDirection.Horizontal
    WinLayout.SortOrder = Enum.SortOrder.LayoutOrder
    WinLayout.Padding = UDim.new(0, 8) 
    local function CreateWinBtn(text, order, callback)
        local btn = Instance.new("TextButton", WinControls)
        btn.LayoutOrder = order
        btn.ZIndex = 205
        btn.Size = UDim2.new(0, 35, 0, 30)
        btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        btn.Text = text
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 14
        btn.AutoButtonColor = false
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local btnStroke = Instance.new("UIStroke", btn)
        btnStroke.Thickness = 1.5
        btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        if text == "X" then
            btn.TextColor3 = Color3.fromRGB(255, 80, 80)
            btnStroke.Color = Color3.fromRGB(255, 60, 60)
            btnStroke.Transparency = 0.5
            btn.MouseEnter:Connect(function()
                game:GetService("TweenService"):Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 60, 60), TextColor3 = Color3.new(1,1,1)}):Play()
            end)
            btn.MouseLeave:Connect(function()
                game:GetService("TweenService"):Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 25, 30), TextColor3 = Color3.fromRGB(255, 80, 80)}):Play()
            end)
        else
            btn.TextColor3 = Color3.fromRGB(150, 150, 150)
            btnStroke.Color = Color3.fromRGB(60, 60, 70)
            btnStroke.Transparency = 0.5
            btn.MouseEnter:Connect(function()
                game:GetService("TweenService"):Create(btnStroke, TweenInfo.new(0.2), {Color = CurrentTheme.Accent}):Play()
                game:GetService("TweenService"):Create(btn, TweenInfo.new(0.2), {TextColor3 = CurrentTheme.Accent}):Play()
            end)
            btn.MouseLeave:Connect(function()
                game:GetService("TweenService"):Create(btnStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(60, 60, 70)}):Play()
                game:GetService("TweenService"):Create(btn, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(150, 150, 150)}):Play()
            end)
        end
        
        btn.MouseButton1Click:Connect(callback)
    end
    
    CreateWinBtn("-", 1, function()
        if MainFrame.Visible then
            MainFrame.Visible = false
            MainFrame.Size = UIScale.BaseSize
            MainFrame.BackgroundTransparency = 0.3
            if ToggleButton then ToggleButton.Visible = true end
        end
    end)
    
    CreateWinBtn("X", 2, function()
        if ScreenGui:FindFirstChild("ExitConfirmation") then return end
        local Overlay = Instance.new("Frame", ScreenGui) 
        Overlay.Name = "ExitConfirmation"
        Overlay.Size = UDim2.new(1, 0, 1, 0)
        Overlay.BackgroundColor3 = Color3.new(0, 0, 0)
        Overlay.BackgroundTransparency = 1
        Overlay.ZIndex = 10000 
        
        local Box = Instance.new("Frame", Overlay)
        Box.Size = UDim2.new(0, 0, 0, 0)
        Box.Position = UDim2.new(0.5, 0, 0.5, 0)
        Box.AnchorPoint = Vector2.new(0.5, 0.5)
        Box.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        Box.ClipsDescendants = true
        Box.ZIndex = 10001
        
        Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 12)
        local BoxStroke = Instance.new("UIStroke", Box)
        BoxStroke.Color = Color3.fromRGB(255, 50, 50) 
        BoxStroke.Thickness = 2
        local Glow = Instance.new("ImageLabel", Box)
        Glow.Size = UDim2.new(1, 0, 1, 0)
        Glow.BackgroundTransparency = 1
        Glow.Image = "rbxassetid://5028857472" 
        Glow.ImageColor3 = Color3.fromRGB(255, 0, 0)
        Glow.ImageTransparency = 0.8
        Glow.ZIndex = 10001
        local Icon = Instance.new("ImageLabel", Box)
        Icon.Size = UDim2.new(0, 50, 0, 50)
        Icon.Position = UDim2.new(0.5, -25, 0, 15)
        Icon.BackgroundTransparency = 1
        Icon.Image = "rbxassetid://10734950309" 
        Icon.ImageColor3 = Color3.fromRGB(255, 60, 60)
        Icon.ZIndex = 10002
        local Title = Instance.new("TextLabel", Box)
        Title.Size = UDim2.new(1, 0, 0, 20)
        Title.Position = UDim2.new(0, 0, 0, 70)
        Title.Text = "SYSTEM SHUTDOWN"
        Title.TextColor3 = Color3.fromRGB(255, 255, 255)
        Title.Font = Enum.Font.GothamBlack
        Title.TextSize = 16
        Title.BackgroundTransparency = 1
        Title.ZIndex = 10002
        local Msg = Instance.new("TextLabel", Box)
        Msg.Size = UDim2.new(0.9, 0, 0, 40)
        Msg.Position = UDim2.new(0.05, 0, 0, 95)
        Msg.BackgroundTransparency = 1
        Msg.Text = "Are you sure you want to completely turn off the script and clear all caches?\n"
        Msg.TextColor3 = Color3.fromRGB(180, 180, 180)
        Msg.Font = Enum.Font.GothamMedium
        Msg.TextSize = 12
        Msg.TextWrapped = true
        Msg.ZIndex = 10002
        local BtnYes = Instance.new("TextButton", Box)
        BtnYes.Size = UDim2.new(0.4, 0, 0, 35)
        BtnYes.Position = UDim2.new(0.05, 0, 1, -45)
        BtnYes.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
        BtnYes.Text = "YES, KILL IT"
        BtnYes.TextColor3 = Color3.new(1, 1, 1)
        BtnYes.Font = Enum.Font.GothamBold
        BtnYes.TextSize = 11
        BtnYes.ZIndex = 10002
        Instance.new("UICorner", BtnYes).CornerRadius = UDim.new(0, 8)
        local BtnNo = Instance.new("TextButton", Box)
        BtnNo.Size = UDim2.new(0.4, 0, 0, 35)
        BtnNo.Position = UDim2.new(0.55, 0, 1, -45)
        BtnNo.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        BtnNo.Text = "CANCEL"
        BtnNo.TextColor3 = Color3.new(1, 1, 1)
        BtnNo.Font = Enum.Font.GothamBold
        BtnNo.TextSize = 11
        BtnNo.ZIndex = 10002
        Instance.new("UICorner", BtnNo).CornerRadius = UDim.new(0, 8)
        BtnYes.MouseButton1Click:Connect(function()
            getgenv()["_7721_Rz_SECURE_LOAD_ID_919199"] = nil 
            if ScreenGui then ScreenGui:Destroy() end
        end)
        BtnNo.MouseButton1Click:Connect(function()
            local TS = game:GetService("TweenService")
            TS:Create(Overlay, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            TS:Create(Box, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
            task.wait(0.3)
            Overlay:Destroy()
        end)
        local TS = game:GetService("TweenService")
        TS:Create(Overlay, TweenInfo.new(0.3), {BackgroundTransparency = 0.3}):Play()
        TS:Create(Box, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 320, 0, 180)}):Play()
    end)
    local HeaderLine = Instance.new("Frame", MainFrame)
    HeaderLine.Size = UDim2.new(1, 0, 0, 1)
    HeaderLine.Position = UDim2.new(0, 0, 0, 40)
    HeaderLine.BackgroundColor3 = CurrentTheme.Stroke
    HeaderLine.BorderSizePixel = 0
    HeaderLine.ZIndex = 205
    local LocalPlayer = Services.Players.LocalPlayer
    local SidebarWidth = IsMobile and 120 or 160
    local ProfileHeight = IsMobile and 48 or 54
    local Sidebar = Instance.new("ScrollingFrame", MainFrame)
    Sidebar.Size = UDim2.new(0, SidebarWidth, 1, -(41 + ProfileHeight))
    Sidebar.Position = UDim2.new(0, 0, 0, 41)
    Sidebar.BackgroundColor3 = CurrentTheme.Sidebar
    Sidebar.BackgroundTransparency = 1
    Sidebar.BorderSizePixel = 0
    Sidebar.ScrollBarThickness = 2
    Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
    Sidebar.ZIndex = 100
    local SidePadding = Instance.new("UIPadding", Sidebar)
    SidePadding.PaddingTop = UDim.new(0, 10)
    SidePadding.PaddingBottom = UDim.new(0, 10)
    local TabListLayout = Instance.new("UIListLayout", Sidebar)
    TabListLayout.Padding = UDim.new(0, 5)
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local ProfileLine = Instance.new("Frame", MainFrame)
    ProfileLine.Size = UDim2.new(0, SidebarWidth, 0, 1)
    ProfileLine.Position = UDim2.new(0, 0, 1, -ProfileHeight)
    ProfileLine.BackgroundColor3 = CurrentTheme.Stroke
    ProfileLine.BorderSizePixel = 0
    ProfileLine.ZIndex = 102

    local ProfileBtn = Instance.new("TextButton", MainFrame)
    ProfileBtn.Name = "ProfileSwitchBtn"
    ProfileBtn.Size = UDim2.new(0, SidebarWidth, 0, ProfileHeight - 1)
    ProfileBtn.Position = UDim2.new(0, 0, 1, -(ProfileHeight - 1))
    ProfileBtn.BackgroundColor3 = CurrentTheme.ElementBG
    ProfileBtn.BackgroundTransparency = 0.85
    ProfileBtn.Text = ""
    ProfileBtn.AutoButtonColor = false
    ProfileBtn.ZIndex = 102

    local ProfileActiveBar = Instance.new("Frame", ProfileBtn)
    ProfileActiveBar.Size = UDim2.new(0, 3, 0.65, 0)
    ProfileActiveBar.Position = UDim2.new(0, 0, 0.175, 0)
    ProfileActiveBar.BackgroundColor3 = CurrentTheme.Accent
    ProfileActiveBar.Visible = false
    ProfileActiveBar.ZIndex = 103
    Instance.new("UICorner", ProfileActiveBar).CornerRadius = UDim.new(0, 2)

    local AvatarSize = IsMobile and 28 or 34
    local AvatarImg = Instance.new("ImageLabel", ProfileBtn)
    AvatarImg.Size = UDim2.new(0, AvatarSize, 0, AvatarSize)
    AvatarImg.Position = UDim2.new(0, IsMobile and 6 or 10, 0.5, -(AvatarSize / 2))
    AvatarImg.BackgroundTransparency = 1
    AvatarImg.ZIndex = 103
    Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)
    local AvatarStroke = Instance.new("UIStroke", AvatarImg)
    AvatarStroke.Thickness = 1.5
    AvatarStroke.Color = CurrentTheme.Stroke
    task.spawn(function()
        local ok, img = pcall(function()
            return Services.Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        if ok and img then AvatarImg.Image = img end
    end)

    local rawName = tostring(LocalPlayer.DisplayName or LocalPlayer.Name)
    local censoredName = #rawName > 3 and (string.sub(rawName, 1, 3) .. "***") or (rawName .. "***")
    local TextLeftOffset = IsMobile and 38 or 50

    local ProfileTitle = Instance.new("TextLabel", ProfileBtn)
    ProfileTitle.Size = UDim2.new(1, -(TextLeftOffset + 22), 0, 16)
    ProfileTitle.Position = UDim2.new(0, TextLeftOffset, 0.5, -13)
    ProfileTitle.BackgroundTransparency = 1
    ProfileTitle.Text = "Welcome,"
    ProfileTitle.TextColor3 = CurrentTheme.TextDim
    ProfileTitle.Font = Enum.Font.GothamMedium
    ProfileTitle.TextSize = IsMobile and 9 or 10
    ProfileTitle.TextXAlignment = Enum.TextXAlignment.Left
    ProfileTitle.TextTruncate = Enum.TextTruncate.AtEnd
    ProfileTitle.ZIndex = 103

    local ProfileSub = Instance.new("TextLabel", ProfileBtn)
    ProfileSub.Size = UDim2.new(1, -(TextLeftOffset + 22), 0, 16)
    ProfileSub.Position = UDim2.new(0, TextLeftOffset, 0.5, -1)
    ProfileSub.BackgroundTransparency = 1
    ProfileSub.Text = censoredName
    ProfileSub.TextColor3 = CurrentTheme.Text
    ProfileSub.Font = Enum.Font.GothamBold
    ProfileSub.TextSize = IsMobile and 10 or 12
    ProfileSub.TextXAlignment = Enum.TextXAlignment.Left
    ProfileSub.TextTruncate = Enum.TextTruncate.AtEnd
    ProfileSub.ZIndex = 103

    local SwitchIcon = Instance.new("TextLabel", ProfileBtn)
    SwitchIcon.Size = UDim2.new(0, 18, 0, 18)
    SwitchIcon.Position = UDim2.new(1, -20, 0.5, -9)
    SwitchIcon.BackgroundTransparency = 1
    SwitchIcon.Text = ">"
    SwitchIcon.TextColor3 = CurrentTheme.TextDim
    SwitchIcon.Font = Enum.Font.GothamBold
    SwitchIcon.TextSize = 14
    SwitchIcon.ZIndex = 103

    local SystemTabNames = {
        ["dashboard"] = 1,
        ["settings"] = 2
    }
    local Content
    local InSystemMode = false
    local function ApplyTabGroupVisibility()
        local firstVisibleBtn = nil
        local firstOrder = math.huge
        for _, v in pairs(Sidebar:GetChildren()) do
            if v:IsA("TextButton") then
                local nl = v:FindFirstChildOfClass("TextLabel")
                local tName = nl and string.lower(nl.Text) or ""
                local sysOrder = SystemTabNames[tName]
                local isSys = sysOrder ~= nil
                if isSys then v.LayoutOrder = sysOrder end
                local shouldShow = InSystemMode and isSys or (not InSystemMode and not isSys)
                v.Visible = shouldShow
                if shouldShow and v.LayoutOrder < firstOrder then
                    firstOrder = v.LayoutOrder
                    firstVisibleBtn = v
                end
            end
        end
        if InSystemMode then
            ProfileActiveBar.Visible = true
            ProfileBtn.BackgroundTransparency = 0.65
            ProfileTitle.Text = "Back to Main"
            ProfileTitle.TextColor3 = CurrentTheme.Accent
            ProfileSub.Text = "Menu: System"
            AvatarStroke.Color = CurrentTheme.Accent
            SwitchIcon.Text = "<"
            SwitchIcon.TextColor3 = CurrentTheme.Accent
        else
            ProfileActiveBar.Visible = false
            ProfileBtn.BackgroundTransparency = 0.85
            ProfileTitle.Text = "Welcome,"
            ProfileTitle.TextColor3 = CurrentTheme.TextDim
            ProfileSub.Text = censoredName
            AvatarStroke.Color = CurrentTheme.Stroke
            SwitchIcon.Text = ">"
            SwitchIcon.TextColor3 = CurrentTheme.TextDim
        end
        if firstVisibleBtn then
            for _, v in pairs(Sidebar:GetChildren()) do
                if v:IsA("TextButton") then
                    local ab = v:FindFirstChild("Frame")
                    local il = v:FindFirstChild("TabIcon")
                    local nl = v:FindFirstChildOfClass("TextLabel")
                    if ab then ab.Visible = false end
                    if il then il.ImageColor3 = CurrentTheme.TextDim end
                    if nl then nl.TextColor3 = CurrentTheme.TextDim end
                    v.BackgroundTransparency = 1
                end
            end
            for _, v in pairs(Content:GetChildren()) do
                if v:IsA("ScrollingFrame") then v.Visible = false end
            end
            local ab = firstVisibleBtn:FindFirstChild("Frame")
            local il = firstVisibleBtn:FindFirstChild("TabIcon")
            local nl = firstVisibleBtn:FindFirstChildOfClass("TextLabel")
            if ab then ab.Visible = true end
            if il then il.ImageColor3 = CurrentTheme.Accent end
            if nl then nl.TextColor3 = CurrentTheme.Text end
            firstVisibleBtn.BackgroundTransparency = 0.85
            firstVisibleBtn.BackgroundColor3 = CurrentTheme.Accent
            local pName = firstVisibleBtn:GetAttribute("PageName")
            if pName and Content:FindFirstChild(pName) then
                Content[pName].Visible = true
            end
        end
    end

    ProfileBtn.MouseButton1Click:Connect(function()
        InSystemMode = not InSystemMode
        ApplyTabGroupVisibility()
    end)
    Content = Instance.new("Frame", MainFrame)
    Content.Size = UDim2.new(1, -SidebarWidth, 1, -41)
    Content.Position = UDim2.new(0, SidebarWidth, 0, 41)
    Content.BackgroundTransparency = 1
    Content.ClipsDescendants = true
    
    if Settings.Watermark and Settings.Watermark ~= "" then
        local Watermark = Instance.new("ImageLabel", Content)
        Watermark.Name = "WatermarkImage"
        Watermark.Image = Settings.Watermark 
        Watermark.ImageTransparency = 0.9 
        Watermark.BackgroundTransparency = 1
        Watermark.ZIndex = 0
        Watermark.Active = false
        Watermark.Selectable = false 
        Watermark.AnchorPoint = Vector2.new(1, 1)
        Watermark.Position = UDim2.new(1, 0, 1, 0) 
        
        if IsMobile then
            Watermark.Size = UDim2.new(0, 300, 0, 400)
        else
            Watermark.Size = UDim2.new(0, 400, 0, 500) 
        end
        Watermark.ScaleType = Enum.ScaleType.Fit
    end
    local WindowAPI = {}
    local FirstTabSelected = false
    function WindowAPI:CreateTab(Name, IconId)
        local TabHeight = IsMobile and 35 or 45 
        local IconSize  = IsMobile and 18 or 24 
        local TextSize  = IsMobile and 10 or 14
        local Btn = Instance.new("TextButton", Sidebar)
        Btn.Size = UDim2.new(1, 0, 0, TabHeight)
        Btn.BackgroundTransparency = 1
        Btn.Text = ""
        Btn.ZIndex = 101
        local ActiveBar = Instance.new("Frame", Btn)
        ActiveBar.BackgroundColor3 = CurrentTheme.Accent
        ActiveBar.Size = UDim2.new(0, 4, 0.6, 0)
        ActiveBar.Position = UDim2.new(0, 0, 0.2, 0)
        ActiveBar.Visible = false
        Instance.new("UICorner", ActiveBar).CornerRadius = UDim.new(0, 2)
        ActiveBar.ZIndex = 102
        local IconImg = Instance.new("ImageLabel", Btn)
        IconImg.Name = "TabIcon"
        IconImg.Size = UDim2.new(0, IconSize, 0, IconSize)
        IconImg.Position = UDim2.new(0, IsMobile and 8 or 15, 0.5, -(IconSize/2))
        IconImg.BackgroundTransparency = 1
        IconImg.Image = IconId or "rbxassetid://0"
        IconImg.ImageColor3 = CurrentTheme.TextDim
        IconImg.ZIndex = 102
        
        local NameLbl = Instance.new("TextLabel", Btn)
        NameLbl.Text = Name
        NameLbl.Size = UDim2.new(0, 100, 1, 0)
        local TextXPos = IsMobile and 40 or 50
        NameLbl.Position = UDim2.new(0, TextXPos, 0, 0)
        NameLbl.BackgroundTransparency = 1
        NameLbl.TextColor3 = CurrentTheme.TextDim
        NameLbl.Font = Enum.Font.GothamBold
        NameLbl.TextSize = TextSize
        NameLbl.TextXAlignment = Enum.TextXAlignment.Left
        NameLbl.ZIndex = 102
        local Page = Instance.new("ScrollingFrame", Content)
        Page.Name = "Page_" .. Name
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.Visible = false
        Btn:SetAttribute("PageName", Page.Name)
        Page.ScrollBarThickness = 4
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Page.CanvasSize = UDim2.new(0, 0, 0, 0)
        local PL = Instance.new("UIListLayout", Page)
        PL.Padding = UDim.new(0, 10)
        PL.HorizontalAlignment = Enum.HorizontalAlignment.Center
        PL.SortOrder = Enum.SortOrder.LayoutOrder
        local PP = Instance.new("UIPadding", Page)
        PP.PaddingTop = UDim.new(0, 20)
        PP.PaddingBottom = UDim.new(0, 20)
        PP.PaddingLeft = UDim.new(0, 12)
        PP.PaddingRight = UDim.new(0, 12)
        local TabTitle = Instance.new("TextLabel", Page)
        TabTitle.Name = "TabTitle"
        TabTitle.Size = UDim2.new(1, 0, 0, 25) 
        TabTitle.BackgroundTransparency = 1
        TabTitle.Text = "// " .. string.upper(Name) 
        TabTitle.Font = Enum.Font.GothamBold
        TabTitle.TextSize = 16
        TabTitle.TextColor3 = CurrentTheme.Accent 
        TabTitle.TextXAlignment = Enum.TextXAlignment.Left 
        local TitlePadding = Instance.new("UIPadding", TabTitle)
        TitlePadding.PaddingBottom = UDim.new(0, 5)
        TitlePadding.PaddingLeft = UDim.new(0, 10)
        
        local function ActivateTab()
            for _, v in pairs(Sidebar:GetChildren()) do
                if v:IsA("TextButton") then
                    local ab = v:FindFirstChild("Frame") 
                    local il = v:FindFirstChild("TabIcon")
                    local nl = v:GetChildren()[3]
                    if ab then ab.Visible = false end
                    if il then TweenService:Create(il, TweenInfo.new(0.2), {ImageColor3 = CurrentTheme.TextDim}):Play() end
                    if nl then TweenService:Create(nl, TweenInfo.new(0.2), {TextColor3 = CurrentTheme.TextDim}):Play() end
                    TweenService:Create(v, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
                end
            end
            for _, v in pairs(Content:GetChildren()) do 
                if v:IsA("ScrollingFrame") then v.Visible = false end 
            end
            
            ActiveBar.Visible = true
            TweenService:Create(IconImg, TweenInfo.new(0.3), {ImageColor3 = CurrentTheme.Accent}):Play()
            TweenService:Create(NameLbl, TweenInfo.new(0.3), {TextColor3 = CurrentTheme.Text}):Play()
            TweenService:Create(Btn, TweenInfo.new(0.3), {BackgroundTransparency = 0.85, BackgroundColor3 = CurrentTheme.Accent}):Play()
            Page.Visible = true
        end
        Btn.MouseButton1Click:Connect(function()
            for _, v in pairs(Sidebar:GetChildren()) do
                if v:IsA("TextButton") then
                    local ab = v:FindFirstChild("Frame") 
                    local il = v:FindFirstChild("TabIcon")
                    local nl = v:GetChildren()[3] 
                    if ab then ab.Visible = false end
                    if il then TweenService:Create(il, TweenInfo.new(0.2), {ImageColor3 = CurrentTheme.TextDim}):Play() end
                    if nl then TweenService:Create(nl, TweenInfo.new(0.2), {TextColor3 = CurrentTheme.TextDim}):Play() end
                    TweenService:Create(v, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
                end
            end
            for _, v in pairs(Content:GetChildren()) do if v:IsA("ScrollingFrame") then v.Visible = false end end
            ActiveBar.Visible = true
            TweenService:Create(IconImg, TweenInfo.new(0.3), {ImageColor3 = CurrentTheme.Accent}):Play()
            TweenService:Create(NameLbl, TweenInfo.new(0.3), {TextColor3 = CurrentTheme.Text}):Play()
            TweenService:Create(Btn, TweenInfo.new(0.3), {BackgroundTransparency = 0.85, BackgroundColor3 = CurrentTheme.Accent}):Play()
            Page.Visible = true
        end)
        Btn.MouseButton1Click:Connect(ActivateTab)
        if not FirstTabSelected then
            FirstTabSelected = true
            task.spawn(ActivateTab)
        end
        local TabAPI = {}
        
        local function SetupElements(Container, Interface)
            function Interface:CreateToggle(Text, Default, Callback, Desc, Locked)
                if type(Text) == "table" then
                    Text = tostring(Text)
                else
                    Text = tostring(Text)
                end
                
                local Wrapper = Instance.new("TextButton", Container)
                Wrapper.Name = "Toggle_" .. Text
                if IsMobile then
                    Wrapper.Size = Desc and UDim2.new(1, 0, 0, 35) or UDim2.new(1, 0, 0, 28)
                else
                    Wrapper.Size = Desc and UDim2.new(1, 0, 0, 40) or UDim2.new(1, 0, 0, 35)
                end
                Wrapper.BackgroundTransparency = 1
                Wrapper.Text = "" 
                Wrapper.AutoButtonColor = false 
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Text = Text
                Lbl.Size = Desc and UDim2.new(0.7, 0, 0, 25) or UDim2.new(0.7, 0, 1, 0)
                Lbl.Position = Desc and UDim2.new(0, 10, 0, 5) or UDim2.new(0, 10, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamMedium
                Lbl.TextSize = IsMobile and 11 or 13
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                if Desc then
                    local DescLbl = Instance.new("TextLabel", Wrapper)
                    DescLbl.Text = Desc
                    DescLbl.Size = UDim2.new(0.7, 0, 0, 20)
                    DescLbl.Position = UDim2.new(0, 10, 0, 20)
                    DescLbl.BackgroundTransparency = 1
                    DescLbl.TextColor3 = CurrentTheme.TextDim
                    DescLbl.Font = Enum.Font.Gotham
                    DescLbl.TextSize = 10 
                    DescLbl.TextXAlignment = Enum.TextXAlignment.Left
                    DescLbl.TextWrapped = true
                end
                local TogBtn = Instance.new("Frame", Wrapper) 
                TogBtn.Size = IsMobile and UDim2.new(0, 35, 0, 18) or UDim2.new(0, 45, 0, 22)
                if Desc then
                    TogBtn.Position = UDim2.new(1, -55, 0, 8) 
                else
                    TogBtn.Position = UDim2.new(1, -55, 0.5, -11)
                end
                TogBtn.BackgroundColor3 = CurrentTheme.ElementBG
                Instance.new("UICorner", TogBtn).CornerRadius = UDim.new(1, 0)
                local TogStroke = Instance.new("UIStroke", TogBtn)
                TogStroke.Thickness = 1
                TogStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                TogStroke.Color = Color3.fromRGB(0, 0, 0)
                local Circle = Instance.new("Frame", TogBtn)
                Circle.Size = UDim2.new(0, 18, 0, 18)
                Circle.Position = UDim2.new(0, 2, 0.5, -9)
                Circle.BackgroundColor3 = CurrentTheme.TextDim
                Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)
                
                local Toggled = Default or false
                local function SetState(val)
                    Toggled = val
                    Library.Flags[Text] = val
                    if Toggled then
                        TweenService:Create(Circle, TweenInfo.new(0.1), {Position = UDim2.new(1, -20, 0.5, -9)}):Play()
                        Circle.BackgroundColor3 = CurrentTheme.Accent
                        TweenService:Create(TogStroke, TweenInfo.new(0.2), {Color = CurrentTheme.Accent}):Play() 
                        TweenService:Create(Lbl, TweenInfo.new(0.2), {TextColor3 = CurrentTheme.Accent}):Play()
                        if not Library.IsLoadingConfig then
                            ShowToast(Text .. ": Enabled")
                        end
                    else
                        TweenService:Create(Circle, TweenInfo.new(0.1), {Position = UDim2.new(0, 2, 0.5, -9)}):Play()
                        Circle.BackgroundColor3 = CurrentTheme.Accent
                        TweenService:Create(TogStroke, TweenInfo.new(0.2), {Color = CurrentTheme.Stroke}):Play()
                        TweenService:Create(Lbl, TweenInfo.new(0.2), {TextColor3 = CurrentTheme.Text}):Play()
                        if not Library.IsLoadingConfig then
                            ShowToast(Text .. ": Disabled")
                        end
                    end
                    if type(Callback) == "function" then
                        Callback(Toggled)
                    end
                end
                if Locked then
                    local Overlay = Instance.new("Frame")
                    Overlay.Name = "LockedOverlay"
                    Overlay.Size = UDim2.new(1, 4, 1, 4) 
                    Overlay.Position = UDim2.new(0, -2, 0, -2) 
                    Overlay.BackgroundColor3 = Color3.new(0, 0, 0)
                    Overlay.BackgroundTransparency = 0.15 
                    Overlay.ZIndex = 10
                    Overlay.Active = false
                    Overlay.Parent = Wrapper 
                    local OverlayCorner = Instance.new("UICorner")
                    OverlayCorner.CornerRadius = UDim.new(0, 6)
                    OverlayCorner.Parent = Overlay
                    local ContentHolder = Instance.new("Frame")
                    ContentHolder.BackgroundTransparency = 1
                    ContentHolder.AnchorPoint = Vector2.new(0.5, 0.5)
                    ContentHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
                    ContentHolder.AutomaticSize = Enum.AutomaticSize.XY
                    ContentHolder.ZIndex = 11
                    ContentHolder.Parent = Overlay
                    local ListLayout = Instance.new("UIListLayout")
                    ListLayout.FillDirection = Enum.FillDirection.Horizontal
                    ListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                    ListLayout.Padding = UDim.new(0, 4) 
                    ListLayout.Parent = ContentHolder
                    local LockIcon = Instance.new("ImageLabel")
                    LockIcon.BackgroundTransparency = 1
                    LockIcon.Image = "rbxassetid://15117261700"
                    LockIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
                    LockIcon.Size = UDim2.new(0, 16, 0, 16) 
                    LockIcon.ZIndex = 11
                    LockIcon.Parent = ContentHolder
                    local LockText = Instance.new("TextLabel")
                    LockText.BackgroundTransparency = 1
                    LockText.Text = "LOCKED"
                    LockText.TextColor3 = Color3.fromRGB(255, 255, 255)
                    LockText.TextSize = 11 
                    LockText.Font = Enum.Font.GothamBold
                    LockText.AutomaticSize = Enum.AutomaticSize.XY
                    LockText.ZIndex = 11
                    LockText.Parent = ContentHolder
                    
                    if TogStroke then TogStroke.Color = Color3.fromRGB(40,40,40) end
                end
                Library.Items[Text] = {
                    Set = function(Value)
                        Toggled = Value
                        SetState(Value)
                    end
                }
                Wrapper.MouseButton1Click:Connect(function() 
                    if Locked then
                        ShowToast("🔒 This feature is currently locked")
                        return
                    end
                    SetState(not Toggled) 
                end)
                if Default then task.spawn(function() SetState(true) end) end
                Library.Flags[Text] = Default
            end
            
            function Interface:CreateButton(Text, Callback, Desc, Locked)
                    local Btn = Instance.new("TextButton", Container)
                    if IsMobile then
                        Btn.Size = Desc and UDim2.new(1, 0, 0, 38) or UDim2.new(1, 0, 0, 28)
                    else
                        Btn.Size = Desc and UDim2.new(1, 0, 0, 48) or UDim2.new(1, 0, 0, 35)
                    end
                Btn.BackgroundColor3 = CurrentTheme.ElementBG
                Btn.Text = Text
                Btn.TextColor3 = CurrentTheme.Text
                Btn.Font = Enum.Font.GothamBold
                Btn.TextSize = IsMobile and 11 or 13
                if Desc then
                    Btn.TextYAlignment = Enum.TextYAlignment.Top
                    Btn.Text = Text 
                    local Pad = Instance.new("UIPadding", Btn)
                    Pad.PaddingTop = UDim.new(0, 5)
                end
                Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
                local BtnStroke = Instance.new("UIStroke", Btn)
                BtnStroke.Color = CurrentTheme.Accent
                BtnStroke.Thickness = 1.2
                BtnStroke.Transparency = 0
                BtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                BtnStroke.Color = CurrentTheme.Stroke 
                if Desc then
                    local DescLbl = Instance.new("TextLabel", Btn)
                    DescLbl.Text = Desc
                    DescLbl.Size = UDim2.new(1, 0, 0, 20)
                    DescLbl.Position = UDim2.new(0, 0, 0, 18)
                    DescLbl.BackgroundTransparency = 1
                    DescLbl.TextColor3 = CurrentTheme.TextDim
                    DescLbl.Font = Enum.Font.Gotham
                    DescLbl.TextSize = 10
                end
                Btn.MouseEnter:Connect(function() 
                    local bg = CurrentTheme.ElementBG
                    local HoverColor = Color3.new(math.clamp(bg.R + 0.05, 0, 1), math.clamp(bg.G + 0.05, 0, 1), math.clamp(bg.B + 0.05, 0, 1))
                    
                    game:GetService("TweenService"):Create(Btn, TweenInfo.new(0.3), {BackgroundColor3 = HoverColor}):Play()
                    game:GetService("TweenService"):Create(BtnStroke, TweenInfo.new(0.3), {Color = CurrentTheme.Accent}):Play()
                end)
                Btn.MouseLeave:Connect(function() 
                    game:GetService("TweenService"):Create(Btn, TweenInfo.new(0.3), {BackgroundColor3 = CurrentTheme.ElementBG}):Play()
                    game:GetService("TweenService"):Create(BtnStroke, TweenInfo.new(0.3), {Color = CurrentTheme.Stroke}):Play()
                end)
                if Locked then
                    local Overlay = Instance.new("Frame")
                    Overlay.Name = "LockedOverlay"
                    Overlay.Size = UDim2.new(1, 0, 1, 0)
                    Overlay.Position = UDim2.new(0, 0, 0, 0)
                    Overlay.BackgroundColor3 = Color3.new(0, 0, 0)
                    Overlay.BackgroundTransparency = 0.15 
                    Overlay.ZIndex = 10 
                    Overlay.Active = false 
                    Overlay.Parent = Btn 
                    local OverlayCorner = Instance.new("UICorner")
                    OverlayCorner.CornerRadius = UDim.new(0, 6)
                    OverlayCorner.Parent = Overlay
                    local ContentHolder = Instance.new("Frame")
                    ContentHolder.Name = "Holder"
                    ContentHolder.BackgroundTransparency = 1
                    ContentHolder.AnchorPoint = Vector2.new(0.5, 0.5)
                    ContentHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
                    ContentHolder.AutomaticSize = Enum.AutomaticSize.XY 
                    ContentHolder.ZIndex = 11
                    ContentHolder.Parent = Overlay
                    local ListLayout = Instance.new("UIListLayout")
                    ListLayout.FillDirection = Enum.FillDirection.Horizontal
                    ListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                    ListLayout.Padding = UDim.new(0, 6)
                    ListLayout.Parent = ContentHolder
                    local LockIcon = Instance.new("ImageLabel")
                    LockIcon.Name = "Icon"
                    LockIcon.BackgroundTransparency = 1
                    LockIcon.Image = "rbxassetid://15117261700"
                    LockIcon.ImageColor3 = Color3.fromRGB(255, 255, 255) 
                    LockIcon.Size = UDim2.new(0, 20, 0, 20)
                    LockIcon.ZIndex = 11
                    LockIcon.Parent = ContentHolder
                    local LockText = Instance.new("TextLabel")
                    LockText.Name = "Text"
                    LockText.BackgroundTransparency = 1
                    LockText.Text = "LOCKED"
                    LockText.TextColor3 = Color3.fromRGB(255, 255, 255)
                    LockText.TextSize = 14 
                    LockText.Font = Enum.Font.GothamBold 
                    LockText.AutomaticSize = Enum.AutomaticSize.XY 
                    LockText.ZIndex = 11
                    LockText.Parent = ContentHolder
                end
                Btn.MouseButton1Click:Connect(function()
                    if Locked then
                        ShowToast("🔒 This feature is currently locked")
                        return 
                    end
                    Callback()
                end)
            end
            
            function Interface:CreateSlider(Text, Min, Max, Default, Callback)
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Size = IsMobile and UDim2.new(1, 0, 0, 50) or UDim2.new(1, 0, 0, 60)
                Wrapper.BackgroundColor3 = CurrentTheme.ElementBG
                Instance.new("UICorner", Wrapper).CornerRadius = UDim.new(0, 8)
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Text = Text
                Lbl.Size = UDim2.new(0.5, 0, 0, 30)
                Lbl.Position = UDim2.new(0, 15, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamBold
                Lbl.TextSize = IsMobile and 11 or 14
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                local ValLbl = Instance.new("TextLabel", Wrapper)
                ValLbl.Text = tostring(Default)
                ValLbl.Size = UDim2.new(0.2, 0, 0, 30)
                ValLbl.Position = UDim2.new(0.75, 0, 0, 0)
                ValLbl.BackgroundTransparency = 1
                ValLbl.TextColor3 = CurrentTheme.Accent
                ValLbl.Font = Enum.Font.Code
                ValLbl.TextSize = IsMobile and 11 or 14
                ValLbl.TextXAlignment = Enum.TextXAlignment.Right
                local SliderBg = Instance.new("Frame", Wrapper)
                SliderBg.Size = UDim2.new(0.9, 0, 0, 6)
                SliderBg.Position = UDim2.new(0.05, 0, 0.70, 0)
                SliderBg.BackgroundColor3 = CurrentTheme.Background
                Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)
                local SliderFill = Instance.new("Frame", SliderBg)
                SliderFill.Size = UDim2.new(0, 0, 1, 0)
                SliderFill.BackgroundColor3 = CurrentTheme.Accent
                Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)
                local Knob = Instance.new("Frame", SliderBg)
                Knob.Size = UDim2.new(0, 16, 0, 16)
                Knob.AnchorPoint = Vector2.new(0.5, 0.5)
                Knob.Position = UDim2.new(0, 0, 0.5, 0)
                Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)
                local Trigger = Instance.new("TextButton", Wrapper)
                Trigger.Size = UDim2.new(1, 0, 0.6, 0) 
                Trigger.Position = UDim2.new(0, 0, 0.4, 0)
                Trigger.BackgroundTransparency = 1
                Trigger.Text = ""
                Trigger.ZIndex = 10 
                local function Set(val)
                    local pct = math.clamp((val - Min) / (Max - Min), 0, 1)
                    Library.Flags[Text] = val
                    SliderFill.Size = UDim2.new(pct, 0, 1, 0)
                    Knob.Position = UDim2.new(pct, 0, 0.5, 0)
                    ValLbl.Text = tostring(math.floor(val))
                    Callback(val)
                end
                Library.Items[Text] = {
                    Set = function(Value)
                        Set(Value)
                    end
                }
                Set(Default)
                local dragging = false
                local function UpdateInput(input)
                    local pos = input.Position.X
                    local size = SliderBg.AbsoluteSize.X
                    local start = SliderBg.AbsolutePosition.X
                    local pct = math.clamp((pos - start) / size, 0, 1)
                    Set(Min + (Max - Min) * pct)
                end
                Trigger.InputBegan:Connect(function(input) 
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
                        dragging = true 
                        UpdateInput(input)
                        game:GetService("TweenService"):Create(Knob, TweenInfo.new(0.1), {Size = UDim2.new(0, 20, 0, 20)}):Play()
                    end 
                end)
                UserInputService.InputEnded:Connect(function(input) 
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
                        dragging = false 
                        game:GetService("TweenService"):Create(Knob, TweenInfo.new(0.1), {Size = UDim2.new(0, 16, 0, 16)}):Play()
                    end 
                end)
                UserInputService.InputChanged:Connect(function(input)
                    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        UpdateInput(input)
                    end
                end)
            end
            
            function Interface:CreateDropdown(Text, Options, Default, Callback, UseSearch)
                if UseSearch == nil then UseSearch = true end
                local BaseZIndex = 5 
                local CurrentSelection = Default
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Name = "Dropdown_" .. Text
                Wrapper.Size = UDim2.new(1, 0, 0, 50)
                Wrapper.BackgroundColor3 = CurrentTheme.ElementBG
                Wrapper.BackgroundTransparency = 0.4
                Wrapper.ClipsDescendants = true 
                Wrapper.ZIndex = BaseZIndex
                local DropStroke = Instance.new("UIStroke", Wrapper)
                DropStroke.Transparency = 0.5
                DropStroke.Color = CurrentTheme.Accent
                Instance.new("UICorner", Wrapper).CornerRadius = UDim.new(0, 8)
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Text = Text
                Lbl.Size = UDim2.new(0.4, 0, 0, 50)
                Lbl.Position = UDim2.new(0, 15, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamBold
                Lbl.TextSize = 14
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                Lbl.ZIndex = BaseZIndex + 1 
                local MainBtn = Instance.new("TextButton", Wrapper)
                MainBtn.Name = "TriggerBtn"
                MainBtn.Size = UDim2.new(0, 140, 0, 30)
                MainBtn.Position = UDim2.new(1, -150, 0, 10) 
                MainBtn.BackgroundColor3 = CurrentTheme.Background
                MainBtn.Text = Default .. "  ▼"
                MainBtn.TextColor3 = CurrentTheme.Accent
                MainBtn.Font = Enum.Font.GothamBlack
                MainBtn.TextSize = IsMobile and 12 or 13
                MainBtn.ZIndex = BaseZIndex + 2
                Instance.new("UICorner", MainBtn).CornerRadius = UDim.new(0, 6)
                local ContainerDrop = Instance.new("Frame", Wrapper)
                ContainerDrop.Name = "ListContainer"
                ContainerDrop.Size = UDim2.new(1, -20, 0, 0) 
                ContainerDrop.Position = UDim2.new(0, 10, 0, 55)
                ContainerDrop.BackgroundTransparency = 1
                ContainerDrop.ZIndex = BaseZIndex + 3
                ContainerDrop.Visible = false 
                
                local SearchWrapper = Instance.new("Frame", ContainerDrop)
                SearchWrapper.Name = "SearchWrapper"
                SearchWrapper.Size = UDim2.new(1, -8, 0, IsMobile and 28 or 32)
                SearchWrapper.Position = UDim2.new(0, 4, 0, 0)
                SearchWrapper.BackgroundColor3 = CurrentTheme.ElementBG
                SearchWrapper.BackgroundTransparency = 0.15
                SearchWrapper.ClipsDescendants = true
                SearchWrapper.ZIndex = BaseZIndex + 2
                SearchWrapper.Visible = UseSearch
                Instance.new("UICorner", SearchWrapper).CornerRadius = UDim.new(0, 6)
                local SearchStroke = Instance.new("UIStroke", SearchWrapper)
                SearchStroke.Thickness = 1
                SearchStroke.Color = CurrentTheme.Stroke
                SearchStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                local SearchBox = Instance.new("TextBox", SearchWrapper)
                SearchBox.Name = "SearchBox"
                SearchBox.Size = UDim2.new(1, -10, 1, 0)
                SearchBox.Position = UDim2.new(0, 5, 0, 0)
                SearchBox.BackgroundColor3 = CurrentTheme.Background
                SearchBox.BackgroundTransparency = 1
                SearchBox.Text = ""
                SearchBox.PlaceholderText = "Search..."
                SearchBox.TextColor3 = CurrentTheme.Text
                SearchBox.PlaceholderColor3 = CurrentTheme.TextDim
                SearchBox.Font = Enum.Font.GothamMedium
                SearchBox.TextSize = 13
                SearchBox.TextXAlignment = Enum.TextXAlignment.Left
                SearchBox.ClearTextOnFocus = false
                SearchBox.ZIndex = BaseZIndex + 5
                SearchBox.Focused:Connect(function()
                    TweenService:Create(SearchStroke, TweenInfo.new(0.3), {Color = CurrentTheme.Accent}):Play()
                    TweenService:Create(SearchWrapper, TweenInfo.new(0.3), {BackgroundTransparency = 0.5}):Play()
                end)
                SearchBox.FocusLost:Connect(function()
                    TweenService:Create(SearchStroke, TweenInfo.new(0.3), {Color = CurrentTheme.Stroke}):Play()
                    TweenService:Create(SearchWrapper, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
                end)
                local searchOffset = UseSearch and (IsMobile and 34 or 40) or 0
                local DropFrame = Instance.new("ScrollingFrame", ContainerDrop)
                DropFrame.Position = UDim2.new(0, 0, 0, searchOffset)
                DropFrame.Size = UDim2.new(1, 0, 1, -searchOffset)
                DropFrame.BackgroundTransparency = 1
                DropFrame.BorderSizePixel = 0
                DropFrame.ScrollBarThickness = 2
                DropFrame.ScrollBarImageColor3 = CurrentTheme.Accent
                DropFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y 
                DropFrame.CanvasSize = UDim2.new(0,0,0,0)
                DropFrame.ZIndex = BaseZIndex + 3
                local ListLayout = Instance.new("UIListLayout", DropFrame)
                ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                ListLayout.Padding = UDim.new(0, 4)
                local isOpened = false
                local TweenService = game:GetService("TweenService")
                local function UpdateAllZIndex(Val)
                    BaseZIndex = Val
                    Wrapper.ZIndex = BaseZIndex
                    Lbl.ZIndex = BaseZIndex + 1
                    MainBtn.ZIndex = BaseZIndex + 2
                    ContainerDrop.ZIndex = BaseZIndex + 3
                    SearchBox.ZIndex = BaseZIndex + 4
                    DropFrame.ZIndex = BaseZIndex + 3
                    for _, child in pairs(DropFrame:GetChildren()) do
                        if child:IsA("GuiObject") then
                            child.ZIndex = BaseZIndex + 5
                        end
                    end
                end
                
                local function RenderList(filterText)
                    for _, child in pairs(DropFrame:GetChildren()) do
                        if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
                    end
                    local MatchCount = 0
                    for _, opt in ipairs(Options) do
                        local OptionText = tostring(opt)
                        local LowerOpt = string.lower(OptionText)
                        local LowerFilter = string.lower(filterText)
                        if filterText == "" or string.find(LowerOpt, LowerFilter) then
                            MatchCount = MatchCount + 1
                            local OptBtn = Instance.new("TextButton", DropFrame)
                            OptBtn.Size = UDim2.new(1, -5, 0, 25)
                            OptBtn.BackgroundTransparency = 1
                            
                            local DisplayText = OptionText
                            if #DisplayText > 28 then
                                DisplayText = string.sub(DisplayText, 1, 28) .. "..."
                            end
                            OptBtn.Text = "  •  " .. DisplayText
                            OptBtn.TextColor3 = CurrentTheme.TextDim
                            OptBtn.Font = Enum.Font.GothamBold
                            OptBtn.TextSize = 12
                            OptBtn.ZIndex = BaseZIndex + 5
                            OptBtn.TextXAlignment = Enum.TextXAlignment.Left
                            
                            OptBtn.MouseEnter:Connect(function() OptBtn.TextColor3 = CurrentTheme.Accent end)
                            OptBtn.MouseLeave:Connect(function() OptBtn.TextColor3 = CurrentTheme.TextDim end)
                            OptBtn.MouseButton1Click:Connect(function()
                                MainBtn.Text = OptionText .. "  ▼"
                                CurrentSelection = opt
                                Callback(opt)
                                isOpened = false
                                MainBtn.Text = MainBtn.Text:gsub("▲", "▼")
                                TweenService:Create(Wrapper, TweenInfo.new(0.25), {Size = UDim2.new(1, 0, 0, 50)}):Play()
                                TweenService:Create(ContainerDrop, TweenInfo.new(0.2), {Size = UDim2.new(1, -20, 0, 0)}):Play()
                                task.delay(0.25, function()
                                    if not isOpened then 
                                        ContainerDrop.Visible = false
                                        UpdateAllZIndex(5) 
                                    end
                                end)
                                SearchBox.Text = ""
                            end)
                        end
                    end
                    
                    if MatchCount == 0 then
                        local NoData = Instance.new("TextLabel", DropFrame)
                        NoData.Size = UDim2.new(1, 0, 0, 30)
                        NoData.BackgroundTransparency = 1
                        NoData.Text = "No Match Found"
                        NoData.TextColor3 = Color3.fromRGB(150, 150, 150)
                        NoData.Font = Enum.Font.Gotham
                        NoData.TextSize = 12
                        NoData.ZIndex = BaseZIndex + 5
                    end
                    
                    DropFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y)
                end
                SearchBox:GetPropertyChangedSignal("Text"):Connect(function() 
                    RenderList(SearchBox.Text) 
                end)
                MainBtn.MouseButton1Click:Connect(function()
                    isOpened = not isOpened
                    if isOpened then
                        UpdateAllZIndex(100) 
                        RenderList("") 
                        MainBtn.Text = MainBtn.Text:gsub("▼", "▲")
                        ContainerDrop.Visible = true
                        local listHeight = IsMobile and 120 or 160
                        local headerHeight = UseSearch and (IsMobile and 34 or 40) or 0
                        local totalHeight = 50 + headerHeight + listHeight + 10
                        TweenService:Create(Wrapper, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, totalHeight)}):Play()
                        TweenService:Create(ContainerDrop, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, -20, 0, listHeight + headerHeight)}):Play()
                    else
                        MainBtn.Text = MainBtn.Text:gsub("▲", "▼")
                        TweenService:Create(Wrapper, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 50)}):Play()
                        TweenService:Create(ContainerDrop, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(1, -20, 0, 0)}):Play()
                        task.delay(0.25, function()
                            if not isOpened then 
                                ContainerDrop.Visible = false
                                UpdateAllZIndex(5) 
                            end
                        end)
                    end
                end)
                RenderList("")
                local DropdownAPI = {}
                DropdownAPI.Instance = Wrapper
                function DropdownAPI:Refresh(NewList)
                    Options = NewList
                    RenderList(SearchBox.Text)
                end
                
                function DropdownAPI:Set(Value)
                    CurrentSelection = Value
                    Library.Flags[Text] = Value
                    MainBtn.Text = tostring(Value) .. "  ▼"
                    Callback(Value)
                end
                Library.Items[Text] = {
                    Set = function(Value)
                        DropdownAPI:Set(Value)
                    end
                }
                Library.Flags[Text] = Default
                return DropdownAPI
            end
            
            function Interface:CreateMultiDropdown(Text, Options, Default, Callback)
                local CurrentSelection = Default or {}
                local BaseZIndex = 5
                
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Name = "MultiDropdown_" .. Text
                Wrapper.Size = UDim2.new(1, 0, 0, 50)
                Wrapper.BackgroundColor3 = CurrentTheme.ElementBG
                Wrapper.BackgroundTransparency = 0.4
                Wrapper.ClipsDescendants = true
                Wrapper.ZIndex = BaseZIndex
                
                local DropStroke = Instance.new("UIStroke", Wrapper)
                DropStroke.Transparency = 0.5
                DropStroke.Color = CurrentTheme.Accent
                Instance.new("UICorner", Wrapper).CornerRadius = UDim.new(0, 8)
                
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Text = Text
                Lbl.Size = UDim2.new(0.4, 0, 0, 50)
                Lbl.Position = UDim2.new(0, 15, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamBold
                Lbl.TextSize = 14
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                Lbl.ZIndex = BaseZIndex + 1
                
                local function UpdateMainText()
                    local summary
                    if #CurrentSelection == 0 then
                        summary = "Select..."
                    else
                        summary = table.concat(CurrentSelection, ", ")
                    end
                    if #summary > 15 then
                        summary = string.sub(summary, 1, 15) .. "..."
                    end
                    return summary .. "  ▼"
                end
                local MainBtn = Instance.new("TextButton", Wrapper)
                MainBtn.Name = "TriggerBtn"
                MainBtn.Size = UDim2.new(0, 140, 0, 30)
                MainBtn.Position = UDim2.new(1, -150, 0, 10)
                MainBtn.BackgroundColor3 = CurrentTheme.Background
                MainBtn.Text = UpdateMainText()
                MainBtn.TextColor3 = CurrentTheme.Accent
                MainBtn.Font = Enum.Font.GothamBlack
                MainBtn.TextSize = IsMobile and 12 or 13
                MainBtn.ZIndex = BaseZIndex + 2
                Instance.new("UICorner", MainBtn).CornerRadius = UDim.new(0, 6)
                
                local ContainerDrop = Instance.new("Frame", Wrapper)
                ContainerDrop.Name = "ListContainer"
                ContainerDrop.Size = UDim2.new(1, -20, 0, 0)
                ContainerDrop.Position = UDim2.new(0, 10, 0, 55)
                ContainerDrop.BackgroundTransparency = 1
                ContainerDrop.ZIndex = BaseZIndex + 3
                ContainerDrop.Visible = false
                
                local SearchWrapper = Instance.new("Frame", ContainerDrop)
                SearchWrapper.Name = "SearchWrapper"
                SearchWrapper.Size = UDim2.new(1, -10, 0, 32)
                SearchWrapper.Position = UDim2.new(0, 5, 0, 0)
                SearchWrapper.BackgroundColor3 = CurrentTheme.ElementBG
                SearchWrapper.BackgroundTransparency = 0
                SearchWrapper.ClipsDescendants = true
                SearchWrapper.ZIndex = BaseZIndex + 4
                SearchWrapper.Visible = true 
                Instance.new("UICorner", SearchWrapper).CornerRadius = UDim.new(0, 6)
                local SearchStroke = Instance.new("UIStroke", SearchWrapper)
                SearchStroke.Thickness = 1
                SearchStroke.Color = CurrentTheme.Stroke
                SearchStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                local SearchBox = Instance.new("TextBox", SearchWrapper)
                SearchBox.Name = "SearchBox"
                SearchBox.Size = UDim2.new(1, -10, 1, 0)
                SearchBox.Position = UDim2.new(0, 5, 0, 0)
                SearchBox.BackgroundColor3 = CurrentTheme.Background
                SearchBox.BackgroundTransparency = 1
                SearchBox.Text = ""
                SearchBox.PlaceholderText = "Search..."
                SearchBox.TextColor3 = CurrentTheme.Text
                SearchBox.PlaceholderColor3 = CurrentTheme.TextDim
                SearchBox.Font = Enum.Font.GothamMedium
                SearchBox.TextSize = 13
                SearchBox.TextXAlignment = Enum.TextXAlignment.Left
                SearchBox.ClearTextOnFocus = false
                SearchBox.ZIndex = BaseZIndex + 5
                SearchBox.Focused:Connect(function()
                    TweenService:Create(SearchStroke, TweenInfo.new(0.3), {Color = CurrentTheme.Accent}):Play()
                    TweenService:Create(SearchWrapper, TweenInfo.new(0.3), {BackgroundTransparency = 0.5}):Play()
                end)
                SearchBox.FocusLost:Connect(function()
                    TweenService:Create(SearchStroke, TweenInfo.new(0.3), {Color = CurrentTheme.Stroke}):Play()
                    TweenService:Create(SearchWrapper, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
                end)
                local DropFrame = Instance.new("ScrollingFrame", ContainerDrop)
                DropFrame.Position = UDim2.new(0, 0, 0, 38)
                DropFrame.Size = UDim2.new(1, 0, 1, -38)
                DropFrame.BackgroundTransparency = 1
                DropFrame.BorderSizePixel = 0
                DropFrame.ScrollBarThickness = 2
                DropFrame.ScrollBarImageColor3 = CurrentTheme.Accent
                DropFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
                DropFrame.CanvasSize = UDim2.new(0,0,0,0)
                DropFrame.ZIndex = BaseZIndex + 3
                
                local ListLayout = Instance.new("UIListLayout", DropFrame)
                ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                ListLayout.Padding = UDim.new(0, 4)
                
                local isOpened = false
                local TweenService = game:GetService("TweenService")
                
                local function UpdateAllZIndex(Val)
                    BaseZIndex = Val
                    Wrapper.ZIndex = BaseZIndex
                    Lbl.ZIndex = BaseZIndex + 1
                    MainBtn.ZIndex = BaseZIndex + 2
                    ContainerDrop.ZIndex = BaseZIndex + 3
                    SearchBox.ZIndex = BaseZIndex + 4
                    DropFrame.ZIndex = BaseZIndex + 3
                    for _, child in pairs(DropFrame:GetChildren()) do
                        if child:IsA("GuiObject") then
                            child.ZIndex = BaseZIndex + 5
                        end
                    end
                end
                local function RenderList(filterText)
                    for _, child in pairs(DropFrame:GetChildren()) do
                        if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
                    end
                    
                    local MatchCount = 0
                    for _, opt in ipairs(Options) do
                        local OptionText = tostring(opt)
                        local LowerOpt = string.lower(OptionText)
                        local LowerFilter = string.lower(filterText)
                        if filterText == "" or string.find(LowerOpt, LowerFilter) then
                            MatchCount = MatchCount + 1
                            local OptBtn = Instance.new("TextButton", DropFrame)
                            OptBtn.Size = UDim2.new(1, -5, 0, 28) 
                            OptBtn.BackgroundTransparency = 1
                            OptBtn.Text = "" 
                            OptBtn.ZIndex = BaseZIndex + 5
                            OptBtn.AutoButtonColor = false
                            local CheckCircle = Instance.new("Frame", OptBtn)
                            CheckCircle.Size = UDim2.new(0, 18, 0, 18)
                            CheckCircle.Position = UDim2.new(0, 8, 0.5, -9)
                            CheckCircle.BackgroundColor3 = CurrentTheme.ElementBG
                            CheckCircle.ZIndex = BaseZIndex + 6
                            Instance.new("UICorner", CheckCircle).CornerRadius = UDim.new(1, 0)
                            
                            local CircleStroke = Instance.new("UIStroke", CheckCircle)
                            CircleStroke.Thickness = 1.5
                            CircleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                            
                            local CheckDot = Instance.new("Frame", CheckCircle)
                            CheckDot.Size = UDim2.new(0, 10, 0, 10)
                            CheckDot.AnchorPoint = Vector2.new(0.5, 0.5)
                            CheckDot.Position = UDim2.new(0.5, 0, 0.5, 0)
                            CheckDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255) 
                            CheckDot.ZIndex = BaseZIndex + 7
                            Instance.new("UICorner", CheckDot).CornerRadius = UDim.new(1, 0)
                            
                            -- Truncate Logic
                            local DisplayText = OptionText
                            if #DisplayText > 28 then
                                DisplayText = string.sub(DisplayText, 1, 28) .. "..."
                            end
                            local ItemText = Instance.new("TextLabel", OptBtn)
                            ItemText.Text = DisplayText
                            ItemText.Size = UDim2.new(1, -35, 1, 0)
                            ItemText.Position = UDim2.new(0, 35, 0, 0)
                            ItemText.BackgroundTransparency = 1
                            ItemText.Font = Enum.Font.GothamBold
                            ItemText.TextSize = 12
                            ItemText.TextXAlignment = Enum.TextXAlignment.Left
                            ItemText.ZIndex = BaseZIndex + 6
                            
                            local isSelected = table.find(CurrentSelection, opt)
                            if isSelected then
                                ItemText.TextColor3 = CurrentTheme.Accent
                                CircleStroke.Color = CurrentTheme.Accent
                                CheckDot.BackgroundTransparency = 0
                            else
                                ItemText.TextColor3 = CurrentTheme.TextDim
                                CircleStroke.Color = CurrentTheme.TextDim
                                CheckDot.BackgroundTransparency = 1
                            end
                            
                            OptBtn.MouseEnter:Connect(function()
                                if not table.find(CurrentSelection, opt) then
                                    ItemText.TextColor3 = CurrentTheme.Text
                                    CircleStroke.Color = CurrentTheme.Text
                                end
                            end)
                            OptBtn.MouseLeave:Connect(function()
                                if not table.find(CurrentSelection, opt) then
                                    ItemText.TextColor3 = CurrentTheme.TextDim
                                    CircleStroke.Color = CurrentTheme.TextDim
                                end
                            end)
                            
                            OptBtn.MouseButton1Click:Connect(function()
                                local found = table.find(CurrentSelection, opt)
                                if found then
                                    table.remove(CurrentSelection, found)
                                    ItemText.TextColor3 = CurrentTheme.TextDim
                                    CircleStroke.Color = CurrentTheme.TextDim
                                    CheckDot.BackgroundTransparency = 1
                                else
                                    table.insert(CurrentSelection, opt)
                                    ItemText.TextColor3 = CurrentTheme.Accent
                                    CircleStroke.Color = CurrentTheme.Accent
                                    CheckDot.BackgroundTransparency = 0
                                end
                                
                                Callback(CurrentSelection)
                                Library.Flags[Text] = CurrentSelection
                                MainBtn.Text = UpdateMainText()
                                if isOpened then MainBtn.Text = MainBtn.Text:gsub("▼", "▲") end
                            end)
                        end
                    end
                    
                    if MatchCount == 0 then
                        local NoData = Instance.new("TextLabel", DropFrame)
                        NoData.Size = UDim2.new(1, 0, 0, 30)
                        NoData.BackgroundTransparency = 1
                        NoData.Text = "No Match Found"
                        NoData.TextColor3 = Color3.fromRGB(150, 150, 150)
                        NoData.Font = Enum.Font.Gotham
                        NoData.TextSize = 12
                        NoData.ZIndex = BaseZIndex + 5
                    end
                    DropFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y)
                end
                
                SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    RenderList(SearchBox.Text)
                end)
                
                MainBtn.MouseButton1Click:Connect(function()
                    isOpened = not isOpened
                    if isOpened then
                        UpdateAllZIndex(100)
                        RenderList("")
                        MainBtn.Text = MainBtn.Text:gsub("▼", "▲")
                        ContainerDrop.Visible = true
                        local listHeight = 160
                        local headerHeight = 30
                        local totalHeight = 50 + headerHeight + listHeight + 10
                        
                        TweenService:Create(Wrapper, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, totalHeight)}):Play()
                        TweenService:Create(ContainerDrop, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, -20, 0, listHeight + headerHeight)}):Play()
                    else
                        MainBtn.Text = UpdateMainText()
                        TweenService:Create(Wrapper, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 50)}):Play()
                        TweenService:Create(ContainerDrop, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(1, -20, 0, 0)}):Play()
                        task.delay(0.25, function()
                            if not isOpened then
                                ContainerDrop.Visible = false
                                UpdateAllZIndex(5)
                            end
                        end)
                    end
                end)
                
                RenderList("")
                local DropdownAPI = {}
                DropdownAPI.Instance = Wrapper
                function DropdownAPI:Refresh(NewList)
                    Options = NewList
                    -- CurrentSelection = {} 
                    MainBtn.Text = UpdateMainText()
                    RenderList(SearchBox.Text)
                end
                Library.Items[Text] = {
                    Set = function(Value)
                        CurrentSelection = Value or {}
                        MainBtn.Text = UpdateMainText()
                        RenderList(SearchBox.Text)
                        if Callback then Callback(CurrentSelection) end
                    end
                }
                Library.Flags[Text] = Default or {}
                return DropdownAPI
            end
            function Interface:CreateInput(Text, Placeholder, Callback, IsString)
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Size = UDim2.new(1, 0, 0, 40)
                Wrapper.BackgroundTransparency = 1
                
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Text = Text
                Lbl.Size = UDim2.new(1, -145, 1, 0)
                Lbl.Position = UDim2.new(0, 10, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamBold
                Lbl.TextSize = 12
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                Lbl.TextTruncate = Enum.TextTruncate.AtEnd
                
                local BgBox = Instance.new("Frame", Wrapper)
                BgBox.Size = UDim2.new(0, 125, 0, 26)
                BgBox.AnchorPoint = Vector2.new(1, 0.5) 
                BgBox.Position = UDim2.new(1, -5, 0.5, 0)
                BgBox.BackgroundColor3 = CurrentTheme.ElementBG
                BgBox.ClipsDescendants = true 
                
                Instance.new("UICorner", BgBox).CornerRadius = UDim.new(0, 6)
                
                local Stroke = Instance.new("UIStroke", BgBox)
                Stroke.Thickness = 1
                Stroke.Color = CurrentTheme.Stroke
                Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                
                local InputBox = Instance.new("TextBox", BgBox)
                InputBox.Size = UDim2.new(1, -10, 1, 0)
                InputBox.Position = UDim2.new(0, 5, 0, 0)
                InputBox.BackgroundTransparency = 1
                InputBox.Text = ""
                InputBox.PlaceholderText = tostring(Placeholder)
                InputBox.TextColor3 = CurrentTheme.Accent
                InputBox.PlaceholderColor3 = CurrentTheme.TextDim
                InputBox.Font = Enum.Font.GothamMedium
                InputBox.TextSize = 12
                InputBox.TextXAlignment = Enum.TextXAlignment.Center
                InputBox.ClearTextOnFocus = false
                
                InputBox.Focused:Connect(function()
                    game:GetService("TweenService"):Create(Stroke, TweenInfo.new(0.3), {Color = CurrentTheme.Accent}):Play()
                    game:GetService("TweenService"):Create(BgBox, TweenInfo.new(0.3), {BackgroundTransparency = 0.5}):Play()
                end)
                
                InputBox.FocusLost:Connect(function(enter)
                    game:GetService("TweenService"):Create(Stroke, TweenInfo.new(0.3), {Color = CurrentTheme.Stroke}):Play()
                    game:GetService("TweenService"):Create(BgBox, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
                    
                    if IsString then 
                        Library.Flags[Text] = InputBox.Text
                        Callback(InputBox.Text) 
                    else 
                        local num = tonumber(InputBox.Text)
                        if num then
                            Library.Flags[Text] = num
                            Callback(num) else InputBox.Text = ""
                        end 
                    end 
                end)
                Library.Items[Text] = {
                    Set = function(Value)
                        InputBox.Text = tostring(Value)
                        if Callback then Callback(Value) end
                    end
                }
                return InputBox
            end
            
            function Interface:CreateLabel(Text)
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Size = UDim2.new(1, 0, 0, 30)
                Wrapper.BackgroundTransparency = 1
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Size = UDim2.new(1, -10, 1, 0)
                Lbl.Position = UDim2.new(0, 10, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.RichText = true 
                Lbl.Text = Text
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamBold
                Lbl.TextSize = 13
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                Lbl.TextWrapped = true
                return Lbl
            end
            function Interface:CreateParagraph(Title, Content)
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Name = "Paragraph_" .. Title
                Wrapper.Size = UDim2.new(1, 0, 0, 0)
                Wrapper.AutomaticSize = Enum.AutomaticSize.Y
                Wrapper.BackgroundColor3 = CurrentTheme.ElementBG
                Wrapper.BackgroundTransparency = 0.5
                Instance.new("UICorner", Wrapper).CornerRadius = UDim.new(0, 8)
                
                local Pad = Instance.new("UIPadding", Wrapper)
                Pad.PaddingTop = UDim.new(0, 10)
                Pad.PaddingBottom = UDim.new(0, 10)
                Pad.PaddingLeft = UDim.new(0, 10)
                Pad.PaddingRight = UDim.new(0, 10)
                local UIList = Instance.new("UIListLayout", Wrapper)
                UIList.SortOrder = Enum.SortOrder.LayoutOrder
                UIList.Padding = UDim.new(0, 5)
                local TitleLbl = Instance.new("TextLabel", Wrapper)
                TitleLbl.Text = Title
                TitleLbl.Size = UDim2.new(1, 0, 0, 20)
                TitleLbl.BackgroundTransparency = 1
                TitleLbl.TextColor3 = CurrentTheme.Accent
                TitleLbl.Font = Enum.Font.GothamBlack
                TitleLbl.TextSize = 14
                TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
                TitleLbl.LayoutOrder = 1
                local ContentLbl = Instance.new("TextLabel", Wrapper)
                ContentLbl.Text = Content
                ContentLbl.Size = UDim2.new(1, 0, 0, 0)
                ContentLbl.BackgroundTransparency = 1
                ContentLbl.TextColor3 = CurrentTheme.TextDim
                ContentLbl.Font = Enum.Font.GothamMedium
                ContentLbl.TextSize = 12
                ContentLbl.TextYAlignment = Enum.TextYAlignment.Top
                ContentLbl.TextXAlignment = Enum.TextXAlignment.Left
                ContentLbl.RichText = true
                ContentLbl.TextWrapped = true
                ContentLbl.AutomaticSize = Enum.AutomaticSize.Y
                ContentLbl.Size = UDim2.new(1, 0, 0, 10)
                ContentLbl.LayoutOrder = 2
                local ParagraphAPI = {}
                function ParagraphAPI:SetText(newText)
                    ContentLbl.Text = newText
                end
                return ParagraphAPI
            end
            function Interface:CreateColorPicker(Text, Default, Callback)
                local function ToHex(color)
                    local r = math.clamp(math.floor(color.R * 255), 0, 255)
                    local g = math.clamp(math.floor(color.G * 255), 0, 255)
                    local b = math.clamp(math.floor(color.B * 255), 0, 255)
                    return string.format("%02X%02X%02X", r, g, b)
                end
                local h, s, v = Default:ToHSV()
                local CurrentColor = Default
                local isOpened = false
                local BaseZIndex = 5
                local Wrapper = Instance.new("Frame", Container)
                Wrapper.Name = "ColorPicker_" .. Text
                Wrapper.Size = UDim2.new(1, 0, 0, 50)
                Wrapper.BackgroundColor3 = CurrentTheme.ElementBG
                Wrapper.BackgroundTransparency = 0.4
                Wrapper.ClipsDescendants = true
                Wrapper.ZIndex = BaseZIndex
                
                local PickerStroke = Instance.new("UIStroke", Wrapper)
                PickerStroke.Transparency = 0.5
                PickerStroke.Color = CurrentTheme.Accent
                Instance.new("UICorner", Wrapper).CornerRadius = UDim.new(0, 8)
                local Lbl = Instance.new("TextLabel", Wrapper)
                Lbl.Text = Text
                Lbl.Size = UDim2.new(0.4, 0, 0, 50)
                Lbl.Position = UDim2.new(0, 15, 0, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.TextColor3 = CurrentTheme.Text
                Lbl.Font = Enum.Font.GothamBold
                Lbl.TextSize = 14
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                Lbl.ZIndex = BaseZIndex + 1
                local ColorPreview = Instance.new("Frame", Wrapper)
                ColorPreview.Size = UDim2.new(0, 30, 0, 30)
                ColorPreview.Position = UDim2.new(1, -50, 0, 10)
                ColorPreview.BackgroundColor3 = CurrentColor
                Instance.new("UICorner", ColorPreview).CornerRadius = UDim.new(0, 6)
                ColorPreview.ZIndex = BaseZIndex + 2
                
                local PreviewStroke = Instance.new("UIStroke", ColorPreview)
                PreviewStroke.Thickness = 1.5
                PreviewStroke.Color = CurrentTheme.Stroke
                local MainBtn = Instance.new("TextButton", Wrapper)
                MainBtn.Size = UDim2.new(1, 0, 1, 0)
                MainBtn.BackgroundTransparency = 1
                MainBtn.Text = ""
                MainBtn.ZIndex = BaseZIndex + 3
                local PickerContainer = Instance.new("Frame", Wrapper)
                PickerContainer.Name = "PickerContainer"
                PickerContainer.Size = UDim2.new(1, -20, 0, 130)
                PickerContainer.Position = UDim2.new(0, 10, 0, 50) 
                PickerContainer.BackgroundColor3 = CurrentTheme.ElementBG
                PickerContainer.BackgroundTransparency = 1
                PickerContainer.Visible = false 
                PickerContainer.ZIndex = 100 
                local SatValPicker = Instance.new("ImageButton", PickerContainer)
                SatValPicker.Size = UDim2.new(0, 100, 0, 100)
                SatValPicker.Position = UDim2.new(0, 10, 0, 10)
                SatValPicker.Image = "rbxassetid://4155801252" 
                SatValPicker.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                SatValPicker.ZIndex = 101
                Instance.new("UICorner", SatValPicker).CornerRadius = UDim.new(0, 4)
                local Cursor = Instance.new("Frame", SatValPicker)
                Cursor.Size = UDim2.new(0, 8, 0, 8)
                Cursor.AnchorPoint = Vector2.new(0.5, 0.5)
                Cursor.BackgroundColor3 = Color3.new(1, 1, 1)
                Cursor.Position = UDim2.new(s, 0, 1 - v, 0)
                Cursor.ZIndex = 102
                Instance.new("UICorner", Cursor).CornerRadius = UDim.new(1, 0)
                Instance.new("UIStroke", Cursor).Thickness = 1
                local HuePicker = Instance.new("TextButton", PickerContainer) 
                HuePicker.Size = UDim2.new(0, 20, 0, 100)
                HuePicker.Position = UDim2.new(0, 120, 0, 10)
                HuePicker.BackgroundColor3 = Color3.new(1, 1, 1)
                HuePicker.Text = ""
                HuePicker.AutoButtonColor = false
                HuePicker.ZIndex = 101
                Instance.new("UICorner", HuePicker).CornerRadius = UDim.new(0, 4)
                local HueGradient = Instance.new("UIGradient", HuePicker)
                HueGradient.Rotation = 90
                HueGradient.Color = ColorSequence.new{
                    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))
                }
                local HueCursor = Instance.new("Frame", HuePicker)
                HueCursor.Size = UDim2.new(1, 0, 0, 2)
                HueCursor.Position = UDim2.new(0, 0, h, 0)
                HueCursor.BackgroundColor3 = Color3.new(1, 1, 1)
                HueCursor.BorderSizePixel = 0
                HueCursor.ZIndex = 102
                Instance.new("UIStroke", HueCursor).Thickness = 1
                local function CreateInputPixels(Parent, LabelText, X, Y, Val, ZInd)
                    local PixelWrapper = Instance.new("Frame", Parent)
                    PixelWrapper.Size = UDim2.new(0, 50, 0, 25)
                    PixelWrapper.Position = UDim2.new(0, X, 0, Y)
                    PixelWrapper.BackgroundTransparency = 1
                    PixelWrapper.ZIndex = ZInd
                    local TextLbl = Instance.new("TextLabel", PixelWrapper)
                    TextLbl.Size = UDim2.new(0, 15, 1, 0)
                    TextLbl.BackgroundTransparency = 1
                    TextLbl.Text = LabelText
                    TextLbl.TextColor3 = CurrentTheme.Text
                    TextLbl.Font = Enum.Font.GothamBold
                    TextLbl.TextSize = 12
                    TextLbl.ZIndex = ZInd
                    local InputBox = Instance.new("TextBox", PixelWrapper)
                    InputBox.Size = UDim2.new(0, 30, 1, 0)
                    InputBox.Position = UDim2.new(0, 15, 0, 0)
                    InputBox.BackgroundColor3 = CurrentTheme.Background
                    InputBox.Text = tostring(Val)
                    InputBox.TextColor3 = CurrentTheme.Text
                    InputBox.Font = Enum.Font.GothamBold
                    InputBox.TextSize = 12
                    InputBox.ZIndex = ZInd
                    Instance.new("UICorner", InputBox).CornerRadius = UDim.new(0, 4)
                    return InputBox
                end
                local RBox = CreateInputPixels(PickerContainer, "R", 150, 10, math.floor(CurrentColor.R * 255), 101)
                local GBox = CreateInputPixels(PickerContainer, "G", 150, 45, math.floor(CurrentColor.G * 255), 101)
                local BBox = CreateInputPixels(PickerContainer, "B", 150, 80, math.floor(CurrentColor.B * 255), 101)
                
                local HexBox = Instance.new("TextBox", PickerContainer)
                HexBox.Size = UDim2.new(0, 60, 0, 25)
                HexBox.Position = UDim2.new(0, 210, 0, 10)
                HexBox.BackgroundColor3 = CurrentTheme.Background
                HexBox.Text = "#" .. ToHex(CurrentColor)
                HexBox.TextColor3 = CurrentTheme.Text
                HexBox.Font = Enum.Font.GothamBold
                HexBox.TextSize = 12
                HexBox.ZIndex = 101
                Instance.new("UICorner", HexBox).CornerRadius = UDim.new(0, 4)
                local function UpdateColor()
                    CurrentColor = Color3.fromHSV(h, s, v)
                    
                    ColorPreview.BackgroundColor3 = CurrentColor
                    SatValPicker.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    
                    RBox.Text = tostring(math.floor(CurrentColor.R * 255))
                    GBox.Text = tostring(math.floor(CurrentColor.G * 255))
                    BBox.Text = tostring(math.floor(CurrentColor.B * 255))
                    HexBox.Text = "#" .. ToHex(CurrentColor)
                    
                    if Callback and type(Callback) == "function" then
                        Callback(CurrentColor)
                    end
                end
                local draggingSV, draggingHue = false, false
                
                SatValPicker.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
                        draggingSV = true 
                    end
                end)
                
                HuePicker.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
                        draggingHue = true 
                    end
                end)
                
                Services.UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        draggingSV, draggingHue = false, false
                    end
                end)
                Services.UserInputService.InputChanged:Connect(function(input)
                    if not isOpened then return end
                    if input.UserInputType ~= Enum.UserInputType.MouseMovement 
                    and input.UserInputType ~= Enum.UserInputType.Touch then return end
                    
                    local MouseLoc = input.Position
                    if draggingSV then
                        local AbsPos = SatValPicker.AbsolutePosition
                        local AbsSize = SatValPicker.AbsoluteSize
                        local x = math.clamp((MouseLoc.X - AbsPos.X), 0, AbsSize.X) / AbsSize.X
                        local y = math.clamp((MouseLoc.Y - AbsPos.Y - 36), 0, AbsSize.Y) / AbsSize.Y
                        s = x
                        v = 1 - y
                        Cursor.Position = UDim2.new(s, 0, 1 - v, 0)
                        UpdateColor()
                    end
                    if draggingHue then
                        local AbsPos = HuePicker.AbsolutePosition
                        local AbsSize = HuePicker.AbsoluteSize
                        local y = math.clamp((MouseLoc.Y - AbsPos.Y - 36), 0, AbsSize.Y) / AbsSize.Y
                        h = 1 - y
                        HueCursor.Position = UDim2.new(0, 0, y, 0)
                        SatValPicker.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        UpdateColor()
                    end
                end)
                MainBtn.MouseButton1Click:Connect(function()
                    isOpened = not isOpened
                    if isOpened then
                        PickerContainer.Visible = true
                        Cursor.Position = UDim2.new(s, 0, 1 - v, 0)
                        HueCursor.Position = UDim2.new(0, 0, 1 - h, 0)
                        SatValPicker.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        
                        TweenService:Create(PickerContainer, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, -20, 0, 130)}):Play()
                        TweenService:Create(Wrapper, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 185)}):Play()
                    else
                        local tween = TweenService:Create(PickerContainer, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(1, -20, 0, 0)})
                        tween:Play()
                        TweenService:Create(Wrapper, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(1, 0, 0, 50)}):Play()
                        
                        tween.Completed:Connect(function()
                            if not isOpened then PickerContainer.Visible = false end
                        end)
                    end
                end)
                local function HandleRGBInput(box, component)
                    box.FocusLost:Connect(function()
                        local num = tonumber(box.Text)
                        if num then
                            num = math.clamp(num, 0, 255)
                            local r, g, b = CurrentColor.R * 255, CurrentColor.G * 255, CurrentColor.B * 255
                            if component == "R" then r = num
                            elseif component == "G" then g = num
                            elseif component == "B" then b = num end
                            
                            CurrentColor = Color3.fromRGB(r, g, b)
                            h, s, v = CurrentColor:ToHSV()
                            Cursor.Position = UDim2.new(s, 0, 1-v, 0)
                            HueCursor.Position = UDim2.new(0, 0, 1-h, 0)
                            UpdateColor()
                        else
                            UpdateColor()
                        end
                    end)
                end
                HandleRGBInput(RBox, "R")
                HandleRGBInput(GBox, "G")
                HandleRGBInput(BBox, "B")
                
                HexBox.FocusLost:Connect(function()
                    local hex = HexBox.Text:gsub("#", "")
                    local success, newColor = pcall(function() return Color3.fromHex(hex) end)
                    if success then
                        CurrentColor = newColor
                        h, s, v = CurrentColor:ToHSV()
                        Cursor.Position = UDim2.new(s, 0, 1-v, 0)
                        HueCursor.Position = UDim2.new(0, 0, 1-h, 0)
                        UpdateColor()
                    else
                        UpdateColor()
                    end
                end)
                Library.Items[Text] = {
                    Set = function(Value)
                        CurrentColor = Value
                        h, s, v = CurrentColor:ToHSV()
                        Cursor.Position = UDim2.new(s, 0, 1 - v, 0)
                        HueCursor.Position = UDim2.new(0, 0, 1 - h, 0)
                        UpdateColor()
                    end
                }
                Library.Flags[Text] = Default
                return Library.Items[Text]
            end
            
            function Interface:AddCustom(InstanceObject)
                InstanceObject.Parent = Container
                InstanceObject.Size = UDim2.new(1, 0, 0, InstanceObject.Size.Y.Offset) 
            end
        end
        SetupElements(Page, TabAPI)
        
        function TabAPI:CreateSection(Title)
            local Wrapper = Instance.new("Frame", Page)
            Wrapper.Name = "Section_" .. Title
            Wrapper.Size = IsMobile and UDim2.new(0.95, -20, 0, 35) or UDim2.new(0.95, -10, 0, 42)
            Wrapper.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            Wrapper.BackgroundTransparency = 0.98
            Wrapper.ClipsDescendants = true 
            Instance.new("UICorner", Wrapper).CornerRadius = UDim.new(0, 8)
            local Stroke = Instance.new("UIStroke", Wrapper)
            Stroke.Color = Color3.fromRGB(80, 80, 80)
            Stroke.Thickness = 1
            Stroke.Transparency = 0.5
            local HeaderBtn = Instance.new("TextButton", Wrapper)
            HeaderBtn.Size = IsMobile and UDim2.new(1, 0, 0, 32) or UDim2.new(1, 0, 0, 38)
            HeaderBtn.Position = UDim2.new(0, 0, 0, 2)
            HeaderBtn.BackgroundColor3 = CurrentTheme.ElementBG
            HeaderBtn.BackgroundTransparency = 0.85
            HeaderBtn.AutoButtonColor = false
            HeaderBtn.Text = ""
            HeaderBtn.ZIndex = 5
            Instance.new("UICorner", HeaderBtn).CornerRadius = UDim.new(0, 8)
            local HeadStroke = Instance.new("UIStroke", HeaderBtn)
            HeadStroke.Color = Color3.fromRGB(60, 65, 80)
            HeadStroke.Thickness = 1
            HeadStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            local GlowBar = Instance.new("Frame", HeaderBtn)
            GlowBar.Size = UDim2.new(0, 4, 0.6, 0)
            GlowBar.Position = UDim2.new(0, 0, 0.2, 0)
            GlowBar.BackgroundColor3 = CurrentTheme.Accent
            GlowBar.BorderSizePixel = 0
            GlowBar.ZIndex = 6
            GlowBar.BackgroundTransparency = 1 
            Instance.new("UICorner", GlowBar).CornerRadius = UDim.new(0, 4)
            local TitleLbl = Instance.new("TextLabel", HeaderBtn)
            TitleLbl.Text = Title
            TitleLbl.Size = UDim2.new(0.7, 0, 1, 0)
            TitleLbl.Position = UDim2.new(0, 18, 0, 0)
            TitleLbl.BackgroundTransparency = 1
            TitleLbl.TextColor3 = Color3.fromRGB(240, 240, 240)
            TitleLbl.Font = Enum.Font.GothamBlack
            TitleLbl.TextSize = IsMobile and 12 or 14
            TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
            TitleLbl.ZIndex = 10 
            local Arrow = Instance.new("TextLabel", HeaderBtn)
            Arrow.Text = ">"
            Arrow.AnchorPoint = Vector2.new(0.5, 0.5)
            Arrow.Rotation = 90
            Arrow.Size = UDim2.new(0, 20, 0, 20)
            Arrow.Position = UDim2.new(1, -20, 0.5, 0)
            Arrow.BackgroundTransparency = 1
            Arrow.TextColor3 = Color3.fromRGB(180, 180, 180)
            Arrow.Font = Enum.Font.GothamBold
            Arrow.TextSize = 16
            Arrow.ZIndex = 2
            local Divider = Instance.new("Frame", Wrapper)
            Divider.Name = "DividerLine"
            Divider.Size = UDim2.new(1, 0, 0, 1) 
            Divider.Position = UDim2.new(0, 0, 0, 40)
            Divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Divider.BorderSizePixel = 0
            Divider.BackgroundTransparency = 1 
            Divider.ZIndex = 4
            local DivGrad = Instance.new("UIGradient", Divider)
            DivGrad.Color = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 40, 50)),
                ColorSequenceKeypoint.new(0.5, CurrentTheme.Accent),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 40, 50)) 
            }
            local Container = Instance.new("Frame", Wrapper)
            Container.Name = "Content"
            Container.Size = UDim2.new(1, 0, 0, 0)
            Container.AutomaticSize = Enum.AutomaticSize.Y 
            Container.Position = UDim2.new(0, 0, 0, 50)
            Container.BackgroundTransparency = 1
            local ContPad = Instance.new("UIPadding", Container)
            ContPad.PaddingLeft = UDim.new(0, 10)
            ContPad.PaddingRight = UDim.new(0, 10)
            ContPad.PaddingBottom = UDim.new(0, 15)
            local ListLayout = Instance.new("UIListLayout", Container)
            ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            ListLayout.Padding = UDim.new(0, 8)
            local isOpen = false
            local TweenService = game:GetService("TweenService")
            local TI = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            HeaderBtn.MouseButton1Click:Connect(function()
                isOpen = not isOpen
                if isOpen then
                    local contentHeight = ListLayout.AbsoluteContentSize.Y
                    local headerHeight = HeaderBtn.AbsoluteSize.Y
                    local xOffset = IsMobile and -20 or -10
                    TweenService:Create(Wrapper, TI, {Size = UDim2.new(0.95, xOffset, 0, contentHeight + headerHeight + 25), BackgroundTransparency = 0.9}):Play()
                    Arrow.ZIndex = 2
                    TweenService:Create(Arrow, TI, {Rotation = 270, TextColor3 = CurrentTheme.Accent}):Play()
                    TweenService:Create(HeadStroke, TI, {Color = CurrentTheme.Accent, Transparency = 0.1}):Play()
                    TweenService:Create(GlowBar, TI, {BackgroundTransparency = 0}):Play()
                    TweenService:Create(TitleLbl, TI, {TextColor3 = CurrentTheme.Text}):Play()
                    TweenService:Create(Divider, TI, {BackgroundTransparency = 0}):Play()
                else
                    local xOffset = IsMobile and -20 or -10
                    local baseHeight = IsMobile and 35 or 42
                    TweenService:Create(Wrapper, TI, {Size = UDim2.new(0.95, xOffset, 0, baseHeight), BackgroundTransparency = 1}):Play()
                    Arrow.ZIndex = 2
                    TweenService:Create(Arrow, TI, {Rotation = 90, TextColor3 = Color3.fromRGB(180, 180, 180)}):Play()
                    TweenService:Create(HeadStroke, TI, {Color = Color3.fromRGB(60, 65, 80), Transparency = 0}):Play()
                    TweenService:Create(GlowBar, TI, {BackgroundTransparency = 1}):Play()
                    TweenService:Create(TitleLbl, TI, {TextColor3 = Color3.fromRGB(240, 240, 240)}):Play()
                    TweenService:Create(Divider, TI, {BackgroundTransparency = 1}):Play()
                end
            end)
            ListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                if isOpen then
                    local contentHeight = ListLayout.AbsoluteContentSize.Y
                    local headerHeight = HeaderBtn.AbsoluteSize.Y
                    local xOffset = IsMobile and -20 or -10
                    TweenService:Create(Wrapper, TI, {Size = UDim2.new(0.95, xOffset, 0, contentHeight + headerHeight + 25)}):Play()
                end
            end)
            
            local SectionAPI = {}
            SetupElements(Container, SectionAPI)
            return SectionAPI
        end
        
        return TabAPI
    end
    
    local function ShowBottomToast()
        local ToastGUI = Instance.new("ScreenGui", Services.CoreGui)
        ToastGUI.Name = "NotifyClosed"
        ToastGUI.IgnoreGuiInset = true
        
        local Label = Instance.new("TextLabel", ToastGUI)
        Label.Size = UDim2.new(0, 200, 0, 40)
        Label.Position = UDim2.new(0.5, -100, 0.9, 0)
        Label.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        Label.TextColor3 = Color3.fromRGB(255, 255, 255)
        Label.Text = "Press 'K' to Open Panel"
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 14
        Label.BackgroundTransparency = 1 
        Label.TextTransparency = 1
        
        Instance.new("UICorner", Label).CornerRadius = UDim.new(0, 8)
        local TS = game:GetService("TweenService")
        TS:Create(Label, TweenInfo.new(0.5), {BackgroundTransparency = 0.3, TextTransparency = 0, Position = UDim2.new(0.5, -100, 0.85, 0)}):Play()
        task.delay(3, function()
            if Label and Label.Parent then
                local out = TS:Create(Label, TweenInfo.new(0.5), {BackgroundTransparency = 1, TextTransparency = 1, Position = UDim2.new(0.5, -100, 0.9, 0)})
                out:Play()
                out.Completed:Connect(function()
                    if ToastGUI then ToastGUI:Destroy() end
                end)
            end
        end)
    end
    
    local function ToggleMenu()
        if MainFrame.Visible then
            MainFrame.Visible = false
            MainFrame.Size = UIScale.BaseSize
            MainFrame.BackgroundTransparency = 0.3
            ShowBottomToast()
        else
            MainFrame.Size = UIScale.BaseSize
            MainFrame.BackgroundTransparency = 0.3
            MainFrame.Visible = true
        end
    end
    
    if ToggleButton then
        ToggleButton.MouseButton1Click:Connect(ToggleMenu)
    end
    
    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end 
        if input.KeyCode == Enum.KeyCode.K or input.KeyCode == Enum.KeyCode.RightControl then
            ToggleMenu()
        end
    end)
    
    WindowAPI.Notify = ShowToast
    Library.NotifyFunc = ShowToast
    task.spawn(function()
        task.wait(0.1)
        local DashTab = WindowAPI:CreateTab("Dashboard", "rbxassetid://10723407389")
        local DashGrid = Instance.new("Frame")
        DashGrid.Size = UDim2.new(1, 0, 0, 128)
        DashGrid.BackgroundTransparency = 1
        local DG = Instance.new("UIGridLayout", DashGrid)
        DG.CellSize = UDim2.new(0.48, 0, 0, 56)
        DG.CellPadding = UDim2.new(0.04, 0, 0, 10)
        DG.SortOrder = Enum.SortOrder.LayoutOrder

        local function MakeDashCard(title, initVal)
            local Card = Instance.new("Frame", DashGrid)
            Card.BackgroundColor3 = CurrentTheme.ElementBG
            Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
            local St = Instance.new("UIStroke", Card)
            St.Color = CurrentTheme.Stroke
            St.Thickness = 1
            local TL = Instance.new("TextLabel", Card)
            TL.Size = UDim2.new(1, -20, 0, 18)
            TL.Position = UDim2.new(0, 12, 0, 8)
            TL.BackgroundTransparency = 1
            TL.Text = title
            TL.TextColor3 = CurrentTheme.TextDim
            TL.Font = Enum.Font.GothamBold
            TL.TextSize = 10
            TL.TextXAlignment = Enum.TextXAlignment.Left
            local VL = Instance.new("TextLabel", Card)
            VL.Size = UDim2.new(1, -20, 0, 22)
            VL.Position = UDim2.new(0, 12, 0, 26)
            VL.BackgroundTransparency = 1
            VL.Text = initVal
            VL.TextColor3 = CurrentTheme.Accent
            VL.Font = Enum.Font.GothamBlack
            VL.TextSize = 14
            VL.TextXAlignment = Enum.TextXAlignment.Left
            VL.TextTruncate = Enum.TextTruncate.AtEnd
            return VL
        end

        local CardUser = MakeDashCard("USER", censoredName)
        local CardPlace = MakeDashCard("PLACE ID", tostring(game.PlaceId))
        local CardFPS = MakeDashCard("FPS", "0")
        local CardPing = MakeDashCard("PING", "0 ms")
        DashTab:AddCustom(DashGrid)

        task.spawn(function()
            local frames = 0
            local lastTime = os.clock()
            RunService.RenderStepped:Connect(function()
                frames = frames + 1
                local now = os.clock()
                if now - lastTime >= 1 then
                    CardFPS.Text = tostring(frames) .. " FPS"
                    frames = 0
                    lastTime = now
                    local ok, ping = pcall(function()
                        return math.floor(Services.Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
                    end)
                    if ok and ping then CardPing.Text = tostring(ping) .. " ms" end
                end
            end)
        end)

        if Library.ConfigSystem then
            local ConfigFolder = Library.ConfigFolder
            if not isfolder(ConfigFolder) then makefolder(ConfigFolder) end
            local SettingsTab = WindowAPI:CreateTab("Settings", "rbxassetid://10734950309") 
            local CurrentConfigName = "-"
            local SelectedConfig = ""
            local InputConfigName = ""
            local function GetConfigs()
                local cfgList = {}
                local seen = {}
                if isfolder(ConfigFolder) and listfiles then
                    local ok, files = pcall(listfiles, ConfigFolder)
                    if ok and files then
                        for _, file in pairs(files) do
                            local fname = tostring(file):match("([^\\/]+)$") or ""
                            if fname:sub(-5) == ".json" and not fname:match("_p%d+%.json$") and not fname:match("^_AutoLoad") then
                                local base = fname:gsub("%.json$", "")
                                if not seen[base] then
                                    seen[base] = true
                                    table.insert(cfgList, base)
                                end
                            end
                        end
                    end
                end
                return cfgList
            end
            local StatusPanel = Instance.new("Frame")
            StatusPanel.Name = "ConfigStatusPanel"
            StatusPanel.Size = UDim2.new(1, 0, 0, 138)
            StatusPanel.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
            StatusPanel.BorderSizePixel = 0
            StatusPanel.LayoutOrder = -1
            Instance.new("UICorner", StatusPanel).CornerRadius = UDim.new(0, 8)
            local StatusStroke = Instance.new("UIStroke", StatusPanel)
            StatusStroke.Color = Color3.fromRGB(38, 38, 38)
            StatusStroke.Thickness = 1
            StatusStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            local StatusHeader = Instance.new("Frame", StatusPanel)
            StatusHeader.Size = UDim2.new(1, 0, 0, 30)
            StatusHeader.BackgroundTransparency = 1
            local StatusDot = Instance.new("Frame", StatusHeader)
            StatusDot.Name = "StatusDot"
            StatusDot.Size = UDim2.new(0, 8, 0, 8)
            StatusDot.Position = UDim2.new(0, 12, 0.5, -4)
            StatusDot.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
            StatusDot.BorderSizePixel = 0
            Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)
            local StatusTitle = Instance.new("TextLabel", StatusHeader)
            StatusTitle.Size = UDim2.new(1, -30, 1, 0)
            StatusTitle.Position = UDim2.new(0, 28, 0, 0)
            StatusTitle.BackgroundTransparency = 1
            StatusTitle.Text = "CONFIG STATUS"
            StatusTitle.TextColor3 = Color3.fromRGB(237, 237, 237)
            StatusTitle.Font = Enum.Font.GothamBold
            StatusTitle.TextSize = 12
            StatusTitle.TextXAlignment = Enum.TextXAlignment.Left
            local StatusDivider = Instance.new("Frame", StatusPanel)
            StatusDivider.Size = UDim2.new(1, -24, 0, 1)
            StatusDivider.Position = UDim2.new(0, 12, 0, 29)
            StatusDivider.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
            StatusDivider.BorderSizePixel = 0
            local function MakeStatusRow(yPos, label)
                local Row = Instance.new("Frame", StatusPanel)
                Row.Size = UDim2.new(1, -24, 0, 18)
                Row.Position = UDim2.new(0, 12, 0, yPos)
                Row.BackgroundTransparency = 1
                local Lbl = Instance.new("TextLabel", Row)
                Lbl.Size = UDim2.new(0, 78, 1, 0)
                Lbl.BackgroundTransparency = 1
                Lbl.Text = label
                Lbl.TextColor3 = Color3.fromRGB(136, 136, 136)
                Lbl.Font = Enum.Font.Code
                Lbl.TextSize = 11
                Lbl.TextXAlignment = Enum.TextXAlignment.Left
                local Val = Instance.new("TextLabel", Row)
                Val.Size = UDim2.new(1, -83, 1, 0)
                Val.Position = UDim2.new(0, 78, 0, 0)
                Val.BackgroundTransparency = 1
                Val.Text = "-"
                Val.TextColor3 = Color3.fromRGB(237, 237, 237)
                Val.Font = Enum.Font.Code
                Val.TextSize = 11
                Val.TextXAlignment = Enum.TextXAlignment.Left
                Val.TextTruncate = Enum.TextTruncate.AtEnd
                return Val
            end
            local StatusPlaceVal = MakeStatusRow(35, "PLACE")
            local StatusCurrentVal = MakeStatusRow(53, "CURRENT")
            local StatusAutoLoadVal = MakeStatusRow(71, "AUTO-G")
            local StatusPlaceAutoVal = MakeStatusRow(89, "AUTO-P")
            local StatusPlacesCountVal = MakeStatusRow(107, "PLACES")
            local function UpdateStatus()
                local globalName = "-"
                local placeName = "-"
                local globalPath = ConfigFolder .. "/_AutoLoadTarget.txt"
                if isfile(globalPath) then
                    local content = readfile(globalPath)
                    if content and content ~= "" then globalName = content end
                end
                local placeAutoPath = ConfigFolder .. "/_AutoLoadTarget_p" .. game.PlaceId .. ".txt"
                if isfile(placeAutoPath) then
                    local content = readfile(placeAutoPath)
                    if content and content ~= "" then placeName = content end
                end
                StatusPlaceVal.Text = tostring(game.PlaceId)
                StatusCurrentVal.Text = CurrentConfigName
                StatusAutoLoadVal.Text = globalName
                StatusPlaceAutoVal.Text = placeName
                if globalName ~= "-" then
                    StatusAutoLoadVal.TextColor3 = Color3.fromRGB(237, 237, 237)
                else
                    StatusAutoLoadVal.TextColor3 = Color3.fromRGB(100, 100, 100)
                end
                if placeName ~= "-" then
                    StatusPlaceAutoVal.TextColor3 = Color3.fromRGB(237, 237, 237)
                else
                    StatusPlaceAutoVal.TextColor3 = Color3.fromRGB(100, 100, 100)
                end
                local placeCount = 0
                if listfiles then
                    local ok, files = pcall(listfiles, ConfigFolder)
                    if ok and files then
                        for _, f in pairs(files) do
                            if tostring(f):match("_AutoLoadTarget_p%d+%.txt$") then
                                placeCount = placeCount + 1
                            end
                        end
                    end
                end
                StatusPlacesCountVal.Text = tostring(placeCount) .. " place" .. (placeCount == 1 and "" or "s") .. " linked"
                if placeCount > 0 then
                    StatusPlacesCountVal.TextColor3 = Color3.fromRGB(237, 237, 237)
                else
                    StatusPlacesCountVal.TextColor3 = Color3.fromRGB(100, 100, 100)
                end
                if globalName == "-" and placeName == "-" then
                    StatusDot.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
                elseif placeName ~= "-" then
                    StatusDot.BackgroundColor3 = Color3.fromRGB(0, 200, 120)
                else
                    StatusDot.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
                end
            end
            SettingsTab:AddCustom(StatusPanel)
            SettingsTab:CreateInput("Config Name", "Config name...", function(val)
                InputConfigName = val
            end, true)
            local ConfigDropdown 
            ConfigDropdown = SettingsTab:CreateDropdown("Select Config", GetConfigs(), "Select...", function(val)
                SelectedConfig = val
                InputConfigName = val
            end)
            local ButtonGrid = Instance.new("Frame")
            ButtonGrid.Name = "GridHolder"
            ButtonGrid.Size = UDim2.new(0.95, 0, 0, 178)
            ButtonGrid.BackgroundTransparency = 1
            
            local Grid = Instance.new("UIGridLayout", ButtonGrid)
            Grid.CellSize = UDim2.new(0.48, 0, 0, 35)
            Grid.CellPadding = UDim2.new(0.04, 0, 0, 8)
            Grid.FillDirection = Enum.FillDirection.Horizontal
            
            local function CreateGridBtn(Text, Color, Callback)
                local Btn = Instance.new("TextButton", ButtonGrid)
                Btn.BackgroundColor3 = CurrentTheme.ElementBG
                Btn.Text = Text
                Btn.TextColor3 = CurrentTheme.Text
                Btn.Font = Enum.Font.GothamBold
                Btn.TextSize = 12
                Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
                
                local Stroke = Instance.new("UIStroke", Btn)
                Stroke.Color = Color or CurrentTheme.Stroke
                Stroke.Thickness = 1.2
                Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                
                Btn.MouseEnter:Connect(function()
                    game:GetService("TweenService"):Create(Stroke, TweenInfo.new(0.2), {Color = CurrentTheme.Accent}):Play()
                end)
                Btn.MouseLeave:Connect(function()
                    game:GetService("TweenService"):Create(Stroke, TweenInfo.new(0.2), {Color = Color or CurrentTheme.Stroke}):Play()
                end)
                
                Btn.MouseButton1Click:Connect(Callback)
            end
            local function ResolveName()
                local finalName = (InputConfigName ~= "" and InputConfigName) or SelectedConfig
                if finalName == "" or finalName == "Select..." or finalName == nil then
                    return nil
                end
                return finalName
            end
            CreateGridBtn("💾 Save Place", nil, function()
                local finalName = ResolveName()
                if not finalName then
                    Library.NotifyFunc("Error: Invalid Config Name")
                    return
                end
                Library:SaveConfig(finalName, true)
                CurrentConfigName = finalName
                UpdateStatus()
                ConfigDropdown:Refresh(GetConfigs())
                Library.NotifyFunc("Place Saved & Linked: " .. finalName)
            end)
            CreateGridBtn("🌐 Save Global", nil, function()
                local finalName = ResolveName()
                if not finalName then
                    Library.NotifyFunc("Error: Invalid Config Name")
                    return
                end
                Library:SaveConfig(finalName, false)
                CurrentConfigName = finalName
                UpdateStatus()
                ConfigDropdown:Refresh(GetConfigs())
                Library.NotifyFunc("Global Saved: " .. finalName)
            end)
            CreateGridBtn("Load Config", nil, function()
                if SelectedConfig == "" or SelectedConfig == "Select..." then return end
                Library:LoadConfig(SelectedConfig)
                CurrentConfigName = SelectedConfig
                UpdateStatus()
                Library.NotifyFunc("Loaded: " .. SelectedConfig)
            end)
            CreateGridBtn("Delete Config", Color3.fromRGB(200, 50, 50), function()
                if SelectedConfig == "" or SelectedConfig == "Select..." then return end
                local globalPath = ConfigFolder .. "/" .. SelectedConfig .. ".json"
                local placePath = ConfigFolder .. "/" .. SelectedConfig .. "_p" .. game.PlaceId .. ".json"
                local deleted = false
                if isfile(globalPath) then delfile(globalPath); deleted = true end
                if isfile(placePath) then delfile(placePath); deleted = true end
                local placeAutoPath = ConfigFolder .. "/_AutoLoadTarget_p" .. game.PlaceId .. ".txt"
                if isfile(placeAutoPath) then
                    local linked = readfile(placeAutoPath)
                    if linked == SelectedConfig then delfile(placeAutoPath) end
                end
                if deleted then
                    ConfigDropdown:Refresh(GetConfigs())
                    Library.NotifyFunc("Deleted: " .. SelectedConfig)
                    SelectedConfig = ""
                    UpdateStatus()
                end
            end)
            CreateGridBtn("Refresh List", nil, function()
                ConfigDropdown:Refresh(GetConfigs())
                Library.NotifyFunc("Config list refreshed")
            end)
            CreateGridBtn("⭐ Auto (Global)", CurrentTheme.Accent, function()
                local finalName = ResolveName()
                if not finalName then 
                    Library.NotifyFunc("Select or type a config first!")
                    return 
                end
                writefile(ConfigFolder .. "/_AutoLoadTarget.txt", finalName)
                UpdateStatus()
                Library.NotifyFunc("Auto-Load Global: " .. finalName)
            end)
            CreateGridBtn("⛔ Clear Auto-G", Color3.fromRGB(200, 150, 50), function()
                local p = ConfigFolder .. "/_AutoLoadTarget.txt"
                if isfile(p) then
                    delfile(p)
                    UpdateStatus()
                    Library.NotifyFunc("Global Auto-Load cleared")
                else
                    Library.NotifyFunc("No Global Auto-Load active")
                end
            end)
            CreateGridBtn("⛔ Clear Auto-P", Color3.fromRGB(200, 150, 50), function()
                local p = ConfigFolder .. "/_AutoLoadTarget_p" .. game.PlaceId .. ".txt"
                if isfile(p) then
                    delfile(p)
                    UpdateStatus()
                    Library.NotifyFunc("Place Auto-Load cleared")
                else
                    Library.NotifyFunc("No Place Auto-Load active")
                end
            end)
            SettingsTab:AddCustom(ButtonGrid)
            UpdateStatus()
            task.spawn(function()
                task.wait(1)
                local placeAutoPath = ConfigFolder .. "/_AutoLoadTarget_p" .. game.PlaceId .. ".txt"
                local globalAutoPath = ConfigFolder .. "/_AutoLoadTarget.txt"
                local loaded = false
                if isfile(placeAutoPath) then
                    local target = readfile(placeAutoPath)
                    if target and target ~= "" then
                        Library:LoadConfig(target)
                        CurrentConfigName = target
                        UpdateStatus()
                        Library.NotifyFunc("Auto-Loaded [Place]: " .. target)
                        loaded = true
                    end
                end
                if not loaded and isfile(globalAutoPath) then
                    local target = readfile(globalAutoPath)
                    if target and target ~= "" then
                        Library:LoadConfig(target)
                        CurrentConfigName = target
                        UpdateStatus()
                        Library.NotifyFunc("Auto-Loaded [Global]: " .. target)
                    end
                end
            end)
        end
        task.wait(0.3)
        InSystemMode = false
        ApplyTabGroupVisibility()
        if getgenv().StopLogoLoader then getgenv().StopLogoLoader() end
    end)
    return WindowAPI
end
function Library:SaveConfig(ConfigName, IsPlace)
    if not Library.ConfigSystem then return end
    
    local FolderPath = Library.ConfigFolder
    if not isfolder(FolderPath) then 
        makefolder(FolderPath) 
    end
    
    local Success, JSONData = pcall(function()
        return HttpService:JSONEncode(Library.Flags)
    end)
    if Success then
        if IsPlace then
            writefile(FolderPath .. "/" .. ConfigName .. "_p" .. game.PlaceId .. ".json", JSONData)
            writefile(FolderPath .. "/_AutoLoadTarget_p" .. game.PlaceId .. ".txt", ConfigName)
        else
            writefile(FolderPath .. "/" .. ConfigName .. ".json", JSONData)
        end
    end
end
function Library:LoadConfig(ConfigName)
    if not Library.ConfigSystem then return end
    local PlacePath = Library.ConfigFolder .. "/" .. ConfigName .. "_p" .. game.PlaceId .. ".json"
    local GlobalPath = Library.ConfigFolder .. "/" .. ConfigName .. ".json"
    local FilePath = isfile(PlacePath) and PlacePath or GlobalPath
    if isfile(FilePath) then
        local Success, Decoded = pcall(function() 
            return HttpService:JSONDecode(readfile(FilePath)) 
        end)
        
        if Success then
            for Flag, Value in pairs(Decoded) do
                Library.IsLoadingConfig = true
                Library.Flags[Flag] = Value
                if Library.Items[Flag] then
                    pcall(function()
                        Library.Items[Flag].Set(Value)
                    end)
                end
            end
            Library.IsLoadingConfig = false
        end
    end
end
return Library
