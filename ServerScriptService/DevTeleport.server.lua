local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local TARGETS_FOLDER_NAME = "TeleportTargets"
local HEIGHT_OFFSET = 4

-- Add user IDs here for developers. The creator of a user-owned game is allowed automatically.
local ADMIN_USER_IDS = {}

local TARGET_NAMES = {
	statue = "Statue",
	bags = "Bags",
	["challenge-end"] = "ChallengeEnd",
}

local function isAdmin(player)
	if table.find(ADMIN_USER_IDS, player.UserId) then
		return true
	end

	return game.CreatorType == Enum.CreatorType.User
		and player.UserId == game.CreatorId
end

local function getTargetCFrame(target)
	if target:IsA("BasePart") then
		return target.CFrame
	end

	if target:IsA("Model") then
		return target:GetPivot()
	end

	return nil
end

local function teleportPlayer(player, targetKey)
	local targetName = TARGET_NAMES[targetKey]
	if not targetName then
		warn(("Unknown teleport destination %q from %s"):format(targetKey, player.Name))
		return
	end

	local targetsFolder = Workspace:FindFirstChild(TARGETS_FOLDER_NAME)
	local target = targetsFolder and targetsFolder:FindFirstChild(targetName)
	if not target then
		warn(("Missing Workspace.%s.%s teleport marker"):format(TARGETS_FOLDER_NAME, targetName))
		return
	end

	local targetCFrame = getTargetCFrame(target)
	if not targetCFrame then
		warn(("Teleport marker %s must be a BasePart or Model"):format(target:GetFullName()))
		return
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not character or not humanoid or humanoid.Health <= 0 then
		return
	end

	character:PivotTo(targetCFrame + Vector3.new(0, HEIGHT_OFFSET, 0))
end

local function connectPlayer(player)
	player.Chatted:Connect(function(message)
		local targetKey = message:lower():match("^!tp%s+(%S+)%s*$")
		if not targetKey or not isAdmin(player) then
			return
		end

		teleportPlayer(player, targetKey)
	end)
end

Players.PlayerAdded:Connect(connectPlayer)

for _, player in Players:GetPlayers() do
	connectPlayer(player)
end
