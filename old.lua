local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer


---

-- SETTINGS

local PASSWORD = "treddy"


---

-- GUI

local gui = Instance.new("ScreenGui")
gui.Name = "treddy"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui


---

-- LOGIN FRAME

local loginFrame = Instance.new("Frame")
loginFrame.Parent = gui
loginFrame.Size = UDim2.new(0,320,0,200)
loginFrame.Position = UDim2.new(0.5,-160,0.5,-100)
loginFrame.BackgroundColor3 = Color3.fromRGB(40,0,70)
loginFrame.BorderSizePixel = 0
loginFrame.Active = true

local loginCorner = Instance.new("UICorner")
loginCorner.CornerRadius = UDim.new(0,16)
loginCorner.Parent = loginFrame

RunService.RenderStepped:Connect(function()

local hue = 0.78 + math.sin(tick()) * 0.03  

loginFrame.BackgroundColor3 =  
	Color3.fromHSV(hue,0.8,0.35)

end)


---

-- TITLE

local title = Instance.new("TextLabel")
title.Parent = loginFrame
title.Size = UDim2.new(1,0,0,45)
title.BackgroundTransparency = 1
title.Text = "TREDDY EXECUTOR"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(1,1,1)


---

-- PASSWORD BOX

local passBox = Instance.new("TextBox")
passBox.Parent = loginFrame
passBox.Size = UDim2.new(0.8,0,0,40)
passBox.Position = UDim2.new(0.1,0,0.35,0)
passBox.PlaceholderText = "Password"
passBox.Text = ""
passBox.TextScaled = true
passBox.BackgroundColor3 = Color3.fromRGB(60,0,100)
passBox.TextColor3 = Color3.new(1,1,1)

local passCorner = Instance.new("UICorner")
passCorner.CornerRadius = UDim.new(0,12)
passCorner.Parent = passBox


---

-- LOGIN BUTTON

local loginButton = Instance.new("TextButton")
loginButton.Parent = loginFrame
loginButton.Size = UDim2.new(0.5,0,0,40)
loginButton.Position = UDim2.new(0.25,0,0.67,0)
loginButton.Text = "LOGIN"
loginButton.TextScaled = true
loginButton.Font = Enum.Font.GothamBold
loginButton.BackgroundColor3 = Color3.fromRGB(140,0,255)
loginButton.TextColor3 = Color3.new(1,1,1)

local loginCorner2 = Instance.new("UICorner")
loginCorner2.CornerRadius = UDim.new(0,12)
loginCorner2.Parent = loginButton


---

-- STATUS

local status = Instance.new("TextLabel")
status.Parent = loginFrame
status.Size = UDim2.new(1,0,0,20)
status.Position = UDim2.new(0,0,0.88,0)
status.BackgroundTransparency = 1
status.Text = "LOCKED"
status.TextScaled = true
status.Font = Enum.Font.GothamBold
status.TextColor3 = Color3.new(1,1,1)


---

-- MAIN FRAME

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,470,0,290)
frame.Position = UDim2.new(0.5,-235,0.5,-145)
frame.BackgroundColor3 = Color3.fromRGB(30,0,55)
frame.Visible = false
frame.BorderSizePixel = 0
frame.Active = true

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0,16)
frameCorner.Parent = frame

RunService.RenderStepped:Connect(function()

local hue = 0.8 + math.sin(tick()*2) * 0.03  

frame.BackgroundColor3 =  
	Color3.fromHSV(hue,0.8,0.3)

end)


---

-- FRAME TITLE

local frameTitle = Instance.new("TextLabel")
frameTitle.Parent = frame
frameTitle.Size = UDim2.new(1,0,0,42)
frameTitle.BackgroundColor3 = Color3.fromRGB(100,0,170)
frameTitle.Text = "TREDDY OWNER PANEL"
frameTitle.TextScaled = true
frameTitle.Font = Enum.Font.GothamBold
frameTitle.TextColor3 = Color3.new(1,1,1)


---

-- SCRIPT BOX

local scriptBox = Instance.new("TextBox")
scriptBox.Parent = frame
scriptBox.Size = UDim2.new(0.9,0,0,155)
scriptBox.Position = UDim2.new(0.05,0,0.18,0)
scriptBox.MultiLine = true
scriptBox.ClearTextOnFocus = false
scriptBox.TextXAlignment = Enum.TextXAlignment.Left
scriptBox.TextYAlignment = Enum.TextYAlignment.Top
scriptBox.TextSize = 18
scriptBox.Font = Enum.Font.Code
scriptBox.BackgroundColor3 = Color3.fromRGB(50,0,90)
scriptBox.TextColor3 = Color3.new(1,1,1)
scriptBox.Text = "-- print('hello')"

local scriptCorner = Instance.new("UICorner")
scriptCorner.CornerRadius = UDim.new(0,12)
scriptCorner.Parent = scriptBox


---

-- EXECUTE BUTTON

local execute = Instance.new("TextButton")
execute.Parent = frame
execute.Size = UDim2.new(0.4,0,0,42)
execute.Position = UDim2.new(0.05,0,0.82,0)
execute.Text = "EXECUTE"
execute.TextScaled = true
execute.Font = Enum.Font.GothamBold
execute.BackgroundColor3 = Color3.fromRGB(150,0,255)
execute.TextColor3 = Color3.new(1,1,1)

local execCorner = Instance.new("UICorner")
execCorner.CornerRadius = UDim.new(0,12)
execCorner.Parent = execute


---

-- EXEC STATUS

local execStatus = Instance.new("TextLabel")
execStatus.Parent = frame
execStatus.Size = UDim2.new(0.45,0,0,42)
execStatus.Position = UDim2.new(0.5,0,0.82,0)
execStatus.BackgroundTransparency = 1
execStatus.Text = "READY"
execStatus.TextScaled = true
execStatus.Font = Enum.Font.GothamBold
execStatus.TextColor3 = Color3.new(1,1,1)


---

-- OPEN BUTTON

local openButton = Instance.new("TextButton")
openButton.Parent = gui
openButton.Size = UDim2.new(0,100,0,40)
openButton.Position = UDim2.new(0,20,0.5,-20)
openButton.BackgroundColor3 = Color3.fromRGB(140,0,255)
openButton.Text = "Treddy"
openButton.TextScaled = true
openButton.Font = Enum.Font.GothamBold
openButton.TextColor3 = Color3.new(1,1,1)
openButton.Visible = false
openButton.Active = true

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0,12)
openCorner.Parent = openButton


---

-- DRAG SYSTEM

local function makeDraggable(obj)

local dragging = false  
local dragStart  
local startPos  

obj.InputBegan:Connect(function(input)  

	if input.UserInputType == Enum.UserInputType.MouseButton1  
	or input.UserInputType == Enum.UserInputType.Touch then  

		dragging = true  
		dragStart = input.Position  
		startPos = obj.Position  

		input.Changed:Connect(function()  

			if input.UserInputState ==  
				Enum.UserInputState.End then  

				dragging = false  
			end  
		end)  
	end  
end)  

UIS.InputChanged:Connect(function(input)  

	if dragging and (  
		input.UserInputType ==  
		Enum.UserInputType.MouseMovement  
		or input.UserInputType ==  
		Enum.UserInputType.Touch  
	) then  

		local delta = input.Position - dragStart  

		obj.Position = UDim2.new(  
			startPos.X.Scale,  
			startPos.X.Offset + delta.X,  
			startPos.Y.Scale,  
			startPos.Y.Offset + delta.Y  
		)  
	end  
end)

end

makeDraggable(loginFrame)
makeDraggable(frame)
makeDraggable(openButton)


---

-- LOGIN

loginButton.MouseButton1Click:Connect(function()

if passBox.Text == PASSWORD then  

	status.Text = "ACCESS GRANTED"  
	status.TextColor3 =  
		Color3.fromRGB(120,255,120)  

	task.wait(0.5)  

	loginFrame.Visible = false  
	frame.Visible = true  
	openButton.Visible = true  

	pcall(function()  

		StarterGui:SetCore(  
			"SendNotification",  
			{  
				Title = "Treddy",  
				Text = "Executor Loaded",  
				Duration = 5  
			}  
		)  
	end)  

else  

	status.Text = "WRONG PASSWORD"  
	status.TextColor3 =  
		Color3.fromRGB(255,80,80)  
end

end)


---

-- OPEN/CLOSE

openButton.MouseButton1Click:Connect(function()

frame.Visible = not frame.Visible

end)


---

-- EXECUTION

execute.MouseButton1Click:Connect(function()

local code = scriptBox.Text  

execStatus.Text = "RUNNING..."  
execStatus.TextColor3 =  
	Color3.fromRGB(255,255,120)  

-------------------------------------------------  
-- REQUIRE()  
-------------------------------------------------  

local requireId =  
	code:match("^require%((%d+)%)$")  
	or  
	code:match("^require%((%d+)%)%(%s*%)$")  

if requireId then  

	requireId = tonumber(requireId)  

	local success, result = pcall(function()  

		local module = require(requireId)  

		if typeof(module) == "function" then  
			module()  
		end  

		return module  
	end)  

	if success then  

		execStatus.Text = "MODULE LOADED"  
		execStatus.TextColor3 =  
			Color3.fromRGB(120,255,120)  

	else  

		execStatus.Text = "MODULE ERROR"  
		execStatus.TextColor3 =  
			Color3.fromRGB(255,80,80)  

		warn(result)  
	end  

	return  
end  

-------------------------------------------------  
-- LUA / LOADSTRING  
-------------------------------------------------  

local success, result = pcall(function()  

	local func, err = loadstring(code)  

	if not func then  
		error(err)  
	end  

	return func()  
end)  

if success then  

	execStatus.Text = "SUCCESS"  
	execStatus.TextColor3 =  
		Color3.fromRGB(120,255,120)  

else  

	execStatus.Text = "ERROR"  
	execStatus.TextColor3 =  
		Color3.fromRGB(255,80,80)  

	warn(result)  
end

end)