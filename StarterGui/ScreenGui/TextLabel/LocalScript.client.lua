local replicatedstorage = game:GetService("ReplicatedStorage")
local text = script.Parent

function timerCountdown(seconds)

	local timer = seconds
	while timer > 0 do

		task.wait(1)
		timer -= 1
		text.Text = tostring(timer)

		if timer == 0 then
			game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(500,5,0)
		end

	end
end

replicatedstorage.startTimer.OnClientEvent:Connect(function()
	timerCountdown(10)
end)

replicatedstorage.tpBack.OnClientEvent:Connect(function()
	local playertotp = game.Players.LocalPlayer.Character.HumanoidRootPart
	if playertotp.CFrame.X > 300 then
		playertotp.CFrame = CFrame.new(0,5,0)
		game.Players.LocalPlayer.leaderstats.Coins.Value += 10
		game.Players.LocalPlayer.leaderstats.Survivals.Value += 1
	end
end)