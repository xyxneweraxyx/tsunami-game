local replicatedstorage = game:GetService("ReplicatedStorage")
local button = script.Parent

button.MouseButton1Click:Connect(function()
	
	local coins = game.Players.LocalPlayer.leaderstats.Coins
	
	if coins.Value >= 20 then
		coins.Value -= 20
		local gravityCoil = replicatedstorage["Gravity Coil"]:Clone()
		gravityCoil.Parent = game.Players.LocalPlayer.Backpack
	end
	
end)