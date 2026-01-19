local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- ================= TOGGLE GUI =================

if _G.HitboxGUI then
	_G.HitboxGUI:Destroy()
	_G.HitboxGUI = nil
	print("GUI destruida ❌")
	return
end

-- ================= CONFIG =================

local HitboxSize = 3
local DistanceInFront = 3.5
local IsRunning = false
local OriginalCFrames = {}
local OriginalSizes = {}

-- ================= FUNCIONES =================

local function SaveOriginal(player)
	if player.Character and not OriginalCFrames[player] then
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		if root then
			OriginalCFrames[player] = root.CFrame
			OriginalSizes[player] = root.Size
		end
	end
end

local function RestoreOriginal(player)
	if player.Character and OriginalCFrames[player] then
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		if root then
			root.CFrame = OriginalCFrames[player]
			root.Size = OriginalSizes[player]
			OriginalCFrames[player] = nil
			OriginalSizes[player] = nil
		end
	end
end

local function HasAnyTool(player)
	if player:FindFirstChild("Backpack") then
		for _, i in ipairs(player.Backpack:GetChildren()) do
			if i:IsA("Tool") then return true end
		end
	end
	if player.Character then
		for _, i in ipairs(player.Character:GetChildren()) do
			if i:IsA("Tool") then return true end
		end
	end
	return false
end

local function ApplyHitboxLoop()
	local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not myRoot then return end

	local frontCF = myRoot.CFrame * CFrame.new(0,0,-DistanceInFront)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and HasAnyTool(plr) and plr.Character then
			local root = plr.Character:FindFirstChild("HumanoidRootPart")
			if root then
				SaveOriginal(plr)
				root.CFrame = frontCF
				root.Size = Vector3.new(HitboxSize, HitboxSize, HitboxSize)
				root.Transparency = 1
				root.CanCollide = false
			end
		end
	end
end

local function DeactivateAll()
	for _, plr in ipairs(Players:GetPlayers()) do
		RestoreOriginal(plr)
	end
end

-- ================= GUI =================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HitboxGUI"
ScreenGui.Parent = game.CoreGui
_G.HitboxGUI = ScreenGui

local Button = Instance.new("TextButton", ScreenGui)
Button.Size = UDim2.new(0,200,0,40)
Button.Position = UDim2.new(0,50,0,50)
Button.Text = "ATURDIR SHERIFFS"
Button.BackgroundColor3 = Color3.fromRGB(0,0,255)
Button.TextColor3 = Color3.fromRGB(255,255,255)
Button.Font = Enum.Font.SourceSansBold
Button.TextSize = 18
Button.Active = true
Button.Draggable = true
Instance.new("UICorner", Button).CornerRadius = UDim.new(0,8)

-- ================= BOTÓN =================

Button.MouseButton1Click:Connect(function()
	if IsRunning then return end
	IsRunning = true

	Button.Text = "ACTIVADO"
	Button.BackgroundColor3 = Color3.fromRGB(0,200,255)

	loadstring(game:HttpGet(
		"https://raw.githubusercontent.com/davidsebas348-hub/Simular-F/refs/heads/main/F",
		true
	))()

	local StartTime = tick()
	local conn
	conn = RunService.RenderStepped:Connect(function()
		if tick() - StartTime >= 3 then
			conn:Disconnect()
			DeactivateAll()
			Button.Text = "ATURDIR SHERIFFS"
			Button.BackgroundColor3 = Color3.fromRGB(0,0,255)
			IsRunning = false
		else
			ApplyHitboxLoop()
		end
	end)
end)

print("GUI creada ✅")
