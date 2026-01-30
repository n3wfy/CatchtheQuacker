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
		do
			-- Fired when players join the game
			Airship.Players:ObservePlayers(function(player)
				player:SpawnCharacter(self.transform.position, {
					lookDirection = self.transform.forward,
				})
			end)
			-- Respawn characters when they die
			Airship.Damage.onDeath:Connect(function(damageInfo)
				local character = damageInfo.gameObject:GetAirshipComponent("Character")
				local _result = character
				if _result ~= nil then
					_result:Despawn()
				end
				local _result_1 = character
				if _result_1 ~= nil then
					_result_1 = _result_1.player
				end
				if _result_1 then
					character.player:SpawnCharacter(self.transform.position, {
						lookDirection = self.transform.forward,
					})
				end
			end)
		end
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = CharacterSpawner,
}
