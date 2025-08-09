-- @ScriptType: ModuleScript



-- Speaker Name, Main Text, Option Name, Option Completed
export type DialougeType = {
	
	speakerName : string;
	
	mainText : string;
	
	optionName : string;
	optionButton : boolean;
	optionCompleted : () -> ();
	
}


local GUI = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local DialougeUI = GUI:WaitForChild("Dialouge")

local TweenService = game:GetService("TweenService")

local DialougeSettings = require(script.DialougeSettings)

-- UI Elements
local NameText = DialougeUI.Frame.Text.NameText

local MainBodyText = DialougeUI.Frame.Text.MainBodyText.TextBody
local Option = DialougeUI.Frame.Buttons.Option
local Leave = DialougeUI.Frame.Buttons.Leave

local Dialouge = {}
Dialouge.__index = Dialouge

local function TypeWrite(object : TextLabel, text : string)
	
	local sounds = script.Sounds.Typewriter:GetChildren()	
	
	-- set sound settings
	for _, v in pairs(sounds) do
		
		if v:IsA("Sound") then
			
			v.Volume = 0.05
			
		end
		
	end
	
	for i = 1, #text, 1 do
		
		local nextChar = string.sub(text, 1, i)
		local prevChar = string.sub(nextChar, -1)
		
		object.Text = nextChar
		sounds[math.random(1, #sounds)]:Play()
		
		if prevChar == "," or prevChar == "." or prevChar == ":" or prevChar == ";" or prevChar == "!" or prevChar == "?" then

			task.wait(DialougeSettings.CommaWait)
			
		else
			
			task.wait(DialougeSettings.TypeWait)
			
		end
		
	end
	
end

function Dialouge.New(info : DialougeType)
	
	local self = setmetatable(Dialouge, {})
	
	-- customisable settings
	self.speakerName = info.speakerName
	self.mainText = info.mainText
	self.OptionName = info.optionName
	self.OptionCompleted = info.optionCompleted
	self.OptionButtonBool = info.optionButton
	
	-- basic setup
	GUI.Dialouge.Enabled = true
	
	NameText.Text = self.speakerName
	
	if self.OptionButtonBool == true then

		Option.Text.Text = self.OptionName
		Leave.Position = UDim2.new(0.5, 0, 0.996, 0)
		
		Option.Visible = true
	
	else
		
		Option.Visible = false
		Leave.Position = UDim2.new(0.25, 0, 0.996, 0)
	
	end
	
	TypeWrite(MainBodyText, self.mainText)
	
	-- button stuff
	Option.Activated:Connect(function()

		if self.OptionButtonBool == true then
			
			script.Sounds.Click:Play()
			self.OptionCompleted()
			
		end

	end)
	
	Leave.Activated:Connect(function()

		script.Sounds.Click:Play()
		GUI.Dialouge.Enabled = false
	
	end)
	
	
	return self	
	
end

return Dialouge
