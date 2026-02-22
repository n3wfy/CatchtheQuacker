-- Compiled with the Airship Typescript Compiler (flamework: built-in) v3.7.0
--▼ AirshipBehaviour Component 'Code/TestforGit@TestforGit' (31f4525700b7b2b8dbb5b1e89c0b900a3f2bdf2e) ▼
local TestforGit
do
	TestforGit = setmetatable({}, {
		__tostring = function()
			return "TestforGit"
		end,
	})
	TestforGit.__index = TestforGit
	TestforGit["@AirshipObject"] = "AirshipBehaviour"
	TestforGit["@AirshipTypes"] = { "Code/TestforGit@TestforGit" }
	function TestforGit:constructor()
	end
	function TestforGit:Start()
		print("Hello, World! from TestforGit!")
	end
end
--▲ AirshipBehaviour Component ▲
return {
	default = TestforGit,
}
