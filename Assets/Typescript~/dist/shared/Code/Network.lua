-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
local NetworkSignal = require("AirshipPackages/@Easy/Core/Shared/Network/NetworkSignal").NetworkSignal
--[[
	
	 * These are example remote events. They don't do anything and are just here as an example.
	 
]]
local Network = {
	ClientToServer = {
		HelloFromClient = NetworkSignal.new("HelloFromClient"),
	},
	ServerToClient = {
		HelloFromServer = NetworkSignal.new("HelloFromServer"),
	},
}
return {
	Network = Network,
}
