-- Memuat Library Orion (UI yang modern dan populer)
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- Membuat Jendela Utama (Window)
local Window = OrionLib:MakeWindow({
    Name = "Fish It Hub | V1.0", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "FishItConfig",
    IntroEnabled = true,
    IntroText = "Loading Fish It Hub..."
})

-- ==========================================
-- VARIABLES (Variabel untuk menyimpan status)
-- ==========================================
local _G.AutoFish = false
local _G.AutoClick = false
local _G.WalkSpeed = 16
local _G.JumpPower = 50

-- ==========================================
-- TABS (Menu Kategori)
-- ==========================================
local FarmTab = Window:MakeTab({
    Name = "Auto Farm",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local PlayerTab = Window:MakeTab({
    Name = "Local Player",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local MiscTab = Window:MakeTab({
    Name = "Misc / Lainnya",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- ==========================================
-- FITUR AUTO FARM (Logika)
-- ==========================================

FarmTab:AddSection({
    Name = "Fitur Mancing Utama"
})

-- Toggle Auto Fish (Simulasi Klik)
FarmTab:AddToggle({
    Name = "Auto Click / Cast (Universal)",
    Default = false,
    Callback = function(Value)
        _G.AutoFish = Value
        
        -- Logika Loop (Pengulangan)
        spawn(function()
            while _G.AutoFish do
                wait(0.1) -- Kecepatan klik (bisa diatur)
                
                -- Opsi 1: Menggunakan VirtualUser (Lebih aman mendeteksi klik mouse)
                local vim = game:GetService("VirtualInputManager")
                vim:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                wait(0.05)
                vim:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                
                -- Opsi 2: Menggunakan Tool Activate (Jika memegang pancingan)
                pcall(function()
                    local player = game.Players.LocalPlayer
                    if player.Character and player.Character:FindFirstChildOfClass("Tool") then
                        player.Character:FindFirstChildOfClass("Tool"):Activate()
                    end
                end)
            end
        end)
    end    
})

-- ==========================================
-- FITUR PLAYER (Kecepatan & Lompat)
-- ==========================================

PlayerTab:AddSlider({
    Name = "Kecepatan Jalan (WalkSpeed)",
    Min = 16,
    Max = 200,
    Default = 16,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "Speed",
    Callback = function(Value)
        _G.WalkSpeed = Value
        pcall(function()
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
        end)
    end    
})

PlayerTab:AddSlider({
    Name = "Tinggi Lompat (JumpPower)",
    Min = 50,
    Max = 300,
    Default = 50,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "Jump",
    Callback = function(Value)
        _G.JumpPower = Value
        pcall(function()
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
        end)
    end    
})

-- Loop untuk memastikan Speed tidak di-reset oleh game
spawn(function()
    while wait(1) do
        pcall(function()
            if _G.WalkSpeed > 16 then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = _G.WalkSpeed
            end
        end)
    end
end)

-- ==========================================
-- FITUR LAINNYA (Misc)
-- ==========================================

MiscTab:AddButton({
    Name = "Anti-AFK (Agar tidak disconnect)",
    Callback = function()
        local bb = game:GetService("VirtualUser")
        game:GetService("Players").LocalPlayer.Idled:Connect(function()
            bb:CaptureController()
            bb:ClickButton2(Vector2.new())
        end)
        OrionLib:MakeNotification({
            Name = "Sukses",
            Content = "Anti-AFK telah diaktifkan!",
            Image = "rbxassetid://4483345998",
            Time = 5
        })
    end    
})

MiscTab:AddButton({
    Name = "Hancurkan UI (Tutup Script)",
    Callback = function()
        OrionLib:Destroy()
    end    
})

-- Inisialisasi UI
OrionLib:Init()
