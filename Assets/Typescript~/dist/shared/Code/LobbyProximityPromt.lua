-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local Game = require("AirshipPackages/@Easy/Core/Shared/Game").Game
local ColorUtil = require("AirshipPackages/@Easy/Core/Shared/Util/ColorUtil").ColorUtil
--▼ AirshipBehaviour Component 'Code/LobbyProximityPromt@PromptExample' (65029479bb38fc3ab669cdfd408e72203606e459) ▼
local PromptExample
do
	PromptExample = setmetatable({}, {
		__tostring = function()
			return "PromptExample"
		end,
	})
	PromptExample.__index = PromptExample
	PromptExample["@AirshipObject"] = "AirshipBehaviour"
	PromptExample["@AirshipTypes"] = { "Code/LobbyProximityPromt@PromptExample" }
	function PromptExample:constructor()
	end
	function PromptExample:Start()
		self.prompt.onActivated:Connect(function()
			print("Activated prompt")
			Game.localPlayer:SendMessage(ColorUtil:ColoredText(Color.red, "Sorry, not ready yet!"))
		end)
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = PromptExample,
}
