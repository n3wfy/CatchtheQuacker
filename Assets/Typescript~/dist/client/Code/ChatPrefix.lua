-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local _SingletonRegistry = require("AirshipPackages/@Easy/Core/Shared/Singletons/Singletons")
local SingletonRegistry = _SingletonRegistry.SingletonRegistry
local Airship = require("AirshipPackages/@Easy/Core/Shared/Airship").Airship
local Game = require("AirshipPackages/@Easy/Core/Shared/Game").Game
local ColorUtil = require("AirshipPackages/@Easy/Core/Shared/Util/ColorUtil").ColorUtil
--▼ AirshipBehaviour Component 'Code/ChatPrefix@ChatCustomization' (e5ad2dae9c955b3c2bfefef3bc8a77e672880a2e) ▼
local ChatCustomization
do
	ChatCustomization = setmetatable({}, {
		__tostring = function()
			return "ChatCustomization"
		end,
	})
	ChatCustomization.__index = ChatCustomization
	ChatCustomization["@AirshipObject"] = "AirshipBehaviour"
	ChatCustomization["@AirshipTypes"] = { "Code/ChatPrefix@ChatCustomization", "AirshipPackages/@Easy/Core/Shared/Types/Compiler/AirshipSingleton.d@AirshipSingleton" }
	function ChatCustomization:constructor()
		self.chatPrefixes = {
			dodoClan = {
				prefix = "[DODO]",
				color = Color.green,
			},
			orgRole = {
				prefix = "",
				color = Color.red,
			},
		}
		self.prefixPlayers = { {
			uid = "FLdM5ZK1FiOPGSlmW8Sb8qX5fei2",
			prefixList = { self.chatPrefixes.orgRole },
		}, {
			uid = "4EMPhGojzjSifQZc7QHxYLes5If1",
			prefixList = { self.chatPrefixes.dodoClan },
		} }
		if SingletonRegistry.Find("ChatCustomization") then
			error("Singleton 'ChatCustomization' already exists")
			return 
		end
		SingletonRegistry.Register("ChatCustomization", self)
	end
	function ChatCustomization:Start()
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = ChatCustomization,
}
