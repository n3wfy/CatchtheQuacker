-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
--▼ AirshipBehaviour Component 'Code/GreenWallVFX@GreenWallVFX' (73c6cb82624b8aea9c1df345daa5d3c7f6f7ad89) ▼
local GreenWallVFX
do
	GreenWallVFX = setmetatable({}, {
		__tostring = function()
			return "GreenWallVFX"
		end,
	})
	GreenWallVFX.__index = GreenWallVFX
	GreenWallVFX["@AirshipObject"] = "AirshipBehaviour"
	GreenWallVFX["@AirshipTypes"] = { "Code/GreenWallVFX@GreenWallVFX" }
	function GreenWallVFX:constructor()
	end
	function GreenWallVFX:Start()
		print("Hello, World! from GreenWallVFX!")
	end
	function GreenWallVFX:OnTriggerEnter(collider)
		local _character = collider.attachedRigidbody
		if _character ~= nil and not _character:IsDestroyed() then
			_character = _character.gameObject:GetAirshipComponent("Character")
		end
		local character = _character
		if character then
			print("Character found, spawning VFX")
			self.audio:Play()
			local wallCollider = self.gameObject:GetComponent("Collider")
			if wallCollider ~= nil and not wallCollider:IsDestroyed() then
				local contactPoint = wallCollider:ClosestPoint(collider.transform.position)
				local _vfxTemplate = self.vfxTemplate
				local _identity = Quaternion.identity
				Object:Instantiate(_vfxTemplate, contactPoint, _identity)
			else
				local _vfxTemplate = self.vfxTemplate
				local _position = self.transform.position
				local _identity = Quaternion.identity
				Object:Instantiate(_vfxTemplate, _position, _identity)
			end
		end
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = GreenWallVFX,
}
