game.Players.PlayerAdded:Connect(function(player)

	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"

	local coins = Instance.new("IntValue", leaderstats)
	coins.Name = "Coins"
	coins.Value = 0
	
	local survivals = Instance.new("IntValue", leaderstats)
	survivals.Name = "Survivals"
	survivals.Value = 0

end)

