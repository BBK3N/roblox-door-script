local prompt = script.Parent
local door = prompt.Parent
door:SetAttribute("Open", false)
local TweenService = game:GetService("TweenService")
local tweenInfo = TweenInfo.new(.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
local busy = false
local angle = Instance.new("NumberValue")
angle.Value = 0
local closeSound = prompt.closeSound
local openSound = prompt.openSound
prompt.HoldDuration = 0.2
prompt.ActionText = "Open"
local closedPivot = door:GetPivot()

local openGoal = {
	Value = -90
}
local closeGoal = {
	Value = 0
}


prompt.Triggered:Connect(function()
	print("Open BEFORE interaction:", door:GetAttribute("Open"))
	if door:GetAttribute("Open") then
		prompt.ActionText = "Open"
		if busy then return end
		print("MAIN SCRIPT: CLOSING")
		door:SetAttribute("Open", false)
		busy = true
		door.CanCollide = false
		closeSound:Play()
		local tween = TweenService:Create(angle,tweenInfo,closeGoal)
		tween:Play()
		tween.Completed:Wait()
		busy = false
		door.CanCollide = true
	elseif door:GetAttribute("Open") == false then
		prompt.ActionText = "Close"
		if busy then return end
		print("MAIN SCRIPT: OPENING")
		door:SetAttribute("Open", true)
		busy = true
		door.CanCollide = false
		openSound:Play()
		local tween = TweenService:Create(angle,tweenInfo,openGoal)
		tween:Play()
		tween.Completed:Wait()
		busy = false
		door.CanCollide = true
	end
end)

angle:GetPropertyChangedSignal("Value"):Connect(function()
	door:PivotTo(closedPivot*CFrame.Angles(0,math.rad(angle.Value),0))
end)


