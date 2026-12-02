local door = script.Parent
local TweenService = game:GetService("TweenService")
local angle = Instance.new("NumberValue")
local openGoal = {Value = -90}
local closeGoal = {Value = 0}
local tweenInfo = TweenInfo.new(.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
door:SetAttribute("Opened",false)
local closedPivot = door:GetPivot()

door.Touched:Connect(function()
	if door:GetAttribute("Opened") == false then
		door:SetAttribute("Opened",true)
		local tween = TweenService:Create(angle,tweenInfo,openGoal)
		tween:Play()
		tween.Completed:Wait()
		task.wait(2)
		door:SetAttribute("Opened", false)
		tween = TweenService:Create(angle,tweenInfo,closeGoal)
		tween:Play()
		tween.Completed:Wait()
	end
end)

angle:GetPropertyChangedSignal("Value"):Connect(function()
	door:PivotTo(closedPivot*CFrame.Angles(0,math.rad(angle.Value),0))
end)
