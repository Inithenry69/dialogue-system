-- @ScriptType: LocalScript
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Modules = ReplicatedStorage.Modules
local ClickDetector = workspace["Sitting NPC"].ClickDetector

local DialougeModule = require(Modules.Dialouge)

local TextLinesTwo : DialougeModule.DialougeType = {

	speakerName = workspace["Sitting NPC"].Name,

	mainText = "Ah... nothing like a quiet bench to watch the world go by.",

	optionButton = false

}

local TextLinesOne : DialougeModule.DialougeType = {

	speakerName = workspace["Sitting NPC"].Name,

	mainText = "Don't mind me, just resting these old bones.",

	optionButton = true,
	optionName = "Next",
	optionCompleted = function()

		DialougeModule.New(TextLinesTwo)

	end,

}

ClickDetector.MouseClick:Connect(function()

	DialougeModule.New(TextLinesOne)

end)
