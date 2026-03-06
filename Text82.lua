--------------------------------------------------
-- TOGGLE
--------------------------------------------------
if getgenv().AUTO_FOLLOW_SHERIFF then
	getgenv().AUTO_FOLLOW_SHERIFF = false
	return
end
getgenv().AUTO_FOLLOW_SHERIFF = true

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local DISTANCE = 1
local SheriffHeads = {}

--------------------------------------------------
-- buscar heads
--------------------------------------------------
local function getSheriffHeads()
	local heads = {}
	for _,player in pairs(Players:GetPlayers()) do
		if player.Team and player.Team.Name == "Sheriffs" then
			local model = workspace:FindFirstChild(player.Name)
			if model and model:IsA("Model") then
				local head = model:FindFirstChild("Head")
				if head then
					table.insert(heads, head)
				end
			end
		end
	end
	return heads
end

--------------------------------------------------
-- separar
--------------------------------------------------
local function separateHead(head)
	local weld = head:FindFirstChildWhichIsA("Motor6D")
	if weld then
		weld:Destroy()
	end
	head.Transparency = 1
	head.Size = Vector3.new(12,12,12)
	head.CanCollide = false
end

--------------------------------------------------
-- loop
--------------------------------------------------
task.spawn(function()
	while getgenv().AUTO_FOLLOW_SHERIFF do
		task.wait()
		
		if not LocalPlayer.Team or LocalPlayer.Team.Name ~= "Criminals" then
			continue
		end

		local character = LocalPlayer.Character
		if not character then continue end

		local hrp = character:FindFirstChild("HumanoidRootPart")
		if not hrp then continue end

		SheriffHeads = getSheriffHeads()

		for _,head in pairs(SheriffHeads) do
			separateHead(head)
			head.CFrame = hrp.CFrame * CFrame.new(0,0,-DISTANCE)
		end
	end
end)
