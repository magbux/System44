local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local Library = {}
local System44 = {}

function Library:Validate(defaults, options)
    for i, v in pairs(defaults) do
        if options[i] == nil then
            options[i] = v
        end
    end
    return options
end

function Library:Tween(object, goal, callback)
    local tween = TweenService:Create(object, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), goal)
    tween.Completed:Connect(callback or function() end)
    tween:Play()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "System44_UI"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

local NotificationHolder = Instance.new("Frame")
NotificationHolder.Name = "Notifications"
NotificationHolder.Parent = ScreenGui
NotificationHolder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
NotificationHolder.BackgroundTransparency = 1.000
NotificationHolder.Position = UDim2.new(1, -320, 1, -20)
NotificationHolder.AnchorPoint = Vector2.new(1, 1)
NotificationHolder.Size = UDim2.new(0, 300, 1, 0)

local UIListLayout_Notif = Instance.new("UIListLayout")
UIListLayout_Notif.Parent = NotificationHolder
UIListLayout_Notif.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout_Notif.VerticalAlignment = Enum.VerticalAlignment.Bottom
UIListLayout_Notif.Padding = UDim.new(0, 5)

function System44:Notification(title, text)
    local NotifFrame = Instance.new("Frame")
    local TitleLabel = Instance.new("TextLabel")
    local DescLabel = Instance.new("TextLabel")
    local Bar = Instance.new("Frame")
    local UICorner = Instance.new("UICorner")

    NotifFrame.Name = "Notification"
    NotifFrame.Parent = NotificationHolder
    NotifFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    NotifFrame.BorderSizePixel = 0
    NotifFrame.Size = UDim2.new(1, 0, 0, 0) 
    NotifFrame.ClipsDescendants = true

    UICorner.Parent = NotifFrame
    UICorner.CornerRadius = UDim.new(0, 6)

    TitleLabel.Name = "Title"
    TitleLabel.Parent = NotifFrame
    TitleLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.BackgroundTransparency = 1.000
    TitleLabel.Position = UDim2.new(0, 10, 0, 5)
    TitleLabel.Size = UDim2.new(0, 200, 0, 20)
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.TextSize = 14.000
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

    DescLabel.Name = "Desc"
    DescLabel.Parent = NotifFrame
    DescLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    DescLabel.BackgroundTransparency = 1.000
    DescLabel.Position = UDim2.new(0, 10, 0, 25)
    DescLabel.Size = UDim2.new(1, -20, 0, 40)
    DescLabel.Font = Enum.Font.Gotham
    DescLabel.Text = text
    DescLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    DescLabel.TextSize = 13.000
    DescLabel.TextWrapped = true
    DescLabel.TextXAlignment = Enum.TextXAlignment.Left
    DescLabel.TextYAlignment = Enum.TextYAlignment.Top

    Bar.Name = "Bar"
    Bar.Parent = NotifFrame
    Bar.BackgroundColor3 = Color3.fromRGB(120, 50, 255)
    Bar.BorderSizePixel = 0
    Bar.Position = UDim2.new(0, 0, 1, -2)
    Bar.Size = UDim2.new(0, 0, 0, 2)

    Library:Tween(NotifFrame, {Size = UDim2.new(1, 0, 0, 70)})
    Library:Tween(Bar, {Size = UDim2.new(1, 0, 0, 2)})

    task.delay(4, function()
        Library:Tween(NotifFrame, {Size = UDim2.new(1, 0, 0, 0)}, function()
            NotifFrame:Destroy()
        end)
    end)
end

function System44:Window(title)
    local Window = {}
    local dragging, dragInput, dragStart, startPos
    
    local MainFrame = Instance.new("Frame")
    local Sidebar = Instance.new("Frame")
    local Content = Instance.new("Frame")
    local UserProfile = Instance.new("Frame")
    local UserImage = Instance.new("ImageLabel")
    local UserName = Instance.new("TextLabel")
    local UserRank = Instance.new("TextLabel")
    local TabContainer = Instance.new("Frame")
    local UIListLayout_Tabs = Instance.new("UIListLayout")
    local UICorner_Main = Instance.new("UICorner")
    local Shadow = Instance.new("ImageLabel")
    
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
    MainFrame.Size = UDim2.new(0, 600, 0, 400)
    MainFrame.ClipsDescendants = false

    UICorner_Main.CornerRadius = UDim.new(0, 8)
    UICorner_Main.Parent = MainFrame

    Shadow.Name = "Shadow"
    Shadow.Parent = MainFrame
    Shadow.BackgroundTransparency = 1
    Shadow.Position = UDim2.new(0, -15, 0, -15)
    Shadow.Size = UDim2.new(1, 30, 1, 30)
    Shadow.Image = "rbxassetid://6015897843"
    Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    Shadow.ImageTransparency = 0.5
    Shadow.ScaleType = Enum.ScaleType.Slice
    Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
    Shadow.ZIndex = 0

    local function update(input)
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
    MainFrame.InputBegan:Connect(function(input)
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
    MainFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            update(input)
        end
    end)

    Sidebar.Name = "Sidebar"
    Sidebar.Parent = MainFrame
    Sidebar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Sidebar.Size = UDim2.new(0, 180, 1, 0)
    
    local UICorner_Side = Instance.new("UICorner")
    UICorner_Side.CornerRadius = UDim.new(0, 8)
    UICorner_Side.Parent = Sidebar
    
    local FixSide = Instance.new("Frame")
    FixSide.Parent = Sidebar
    FixSide.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    FixSide.BorderSizePixel = 0
    FixSide.Position = UDim2.new(1, -5, 0, 0)
    FixSide.Size = UDim2.new(0, 5, 1, 0)

    UserProfile.Name = "UserProfile"
    UserProfile.Parent = Sidebar
    UserProfile.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    UserProfile.BackgroundTransparency = 1
    UserProfile.Size = UDim2.new(1, 0, 0, 80)

    UserImage.Name = "Avatar"
    UserImage.Parent = UserProfile
    UserImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    UserImage.BackgroundTransparency = 1.000
    UserImage.Position = UDim2.new(0, 15, 0, 15)
    UserImage.Size = UDim2.new(0, 50, 0, 50)
    UserImage.Image = Players:GetUserThumbnailAsync(Players.LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
    
    local UserImageCorner = Instance.new("UICorner")
    UserImageCorner.CornerRadius = UDim.new(1, 0)
    UserImageCorner.Parent = UserImage

    UserName.Name = "Username"
    UserName.Parent = UserProfile
    UserName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    UserName.BackgroundTransparency = 1.000
    UserName.Position = UDim2.new(0, 75, 0, 20)
    UserName.Size = UDim2.new(0, 100, 0, 20)
    UserName.Font = Enum.Font.GothamBold
    UserName.Text = Players.LocalPlayer.DisplayName
    UserName.TextColor3 = Color3.fromRGB(255, 255, 255)
    UserName.TextSize = 14.000
    UserName.TextXAlignment = Enum.TextXAlignment.Left

    UserRank.Name = "Rank"
    UserRank.Parent = UserProfile
    UserRank.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    UserRank.BackgroundTransparency = 1.000
    UserRank.Position = UDim2.new(0, 75, 0, 40)
    UserRank.Size = UDim2.new(0, 100, 0, 15)
    UserRank.Font = Enum.Font.Gotham
    UserRank.Text = title
    UserRank.TextColor3 = Color3.fromRGB(120, 50, 255)
    UserRank.TextSize = 11.000
    UserRank.TextXAlignment = Enum.TextXAlignment.Left

    TabContainer.Name = "TabContainer"
    TabContainer.Parent = Sidebar
    TabContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TabContainer.BackgroundTransparency = 1.000
    TabContainer.Position = UDim2.new(0, 0, 0, 90)
    TabContainer.Size = UDim2.new(1, 0, 1, -90)

    UIListLayout_Tabs.Parent = TabContainer
    UIListLayout_Tabs.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout_Tabs.Padding = UDim.new(0, 5)

    Content.Name = "Content"
    Content.Parent = MainFrame
    Content.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Content.BackgroundTransparency = 1.000
    Content.Position = UDim2.new(0, 190, 0, 10)
    Content.Size = UDim2.new(0, 400, 1, -20)

    local tabs = {}
    local firstTab = true

    function Window:Tab(name, icon)
        local TabButton = Instance.new("TextButton")
        local TabCorner = Instance.new("UICorner")
        local TabPadding = Instance.new("UIPadding")
        local TabPage = Instance.new("ScrollingFrame")
        local TabList = Instance.new("UIListLayout")

        TabButton.Name = name
        TabButton.Parent = TabContainer
        TabButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        TabButton.Size = UDim2.new(0, 160, 0, 35)
        TabButton.AutoButtonColor = false
        TabButton.Font = Enum.Font.GothamBold
        TabButton.Text = name
        TabButton.TextColor3 = Color3.fromRGB(150, 150, 150)
        TabButton.TextSize = 13.000
        TabButton.TextXAlignment = Enum.TextXAlignment.Left

        TabCorner.CornerRadius = UDim.new(0, 6)
        TabCorner.Parent = TabButton
        
        TabPadding.Parent = TabButton
        TabPadding.PaddingLeft = UDim.new(0, 15)

        TabPage.Name = name .. "_Page"
        TabPage.Parent = Content
        TabPage.Active = true
        TabPage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TabPage.BackgroundTransparency = 1.000
        TabPage.BorderSizePixel = 0
        TabPage.Size = UDim2.new(1, 0, 1, 0)
        TabPage.ScrollBarThickness = 2
        TabPage.Visible = false

        TabList.Parent = TabPage
        TabList.SortOrder = Enum.SortOrder.LayoutOrder
        TabList.Padding = UDim.new(0, 8)

        if firstTab then
            firstTab = false
            TabPage.Visible = true
            TabButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        end

        TabButton.MouseButton1Click:Connect(function()
            for _, v in pairs(Content:GetChildren()) do
                if v:IsA("ScrollingFrame") then v.Visible = false end
            end
            for _, v in pairs(TabContainer:GetChildren()) do
                if v:IsA("TextButton") then
                    Library:Tween(v, {BackgroundColor3 = Color3.fromRGB(30, 30, 30), TextColor3 = Color3.fromRGB(150, 150, 150)})
                end
            end
            TabPage.Visible = true
            Library:Tween(TabButton, {BackgroundColor3 = Color3.fromRGB(40, 40, 40), TextColor3 = Color3.fromRGB(255, 255, 255)})
        end)

        local TabFunctions = {}

        function TabFunctions:Button(text, callback)
            local Button = Instance.new("TextButton")
            local UICorner = Instance.new("UICorner")

            Button.Name = text
            Button.Parent = TabPage
            Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            Button.Size = UDim2.new(1, -10, 0, 35)
            Button.AutoButtonColor = false
            Button.Font = Enum.Font.Gotham
            Button.Text = text
            Button.TextColor3 = Color3.fromRGB(200, 200, 200)
            Button.TextSize = 13.000
            
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = Button

            Button.MouseEnter:Connect(function()
                Library:Tween(Button, {BackgroundColor3 = Color3.fromRGB(45, 45, 45)})
            end)
            Button.MouseLeave:Connect(function()
                Library:Tween(Button, {BackgroundColor3 = Color3.fromRGB(35, 35, 35)})
            end)
            Button.MouseButton1Click:Connect(function()
                pcall(callback)
            end)
        end

        function TabFunctions:Toggle(text, default, callback)
            local ToggleFrame = Instance.new("Frame")
            local ToggleBtn = Instance.new("TextButton")
            local UICorner = Instance.new("UICorner")
            local Title = Instance.new("TextLabel")
            local Indicator = Instance.new("Frame")
            local IndicatorCorner = Instance.new("UICorner")
            local Circle = Instance.new("Frame")
            local CircleCorner = Instance.new("UICorner")
            
            local toggled = default or false

            ToggleFrame.Name = text
            ToggleFrame.Parent = TabPage
            ToggleFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            ToggleFrame.Size = UDim2.new(1, -10, 0, 35)
            
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = ToggleFrame

            ToggleBtn.Parent = ToggleFrame
            ToggleBtn.BackgroundTransparency = 1
            ToggleBtn.Size = UDim2.new(1, 0, 1, 0)
            ToggleBtn.Text = ""

            Title.Name = "Title"
            Title.Parent = ToggleFrame
            Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Title.BackgroundTransparency = 1.000
            Title.Position = UDim2.new(0, 10, 0, 0)
            Title.Size = UDim2.new(0, 200, 1, 0)
            Title.Font = Enum.Font.Gotham
            Title.Text = text
            Title.TextColor3 = Color3.fromRGB(200, 200, 200)
            Title.TextSize = 13.000
            Title.TextXAlignment = Enum.TextXAlignment.Left

            Indicator.Name = "Indicator"
            Indicator.Parent = ToggleFrame
            Indicator.BackgroundColor3 = toggled and Color3.fromRGB(120, 50, 255) or Color3.fromRGB(50, 50, 50)
            Indicator.Position = UDim2.new(1, -50, 0.5, -10)
            Indicator.Size = UDim2.new(0, 40, 0, 20)

            IndicatorCorner.CornerRadius = UDim.new(1, 0)
            IndicatorCorner.Parent = Indicator

            Circle.Name = "Circle"
            Circle.Parent = Indicator
            Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Circle.Position = toggled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
            Circle.Size = UDim2.new(0, 16, 0, 16)

            CircleCorner.CornerRadius = UDim.new(1, 0)
            CircleCorner.Parent = Circle

            ToggleBtn.MouseButton1Click:Connect(function()
                toggled = not toggled
                if toggled then
                    Library:Tween(Indicator, {BackgroundColor3 = Color3.fromRGB(120, 50, 255)})
                    Library:Tween(Circle, {Position = UDim2.new(1, -18, 0.5, -8)})
                else
                    Library:Tween(Indicator, {BackgroundColor3 = Color3.fromRGB(50, 50, 50)})
                    Library:Tween(Circle, {Position = UDim2.new(0, 2, 0.5, -8)})
                end
                pcall(callback, toggled)
            end)
        end

        function TabFunctions:Slider(text, min, max, default, callback)
            local SliderFrame = Instance.new("Frame")
            local UICorner = Instance.new("UICorner")
            local Title = Instance.new("TextLabel")
            local ValueLabel = Instance.new("TextLabel")
            local BarBack = Instance.new("Frame")
            local BarBackCorner = Instance.new("UICorner")
            local BarFill = Instance.new("Frame")
            local BarFillCorner = Instance.new("UICorner")
            local SliderBtn = Instance.new("TextButton")

            local value = default or min
            
            SliderFrame.Name = text
            SliderFrame.Parent = TabPage
            SliderFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            SliderFrame.Size = UDim2.new(1, -10, 0, 50)

            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = SliderFrame

            Title.Parent = SliderFrame
            Title.BackgroundTransparency = 1
            Title.Position = UDim2.new(0, 10, 0, 5)
            Title.Size = UDim2.new(0, 150, 0, 20)
            Title.Font = Enum.Font.Gotham
            Title.Text = text
            Title.TextColor3 = Color3.fromRGB(200, 200, 200)
            Title.TextSize = 13.000
            Title.TextXAlignment = Enum.TextXAlignment.Left

            ValueLabel.Parent = SliderFrame
            ValueLabel.BackgroundTransparency = 1
            ValueLabel.Position = UDim2.new(1, -60, 0, 5)
            ValueLabel.Size = UDim2.new(0, 50, 0, 20)
            ValueLabel.Font = Enum.Font.Gotham
            ValueLabel.Text = tostring(value)
            ValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            ValueLabel.TextSize = 13.000
            ValueLabel.TextXAlignment = Enum.TextXAlignment.Right

            BarBack.Parent = SliderFrame
            BarBack.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            BarBack.Position = UDim2.new(0, 10, 0, 30)
            BarBack.Size = UDim2.new(1, -20, 0, 6)
            
            BarBackCorner.CornerRadius = UDim.new(1, 0)
            BarBackCorner.Parent = BarBack

            BarFill.Parent = BarBack
            BarFill.BackgroundColor3 = Color3.fromRGB(120, 50, 255)
            BarFill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
            
            BarFillCorner.CornerRadius = UDim.new(1, 0)
            BarFillCorner.Parent = BarFill

            SliderBtn.Parent = BarBack
            SliderBtn.BackgroundTransparency = 1
            SliderBtn.Size = UDim2.new(1, 0, 1, 0)
            SliderBtn.Text = ""

            local function updateSlider(input)
                local pos = UDim2.new(math.clamp((input.Position.X - BarBack.AbsolutePosition.X) / BarBack.AbsoluteSize.X, 0, 1), 0, 1, 0)
                BarFill.Size = pos
                local newVal = math.floor(min + ((max - min) * pos.X.Scale))
                ValueLabel.Text = tostring(newVal)
                pcall(callback, newVal)
            end

            local sliding = false
            SliderBtn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    sliding = true
                    updateSlider(input)
                end
            end)
            
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    sliding = false
                end
            end)
            
            UserInputService.InputChanged:Connect(function(input)
                if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then
                    updateSlider(input)
                end
            end)
        end

        function TabFunctions:Search(callback)
            local SearchFrame = Instance.new("Frame")
            local SearchBox = Instance.new("TextBox")
            local UICorner = Instance.new("UICorner")
            local Icon = Instance.new("ImageLabel")

            SearchFrame.Name = "Search"
            SearchFrame.Parent = TabPage
            SearchFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            SearchFrame.Size = UDim2.new(1, -10, 0, 35)
            
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = SearchFrame

            Icon.Parent = SearchFrame
            Icon.BackgroundTransparency = 1
            Icon.Position = UDim2.new(0, 10, 0.5, -10)
            Icon.Size = UDim2.new(0, 20, 0, 20)
            Icon.Image = "rbxassetid://3926305904"
            Icon.ImageRectOffset = Vector2.new(964, 324)
            Icon.ImageRectSize = Vector2.new(36, 36)
            Icon.ImageColor3 = Color3.fromRGB(150, 150, 150)

            SearchBox.Parent = SearchFrame
            SearchBox.BackgroundTransparency = 1
            SearchBox.Position = UDim2.new(0, 40, 0, 0)
            SearchBox.Size = UDim2.new(1, -40, 1, 0)
            SearchBox.Font = Enum.Font.Gotham
            SearchBox.PlaceholderText = "Search features..."
            SearchBox.Text = ""
            SearchBox.TextColor3 = Color3.fromRGB(200, 200, 200)
            SearchBox.TextSize = 14.000
            SearchBox.TextXAlignment = Enum.TextXAlignment.Left

            SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
                local text = SearchBox.Text:lower()
                for _, v in pairs(TabPage:GetChildren()) do
                    if v:IsA("Frame") and v.Name ~= "Search" and v:FindFirstChild("Title") then
                        if v.Name:lower():find(text) then
                            v.Visible = true
                        else
                            v.Visible = false
                        end
                    elseif v:IsA("TextButton") then
                        if v.Name:lower():find(text) then
                            v.Visible = true
                        else
                            v.Visible = false
                        end
                    end
                end
                pcall(callback, text)
            end)
        end

        function TabFunctions:Label(text)
            local LabelFrame = Instance.new("Frame")
            local LabelText = Instance.new("TextLabel")
            local UICorner = Instance.new("UICorner")

            LabelFrame.Name = text
            LabelFrame.Parent = TabPage
            LabelFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            LabelFrame.Size = UDim2.new(1, -10, 0, 30)
            
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = LabelFrame

            LabelText.Parent = LabelFrame
            LabelText.BackgroundTransparency = 1
            LabelText.Size = UDim2.new(1, 0, 1, 0)
            LabelText.Font = Enum.Font.GothamBold
            LabelText.Text = text
            LabelText.TextColor3 = Color3.fromRGB(150, 150, 150)
            LabelText.TextSize = 13.000
        end

        function TabFunctions:ColorPicker(text, default, callback)
            local ColorFrame = Instance.new("Frame")
            local UICorner = Instance.new("UICorner")
            local Title = Instance.new("TextLabel")
            local ColorDisplay = Instance.new("Frame")
            local DisplayCorner = Instance.new("UICorner")
            local ColorBtn = Instance.new("TextButton")
            local RGBInputs = Instance.new("Frame")
            
            local color = default or Color3.fromRGB(255, 255, 255)
            local pickerOpen = false

            ColorFrame.Name = text
            ColorFrame.Parent = TabPage
            ColorFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            ColorFrame.Size = UDim2.new(1, -10, 0, 35)
            
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = ColorFrame

            Title.Parent = ColorFrame
            Title.BackgroundTransparency = 1
            Title.Position = UDim2.new(0, 10, 0, 0)
            Title.Size = UDim2.new(0, 150, 1, 0)
            Title.Font = Enum.Font.Gotham
            Title.Text = text
            Title.TextColor3 = Color3.fromRGB(200, 200, 200)
            Title.TextSize = 13.000
            Title.TextXAlignment = Enum.TextXAlignment.Left

            ColorDisplay.Parent = ColorFrame
            ColorDisplay.Position = UDim2.new(1, -45, 0.5, -10)
            ColorDisplay.Size = UDim2.new(0, 35, 0, 20)
            ColorDisplay.BackgroundColor3 = color

            DisplayCorner.CornerRadius = UDim.new(0, 4)
            DisplayCorner.Parent = ColorDisplay
            
            ColorBtn.Parent = ColorDisplay
            ColorBtn.BackgroundTransparency = 1
            ColorBtn.Size = UDim2.new(1,0,1,0)
            ColorBtn.Text = ""

            ColorBtn.MouseButton1Click:Connect(function()
                local r = math.random(0,255)
                local g = math.random(0,255)
                local b = math.random(0,255)
                color = Color3.fromRGB(r,g,b)
                ColorDisplay.BackgroundColor3 = color
                pcall(callback, color)
                System44:Notification("Color Changed", "Randomized to: " .. r .. "," .. g .. "," .. b)
            end)
        end

        function TabFunctions:Keybind(text, default, callback)
            local KeyFrame = Instance.new("Frame")
            local UICorner = Instance.new("UICorner")
            local Title = Instance.new("TextLabel")
            local KeyBtn = Instance.new("TextButton")
            local KeyCorner = Instance.new("UICorner")

            local key = default or Enum.KeyCode.RightControl
            local binding = false

            KeyFrame.Name = text
            KeyFrame.Parent = TabPage
            KeyFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            KeyFrame.Size = UDim2.new(1, -10, 0, 35)
            
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = KeyFrame

            Title.Parent = KeyFrame
            Title.BackgroundTransparency = 1
            Title.Position = UDim2.new(0, 10, 0, 0)
            Title.Size = UDim2.new(0, 150, 1, 0)
            Title.Font = Enum.Font.Gotham
            Title.Text = text
            Title.TextColor3 = Color3.fromRGB(200, 200, 200)
            Title.TextSize = 13.000
            Title.TextXAlignment = Enum.TextXAlignment.Left

            KeyBtn.Parent = KeyFrame
            KeyBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            KeyBtn.Position = UDim2.new(1, -90, 0.5, -10)
            KeyBtn.Size = UDim2.new(0, 80, 0, 20)
            KeyBtn.Font = Enum.Font.Gotham
            KeyBtn.Text = key.Name
            KeyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            KeyBtn.TextSize = 12.000

            KeyCorner.CornerRadius = UDim.new(0, 4)
            KeyCorner.Parent = KeyBtn

            KeyBtn.MouseButton1Click:Connect(function()
                binding = true
                KeyBtn.Text = "..."
                KeyBtn.TextColor3 = Color3.fromRGB(120, 50, 255)
            end)

            UserInputService.InputBegan:Connect(function(input)
                if binding and input.UserInputType == Enum.UserInputType.Keyboard then
                    binding = false
                    key = input.KeyCode
                    KeyBtn.Text = key.Name
                    KeyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
                    pcall(callback, key)
                elseif input.KeyCode == key and not binding then
                    pcall(callback, key)
                end
            end)
        end

        return TabFunctions
    end
    return Window
end

local Win = System44:Window("system44")

local MainTab = Win:Tab("Main")
local VisualsTab = Win:Tab("Visuals")
local SettingsTab = Win:Tab("Settings")

MainTab:Search(function() end)

MainTab:Label("Player Movement")

MainTab:Slider("WalkSpeed", 16, 200, 16, function(v)
    if Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
        Players.LocalPlayer.Character.Humanoid.WalkSpeed = v
    end
end)

MainTab:Slider("JumpPower", 50, 300, 50, function(v)
    if Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
        Players.LocalPlayer.Character.Humanoid.UseJumpPower = true
        Players.LocalPlayer.Character.Humanoid.JumpPower = v
    end
end)

MainTab:Toggle("Infinite Jump", false, function(s)
    getgenv().InfJump = s
end)

UserInputService.JumpRequest:Connect(function()
    if getgenv().InfJump then
        Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
    end
end)

MainTab:Label("Actions")

MainTab:Button("Force Reset", function()
    Players.LocalPlayer.Character:BreakJoints()
end)

VisualsTab:Toggle("Fullbright", false, function(v)
    if v then
        game:GetService("Lighting").Brightness = 2
        game:GetService("Lighting").ClockTime = 14
        game:GetService("Lighting").FogEnd = 100000
    else
        game:GetService("Lighting").Brightness = 1
        game:GetService("Lighting").ClockTime = 12
        game:GetService("Lighting").FogEnd = 10000
    end
end)

SettingsTab:Label("Interface")

SettingsTab:Keybind("Toggle GUI", Enum.KeyCode.RightControl, function()
    local gui = CoreGui:FindFirstChild("System44_UI")
    if gui then
        gui.Enabled = not gui.Enabled
    end
end)

SettingsTab:ColorPicker("Accent Color", Color3.fromRGB(120, 50, 255), function(color)
    print("New color:", color)
end)

SettingsTab:Label("Warnings")
SettingsTab:Button("Unload System44", function()
    ScreenGui:Destroy()
end)

System44:Notification("system44", "Welcome " .. Players.LocalPlayer.Name .. ". Loaded successfully.")
