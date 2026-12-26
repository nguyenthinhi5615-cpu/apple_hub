-- 🍎 Apple Hub v4 (5 Tabs + Info Menu Customizer & Popup) | Delta Executor
-- Tác giả: scrip của bảo an k13

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer

-- ================= CẤU HÌNH =================
local Config = {
	-- Tab 1
	FixLag = false,
	ChestESP = false,
	FruitESP = false,
	AutoChest = false,
	AutoFruit = false,
	-- Tab 2
	AutoQuest = false,
	AutoFarmMob = false,
	AttackDistance = 6,
	-- Tab 3
	Noclip = false,
	Fly = false,
	FlySpeed = 65,
	WalkOnWater = false,
	-- Tab 4: Items Sea 1 -> 3
	AutoSaber = false,
	AutoPoleV1 = false,
	AutoBartilo = false,
	AutoRengoku = false,
	AutoDarkDagger = false,
	AutoTushitaYama = false,
	AutoCDK = false,
	AutoSoulGuitar = false,
	-- Tab 5: Menu Customizer & Popup
	PopupEnabled = true,
	ThemeName = "Xanh Ngọc",
	SizeMode = "Vừa",
	-- Chung
	MoveSpeed = 135,
	ScanInterval = 0.5,
}

local Themes = {
	["Xanh Ngọc"] = {
		Accent = Color3.fromRGB(46, 130, 82),
		Soft = Color3.fromRGB(115, 255, 160),
		Bg = Color3.fromRGB(18, 18, 22),
		Card = Color3.fromRGB(28, 28, 35),
	},
	["Tím Neon"] = {
		Accent = Color3.fromRGB(118, 66, 196),
		Soft = Color3.fromRGB(205, 160, 255),
		Bg = Color3.fromRGB(20, 17, 28),
		Card = Color3.fromRGB(32, 27, 44),
	},
	["Đỏ Táo"] = {
		Accent = Color3.fromRGB(185, 52, 62),
		Soft = Color3.fromRGB(255, 135, 145),
		Bg = Color3.fromRGB(24, 17, 19),
		Card = Color3.fromRGB(38, 26, 29),
	},
	["Vàng Cam"] = {
		Accent = Color3.fromRGB(198, 122, 34),
		Soft = Color3.fromRGB(255, 214, 115),
		Bg = Color3.fromRGB(23, 20, 16),
		Card = Color3.fromRGB(37, 32, 25),
	},
}

local Sizes = {
	["Nhỏ"] = UDim2.new(0, 330, 0, 320),
	["Vừa"] = UDim2.new(0, 380, 0, 360),
	["Lớn"] = UDim2.new(0, 445, 0, 410),
}

-- ================= KHỞI TẠO UI =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AppleHub_v4"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = Sizes[Config.SizeMode]
MainFrame.Position = UDim2.new(0.05, 0, 0.18, 0)
MainFrame.BackgroundColor3 = Themes[Config.ThemeName].Bg
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

-- Pop-up Banner góc trên phải
local PopupFrame = Instance.new("Frame")
PopupFrame.Size = UDim2.new(0, 270, 0, 62)
PopupFrame.Position = UDim2.new(1, 290, 0.06, 0)
PopupFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
PopupFrame.BorderSizePixel = 0
PopupFrame.Parent = ScreenGui
Instance.new("UICorner", PopupFrame).CornerRadius = UDim.new(0, 9)

local PopupStroke = Instance.new("UIStroke")
PopupStroke.Color = Themes[Config.ThemeName].Soft
PopupStroke.Thickness = 1.2
PopupStroke.Parent = PopupFrame

local PopupTitle = Instance.new("TextLabel")
PopupTitle.Size = UDim2.new(1, -16, 0, 22)
PopupTitle.Position = UDim2.new(0, 8, 0, 5)
PopupTitle.BackgroundTransparency = 1
PopupTitle.Text = "🍎 Apple Hub"
PopupTitle.TextColor3 = Themes[Config.ThemeName].Soft
PopupTitle.Font = Enum.Font.GothamBold
PopupTitle.TextSize = 12
PopupTitle.TextXAlignment = Enum.TextXAlignment.Left
PopupTitle.Parent = PopupFrame

local PopupText = Instance.new("TextLabel")
PopupText.Size = UDim2.new(1, -16, 0, 30)
PopupText.Position = UDim2.new(0, 8, 0, 26)
PopupText.BackgroundTransparency = 1
PopupText.Text = ""
PopupText.TextColor3 = Color3.fromRGB(240, 240, 246)
PopupText.Font = Enum.Font.GothamSemibold
PopupText.TextSize = 11
PopupText.TextWrapped = true
PopupText.TextXAlignment = Enum.TextXAlignment.Left
PopupText.TextYAlignment = Enum.TextYAlignment.Top
PopupText.Parent = PopupFrame

local popupToken = 0
local function showPopup(message, force)
	if not Config.PopupEnabled and not force then return end
	popupToken += 1
	local currentToken = popupToken
	PopupText.Text = message
	PopupStroke.Color = Themes[Config.ThemeName].Soft
	PopupTitle.TextColor3 = Themes[Config.ThemeName].Soft

	TweenService:Create(PopupFrame, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(1, -282, 0.06, 0)
	}):Play()

	task.delay(2.4, function()
		if currentToken ~= popupToken then return end
		TweenService:Create(PopupFrame, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = UDim2.new(1, 290, 0.06, 0)
		}):Play()
	end)
end

-- Header
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -45, 0, 36)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🍎 Apple Hub | Bảo An K13"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 24)
MinBtn.Position = UDim2.new(1, -36, 0, 6)
MinBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 15
MinBtn.Parent = MainFrame
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

-- Thanh chuyển 5 Tab
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -20, 0, 32)
TabBar.Position = UDim2.new(0, 10, 0, 40)
TabBar.BackgroundTransparency = 1
TabBar.Parent = MainFrame

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabBar

-- Khung nội dung từng Tab
local PagesHolder = Instance.new("Frame")
PagesHolder.Size = UDim2.new(1, -20, 1, -82)
PagesHolder.Position = UDim2.new(0, 10, 0, 76)
PagesHolder.BackgroundTransparency = 1
PagesHolder.Parent = MainFrame

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	TabBar.Visible = not minimized
	PagesHolder.Visible = not minimized
	local targetSize = minimized and UDim2.new(0, MainFrame.Size.X.Offset, 0, 38) or Sizes[Config.SizeMode]
	MainFrame.Size = targetSize
	MinBtn.Text = minimized and "+" or "-"
end)

local tabs = {}
local pages = {}
local activeTabIndex = 1
local TOTAL_TABS = 5

local sectionLabels = {}
local infoCards = {}
local toggleRegistry = {}

local function applyTheme(themeName)
	local theme = Themes[themeName]
	if not theme then return end
	Config.ThemeName = themeName

	MainFrame.BackgroundColor3 = theme.Bg
	PopupStroke.Color = theme.Soft
	PopupTitle.TextColor3 = theme.Soft

	for i, btn in ipairs(tabs) do
		btn.BackgroundColor3 = (i == activeTabIndex) and theme.Accent or Color3.fromRGB(32, 32, 38)
	end
	for _, lbl in ipairs(sectionLabels) do
		lbl.TextColor3 = theme.Soft
	end
	for _, card in ipairs(infoCards) do
		card.BackgroundColor3 = theme.Card
	end
	for _, entry in ipairs(toggleRegistry) do
		if Config[entry.key] then
			entry.btn.BackgroundColor3 = theme.Accent
		end
	end
	showPopup("Đã đổi màu menu: " .. themeName)
end

local function applySize(sizeMode)
	local sz = Sizes[sizeMode]
	if not sz then return end
	Config.SizeMode = sizeMode
	minimized = false
	TabBar.Visible = true
	PagesHolder.Visible = true
	MinBtn.Text = "-"
	MainFrame.Size = sz
	showPopup("Kích cỡ menu: " .. sizeMode)
end

local function createTab(index, labelText)
	local tabBtn = Instance.new("TextButton")
	tabBtn.Size = UDim2.new(1 / TOTAL_TABS, -4, 1, 0)
	tabBtn.BackgroundColor3 = index == 1 and Themes[Config.ThemeName].Accent or Color3.fromRGB(32, 32, 38)
	tabBtn.Text = labelText
	tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	tabBtn.Font = Enum.Font.GothamBold
	tabBtn.TextSize = 10
	tabBtn.Parent = TabBar
	Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 6)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1, 0, 1, 0)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.Visible = (index == 1)
	page.Parent = PagesHolder

	local list = Instance.new("UIListLayout")
	list.Padding = UDim.new(0, 6)
	list.Parent = page

	tabs[index] = tabBtn
	pages[index] = page

	tabBtn.MouseButton1Click:Connect(function()
		activeTabIndex = index
		for i, p in ipairs(pages) do
			p.Visible = (i == index)
			tabs[i].BackgroundColor3 = (i == index) and Themes[Config.ThemeName].Accent or Color3.fromRGB(32, 32, 38)
		end
	end)

	return page
end

local function createSectionLabel(parentPage, titleText)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 24)
	lbl.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
	lbl.Text = "  " .. titleText
	lbl.TextColor3 = Themes[Config.ThemeName].Soft
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 12
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = parentPage
	Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 5)
	table.insert(sectionLabels, lbl)
	return lbl
end

local function createToggle(parentPage, text, key, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 34)
	btn.BackgroundColor3 = Config[key] and Themes[Config.ThemeName].Accent or Color3.fromRGB(30, 30, 36)
	btn.TextColor3 = Color3.fromRGB(235, 235, 240)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.Text = text .. (Config[key] and ": ON" or ": OFF")
	btn.Parent = parentPage
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

	table.insert(toggleRegistry, { btn = btn, key = key })

	btn.MouseButton1Click:Connect(function()
		Config[key] = not Config[key]
		btn.Text = text .. (Config[key] and ": ON" or ": OFF")
		btn.BackgroundColor3 = Config[key] and Themes[Config.ThemeName].Accent or Color3.fromRGB(30, 30, 36)
		if key ~= "PopupEnabled" then
			showPopup(text .. (Config[key] and " -> BẬT" or " -> TẮT"))
		end
		if callback then
			callback(Config[key])
		end
	end)
	return btn
end

local function createButton(parentPage, text, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 34)
	btn.BackgroundColor3 = Color3.fromRGB(40, 88, 145)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.Text = text
	btn.Parent = parentPage
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

	btn.MouseButton1Click:Connect(function()
		if callback then callback() end
	end)
	return btn
end

-- ================= HÀM HỖ TRỢ CHUNG =================
local function getCharacterData()
	local char = LocalPlayer.Character
	if not char then return nil, nil, nil end
	local root = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	return char, root, hum
end

local function getBasePart(obj)
	if not obj then return nil end
	if obj:IsA("BasePart") then return obj end
	if obj:IsA("Model") then
		return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
	end
	return obj:FindFirstChildWhichIsA("BasePart", true)
end

local function smoothMoveTo(targetPos, offset)
	local _, root = getCharacterData()
	if not root then return end
	offset = offset or Vector3.new(0, 3, 0)
	local goal = targetPos + offset
	local dist = (goal - root.Position).Magnitude
	local steps = math.max(1, math.ceil(dist / (Config.MoveSpeed * 0.05)))
	for i = 1, steps do
		_, root = getCharacterData()
		if not root then break end
		local nextPos = root.Position:Lerp(goal, i / steps)
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = CFrame.new(nextPos)
		task.wait(0.03)
	end
end

local function triggerPromptsNear(pos, radius)
	radius = radius or 18
	for _, prompt in ipairs(Workspace:GetDescendants()) do
		if prompt:IsA("ProximityPrompt") and prompt.Enabled then
			local part = getBasePart(prompt.Parent)
			if part and (part.Position - pos).Magnitude <= radius then
				pcall(function()
					fireproximityprompt(prompt)
				end)
			end
		end
	end
end

local function invokeComm(...)
	local args = { ... }
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	if remotes and remotes:FindFirstChild("CommF_") then
		return pcall(function()
			return remotes.CommF_:InvokeServer(unpack(args))
		end)
	end
	return false
end

-- =====================================================================
-- TAB 1: FRUIT & RƯƠNG
-- =====================================================================
local Tab1 = createTab(1, "Fruit/Rương")

local function isChest(obj)
	local n = string.lower(obj.Name)
	return string.find(n, "chest", 1, true) ~= nil or string.find(n, "ruong", 1, true) ~= nil
end

local function isFruit(obj)
	local n = string.lower(obj.Name)
	if obj:IsA("Tool") then
		return string.find(n, "fruit", 1, true) ~= nil or obj:FindFirstChild("Handle") ~= nil
	end
	return string.find(n, "fruit", 1, true) ~= nil and obj:FindFirstChild("Handle") ~= nil
end

local function applyFixLag(enabled)
	if not enabled then return end
	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 9e9
	for _, v in ipairs(Lighting:GetChildren()) do
		if v:IsA("PostEffect") or v:IsA("Atmosphere") then
			v.Enabled = false
		end
	end
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Material = Enum.Material.SmoothPlastic
			obj.Reflectance = 0
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") then
			obj.Enabled = false
		elseif obj:IsA("Decal") or obj:IsA("Texture") then
			obj.Transparency = 1
		end
	end
end

local function attachESP(targetPart, text, color, tag)
	if not targetPart then return end
	local existing = targetPart:FindFirstChild("AppleESP_" .. tag)
	if existing then
		local lbl = existing:FindFirstChildOfClass("TextLabel")
		if lbl then lbl.Text = text end
		return
	end
	local bg = Instance.new("BillboardGui")
	bg.Name = "AppleESP_" .. tag
	bg.Adornee = targetPart
	bg.Size = UDim2.new(0, 140, 0, 26)
	bg.StudsOffset = Vector3.new(0, 2.5, 0)
	bg.AlwaysOnTop = true
	bg.Parent = targetPart

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = color
	label.TextStrokeTransparency = 0.2
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.Parent = bg
end

local function refreshESP()
	for _, d in ipairs(Workspace:GetDescendants()) do
		if d:IsA("BillboardGui") and string.find(d.Name, "AppleESP_", 1, true) then
			if (not Config.ChestESP and string.find(d.Name, "Chest"))
				or (not Config.FruitESP and string.find(d.Name, "Fruit")) then
				d:Destroy()
			end
		end
	end

	local _, root = getCharacterData()
	if not root then return end

	for _, obj in ipairs(Workspace:GetChildren()) do
		if Config.ChestESP and isChest(obj) then
			local part = getBasePart(obj)
			if part then
				local dist = math.floor((part.Position - root.Position).Magnitude)
				attachESP(part, string.format("[Rương] %dm", dist), Color3.fromRGB(255, 215, 64), "Chest")
			end
		end
		if Config.FruitESP and isFruit(obj) then
			local part = obj:FindFirstChild("Handle") or getBasePart(obj)
			if part then
				local dist = math.floor((part.Position - root.Position).Magnitude)
				attachESP(part, string.format("[Trái] %s (%dm)", obj.Name, dist), Color3.fromRGB(115, 255, 160), "Fruit")
			end
		end
	end
end

local function findNearestWorkspaceItem(predicate)
	local _, root = getCharacterData()
	if not root then return nil end
	local bestPart, bestDist = nil, math.huge
	for _, obj in ipairs(Workspace:GetChildren()) do
		if predicate(obj) then
			local part = obj:FindFirstChild("Handle") or getBasePart(obj)
			if part then
				local d = (part.Position - root.Position).Magnitude
				if d < bestDist then
					bestDist = d
					bestPart = part
				end
			end
		end
	end
	return bestPart
end

createToggle(Tab1, "Fix Lag", "FixLag", applyFixLag)
createToggle(Tab1, "ESP Rương Tiền", "ChestESP", refreshESP)
createToggle(Tab1, "ESP Trái", "FruitESP", refreshESP)
createToggle(Tab1, "Auto Nhặt Rương", "AutoChest")
createToggle(Tab1, "Auto Nhặt Trái", "AutoFruit")

-- =====================================================================
-- TAB 2: FARM MOB & QUEST
-- =====================================================================
local Tab2 = createTab(2, "Mob/Quest")

local function equipWeapon()
	local char = LocalPlayer.Character
	if not char or char:FindFirstChildOfClass("Tool") then return end
	local backpack = LocalPlayer:FindFirstChild("Backpack")
	if backpack then
		local tool = backpack:FindFirstChildOfClass("Tool")
		if tool and char:FindFirstChildOfClass("Humanoid") then
			char:FindFirstChildOfClass("Humanoid"):EquipTool(tool)
		end
	end
end

local function findNearestQuestNPC()
	local _, root = getCharacterData()
	if not root then return nil end
	local bestPart, bestDist = nil, math.huge
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("Model") and obj ~= LocalPlayer.Character then
			local n = string.lower(obj.Name)
			if string.find(n, "quest", 1, true) or string.find(n, "nhiem", 1, true) then
				local part = getBasePart(obj)
				if part then
					local d = (part.Position - root.Position).Magnitude
					if d < bestDist then
						bestDist = d
						bestPart = part
					end
				end
			end
		end
	end
	return bestPart
end

local function findNearestMob(nameFilter)
	local _, root = getCharacterData()
	if not root then return nil, nil end
	local bestModel, bestRoot, bestDist = nil, nil, math.huge

	local searchContainer = Workspace:FindFirstChild("Enemies")
		or Workspace:FindFirstChild("Mobs")
		or Workspace

	for _, obj in ipairs(searchContainer:GetDescendants()) do
		if obj:IsA("Model") and obj ~= LocalPlayer.Character and not Players:GetPlayerFromCharacter(obj) then
			local hum = obj:FindFirstChildOfClass("Humanoid")
			local mRoot = obj:FindFirstChild("HumanoidRootPart") or getBasePart(obj)
			if hum and hum.Health > 0 and mRoot then
				local n = string.lower(obj.Name)
				local passFilter = (not nameFilter) or string.find(n, string.lower(nameFilter), 1, true) ~= nil
				if passFilter and not string.find(n, "quest", 1, true) and not string.find(n, "shop", 1, true) then
					local d = (mRoot.Position - root.Position).Magnitude
					if d < bestDist then
						bestDist = d
						bestModel = obj
						bestRoot = mRoot
					end
				end
			end
		end
	end
	return bestModel, bestRoot
end

createToggle(Tab2, "Auto Nhận Quest", "AutoQuest")
createToggle(Tab2, "Auto Farm Mob", "AutoFarmMob")

-- =====================================================================
-- TAB 3: DI CHUYỂN (NOCLIP, FLY, ĐI TRÊN NƯỚC)
-- =====================================================================
local Tab3 = createTab(3, "Di Chuyển")

RunService.Stepped:Connect(function()
	if not Config.Noclip then return end
	local char = LocalPlayer.Character
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") and part.CanCollide then
			part.CanCollide = false
		end
	end
end)

local flyBV, flyBG
local function toggleFly(state)
	local _, root, hum = getCharacterData()
	if not state then
		if flyBV then flyBV:Destroy(); flyBV = nil end
		if flyBG then flyBG:Destroy(); flyBG = nil end
		if hum then hum.PlatformStand = false end
		return
	end
	if not root or not hum then return end
	hum.PlatformStand = true

	flyBG = Instance.new("BodyGyro")
	flyBG.P = 9e4
	flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	flyBG.CFrame = root.CFrame
	flyBG.Parent = root

	flyBV = Instance.new("BodyVelocity")
	flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	flyBV.Velocity = Vector3.zero
	flyBV.Parent = root
end

RunService.RenderStepped:Connect(function()
	if not Config.Fly then return end
	local _, root, hum = getCharacterData()
	if not root or not hum or not flyBV or not flyBG then return end

	local cam = Workspace.CurrentCamera
	local moveDir = hum.MoveDirection
	local vertical = 0
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		vertical = 1
	elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		vertical = -1
	end

	local vel = Vector3.new(moveDir.X, vertical, moveDir.Z)
	if vel.Magnitude > 0 then
		vel = vel.Unit * Config.FlySpeed
	end
	flyBV.Velocity = vel
	flyBG.CFrame = cam.CFrame
end)

local waterPlatform = Instance.new("Part")
waterPlatform.Name = "AppleHub_WaterWalk"
waterPlatform.Size = Vector3.new(18, 1, 18)
waterPlatform.Anchored = true
waterPlatform.CanCollide = false
waterPlatform.Transparency = 1
waterPlatform.Parent = Workspace

local function toggleWalkOnWater(state)
	waterPlatform.CanCollide = state
	if not state then
		waterPlatform.Position = Vector3.new(0, -9999, 0)
	end
end

RunService.Heartbeat:Connect(function()
	if not Config.WalkOnWater then return end
	local _, root = getCharacterData()
	if not root then return end

	local rayOrigin = root.Position + Vector3.new(0, 5, 0)
	local rayResult = Workspace:Raycast(rayOrigin, Vector3.new(0, -25, 0))
	if rayResult then
		local hit = rayResult.Instance
		local isWater = (hit:IsA("Terrain") and rayResult.Material == Enum.Material.Water)
			or string.find(string.lower(hit.Name), "water", 1, true) ~= nil
		if isWater then
			waterPlatform.CanCollide = true
			waterPlatform.Position = Vector3.new(root.Position.X, rayResult.Position.Y - 0.4, root.Position.Z)
			return
		end
	end
	waterPlatform.CanCollide = false
end)

createToggle(Tab3, "Noclip (Xuyên Tường)", "Noclip")
createToggle(Tab3, "Fly (Bay)", "Fly", toggleFly)
createToggle(Tab3, "Đi Trên Nước", "WalkOnWater", toggleWalkOnWater)

-- =====================================================================
-- TAB 4: ITEMS SEA 1 -> SEA 3
-- =====================================================================
local Tab4 = createTab(4, "Sea 1-3")

createSectionLabel(Tab4, "Dịch Chuyển Nhanh Sea")
createButton(Tab4, "TP Sea 1 (Old World)", function() invokeComm("TravelMain"); showPopup("Đang dịch chuyển Sea 1...") end)
createButton(Tab4, "TP Sea 2 (Dressrosa)", function() invokeComm("TravelDressrosa"); showPopup("Đang dịch chuyển Sea 2...") end)
createButton(Tab4, "TP Sea 3 (Zou)", function() invokeComm("TravelZou"); showPopup("Đang dịch chuyển Sea 3...") end)

createSectionLabel(Tab4, "Sea 1 Items")
createToggle(Tab4, "Auto Saber (Shanks)", "AutoSaber")
createToggle(Tab4, "Auto Pole v1 (Thunder God)", "AutoPoleV1")
createButton(Tab4, "Mua Haki / Geppo / Soru", function()
	invokeComm("BuyHaki", "Buso")
	invokeComm("BuyHaki", "Geppo")
	invokeComm("BuyHaki", "Soru")
	showPopup("Đã gửi lệnh mua Haki/Geppo/Soru")
end)

createSectionLabel(Tab4, "Sea 2 Items")
createToggle(Tab4, "Auto Bartilo Quest", "AutoBartilo")
createToggle(Tab4, "Auto Rengoku (Awakened Ice)", "AutoRengoku")
createButton(Tab4, "Mở Khóa Race V2 / V3", function()
	invokeComm("Alchemist", "1")
	invokeComm("Alchemist", "2")
	invokeComm("Wenlocktoad", "1")
	invokeComm("Wenlocktoad", "2")
	showPopup("Đã gửi lệnh mở khóa Race V2/V3")
end)

createSectionLabel(Tab4, "Sea 3 Items")
createToggle(Tab4, "Auto Dark Dagger (rip_indra)", "AutoDarkDagger")
createToggle(Tab4, "Auto Yama & Tushita", "AutoTushitaYama")
createToggle(Tab4, "Auto Cursed Dual Katana (CDK)", "AutoCDK")
createToggle(Tab4, "Auto Soul Guitar", "AutoSoulGuitar")

-- =====================================================================
-- TAB 5: INFO ('scrip của bảo an k13') + TÙY CHỈNH MENU & POP-UP
-- =====================================================================
local Tab5 = createTab(5, "Info")

local InfoCard = Instance.new("Frame")
InfoCard.Size = UDim2.new(1, 0, 0, 108)
InfoCard.BackgroundColor3 = Themes[Config.ThemeName].Card
InfoCard.Parent = Tab5
Instance.new("UICorner", InfoCard).CornerRadius = UDim.new(0, 8)
table.insert(infoCards, InfoCard)

local InfoTitle = Instance.new("TextLabel")
InfoTitle.Size = UDim2.new(1, -20, 0, 28)
InfoTitle.Position = UDim2.new(0, 10, 0, 6)
InfoTitle.BackgroundTransparency = 1
InfoTitle.Text = "🍎 APPLE HUB - THÔNG TIN"
InfoTitle.TextColor3 = Themes[Config.ThemeName].Soft
InfoTitle.Font = Enum.Font.GothamBold
InfoTitle.TextSize = 14
InfoTitle.TextXAlignment = Enum.TextXAlignment.Left
InfoTitle.Parent = InfoCard
table.insert(sectionLabels, InfoTitle)

local AuthorLabel = Instance.new("TextLabel")
AuthorLabel.Size = UDim2.new(1, -20, 0, 66)
AuthorLabel.Position = UDim2.new(0, 10, 0, 34)
AuthorLabel.BackgroundTransparency = 1
AuthorLabel.Text = "Cre / Dev: scrip của bảo an k13\nExecutor: Delta Executor\nHỗ trợ: Tùy chỉnh kích cỡ, màu, pop-up"
AuthorLabel.TextColor3 = Color3.fromRGB(235, 235, 242)
AuthorLabel.Font = Enum.Font.GothamSemibold
AuthorLabel.TextSize = 12
AuthorLabel.TextWrapped = true
AuthorLabel.TextXAlignment = Enum.TextXAlignment.Left
AuthorLabel.TextYAlignment = Enum.TextYAlignment.Top
AuthorLabel.Parent = InfoCard

createButton(Tab5, "Copy Credit: scrip của bảo an k13", function()
	if setclipboard then
		setclipboard("scrip của bảo an k13")
	end
	showPopup("Đã copy: scrip của bảo an k13", true)
end)

createSectionLabel(Tab5, "Tùy Chỉnh Kích Cỡ Menu")
createButton(Tab5, "Cỡ Nhỏ (330x320)", function() applySize("Nhỏ") end)
createButton(Tab5, "Cỡ Vừa (380x360)", function() applySize("Vừa") end)
createButton(Tab5, "Cỡ Lớn (445x410)", function() applySize("Lớn") end)

createSectionLabel(Tab5, "Tùy Chỉnh Màu Menu")
createButton(Tab5, "Màu Xanh Ngọc", function() applyTheme("Xanh Ngọc") end)
createButton(Tab5, "Màu Tím Neon", function() applyTheme("Tím Neon") end)
createButton(Tab5, "Màu Đỏ Táo", function() applyTheme("Đỏ Táo") end)
createButton(Tab5, "Màu Vàng Cam", function() applyTheme("Vàng Cam") end)

createSectionLabel(Tab5, "Tùy Chỉnh Pop-up")
createToggle(Tab5, "Pop-up Thông Báo", "PopupEnabled", function(state)
	showPopup(state and "Đã bật Pop-up thông báo" or "Đã tắt Pop-up thông báo", true)
end)
createButton(Tab5, "Test Pop-up (scrip của bảo an k13)", function()
	showPopup("Xin chào! scrip của bảo an k13 đang hoạt động.", true)
end)
createButton(Tab5, "Reset Menu Về Mặc Định", function()
	Config.PopupEnabled = true
	MainFrame.Position = UDim2.new(0.05, 0, 0.18, 0)
	applyTheme("Xanh Ngọc")
	applySize("Vừa")
	showPopup("Đã reset menu về mặc định", true)
end)

-- =====================================================================
-- VÒNG LẶP AUTO CHÍNH
-- =====================================================================
local function farmSpecificBoss(bossKeyword)
	local mobModel, mobRoot = findNearestMob(bossKeyword)
	local _, root = getCharacterData()
	if mobModel and mobRoot and root then
		equipWeapon()
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = CFrame.new(mobRoot.Position + Vector3.new(0, Config.AttackDistance, 0), mobRoot.Position)
		local char = LocalPlayer.Character
		local tool = char and char:FindFirstChildOfClass("Tool")
		if tool then
			pcall(function() tool:Activate() end)
		end
		return true
	end
	return false
end

task.spawn(function()
	showPopup("Apple Hub v4 sẵn sàng - scrip của bảo an k13", true)
	while true do
		if Config.ChestESP or Config.FruitESP then
			pcall(refreshESP)
		end

		-- Tab 1: Fruit & Rương
		if Config.AutoFruit then
			local part = findNearestWorkspaceItem(isFruit)
			if part then
				smoothMoveTo(part.Position)
				triggerPromptsNear(part.Position, 18)
			end
		elseif Config.AutoChest then
			local part = findNearestWorkspaceItem(isChest)
			if part then
				smoothMoveTo(part.Position)
				triggerPromptsNear(part.Position, 18)
			end
		end

		-- Tab 2: Quest & Farm Mob
		if Config.AutoQuest then
			local questGui = LocalPlayer.PlayerGui:FindFirstChild("Main")
			local hasActiveQuest = questGui and questGui:FindFirstChild("Quest") and questGui.Quest.Visible
			if not hasActiveQuest then
				local npcPart = findNearestQuestNPC()
				if npcPart then
					smoothMoveTo(npcPart.Position, Vector3.new(0, 2, 3))
					triggerPromptsNear(npcPart.Position, 16)
				end
			end
		end

		if Config.AutoFarmMob then
			farmSpecificBoss(nil)
		end

		-- Tab 4: Auto Items Sea 1 - 3
		if Config.AutoSaber then
			invokeComm("ProQuestProgress", "RichSon")
			farmSpecificBoss("Saber Expert")
		end
		if Config.AutoPoleV1 then
			farmSpecificBoss("Thunder God")
		end
		if Config.AutoBartilo then
			invokeComm("BartiloQuestProgress", "Bartilo")
			farmSpecificBoss("Swan Pirate")
		end
		if Config.AutoRengoku then
			farmSpecificBoss("Awakened Ice Admiral")
		end
		if Config.AutoDarkDagger then
			farmSpecificBoss("rip_indra")
		end
		if Config.AutoTushitaYama then
			invokeComm("EliteHunter")
			if not farmSpecificBoss("Longma") then
				farmSpecificBoss("Deandre")
			end
		end
		if Config.AutoCDK then
			invokeComm("CDKQuest", "Progress", "Good")
			invokeComm("CDKQuest", "Progress", "Evil")
		end
		if Config.AutoSoulGuitar then
			invokeComm("gravestoneEvent", 2)
			farmSpecificBoss("Soul Reaper")
		end

		task.wait(Config.ScanInterval)
	end
end)
