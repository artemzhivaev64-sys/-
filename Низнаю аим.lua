-- ==========================================================================
--               FRAGMENT RGB PREMIUM MENU (CYBER DESIGN EDITION)
-- ==========================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	Players.PlayerAdded:Wait()
	LocalPlayer = Players.LocalPlayer
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FragmentPremiumGui_CyberDesign"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

-- СОСТОЯНИЯ ФУНКЦИЙ
local espEnabled = false
local aimbotEnabled = false
local regResActive = true
local stretchActive = false
local noclipEnabled = false
local infJumpEnabled = false

local defaultFOV = Camera.FieldOfView
local originalSkyClone = Lighting:FindFirstChildOfClass("Sky") and Lighting:FindFirstChildOfClass("Sky"):Clone() or nil

-- ==========================================================================
--                       ГЕНЕРАЦИЯ ДИЗАЙНА ИНТЕРФЕЙСА
-- ==========================================================================

local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local MainStroke = Instance.new("UIStroke")

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(13, 13, 16)
MainFrame.Position = UDim2.new(0.5, -160, 0.4, -295)
MainFrame.Size = UDim2.new(0, 320, 0, 590)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = MainFrame

MainStroke.Parent = MainFrame
MainStroke.Thickness = 2
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- ВЕРХНЯЯ ПАНЕЛЬ (TopBar)
local TopBar = Instance.new("Frame")
local TopCorner = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")
local ToggleCorner = Instance.new("UICorner")

TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
TopBar.Size = UDim2.new(1, 0, 0, 45)

TopCorner.CornerRadius = UDim.new(0, 16)
TopCorner.Parent = TopBar

Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 16)
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "FRAGMENT // PREMIUM"
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left

ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = TopBar
ToggleButton.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
ToggleButton.Position = UDim2.new(1, -48, 0, 10)
ToggleButton.Size = UDim2.new(0, 32, 0, 25)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "−"
ToggleButton.TextColor3 = Color3.fromRGB(200, 200, 200)
ToggleButton.TextSize = 16

ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleButton

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 45)
ContentFrame.Size = UDim2.new(1, 0, 1, -45)

-- ==========================================================================
--          ФУНКЦИЯ СОЗДАНИЯ СТИЛЬНЫХ КНОПОК С АНИМАЦИЕЙ
-- ==========================================================================

local function createCyberButton(name, text, yPos)
	local Button = Instance.new("TextButton")
	local Corner = Instance.new("UICorner")
	local Stroke = Instance.new("UIStroke")
	local Indicator = Instance.new("Frame")
	local IndCorner = Instance.new("UICorner")
	
	Button.Name = name
	Button.Parent = ContentFrame
	Button.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
	Button.Position = UDim2.new(0, 16, 0, yPos)
	Button.Size = UDim2.new(1, -32, 0, 48)
	Button.Font = Enum.Font.GothamMedium
	Button.Text = "  " .. text
	Button.TextColor3 = Color3.fromRGB(160, 160, 170)
	Button.TextSize = 13
	Button.TextXAlignment = Enum.TextXAlignment.Left
	
	Corner.CornerRadius = UDim.new(0, 10)
	Corner.Parent = Button
	
	Stroke.Parent = Button
	Stroke.Thickness = 1
	Stroke.Color = Color3.fromRGB(35, 35, 45)
	
	Indicator.Name = "Indicator"
	Indicator.Parent = Button
	Indicator.BackgroundColor3 = Color3.fromRGB(50, 20, 25)
	Indicator.Position = UDim2.new(1, -28, 0, 19)
	Indicator.Size = UDim2.new(0, 10, 0, 10)
	
	IndCorner.CornerRadius = UDim.new(1, 0)
	IndCorner.Parent = Indicator
	
	-- Эффекты наведения мыши (Hover)
	Button.MouseEnter:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(26, 26, 35)}):Play()
		TweenService:Create(Stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(50, 50, 65)}):Play()
	end)
	Button.MouseLeave:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(20, 20, 25)}):Play()
		TweenService:Create(Stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(35, 35, 45)}):Play()
	end)
	
	-- Эффект упругого нажатия (Click)
	Button.MouseButton1Down:Connect(function()
		Button:TweenSize(UDim2.new(1, -36, 0, 46), "Out", "Quad", 0.1, true)
	end)
	Button.MouseButton1Up:Connect(function()
		Button:TweenSize(UDim2.new(1, -32, 0, 48), "Out", "Quad", 0.1, true)
	end)
	
	return Button, Stroke, Indicator
end

local ESPButton, ESPStroke, ESPInd = createCyberButton("ESPButton", "Wallhack (ESP)", 20)
local AimButton, AimStroke, AimInd = createCyberButton("AimButton", "Auto Aimbot", 80)
local RegResButton, RegResStroke, RegResInd = createCyberButton("RegResButton", "Resolution: 16:9", 140)
local StretchButton, StretchStroke, StretchInd = createCyberButton("StretchButton", "Resolution: 4:3 Stretched", 200)
local SkyButton, SkyStroke, SkyInd = createCyberButton("SkyButton", "Skybox Changer", 260)
local NoClipButton, NoClipStroke, NoClipInd = createCyberButton("NoClipButton", "NoClip (Pass Through)", 320)
local InfJumpButton, InfJumpStroke, InfJumpInd = createCyberButton("InfJumpButton", "Infinite Jump Mode", 380)

local CreditsLabel = Instance.new("TextLabel")
CreditsLabel.Name = "CreditsLabel"
CreditsLabel.Parent = ContentFrame
CreditsLabel.BackgroundTransparency = 1
CreditsLabel.Position = UDim2.new(0, 0, 0, 470)
CreditsLabel.Size = UDim2.new(1, 0, 0, 30)
CreditsLabel.Font = Enum.Font.GothamBold
CreditsLabel.Text = "DESIGNED BY ARTEM"
CreditsLabel.TextSize = 11
CreditsLabel.TextAlignment = Enum.TextXAlignment.Center

-- ==========================================================================
--          ОБНОВЛЕННАЯ СИНХРОНИЗАЦИЯ НЕОНОВОГО ВОЛНОВОГО RGB
-- ==========================================================================

RunService.RenderStepped:Connect(function()
	local gameTime = tick()
	local speed = 2.0
	
	local mainHue = (gameTime * speed / 5) % 1
	local mainRainbow = Color3.fromHSV(mainHue, 0.85, 1)
	
	MainStroke.Color = mainRainbow
	Title.TextColor3 = mainRainbow
	CreditsLabel.TextColor3 = mainRainbow
	
	local function getWaveColor(offsetY)
		local hueOffset = (gameTime * speed / 5 + (offsetY / 1200)) % 1
		return Color3.fromHSV(hueOffset, 0.85, 1)
	end
	
	-- ESP
	if espEnabled then 
		local c = getWaveColor(20) ESPButton.TextColor3 = c; ESPStroke.Color = c; ESPInd.BackgroundColor3 = c
	else 
		ESPButton.TextColor3 = Color3.fromRGB(150, 150, 160); ESPInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
	-- AIMBOT
	if aimbotEnabled then 
		local c = getWaveColor(80) AimButton.TextColor3 = c; AimStroke.Color = c; AimInd.BackgroundColor3 = c
	else 
		AimButton.TextColor3 = Color3.fromRGB(150, 150, 160); AimInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
	-- 16:9
	if regResActive then 
		local c = getWaveColor(140) RegResButton.TextColor3 = c; RegResStroke.Color = c; RegResInd.BackgroundColor3 = c
	else 
		RegResButton.TextColor3 = Color3.fromRGB(150, 150, 160); RegResInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
	-- 4:3
	if stretchActive then 
		local c = getWaveColor(200) StretchButton.TextColor3 = c; StretchStroke.Color = c; StretchInd.BackgroundColor3 = c
	else 
		StretchButton.TextColor3 = Color3.fromRGB(150, 150, 160); StretchInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
	-- SKYBOX
	if SkyButton.Text ~= "  Skybox Changer" then 
		local c = getWaveColor(260) SkyButton.TextColor3 = c; SkyStroke.Color = c; SkyInd.BackgroundColor3 = c
	else 
		SkyButton.TextColor3 = Color3.fromRGB(150, 150, 160); SkyInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
	-- NOCLIP
	if noclipEnabled then 
		local c = getWaveColor(320) NoClipButton.TextColor3 = c; NoClipStroke.Color = c; NoClipInd.BackgroundColor3 = c
	else 
		NoClipButton.TextColor3 = Color3.fromRGB(150, 150, 160); NoClipInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
	-- INF JUMP
	if infJumpEnabled then 
		local c = getWaveColor(380) InfJumpButton.TextColor3 = c; InfJumpStroke.Color = c; InfJumpInd.BackgroundColor3 = c
	else 
		InfJumpButton.TextColor3 = Color3.fromRGB(150, 150, 160); InfJumpInd.BackgroundColor3 = Color3.fromRGB(100, 30, 35) 
	end
end)

-- ==========================================================================
--                       ЛОГИКА СВОРАЧИВАНИЯ МЕНЮ
-- ==========================================================================

local isMinimized = false
local originalSize = MainFrame.Size

ToggleButton.MouseButton1Click:Connect(function()
	if not isMinimized then
		ContentFrame.Visible = false
		MainFrame:TweenSize(UDim2.new(0, 320, 0, 45), "Out", "Quart", 0.3, true)
		ToggleButton.Text = "+"
		isMinimized = true
	else
		MainFrame:TweenSize(originalSize, "Out", "Quart", 0.3, true)
		task.wait(0.15)
		ContentFrame.Visible = true
		ToggleButton.Text = "−"
		isMinimized = false
	end
end)

-- ==========================================================================
--                       ЛОГИКА ИЗМЕНЕНИЯ РАЗРЕШЕНИЯ
-- ==========================================================================

local function modifyRenderResolution(stretched)
	if stretched then
		TweenService:Create(Camera, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {FieldOfView = 51.5}):Play()
		Camera.DiagonalFieldOfView = 85
	else
		TweenService:Create(Camera, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {FieldOfView = defaultFOV}):Play()
		Camera.DiagonalFieldOfView = 105
	end
end

RegResButton.MouseButton1Click:Connect(function()
	regResActive = true
	stretchActive = false
	RegResButton.Text = "  Resolution: 16:9 (Active)"
	StretchButton.Text = "  Resolution: 4:3 Stretched"
	modifyRenderResolution(false)
end)

StretchButton.MouseButton1Click:Connect(function()
	stretchActive = true
	regResActive = false
	StretchButton.Text = "  Resolution: 4:3 (STRETCHED)"
	RegResButton.Text = "  Resolution: 16:9"
	modifyRenderResolution(true)
end)

-- ==========================================================================
--                        ФУНКЦИОНАЛЬНЫЙ БЛОК: ESP
-- ==========================================================================

local playerConnections = {}

local function removeHighlight(player)
	if player.Character then
		for _, child in ipairs(player.Character:GetDescendants()) do
			if child:IsA("Highlight") then child:Destroy() end
		end
	end
end

local function addHighlight(player)
	if player == LocalPlayer then return end
	
	local function apply(character)
		if not character then return end
		removeHighlight(player)
		task.wait(0.05)
		if not espEnabled then return end

		local highlight = Instance.new("Highlight")
		highlight.Name = "ESPHighlight"
		highlight.FillColor = Color3.fromRGB(255, 0, 100)
		highlight.FillTransparency = 0.45
		highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = character
	end
	
	if player.Character then apply(player.Character) end
	playerConnections[player] = player.CharacterAdded:Connect(apply)
end

ESPButton.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	if espEnabled then
		ESPButton.Text = "  Wallhack (ESP): ON"
		for _, player in ipairs(Players:GetPlayers()) do addHighlight(player) end
		table.insert(playerConnections, Players.PlayerAdded:Connect(addHighlight))
		table.insert(playerConnections, Players.PlayerRemoving:Connect(removeHighlight))
	else
		ESPButton.Text = "  Wallhack (ESP)"
		for _, conn in ipairs(playerConnections) do if typeof(conn) == "RBXScriptConnection" then conn:Disconnect() end end
		for _, player in ipairs(Players:GetPlayers()) do 
			if playerConnections[player] then playerConnections[player]:Disconnect() end
			removeHighlight(player) 
		end
		table.clear(playerConnections)
	end
end)

-- ==========================================================================
--                      ФУНКЦИОНАЛЬНЫЙ БЛОК: AIMBOT
-- ==========================================================================

local AIM_FOV = 350

local function isPlayerVisible(targetCharacter)
	if not targetCharacter or not targetCharacter:FindFirstChild("Head") then return false end
	local head = targetCharacter.Head
	local ignoreList = {LocalPlayer.Character, targetCharacter}
	local parts = Camera:GetPartsObscuringTarget({head.Position}, ignoreList)
	return #parts == 0
end

local function getClosestVisiblePlayer()
	local closestPlayer = nil
	local shortestDistance = AIM_FOV
	local mousePos = UserInputService:GetMouseLocation()

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChildOfClass("Humanoid") then
			local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
			
			if humanoid.Health > 0 and isPlayerVisible(player.Character) then
				local screenPos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
				if onScreen then
					local distance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
					if distance < shortestDistance then
						shortestDistance = distance
						closestPlayer = player
					end
				end
			end
		end
	end
	return closestPlayer
end

RunService.RenderStepped:Connect(function()
	if aimbotEnabled then
		local target = getClosestVisiblePlayer()
		if target and target.Character and target.Character:FindFirstChild("Head") then
			Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
		end
	end
end)

AimButton.MouseButton1Click:Connect(function()
	aimbotEnabled = not aimbotEnabled
	AimButton.Text = aimbotEnabled and "  Auto Aimbot: ACTIVE" or "  Auto Aimbot"
end)

-- ==========================================================================
--                      ФУНКЦИОНАЛЬНЫЙ БЛОК: SKYBOX
-- ==========================================================================

local skyModes = {"Default", "Black", "Blue Neon", "Purple Nebula"}
local currentSkyIndex = 1

local skies = {
	["Black"] = "rbxassetid://10023602568",
	["Blue Neon"] = "rbxassetid://13511743543",
	["Purple Nebula"] = "rbxassetid://134237194"
}

local function applySkybox(modeName)
	for _, child in ipairs(Lighting:GetChildren()) do 
		if child:IsA("Sky") then child:Destroy() end 
	end
	
	if modeName == "Default" then
		if originalSkyClone then originalSkyClone:Clone().Parent = Lighting else Instance.new("Sky", Lighting) end
	else
		local newSky = Instance.new("Sky")
		local assetId = skies[modeName]
		newSky.SkyboxBk = assetId; newSky.SkyboxDn = assetId; newSky.SkyboxFt = assetId
		newSky.SkyboxLf = assetId; newSky.SkyboxRt = assetId; newSky.SkyboxUp = assetId
		newSky.CelestialBodiesShown = (modeName ~= "Black")
		newSky.Parent = Lighting
	end
end

SkyButton.MouseButton1Click:Connect(function()
	currentSkyIndex = currentSkyIndex + 1
	if currentSkyIndex > #skyModes then currentSkyIndex = 1 end
	local activeMode = skyModes[currentSkyIndex]
	
	if activeMode == "Default" then
		SkyButton.Text = "  Skybox Changer"
	else
		SkyButton.Text = "  Skybox: " .. activeMode
	end
	applySkybox(activeMode)
end)

-- ==========================================================================
--                    ФУНКЦИОНАЛЬНЫЙ БЛОК: NOCLIP & JUMP
-- ==========================================================================

RunService.Stepped:Connect(function()
	if noclipEnabled and LocalPlayer.Character then
		for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end
end)

NoClipButton.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled
	NoClipButton.Text = noclipEnabled and "  NoClip: ACTIVE" or "  NoClip (Pass Through)"
end)

UserInputService.JumpRequest:Connect(function()
	if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

InfJumpButton.MouseButton1Click:Connect(function()
	infJumpEnabled = not infJumpEnabled
	InfJumpButton.Text = infJumpEnabled and "  Infinite Jump: ON" or "  Infinite Jump Mode"
end)
