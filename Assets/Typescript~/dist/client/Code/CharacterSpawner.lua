-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local Airship = require("AirshipPackages/@Easy/Core/Shared/Airship").Airship
local Game = require("AirshipPackages/@Easy/Core/Shared/Game").Game
--▼ AirshipBehaviour Component 'Code/CharacterSpawner@CharacterSpawner' (d49c6ec161460937a8603a744206720c0469f6a1) ▼
local CharacterSpawner
do
	CharacterSpawner = setmetatable({}, {
		__tostring = function()
			return "CharacterSpawner"
		end,
	})
	CharacterSpawner.__index = CharacterSpawner
	CharacterSpawner["@AirshipObject"] = "AirshipBehaviour"
	CharacterSpawner["@AirshipTypes"] = { "Code/CharacterSpawner@CharacterSpawner" }
	function CharacterSpawner:constructor()
	end
	function CharacterSpawner:Start()
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = CharacterSpawner,
}
