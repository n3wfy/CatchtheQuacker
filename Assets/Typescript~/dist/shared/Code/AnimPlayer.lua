-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local Airship = require("AirshipPackages/@Easy/Core/Shared/Airship").Airship
--▼ AirshipBehaviour Component 'Code/AnimPlayer@AnimPlayer' (89ea6ee61418205a022d2a6cfac3d642b0bc10bf) ▼
local AnimPlayer
do
	AnimPlayer = setmetatable({}, {
		__tostring = function()
			return "AnimPlayer"
		end,
	})
	AnimPlayer.__index = AnimPlayer
	AnimPlayer["@AirshipObject"] = "AirshipBehaviour"
	AnimPlayer["@AirshipTypes"] = { "Code/AnimPlayer@AnimPlayer" }
	function AnimPlayer:constructor()
	end
	function AnimPlayer:Start()
		print("Quack, World! From AnimPlayer")
	end
	function AnimPlayer:OnTriggerEnter(collision)
		-- variable called character which does stuff
		local character = Airship.Characters:FindByCollider(collision)
		if character then
			--if the above happens (character variable), then play attatched animation & audio
			print("Hello!!!!")
			self.animation:Play()
			self.audio:Play()
		end
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = AnimPlayer,
}
