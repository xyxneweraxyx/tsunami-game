local replicatedstorage = game:GetService("ReplicatedStorage")
local button = script.Parent
local screen = button.Parent

screen.Frame.Visible = false

button.MouseButton1Click:Connect(function()
	screen.Frame.Visible = not screen.Frame.Visible
end)

replicatedstorage.startTimer.OnClientEvent:Connect(function()
	task.wait(10)
	screen.Frame.Visible = false
end)
