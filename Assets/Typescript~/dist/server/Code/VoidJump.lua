-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local Airship = require("AirshipPackages/@Easy/Core/Shared/Airship").Airship
local Game = require("AirshipPackages/@Easy/Core/Shared/Game").Game
local Bin = require("AirshipPackages/@Easy/Core/Shared/Util/Bin").Bin
local SetInterval = require("AirshipPackages/@Easy/Core/Shared/Util/Timer").SetInterval
--▼ AirshipBehaviour Component 'Code/VoidJump@VoidJump' (0395e1d242b648c134f3ec1fffa9f06fb8abf744) ▼
local VoidJump
do
	VoidJump = setmetatable({}, {
		__tostring = function()
			return "VoidJump"
		end,
	})
	VoidJump.__index = VoidJump
	VoidJump["@AirshipObject"] = "AirshipBehaviour"
	VoidJump["@AirshipTypes"] = { "Code/VoidJump@VoidJump" }
	function VoidJump:constructor()
		self.jumpYHeight = -10
		self.bounce = 10
		self.bin = Bin.new()
	end
	function VoidJump:Start()
		do
			self.bin:Add(SetInterval(0.1, function()
				self:CheckForVoid()
			end))
		end
	end
	function VoidJump:CheckForVoid()
		for character in Airship.Characters:GetCharacters() do
			if character.transform.position.y < self.jumpYHeight then
				character.movement:AddImpulse(Vector3.new(0, self.bounce, 0))
				self.audio:Play()
			end
		end
	end
	function VoidJump:OnDestroy()
		self.bin:Clean()
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = VoidJump,
}
