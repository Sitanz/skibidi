local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. ELITE HACKER TERMINAL (Draggable & Minimalist)
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "PacketReflectorV41"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 320, 0, 160)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
main.Active = true
main.Draggable = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 60)
status.Text = "SYSTEM: STANDBY\n[ACTION: TANGKAP 1 IKAN ASLI]"
status.TextColor3 = Color3.new(0, 1, 1)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code
status.TextSize = 13

local btnReflect = Instance.new("TextButton", main)
btnReflect.Size = UDim2.new(0, 280, 0, 60)
btnReflect.Position = UDim2.new(0, 20, 0, 70)
btnReflect.Text = "ACTIVATE MONEY REFLECTOR"
btnReflect.BackgroundColor3 = Color3.fromRGB(30, 0, 60)
btnReflect.TextColor3 = Color3.new(1, 1, 1)
btnReflect.Font = Enum.Font.GothamBold

-- 2. THE REFLECTOR ENGINE
local isReflecting = false

btnReflect.MouseButton1Click:Connect(function()
    isReflecting = not isReflecting
    if isReflecting then
        btnReflect.Text = "REFLECTOR: ACTIVE (ON)"
        btnReflect.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        status.Text = "SYSTEM: MONITORING FISHING DATA...\nNOW GO FISHING!"
    else
        btnReflect.Text = "ACTIVATE MONEY REFLECTOR"
        btnReflect.BackgroundColor3 = Color3.fromRGB(30, 0, 60)
        status.Text = "SYSTEM: STANDBY"
    end
end)

-- LOGIKA INTI: Membajak data Ikan saat diproduksi oleh game
ReplicatedStorage.DescendantAdded:Connect(function(desc)
    if isReflecting and (desc:IsA("NumberValue") or desc:IsA("IntValue")) then
        -- Mencari Value yang kemungkinan adalah Harga atau Berat Ikan
        if desc.Name:lower():match("price") or desc.Name:lower():match("value") or desc.Name:lower():match("worth") then
            -- Hacker Logic: Ubah nilai aslinya di memori lokal sebelum terjual
            desc.Value = 999999999
            status.Text = "LOG: INJECTED VALUE TO: " .. desc.Parent.Name
            status.TextColor3 = Color3.new(1, 1, 0)
        end
    end
end)