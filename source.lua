local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local HttpService = game:GetService("HttpService")

local System44 = {}

local function MakeDraggable(topbarobject, object)
	local Dragging = nil
	local DragInput = nil
	local DragStart = nil
	local StartPosition = nil
	
	local function Update(input)
		local Delta = input.Position - DragStart
		local pos = UDim2.new(StartPosition.X.Scale, StartPosition.X.Offset + Delta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + Delta.Y)
		object.Position = pos
	end
	
	topbarobject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			Dragging = true
			DragStart = input.Position
			StartPosition = object.Position
			
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					Dragging = false
				end
			end)
		end
	end)
	
	topbarobject.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			DragInput = input
		end
	end)
	
	UserInputService.InputChanged:Connect(function(input)
		if input == DragInput and Dragging then
			Update(input)
		end
	end)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "System44Lib"
ScreenGui.ResetOnSpawn = false
if syn and syn.protect_gui then 
    syn.protect_gui(ScreenGui) 
    ScreenGui.Parent = game:GetService("CoreGui") 
elseif getgenv then 
    ScreenGui.Parent = game:GetService("CoreGui") 
else 
    ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") 
end

local NotificationHolder = Instance.new("Frame")
NotificationHolder.Name = "NotificationHolder"
NotificationHolder.Parent = ScreenGui
NotificationHolder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
NotificationHolder.BackgroundTransparency = 1.000
NotificationHolder.Position = UDim2.new(1, -320, 1, -320)
NotificationHolder.Size = UDim2.new(0, 300, 0, 300)

local UIListLayout_Notify = Instance.new("UIListLayout")
UIListLayout_Notify.Parent = NotificationHolder
UIListLayout_Notify.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout_Notify.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout_Notify.VerticalAlignment = Enum.VerticalAlignment.Bottom
UIListLayout_Notify.Padding = UDim.new(0, 5)

function System44:Notification(title, content, duration)
	local NotifyFrame = Instance.new("Frame")
	local NotifyCorner = Instance.new("UICorner")
	local TitleLabel = Instance.new("TextLabel")
	local ContentLabel = Instance.new("TextLabel")
	local NotificationBar = Instance.new("Frame")
	local BarCorner = Instance.new("UICorner")
	
	NotifyFrame.Name = "NotifyFrame"
	NotifyFrame.Parent = NotificationHolder
	NotifyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	NotifyFrame.BorderSizePixel = 0
	NotifyFrame.Position = UDim2.new(0, 0, 1, 0)
	NotifyFrame.Size = UDim2.new(1, 0, 0, 0)
	NotifyFrame.ClipsDescendants = true
	
	NotifyCorner.CornerRadius = UDim.new(0, 6)
	NotifyCorner.Parent = NotifyFrame
	
	TitleLabel.Name = "TitleLabel"
	TitleLabel.Parent = NotifyFrame
	TitleLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TitleLabel.BackgroundTransparency = 1.000
	TitleLabel.Position = UDim2.new(0, 10, 0, 5)
	TitleLabel.Size = UDim2.new(1, -20, 0, 20)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = title
	TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TitleLabel.TextSize = 14.000
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	ContentLabel.Name = "ContentLabel"
	ContentLabel.Parent = NotifyFrame
	ContentLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ContentLabel.BackgroundTransparency = 1.000
	ContentLabel.Position = UDim2.new(0, 10, 0, 25)
	ContentLabel.Size = UDim2.new(1, -20, 0, 40)
	ContentLabel.Font = Enum.Font.Gotham
	ContentLabel.Text = content
	ContentLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	ContentLabel.TextSize = 12.000
	ContentLabel.TextWrapped = true
	ContentLabel.TextXAlignment = Enum.TextXAlignment.Left
	ContentLabel.TextYAlignment = Enum.TextYAlignment.Top
	
	NotificationBar.Name = "NotificationBar"
	NotificationBar.Parent = NotifyFrame
	NotificationBar.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
	NotificationBar.BorderSizePixel = 0
	NotificationBar.Position = UDim2.new(0, 0, 1, -4)
	NotificationBar.Size = UDim2.new(1, 0, 0, 4)
	
	BarCorner.CornerRadius = UDim.new(0, 6)
	BarCorner.Parent = NotificationBar
	
	local OpenTween = TweenService:Create(NotifyFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 80)})
	OpenTween:Play()
	
	local BarTween = TweenService:Create(NotificationBar, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 4)})
	BarTween:Play()
	
	task.delay(duration, function()
		local CloseTween = TweenService:Create(NotifyFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(1, 0, 0, 0)})
		CloseTween:Play()
		CloseTween.Completed:Wait()
		NotifyFrame:Destroy()
	end)
end

function System44:Window(HubName)
	local MainFrame = Instance.new("Frame")
	local MainCorner = Instance.new("UICorner")
	local LeftPanel = Instance.new("Frame")
	local LeftCorner = Instance.new("UICorner")
	local UserAvatar = Instance.new("ImageLabel")
	local UserCorner = Instance.new("UICorner")
	local WelcomeLabel = Instance.new("TextLabel")
	local UserLabel = Instance.new("TextLabel")
	local LeftDivider = Instance.new("Frame")
	local DateTimeLabel = Instance.new("TextLabel")
	local ToggleInfoLabel = Instance.new("TextLabel")
	local DiscordButton = Instance.new("TextButton")
	local DiscordCorner = Instance.new("UICorner")
	local TabContainer = Instance.new("ScrollingFrame")
	local TabListLayout = Instance.new("UIListLayout")
	
	local RightPanel = Instance.new("Frame")
	local RightCorner = Instance.new("UICorner")
	local SearchBarFrame = Instance.new("Frame")
	local SearchCorner = Instance.new("UICorner")
	local SearchIcon = Instance.new("ImageLabel")
	local SearchBox = Instance.new("TextBox")
	local PagesFolder = Instance.new("Folder")
	
	MainFrame.Name = "MainFrame"
	MainFrame.Parent = ScreenGui
	MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	MainFrame.BorderSizePixel = 0
	MainFrame.Position = UDim2.new(0.5, -350, 0.5, -225)
	MainFrame.Size = UDim2.new(0, 700, 0, 450)
	
	MainCorner.CornerRadius = UDim.new(0, 8)
	MainCorner.Parent = MainFrame
	
	MakeDraggable(MainFrame, MainFrame)
	
	LeftPanel.Name = "LeftPanel"
	LeftPanel.Parent = MainFrame
	LeftPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	LeftPanel.Position = UDim2.new(0, 0, 0, 0)
	LeftPanel.Size = UDim2.new(0, 220, 1, 0)
	
	LeftCorner.CornerRadius = UDim.new(0, 8)
	LeftCorner.Parent = LeftPanel
	
	local LeftStraight = Instance.new("Frame")
	LeftStraight.Name = "Straighten"
	LeftStraight.Parent = LeftPanel
	LeftStraight.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	LeftStraight.BorderSizePixel = 0
	LeftStraight.Position = UDim2.new(1, -5, 0, 0)
	LeftStraight.Size = UDim2.new(0, 5, 1, 0)
	
	UserAvatar.Name = "UserAvatar"
	UserAvatar.Parent = LeftPanel
	UserAvatar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	UserAvatar.BackgroundTransparency = 1.000
	UserAvatar.Position = UDim2.new(0, 15, 0, 20)
	UserAvatar.Size = UDim2.new(0, 50, 0, 50)
	UserAvatar.Image = game:GetService("Players"):GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
	
	UserCorner.CornerRadius = UDim.new(1, 0)
	UserCorner.Parent = UserAvatar
	
	WelcomeLabel.Name = "WelcomeLabel"
	WelcomeLabel.Parent = LeftPanel
	WelcomeLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	WelcomeLabel.BackgroundTransparency = 1.000
	WelcomeLabel.Position = UDim2.new(0, 75, 0, 25)
	WelcomeLabel.Size = UDim2.new(0, 130, 0, 15)
	WelcomeLabel.Font = Enum.Font.Gotham
	WelcomeLabel.Text = "WELCOME,"
	WelcomeLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
	WelcomeLabel.TextSize = 10.000
	WelcomeLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	UserLabel.Name = "UserLabel"
	UserLabel.Parent = LeftPanel
	UserLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	UserLabel.BackgroundTransparency = 1.000
	UserLabel.Position = UDim2.new(0, 75, 0, 40)
	UserLabel.Size = UDim2.new(0, 130, 0, 20)
	UserLabel.Font = Enum.Font.GothamBold
	UserLabel.Text = string.upper(LocalPlayer.Name)
	UserLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	UserLabel.TextSize = 14.000
	UserLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	LeftDivider.Name = "Divider"
	LeftDivider.Parent = LeftPanel
	LeftDivider.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	LeftDivider.BorderSizePixel = 0
	LeftDivider.Position = UDim2.new(0, 15, 0, 85)
	LeftDivider.Size = UDim2.new(1, -30, 0, 1)
	
	TabContainer.Name = "TabContainer"
	TabContainer.Parent = LeftPanel
	TabContainer.Active = true
	TabContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabContainer.BackgroundTransparency = 1.000
	TabContainer.BorderSizePixel = 0
	TabContainer.Position = UDim2.new(0, 10, 0, 100)
	TabContainer.Size = UDim2.new(1, -20, 1, -160)
	TabContainer.ScrollBarThickness = 2
	TabContainer.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
	
	TabListLayout.Parent = TabContainer
	TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	TabListLayout.Padding = UDim.new(0, 5)
	
	DateTimeLabel.Name = "DateTime"
	DateTimeLabel.Parent = LeftPanel
	DateTimeLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	DateTimeLabel.BackgroundTransparency = 1.000
	DateTimeLabel.Position = UDim2.new(0, 0, 1, -50)
	DateTimeLabel.Size = UDim2.new(1, 0, 0, 20)
	DateTimeLabel.Font = Enum.Font.Code
	DateTimeLabel.Text = os.date("%b %d, %Y | %I:%M%p")
	DateTimeLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
	DateTimeLabel.TextSize = 11.000
	
	ToggleInfoLabel.Name = "ToggleInfo"
	ToggleInfoLabel.Parent = LeftPanel
	ToggleInfoLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ToggleInfoLabel.BackgroundTransparency = 1.000
	ToggleInfoLabel.Position = UDim2.new(0, 0, 1, -30)
	ToggleInfoLabel.Size = UDim2.new(1, 0, 0, 20)
	ToggleInfoLabel.Font = Enum.Font.Gotham
	ToggleInfoLabel.Text = "type /close to close"
	ToggleInfoLabel.TextColor3 = Color3.fromRGB(80, 80, 80)
	ToggleInfoLabel.TextSize = 10.000
	
	task.spawn(function()
		while true do
			DateTimeLabel.Text = os.date("%b %d, %Y | %I:%M%p")
			task.wait(1)
		end
	end)
	
	RightPanel.Name = "RightPanel"
	RightPanel.Parent = MainFrame
	RightPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	RightPanel.BorderSizePixel = 0
	RightPanel.Position = UDim2.new(0, 220, 0, 0)
	RightPanel.Size = UDim2.new(1, -220, 1, 0)
	
	RightCorner.CornerRadius = UDim.new(0, 8)
	RightCorner.Parent = RightPanel
	
	local RightStraight = Instance.new("Frame")
	RightStraight.Name = "Straighten"
	RightStraight.Parent = RightPanel
	RightStraight.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	RightStraight.BorderSizePixel = 0
	RightStraight.Position = UDim2.new(0, 0, 0, 0)
	RightStraight.Size = UDim2.new(0, 5, 1, 0)
	
	SearchBarFrame.Name = "SearchBar"
	SearchBarFrame.Parent = RightPanel
	SearchBarFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	SearchBarFrame.Position = UDim2.new(0, 15, 0, 15)
	SearchBarFrame.Size = UDim2.new(1, -30, 0, 35)
	
	SearchCorner.CornerRadius = UDim.new(0, 6)
	SearchCorner.Parent = SearchBarFrame
	
	SearchIcon.Name = "Icon"
	SearchIcon.Parent = SearchBarFrame
	SearchIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SearchIcon.BackgroundTransparency = 1.000
	SearchIcon.Position = UDim2.new(0, 10, 0, 7)
	SearchIcon.Size = UDim2.new(0, 20, 0, 20)
	SearchIcon.Image = "rbxassetid://3926305904"
	SearchIcon.ImageRectOffset = Vector2.new(964, 324)
	SearchIcon.ImageRectSize = Vector2.new(36, 36)
	SearchIcon.ImageColor3 = Color3.fromRGB(100, 100, 100)
	
	SearchBox.Name = "Input"
	SearchBox.Parent = SearchBarFrame
	SearchBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SearchBox.BackgroundTransparency = 1.000
	SearchBox.Position = UDim2.new(0, 40, 0, 0)
	SearchBox.Size = UDim2.new(1, -50, 1, 0)
	SearchBox.Font = Enum.Font.Gotham
	SearchBox.PlaceholderColor3 = Color3.fromRGB(80, 80, 80)
	SearchBox.PlaceholderText = "Search features..."
	SearchBox.Text = ""
	SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	SearchBox.TextSize = 14.000
	SearchBox.TextXAlignment = Enum.TextXAlignment.Left
	
	PagesFolder.Name = "Pages"
	PagesFolder.Parent = RightPanel
	
	local function FilterElements(text)
		text = text:lower()
		for _, page in pairs(PagesFolder:GetChildren()) do
			if page:IsA("ScrollingFrame") and page.Visible then
				for _, element in pairs(page:GetChildren()) do
					if element:IsA("Frame") and element:FindFirstChild("Title") then
						local title = element.Title.Text:lower()
						if string.find(title, text) then
							element.Visible = true
						else
							element.Visible = false
						end
					end
				end
			end
		end
	end
	
	SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		FilterElements(SearchBox.Text)
	end)
	
	LocalPlayer.Chatted:Connect(function(msg)
		if msg == "/close" then
			ScreenGui.Enabled = not ScreenGui.Enabled
		end
	end)
	
	local Tabs = {}
	local FirstTab = true
	
	function Tabs:Tab(TabName)
		local TabButton = Instance.new("TextButton")
		local TabCorner = Instance.new("UICorner")
		local TabTitle = Instance.new("TextLabel")
		local TabIcon = Instance.new("ImageLabel")
		
		local PageFrame = Instance.new("ScrollingFrame")
		local PageLayout = Instance.new("UIListLayout")
		local PagePadding = Instance.new("UIPadding")
		
		TabButton.Name = TabName .. "Button"
		TabButton.Parent = TabContainer
		TabButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		TabButton.Size = UDim2.new(1, 0, 0, 35)
		TabButton.AutoButtonColor = false
		TabButton.Font = Enum.Font.SourceSans
		TabButton.Text = ""
		
		TabCorner.CornerRadius = UDim.new(0, 6)
		TabCorner.Parent = TabButton
		
		TabTitle.Name = "Title"
		TabTitle.Parent = TabButton
		TabTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TabTitle.BackgroundTransparency = 1.000
		TabTitle.Position = UDim2.new(0, 10, 0, 0)
		TabTitle.Size = UDim2.new(1, -10, 1, 0)
		TabTitle.Font = Enum.Font.GothamSemibold
		TabTitle.Text = TabName
		TabTitle.TextColor3 = Color3.fromRGB(150, 150, 150)
		TabTitle.TextSize = 13.000
		TabTitle.TextXAlignment = Enum.TextXAlignment.Left
		
		PageFrame.Name = TabName .. "Page"
		PageFrame.Parent = PagesFolder
		PageFrame.Active = true
		PageFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PageFrame.BackgroundTransparency = 1.000
		PageFrame.BorderSizePixel = 0
		PageFrame.Position = UDim2.new(0, 15, 0, 60)
		PageFrame.Size = UDim2.new(1, -30, 1, -70)
		PageFrame.ScrollBarThickness = 2
		PageFrame.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
		PageFrame.Visible = false
		
		PageLayout.Parent = PageFrame
		PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
		PageLayout.Padding = UDim.new(0, 8)
		
		PagePadding.Parent = PageFrame
		PagePadding.PaddingBottom = UDim.new(0, 10)
		PagePadding.PaddingTop = UDim.new(0, 5)
		
		if FirstTab then
			FirstTab = false
			TabButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
			TabTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
			PageFrame.Visible = true
		end
		
		TabButton.MouseButton1Click:Connect(function()
			for _, v in pairs(TabContainer:GetChildren()) do
				if v:IsA("TextButton") then
					TweenService:Create(v, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}):Play()
					TweenService:Create(v.Title, TweenInfo.new(0.3), {TextColor3 = Color3.fromRGB(150, 150, 150)}):Play()
				end
			end
			for _, v in pairs(PagesFolder:GetChildren()) do
				if v:IsA("ScrollingFrame") then
					v.Visible = false
				end
			end
			TweenService:Create(TabButton, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
			TweenService:Create(TabTitle, TweenInfo.new(0.3), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
			PageFrame.Visible = true
		end)
		
		local Elements = {}
		
		function Elements:Button(ButtonName, Callback)
			local ButtonFrame = Instance.new("Frame")
			local ButtonCorner = Instance.new("UICorner")
			local ButtonBtn = Instance.new("TextButton")
			local ButtonTitle = Instance.new("TextLabel")
			local ButtonIcon = Instance.new("ImageLabel")
			
			Callback = Callback or function() end
			
			ButtonFrame.Name = ButtonName
			ButtonFrame.Parent = PageFrame
			ButtonFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			ButtonFrame.Size = UDim2.new(1, 0, 0, 35)
			
			ButtonCorner.CornerRadius = UDim.new(0, 6)
			ButtonCorner.Parent = ButtonFrame
			
			ButtonBtn.Name = "ButtonInteract"
			ButtonBtn.Parent = ButtonFrame
			ButtonBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ButtonBtn.BackgroundTransparency = 1.000
			ButtonBtn.Size = UDim2.new(1, 0, 1, 0)
			ButtonBtn.Font = Enum.Font.SourceSans
			ButtonBtn.Text = ""
			
			ButtonTitle.Name = "Title"
			ButtonTitle.Parent = ButtonFrame
			ButtonTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ButtonTitle.BackgroundTransparency = 1.000
			ButtonTitle.Position = UDim2.new(0, 10, 0, 0)
			ButtonTitle.Size = UDim2.new(1, -40, 1, 0)
			ButtonTitle.Font = Enum.Font.Gotham
			ButtonTitle.Text = ButtonName
			ButtonTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
			ButtonTitle.TextSize = 13.000
			ButtonTitle.TextXAlignment = Enum.TextXAlignment.Left
			
			ButtonIcon.Name = "Icon"
			ButtonIcon.Parent = ButtonFrame
			ButtonIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ButtonIcon.BackgroundTransparency = 1.000
			ButtonIcon.Position = UDim2.new(1, -30, 0.5, -10)
			ButtonIcon.Size = UDim2.new(0, 20, 0, 20)
			ButtonIcon.Image = "rbxassetid://3926305904"
			ButtonIcon.ImageRectOffset = Vector2.new(84, 204)
			ButtonIcon.ImageRectSize = Vector2.new(36, 36)
			ButtonIcon.ImageColor3 = Color3.fromRGB(150, 150, 150)
			
			ButtonBtn.MouseEnter:Connect(function()
				TweenService:Create(ButtonFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 40, 40)}):Play()
			end)
			
			ButtonBtn.MouseLeave:Connect(function()
				TweenService:Create(ButtonFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 30, 30)}):Play()
			end)
			
			ButtonBtn.MouseButton1Click:Connect(function()
				local ClickTween = TweenService:Create(ButtonFrame, TweenInfo.new(0.1), {Size = UDim2.new(1, -4, 0, 31)})
				ClickTween:Play()
				ClickTween.Completed:Wait()
				TweenService:Create(ButtonFrame, TweenInfo.new(0.1), {Size = UDim2.new(1, 0, 0, 35)}):Play()
				Callback()
			end)
		end
		
		function Elements:Toggle(ToggleName, Default, Callback)
			local ToggleFrame = Instance.new("Frame")
			local ToggleCorner = Instance.new("UICorner")
			local ToggleBtn = Instance.new("TextButton")
			local ToggleTitle = Instance.new("TextLabel")
			local ToggleStatus = Instance.new("Frame")
			local StatusCorner = Instance.new("UICorner")
			local ToggleCircle = Instance.new("Frame")
			local CircleCorner = Instance.new("UICorner")
			
			local Toggled = Default or false
			Callback = Callback or function() end
			
			ToggleFrame.Name = ToggleName
			ToggleFrame.Parent = PageFrame
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
			
			ToggleCorner.CornerRadius = UDim.new(0, 6)
			ToggleCorner.Parent = ToggleFrame
			
			ToggleBtn.Name = "ToggleInteract"
			ToggleBtn.Parent = ToggleFrame
			ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleBtn.BackgroundTransparency = 1.000
			ToggleBtn.Size = UDim2.new(1, 0, 1, 0)
			ToggleBtn.Font = Enum.Font.SourceSans
			ToggleBtn.Text = ""
			
			ToggleTitle.Name = "Title"
			ToggleTitle.Parent = ToggleFrame
			ToggleTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleTitle.BackgroundTransparency = 1.000
			ToggleTitle.Position = UDim2.new(0, 10, 0, 0)
			ToggleTitle.Size = UDim2.new(1, -60, 1, 0)
			ToggleTitle.Font = Enum.Font.Gotham
			ToggleTitle.Text = ToggleName
			ToggleTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
			ToggleTitle.TextSize = 13.000
			ToggleTitle.TextXAlignment = Enum.TextXAlignment.Left
			
			ToggleStatus.Name = "Status"
			ToggleStatus.Parent = ToggleFrame
			ToggleStatus.BackgroundColor3 = Toggled and Color3.fromRGB(138, 43, 226) or Color3.fromRGB(50, 50, 50)
			ToggleStatus.Position = UDim2.new(1, -45, 0.5, -10)
			ToggleStatus.Size = UDim2.new(0, 35, 0, 20)
			
			StatusCorner.CornerRadius = UDim.new(1, 0)
			StatusCorner.Parent = ToggleStatus
			
			ToggleCircle.Name = "Circle"
			ToggleCircle.Parent = ToggleStatus
			ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleCircle.Position = Toggled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
			ToggleCircle.Size = UDim2.new(0, 16, 0, 16)
			
			CircleCorner.CornerRadius = UDim.new(1, 0)
			CircleCorner.Parent = ToggleCircle
			
			local function UpdateToggle()
				if Toggled then
					TweenService:Create(ToggleStatus, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
					TweenService:Create(ToggleCircle, TweenInfo.new(0.3), {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
				else
					TweenService:Create(ToggleStatus, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(50, 50, 50)}):Play()
					TweenService:Create(ToggleCircle, TweenInfo.new(0.3), {Position = UDim2.new(0, 2, 0.5, -8)}):Play()
				end
				Callback(Toggled)
			end
			
			UpdateToggle()
			
			ToggleBtn.MouseButton1Click:Connect(function()
				Toggled = not Toggled
				UpdateToggle()
			end)
		end
		
		function Elements:Slider(SliderName, Min, Max, Default, Callback)
			local SliderFrame = Instance.new("Frame")
			local SliderCorner = Instance.new("UICorner")
			local SliderTitle = Instance.new("TextLabel")
			local SliderValue = Instance.new("TextLabel")
			local SliderBar = Instance.new("Frame")
			local BarCorner = Instance.new("UICorner")
			local SliderFill = Instance.new("Frame")
			local FillCorner = Instance.new("UICorner")
			local SliderBtn = Instance.new("TextButton")
			
			local Value = Default or Min
			local Dragging = false
			
			SliderFrame.Name = SliderName
			SliderFrame.Parent = PageFrame
			SliderFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			SliderFrame.Size = UDim2.new(1, 0, 0, 50)
			
			SliderCorner.CornerRadius = UDim.new(0, 6)
			SliderCorner.Parent = SliderFrame
			
			SliderTitle.Name = "Title"
			SliderTitle.Parent = SliderFrame
			SliderTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SliderTitle.BackgroundTransparency = 1.000
			SliderTitle.Position = UDim2.new(0, 10, 0, 5)
			SliderTitle.Size = UDim2.new(1, -50, 0, 20)
			SliderTitle.Font = Enum.Font.Gotham
			SliderTitle.Text = SliderName
			SliderTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
			SliderTitle.TextSize = 13.000
			SliderTitle.TextXAlignment = Enum.TextXAlignment.Left
			
			SliderValue.Name = "Value"
			SliderValue.Parent = SliderFrame
			SliderValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SliderValue.BackgroundTransparency = 1.000
			SliderValue.Position = UDim2.new(1, -50, 0, 5)
			SliderValue.Size = UDim2.new(0, 40, 0, 20)
			SliderValue.Font = Enum.Font.GothamBold
			SliderValue.Text = tostring(Value)
			SliderValue.TextColor3 = Color3.fromRGB(255, 255, 255)
			SliderValue.TextSize = 13.000
			SliderValue.TextXAlignment = Enum.TextXAlignment.Right
			
			SliderBar.Name = "Bar"
			SliderBar.Parent = SliderFrame
			SliderBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
			SliderBar.Position = UDim2.new(0, 10, 0, 32)
			SliderBar.Size = UDim2.new(1, -20, 0, 6)
			
			BarCorner.CornerRadius = UDim.new(1, 0)
			BarCorner.Parent = SliderBar
			
			SliderFill.Name = "Fill"
			SliderFill.Parent = SliderBar
			SliderFill.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
			SliderFill.Size = UDim2.new((Value - Min) / (Max - Min), 0, 1, 0)
			
			FillCorner.CornerRadius = UDim.new(1, 0)
			FillCorner.Parent = SliderFill
			
			SliderBtn.Name = "SliderInteract"
			SliderBtn.Parent = SliderBar
			SliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SliderBtn.BackgroundTransparency = 1.000
			SliderBtn.Size = UDim2.new(1, 0, 1, 0)
			SliderBtn.Font = Enum.Font.SourceSans
			SliderBtn.Text = ""
			
			local function UpdateSlider(Input)
				local SizeScale = math.clamp((Input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1)
				local NewValue = math.floor(Min + ((Max - Min) * SizeScale))
				Value = NewValue
				SliderValue.Text = tostring(Value)
				TweenService:Create(SliderFill, TweenInfo.new(0.1), {Size = UDim2.new(SizeScale, 0, 1, 0)}):Play()
				Callback(Value)
			end
			
			SliderBtn.InputBegan:Connect(function(Input)
				if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
					Dragging = true
					UpdateSlider(Input)
				end
			end)
			
			SliderBtn.InputEnded:Connect(function(Input)
				if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
					Dragging = false
				end
			end)
			
			UserInputService.InputChanged:Connect(function(Input)
				if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
					UpdateSlider(Input)
				end
			end)
		end
		
		function Elements:Label(Text)
			local LabelFrame = Instance.new("Frame")
			local LabelCorner = Instance.new("UICorner")
			local LabelText = Instance.new("TextLabel")
			local InfoIcon = Instance.new("ImageLabel")
			
			LabelFrame.Name = "Label"
			LabelFrame.Parent = PageFrame
			LabelFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			LabelFrame.Size = UDim2.new(1, 0, 0, 30)
			
			LabelCorner.CornerRadius = UDim.new(0, 6)
			LabelCorner.Parent = LabelFrame
			
			InfoIcon.Name = "Icon"
			InfoIcon.Parent = LabelFrame
			InfoIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			InfoIcon.BackgroundTransparency = 1.000
			InfoIcon.Position = UDim2.new(0, 10, 0.5, -8)
			InfoIcon.Size = UDim2.new(0, 16, 0, 16)
			InfoIcon.Image = "rbxassetid://3926305904"
			InfoIcon.ImageRectOffset = Vector2.new(524, 444)
			InfoIcon.ImageRectSize = Vector2.new(36, 36)
			InfoIcon.ImageColor3 = Color3.fromRGB(138, 43, 226)
			
			LabelText.Name = "Title"
			LabelText.Parent = LabelFrame
			LabelText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			LabelText.BackgroundTransparency = 1.000
			LabelText.Position = UDim2.new(0, 35, 0, 0)
			LabelText.Size = UDim2.new(1, -45, 1, 0)
			LabelText.Font = Enum.Font.Gotham
			LabelText.Text = Text
			LabelText.TextColor3 = Color3.fromRGB(200, 200, 200)
			LabelText.TextSize = 13.000
			LabelText.TextXAlignment = Enum.TextXAlignment.Left
		end
		
		function Elements:ColorPicker(PickerName, Default, Callback)
			local PickerFrame = Instance.new("Frame")
			local PickerCorner = Instance.new("UICorner")
			local PickerTitle = Instance.new("TextLabel")
			local ColorPreview = Instance.new("Frame")
			local PreviewCorner = Instance.new("UICorner")
			local PickerBtn = Instance.new("TextButton")
			
			local ExpandedFrame = Instance.new("Frame")
			local ExpandedCorner = Instance.new("UICorner")
			local HueImg = Instance.new("ImageLabel")
			local HueBtn = Instance.new("TextButton")
			local SatValImg = Instance.new("ImageLabel")
			local SatValBtn = Instance.new("TextButton")
			
			local IsExpanded = false
			local CurrentColor = Default or Color3.fromRGB(255, 255, 255)
			
			PickerFrame.Name = PickerName
			PickerFrame.Parent = PageFrame
			PickerFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			PickerFrame.Size = UDim2.new(1, 0, 0, 35)
			
			PickerCorner.CornerRadius = UDim.new(0, 6)
			PickerCorner.Parent = PickerFrame
			
			PickerTitle.Name = "Title"
			PickerTitle.Parent = PickerFrame
			PickerTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			PickerTitle.BackgroundTransparency = 1.000
			PickerTitle.Position = UDim2.new(0, 10, 0, 0)
			PickerTitle.Size = UDim2.new(1, -50, 1, 0)
			PickerTitle.Font = Enum.Font.Gotham
			PickerTitle.Text = PickerName
			PickerTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
			PickerTitle.TextSize = 13.000
			PickerTitle.TextXAlignment = Enum.TextXAlignment.Left
			
			ColorPreview.Name = "Preview"
			ColorPreview.Parent = PickerFrame
			ColorPreview.BackgroundColor3 = CurrentColor
			ColorPreview.Position = UDim2.new(1, -40, 0.5, -10)
			ColorPreview.Size = UDim2.new(0, 30, 0, 20)
			
			PreviewCorner.CornerRadius = UDim.new(0, 4)
			PreviewCorner.Parent = ColorPreview
			
			PickerBtn.Name = "Interact"
			PickerBtn.Parent = PickerFrame
			PickerBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			PickerBtn.BackgroundTransparency = 1.000
			PickerBtn.Size = UDim2.new(1, 0, 1, 0)
			PickerBtn.Font = Enum.Font.SourceSans
			PickerBtn.Text = ""
			
			ExpandedFrame.Name = "PickerUI"
			ExpandedFrame.Parent = PageFrame
			ExpandedFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			ExpandedFrame.Size = UDim2.new(1, 0, 0, 150)
			ExpandedFrame.Visible = false
			
			ExpandedCorner.CornerRadius = UDim.new(0, 6)
			ExpandedCorner.Parent = ExpandedFrame
			
			SatValImg.Name = "SV"
			SatValImg.Parent = ExpandedFrame
			SatValImg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SatValImg.BorderSizePixel = 0
			SatValImg.Position = UDim2.new(0, 10, 0, 10)
			SatValImg.Size = UDim2.new(0, 150, 0, 130)
			SatValImg.Image = "rbxassetid://4155801252"
			
			SatValBtn.Parent = SatValImg
			SatValBtn.BackgroundTransparency = 1
			SatValBtn.Size = UDim2.new(1, 0, 1, 0)
			SatValBtn.Text = ""
			
			HueImg.Name = "Hue"
			HueImg.Parent = ExpandedFrame
			HueImg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			HueImg.BorderSizePixel = 0
			HueImg.Position = UDim2.new(0, 170, 0, 10)
			HueImg.Size = UDim2.new(0, 25, 0, 130)
			HueImg.Image = "rbxassetid://4155801252"
			
			HueBtn.Parent = HueImg
			HueBtn.BackgroundTransparency = 1
			HueBtn.Size = UDim2.new(1, 0, 1, 0)
			HueBtn.Text = ""
			
			local h, s, v = Color3.toHSV(CurrentColor)
			
			local function UpdateColor(newColor)
				CurrentColor = newColor
				ColorPreview.BackgroundColor3 = CurrentColor
				SatValImg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
				Callback(CurrentColor)
			end
			
			HueBtn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					local dragging = true
					input.Changed:Connect(function()
						if input.UserInputState == Enum.UserInputState.End then
							dragging = false
						end
					end)
					
					while dragging do
						local y = math.clamp((Mouse.Y - HueImg.AbsolutePosition.Y) / HueImg.AbsoluteSize.Y, 0, 1)
						h = 1 - y
						UpdateColor(Color3.fromHSV(h, s, v))
						RunService.RenderStepped:Wait()
					end
				end
			end)
			
			SatValBtn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					local dragging = true
					input.Changed:Connect(function()
						if input.UserInputState == Enum.UserInputState.End then
							dragging = false
						end
					end)
					
					while dragging do
						local x = math.clamp((Mouse.X - SatValImg.AbsolutePosition.X) / SatValImg.AbsoluteSize.X, 0, 1)
						local y = math.clamp((Mouse.Y - SatValImg.AbsolutePosition.Y) / SatValImg.AbsoluteSize.Y, 0, 1)
						s = x
						v = 1 - y
						UpdateColor(Color3.fromHSV(h, s, v))
						RunService.RenderStepped:Wait()
					end
				end
			end)
			
			PickerBtn.MouseButton1Click:Connect(function()
				IsExpanded = not IsExpanded
				ExpandedFrame.Visible = IsExpanded
			end)
		end
		
		function Elements:Keybind(KeybindName, DefaultKey, Callback)
			local KeybindFrame = Instance.new("Frame")
			local KeybindCorner = Instance.new("UICorner")
			local KeybindTitle = Instance.new("TextLabel")
			local KeybindBtn = Instance.new("TextButton")
			local KeybindCorner2 = Instance.new("UICorner")
			
			local CurrentKey = DefaultKey or Enum.KeyCode.E
			local WaitingForKey = false
			
			KeybindFrame.Name = KeybindName
			KeybindFrame.Parent = PageFrame
			KeybindFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			KeybindFrame.Size = UDim2.new(1, 0, 0, 35)
			
			KeybindCorner.CornerRadius = UDim.new(0, 6)
			KeybindCorner.Parent = KeybindFrame
			
			KeybindTitle.Name = "Title"
			KeybindTitle.Parent = KeybindFrame
			KeybindTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			KeybindTitle.BackgroundTransparency = 1.000
			KeybindTitle.Position = UDim2.new(0, 10, 0, 0)
			KeybindTitle.Size = UDim2.new(1, -110, 1, 0)
			KeybindTitle.Font = Enum.Font.Gotham
			KeybindTitle.Text = KeybindName
			KeybindTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
			KeybindTitle.TextSize = 13.000
			KeybindTitle.TextXAlignment = Enum.TextXAlignment.Left
			
			KeybindBtn.Name = "Key"
			KeybindBtn.Parent = KeybindFrame
			KeybindBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
			KeybindBtn.Position = UDim2.new(1, -90, 0.5, -10)
			KeybindBtn.Size = UDim2.new(0, 80, 0, 20)
			KeybindBtn.Font = Enum.Font.GothamBold
			KeybindBtn.Text = CurrentKey.Name
			KeybindBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
			KeybindBtn.TextSize = 12.000
			
			KeybindCorner2.CornerRadius = UDim.new(0, 4)
			KeybindCorner2.Parent = KeybindBtn
			
			KeybindBtn.MouseButton1Click:Connect(function()
				WaitingForKey = true
				KeybindBtn.Text = "..."
				KeybindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
				KeybindBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
			end)
			
			UserInputService.InputBegan:Connect(function(input)
				if WaitingForKey and input.UserInputType == Enum.UserInputType.Keyboard then
					CurrentKey = input.KeyCode
					KeybindBtn.Text = CurrentKey.Name
					KeybindBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
					KeybindBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
					WaitingForKey = false
				elseif input.KeyCode == CurrentKey and not WaitingForKey then
					Callback()
				end
			end)
		end
		
		return Elements
	end
	
	return Tabs
end

return System44
