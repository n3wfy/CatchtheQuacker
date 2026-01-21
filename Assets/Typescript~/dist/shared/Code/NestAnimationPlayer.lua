-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.6.0
--▼ AirshipBehaviour Component 'Code/NestAnimationPlayer@NestAnimationPlayer' (5c5b29803c3530971e068fc04babdf07b4fa6619) ▼
local NestAnimationPlayer
do
	NestAnimationPlayer = setmetatable({}, {
		__tostring = function()
			return "NestAnimationPlayer"
		end,
	})
	NestAnimationPlayer.__index = NestAnimationPlayer
	function NestAnimationPlayer:constructor()
	end
	function NestAnimationPlayer:Start()
		print("Quack! Shouts Ducky from the Nest Script")
	end
	function NestAnimationPlayer:OnTriggerEnter(collider)
		local _character = collider.attachedRigidbody
		if _character ~= nil and not _character:IsDestroyed() then
			_character = _character.gameObject:GetAirshipComponent("Character")
		end
		local character = _character
		if character then
			-- it saying if character is actually referencing the variable called character above!
			print("Character found, spawning VFX")
			self.animation:Play()
			self.audio:Play()
			-- for future coding, add to here! (like ending a timer, adding to scoreboard.. because this is the end nest!!!)
		end
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = NestAnimationPlayer,
}
