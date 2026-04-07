task.wait(3)

local tween = game:GetService("TweenService")
local replicatedstorage = game:GetService("ReplicatedStorage")
local serverstorage = game:GetService("ServerStorage")

local objects = game.ServerStorage:GetChildren()
table.remove(objects,3)

function mapSetup(number)
	
	local playMap = objects[number]:Clone()
	playMap.Parent = game.Workspace
	playMap.Position = Vector3.new(500,0,0)
	playMap.Anchored = true
	
	local tsunamiWave = serverstorage.TsunamiWave:Clone()
	tsunamiWave.Parent = game.Workspace
	tsunamiWave.Position = Vector3.new(700,-5,0)
	
	local animInfo = TweenInfo.new(30, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
	local waveAnim = tween:Create(tsunamiWave,animInfo,{Position = Vector3.new(300,0,0)})
	waveAnim:Play()
	
	tsunamiWave.Touched:Connect(function(hit)
		if hit.Parent:FindFirstChild("Humanoid") then
			hit.Parent.Humanoid.Health = 0
		end
	end)
	
	waveAnim.Completed:Wait()

	playMap:Destroy()
	tsunamiWave:Destroy()
	replicatedstorage.tpBack:FireAllClients()
	
end

while true do
	
	replicatedstorage.startTimer:FireAllClients()
	task.wait(10)
	mapSetup(math.random(3,3))
	
end