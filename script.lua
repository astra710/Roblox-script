local UserInputService = game:GetService("UserInputService")
local parryEvent = game.ReplicatedStorage:WaitForChild("ParryEvent")

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	
	if input.KeyCode == Enum.KeyCode.F then
		parryEvent:FireServer()
	end
end)

local parryEvent = game.ReplicatedStorage:WaitForChild("ParryEvent")

parryEvent.OnServerEvent:Connect(function(player)
	local character = player.Character
	if not character then return end
	
	character:SetAttribute("Parry", true)
	
	task.wait(0.4) -- waktu parry aktif
	
	character:SetAttribute("Parry", false)
end)
