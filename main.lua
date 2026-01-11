-- =======================================================
-- NOTHE HUB | OFFICIAL FULL SCRIPT
-- =======================================================

-- 1. Kütüphaneyi Yükle
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- 2. Ana Pencere Oluşturma
local Window = OrionLib:MakeWindow({
    Name = "Nothe Hub | V1.0", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "NotheHubConfigs"
})

-- 3. Sekmeler (Kategoriler)
local MainTab = Window:MakeTab({
	Name = "Karakter",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

local CombatTab = Window:MakeTab({
	Name = "Savaş & Moreira",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

local ScriptsTab = Window:MakeTab({
	Name = "Script Listesi",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

-- =======================================================
-- 4. KARAKTER ÖZELLİKLERİ
-- =======================================================

-- Hız Ayarı
MainTab:AddSlider({
	Name = "Yürüme Hızı",
	Min = 16,
	Max = 300,
	Default = 16,
	Color = Color3.fromRGB(255,255,255),
	Increment = 1,
	ValueName = "Hız",
	Callback = function(Value)
		game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
	end    
})

-- Zıplama Ayarı
MainTab:AddSlider({
	Name = "Zıplama Gücü",
	Min = 50,
	Max = 300,
	Default = 50,
	Color = Color3.fromRGB(255,255,255),
	Increment = 1,
	ValueName = "Güç",
	Callback = function(Value)
		game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
	end    
})

-- Fly (Uçma)
MainTab:AddToggle({
	Name = "Uçma Modu (Fly)",
	Default = false,
	Callback = function(Value)
		_G.FlyActive = Value
		local player = game.Players.LocalPlayer
		local character = player.Character or player.CharacterAdded:Wait()
		local hrp = character:WaitForChild("HumanoidRootPart")
		local humanoid = character:WaitForChild("Humanoid")
		
		if _G.FlyActive then
			local bv = Instance.new("BodyVelocity")
			local bg = Instance.new("BodyGyro")
			bv.Name = "FlyVelocity"
			bv.Parent = hrp
			bv.MaxForce = Vector3.new(1, 1, 1) * 9e9
			bv.Velocity = Vector3.new(0, 0.1, 0)
			bg.Name = "FlyGyro"
			bg.Parent = hrp
			bg.MaxTorque = Vector3.new(1, 1, 1) * 9e9
			bg.CFrame = hrp.CFrame
			
			task.spawn(function()
				while _G.FlyActive do
					task.wait()
					local camera = workspace.CurrentCamera
					bv.Velocity = (humanoid.MoveDirection * 70) + Vector3.new(0, 0.1, 0)
					bg.CFrame = camera.CFrame
				end
				if bv then bv:Destroy() end
				if bg then bg:Destroy() end
			end)
		else
			if hrp:FindFirstChild("FlyVelocity") then hrp.FlyVelocity:Destroy() end
			if hrp:FindFirstChild("FlyGyro") then hrp.FlyGyro:Destroy() end
		end
	end    
})

-- =======================================================
-- 5. SAVAŞ VE MOREIRA DESYNC
-- =======================================================

CombatTab:AddToggle({
	Name = "Moreira Desync (Vurulmazlık)",
	Default = false,
	Callback = function(Value)
		_G.Desync = Value
		while _G.Desync do
			local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local oldVel = hrp.Velocity
				hrp.Velocity = Vector3.new(1200, 1200, 1200)
				task.wait(0.01)
				hrp.Velocity = oldVel
			end
			task.wait()
		end
	end    
})

-- =======================================================
-- 6. SCRIPT LİSTESİ (Loadstring Bölümü)
-- =======================================================

-- Senin Kendi V1 Script Linkin
ScriptsTab:AddButton({
	Name = "Nothe Hub V1 Yükle (Kendi Scriptin)",
	Callback = function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/Nothe-Hub-v1-brainrotlua-81184"))()
	end    
})

-- Chilli Hub
ScriptsTab:AddButton({
	Name = "Chilli Hub Çalıştır",
	Callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/ChilliHacks/ChilliHub/main/Source"))()
	end    
})

-- =======================================================
-- 7. SCRIPTI BAŞLAT
-- =======================================================
OrionLib:Init()
