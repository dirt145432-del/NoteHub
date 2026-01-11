local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

local Window = OrionLib:MakeWindow({
    Name = "Nothe Hub | V1.0", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "NotheHubConfigs"
})

local ScriptsTab = Window:MakeTab({
	Name = "Script Listesi",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

ScriptsTab:AddButton({
	Name = "Chilli Hub",
	Callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/ChilliHacks/ChilliHub/main/Source"))()
	end    
})

OrionLib:Init()
