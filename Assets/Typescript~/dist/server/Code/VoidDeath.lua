-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local Airship = require("AirshipPackages/@Easy/Core/Shared/Airship").Airship
local Game = require("AirshipPackages/@Easy/Core/Shared/Game").Game
local Bin = require("AirshipPackages/@Easy/Core/Shared/Util/Bin").Bin
local SetInterval = require("AirshipPackages/@Easy/Core/Shared/Util/Timer").SetInterval
--▼ AirshipBehaviour Component 'Code/VoidDeath@VoidDeath' (78fd7934bcb65b308b05a0a61d4ebedd18cef229) ▼
local VoidDeath
do
	VoidDeath = setmetatable({}, {
		__tostring = function()
			return "VoidDeath"
		end,
	})
	VoidDeath.__index = VoidDeath
	VoidDeath["@AirshipObject"] = "AirshipBehaviour"
	VoidDeath["@AirshipTypes"] = { "Code/VoidDeath@VoidDeath" }
	function VoidDeath:constructor()
		self.deathYHeight = -10
		self.bin = Bin.new()
	end
	function VoidDeath:Start()
		do
			self.bin:Add(SetInterval(0.3, function()
				self:CheckForVoid()
			end))
		end
	end
	function VoidDeath:CheckForVoid()
		for character in Airship.Characters:GetCharacters() do
			if character.transform.position.y < self.deathYHeight then
				Airship.Damage:InflictDamage(character.gameObject, math.huge)
				self.audio:Play()
			end
		end
	end
	function VoidDeath:OnDestroy()
		self.bin:Clean()
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = VoidDeath,
}
