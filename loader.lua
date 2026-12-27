--[[ Evenesce UI | Street Life Remastered backend — CLEAN
     UI: Evenesce library
     Fitur: Ditz Store x Jaccksallas — SLR
     Kategori kosong sudah dihapus. ]]

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/chromatiks/evenesce/refs/heads/main/library.lua"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService        = game:GetService("RunService")
local Players           = game:GetService("Players")
local CoreGui           = game:GetService("CoreGui")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local LocalPlayer       = Players.LocalPlayer

local Remotes   = ReplicatedStorage:WaitForChild("Remotes")
local GunBuy    = Remotes:WaitForChild("GunBuy")
local BuyRem    = Remotes:WaitForChild("Buy")
local ATMRemote = Remotes:WaitForChild("ATM")

local Window = Library:Window({
    Name = "Evenesce | SLR",
    Icon = "74643671263769"
})
Window:Watermark()

local F = Library.Flags
local function flag(name, fallback)
    local v = F[name]
    if v == nil then return fallback end
    return v
end

-- ============================================================
-- DATA
-- ============================================================
local Vests = { { "Military Vest", 3000 } }

local Guns = {
    { "Ruger", 800 }, { "Makarov", 1000 }, { "Glock17", 1200 }, { "Mac", 3000 },
    { "Tec-9", 3500 }, { "UMP", 4800 }, { "Shotgun", 5000 }, { "Glock19X", 5000 },
    { "AUG", 5000 }, { "ARPistol", 5000 }, { "Draco", 5200 }, { "GlockSwitch", 5400 },
    { "HoneyBadger", 5500 }, { "AK-47", 6500 }, { "BinaryG17", 7000 }, { "Vector", 7000 },
    { "MP5", 7500 }, { "TSR-15", 8000 }, { "AKS-74U", 8500 }, { "Scar-17", 10000 }
}

local Ammo = {
    { "Pistol Ammo", 50 }, { "Rifle Ammo", 100 },
    { "SMG Ammo", 100 }, { "Shotgun Ammo", 100 }
}

local Merchant = {
    { "MentosBag", 300 }, { "C4", 2000 }, { "DuffleBag", 500 },
    { "LockPick", 500 }, { "Knife", 500 }, { "Bat", 750 }
}

local Masks = {
    { "SkiMask", 50 }, { "Bandana", 50 }, { "HackerMask", 75 },
    { "RedSki", 75 }, { "BlueSki", 75 }, { "Balaclava", 50 },
    { "ClownMask", 75 }, { "GhostFace", 100 }, { "JasonMask", 100 }
}

local Locations = {
    { "Apartemen 1", 551, -42, -153 }, { "Apartemen 2", 377, -42, -489 },
    { "Apartemen 3", 543, -60, 349 }, { "Apartemen 4", -23, -55, -371 },
    { "Arcade", 560, 52, -437 }, { "Bank", 414, 53, 115 },
    { "Black Market", 272, 52, -690 }, { "Box Job", 177, 53, 275 },
    { "Car Dealer", 563, 52, 56 }, { "Cleaning Job", 283, 52, -175 },
    { "Clothing Store", 650, 53, -73 }, { "Drip Store", 303, 52, -73 },
    { "Farm", 1039, 52, -414 }, { "Gun Buyer", 1057, 54, -120 },
    { "Gun Store", 648, 52, -398 }, { "Gun Store 2", 26, 70, 605 },
    { "GYM", 129, 52, -404 }, { "Hospital", 1395, 55, -394 },
    { "Jewel", 3, 52, -251 }, { "Mechanic", 777, 52, -419 },
    { "Museum", 1374, 83, -122 }, { "Oil Rig", -304, 81, -1689 },
    { "Penthouse", 378, 136, 569 }, { "Pier", 819, 52, -979 },
    { "Tattoo", 947, 70, 582 }, { "Yacht", 926, 80, -1825 },
}

-- ============================================================
-- TAB: MAIN
-- ============================================================
local MainTab = Window:Tab({ Name = "Main", Icon = "home" })
local Main = MainTab:SubSection({ Name = "Character", Default = true })

-- Infinite Stamina
local staminaConn = nil
Main:Toggle({ Name = "Infinite Stamina", Flag = "InfiniteStamina", Callback = function(state)
    if staminaConn then staminaConn:Disconnect(); staminaConn = nil end
    if state then
        staminaConn = RunService.Stepped:Connect(function()
            pcall(function()
                LocalPlayer:SetAttribute("Stamina", 100)
                LocalPlayer:SetAttribute("MaxStamina", 100)
            end)
            local char = LocalPlayer.Character
            if char then
                pcall(function()
                    char:SetAttribute("Stamina", 100)
                    char:SetAttribute("MaxStamina", 100)
                end)
                for _, v in ipairs(char:GetDescendants()) do
                    if v:IsA("NumberValue") and (v.Name:lower():find("stam") or v.Name:lower():find("energy")) then
                        v.Value = 100
                    end
                end
            end
        end)
    end
end })

-- Walk Speed
local MainSpeed = Main:Section({ Name = "Walk Speed" })
local targetSpeed = 16
MainSpeed:Toggle({ Name = "Enable Walk Speed", Flag = "EnableSpeed", Callback = function(state)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if state then
        if hum then hum.WalkSpeed = targetSpeed end
    else
        if hum then hum.WalkSpeed = 16 end
    end
end })
MainSpeed:Slider({ Name = "Speed Amount (Max 30 - Safe)", Min = 16, Max = 30, Default = 16, Suffix = " speed", Flag = "SpeedValue", Callback = function(v)
    targetSpeed = v
    if flag("EnableSpeed", false) then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
    end
end })

RunService.Stepped:Connect(function()
    if not flag("EnableSpeed", false) then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.WalkSpeed ~= targetSpeed then
        pcall(function() hum.WalkSpeed = targetSpeed end)
    end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    local hum = char:WaitForChild("Humanoid")
    if hum and flag("EnableSpeed", false) then hum.WalkSpeed = targetSpeed end
end)

-- Hover Fly
local FlySec = Main:Section({ Name = "Hover Fly" })
local flySpeed = 3
FlySec:Slider({ Name = "Fly Speed", Min = 0.5, Max = 10, Float = 0.5, Default = 3, Flag = "FlySpeed", Callback = function(v) flySpeed = v end })
FlySec:Toggle({ Name = "Fly", Flag = "EnableFly", Callback = function(state)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if state and hrp then
        local oldAp = hrp:FindFirstChild("HoverAP"); if oldAp then oldAp:Destroy() end
        local oldAtt = hrp:FindFirstChild("HoverAtt"); if oldAtt then oldAtt:Destroy() end
        local att = Instance.new("Attachment", hrp); att.Name = "HoverAtt"
        local ap = Instance.new("AlignPosition", hrp)
        ap.Name = "HoverAP"
        ap.Attachment0 = att
        ap.Mode = Enum.PositionAlignmentMode.OneAttachment
        ap.Position = hrp.Position + Vector3.new(0, 30, 0)
        ap.MaxForce = math.huge
        ap.Responsiveness = 15
    elseif hrp then
        local ap = hrp:FindFirstChild("HoverAP"); if ap then ap:Destroy() end
        local att = hrp:FindFirstChild("HoverAtt"); if att then att:Destroy() end
    end
end })

RunService.RenderStepped:Connect(function()
    if not flag("EnableFly", false) then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) then return end
    local ap = hrp:FindFirstChild("HoverAP")
    if ap then
        local moveDir = hum.MoveDirection
        if moveDir.Magnitude > 0 then ap.Position = ap.Position + (moveDir * flySpeed) end
        local vertical = 0
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then vertical = 1 end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then vertical = -1 end
        if vertical ~= 0 then ap.Position = ap.Position + Vector3.new(0, vertical * flySpeed, 0) end
    end
end)

-- Instant Interaction
local promptConn = nil
local function applyPrompt(obj)
    if obj:IsA("ProximityPrompt") then pcall(function() obj.HoldDuration = 0 end) end
end
Main:Toggle({ Name = "Enable Instant Prompt", Flag = "InstantPrompt", Callback = function(state)
    if promptConn then promptConn:Disconnect(); promptConn = nil end
    if state then
        for _, obj in ipairs(workspace:GetDescendants()) do applyPrompt(obj) end
        promptConn = workspace.DescendantAdded:Connect(function(obj)
            if flag("InstantPrompt", false) then applyPrompt(obj) end
        end)
    end
end })

-- ============================================================
-- TAB: ATM
-- ============================================================
local ATMTab = Window:Tab({ Name = "ATM", Icon = "banknote" })
local ATMSec = ATMTab:SubSection({ Name = "ATM Transaction", Default = true })
local currentAmount = 100
ATMSec:Slider({ Name = "Amount ($)", Min = 100, Max = 20000, Float = 100, Default = 100, Suffix = "$", Flag = "ATMAmount", Callback = function(v) currentAmount = v end })
ATMSec:Button({ Name = "Deposit Money", Callback = function()
    local amount = currentAmount
    pcall(function() ATMRemote:FireServer("Deposit", amount) end)
    pcall(function() ATMRemote:FireServer(amount, "Deposit") end)
    pcall(function() ATMRemote:FireServer("deposit", amount) end)
    pcall(function() ATMRemote:FireServer(amount) end)
end })
ATMSec:Button({ Name = "Withdraw Money", Callback = function()
    local amount = currentAmount
    pcall(function() ATMRemote:FireServer("Withdraw", amount) end)
    pcall(function() ATMRemote:FireServer(amount, "Withdraw") end)
    pcall(function() ATMRemote:FireServer("withdraw", amount) end)
    pcall(function() ATMRemote:FireServer(amount) end)
end })

-- ============================================================
-- TAB: SHOP
-- ============================================================
local ShopTab = Window:Tab({ Name = "Shop", Icon = "shopping-cart" })

-- Vest
local VestSec = ShopTab:SubSection({ Name = "Vest", Default = true })
VestSec:Section({ Name = "Premium Gamepass Required" })
for _, item in ipairs(Vests) do
    VestSec:Button({ Name = string.format("Buy %s ($%d) [PREMIUM]", item[1], item[2]), Callback = function()
        pcall(function() GunBuy:FireServer(item[1], item[2]) end)
    end })
end

-- Gun
local GunSec = ShopTab:SubSection({ Name = "Gun", OneColumn = true })
local gunNames = {}
for _, g in ipairs(Guns) do table.insert(gunNames, g[1]) end
local selectedGuns = {}
GunSec:Dropdown({ Name = "Select Gun", Options = gunNames, MultiSelect = true, Flag = "SelectedGuns", Callback = function(opt)
    selectedGuns = opt or {}
end })
GunSec:Button({ Name = "Buy Gun", Callback = function()
    if #selectedGuns == 0 then return end
    for _, pick in ipairs(selectedGuns) do
        for _, g in ipairs(Guns) do
            if g[1] == pick then
                pcall(function() GunBuy:FireServer(g[1], g[2]) end)
                task.wait(0.15)
                break
            end
        end
    end
end })

-- Ammo
local AmmoSec = ShopTab:SubSection({ Name = "Ammo", OneColumn = true })
local ammoNames = {}
for _, a in ipairs(Ammo) do table.insert(ammoNames, a[1]) end
local selectedAmmo = nil
local ammoQty = 1
AmmoSec:Dropdown({ Name = "Select Ammo", Options = ammoNames, Flag = "SelectedAmmo", Callback = function(opt)
    selectedAmmo = nil
    if opt and opt[1] then
        for _, a in ipairs(Ammo) do if a[1] == opt[1] then selectedAmmo = a; break end end
    end
end })
AmmoSec:Slider({ Name = "Quantity", Min = 1, Max = 300, Default = 1, Suffix = " rounds", Flag = "AmmoQty", Callback = function(v) ammoQty = v end })
AmmoSec:Button({ Name = "Buy Ammo", Callback = function()
    if not selectedAmmo then return end
    for _ = 1, ammoQty do
        pcall(function() GunBuy:FireServer(selectedAmmo[1], selectedAmmo[2]) end)
        task.wait(0.15)
    end
end })

-- Merchant
local MerchSec = ShopTab:SubSection({ Name = "Merchant", OneColumn = true })
local merchantNames = {}
for _, m in ipairs(Merchant) do table.insert(merchantNames, m[1]) end
local selectedMerchants = {}
local merchantQty = 1
MerchSec:Dropdown({ Name = "Select Merchant Items", Options = merchantNames, MultiSelect = true, Flag = "SelectedMerchants", Callback = function(opt)
    selectedMerchants = opt or {}
end })
MerchSec:Slider({ Name = "Quantity", Min = 1, Max = 300, Default = 1, Suffix = "x", Flag = "MerchantQty", Callback = function(v) merchantQty = v end })
MerchSec:Button({ Name = "Buy Merchant", Callback = function()
    if #selectedMerchants == 0 then return end
    for _ = 1, merchantQty do
        for _, pick in ipairs(selectedMerchants) do
            for _, m in ipairs(Merchant) do
                if m[1] == pick then
                    pcall(function() BuyRem:FireServer(m[1], m[2]) end)
                    task.wait(0.15)
                    break
                end
            end
        end
    end
end })

-- Mask
local MaskSec = ShopTab:SubSection({ Name = "Mask", OneColumn = true })
local maskNames = {}
for _, m in ipairs(Masks) do table.insert(maskNames, m[1]) end
local selectedMask = nil
MaskSec:Dropdown({ Name = "Select Mask", Options = maskNames, Flag = "SelectedMask", Callback = function(opt)
    selectedMask = nil
    if opt and opt[1] then
        for _, m in ipairs(Masks) do if m[1] == opt[1] then selectedMask = m; break end end
    end
end })
MaskSec:Button({ Name = "Buy Mask", Callback = function()
    if not selectedMask then return end
    pcall(function() BuyRem:FireServer(selectedMask[1], selectedMask[2]) end)
end })

-- ============================================================
-- TAB: VISUAL
-- ============================================================
local VisualTab = Window:Tab({ Name = "Visual", Icon = "eye" })
local ESPSub = VisualTab:SubSection({ Name = "ESP", Default = true })

local MasterESP = false
local ShowStatus = false
local ShowBoxes = false
local ShowStuds = false
local ChamsESP = false
local chamsFill = 1
local chamsOutline = 0.3
local chamsFillColor = Color3.fromRGB(0, 255, 0)
local chamsOutlineColor = Color3.fromRGB(255, 255, 255)

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "SLR_ESP"
ESPFolder.Parent = CoreGui

local activeLabels, activeChams, activeBoxes = {}, {}, {}

local function removeESP(char)
    if not char then return end
    local bb = char:FindFirstChild("SLR_Status"); if bb then bb:Destroy() end
    local box = char:FindFirstChild("SLR_Box"); if box then box:Destroy() end
    local cham = char:FindFirstChild("SLR_Chams"); if cham then cham:Destroy() end
    activeLabels[char] = nil
    activeChams[char] = nil
    activeBoxes[char] = nil
end

local function applyESP(char)
    if not char then return end
    removeESP(char)
    if not MasterESP then return end
    local head = char:FindFirstChild("Head")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not (head and humanoid and root) then return end

    if ShowBoxes then
        local box = Instance.new("BoxHandleAdornment")
        box.Name = "SLR_Box"
        box.Adornee = root
        box.Size = Vector3.new(4, 6, 2)
        box.AlwaysOnTop = true
        box.Transparency = 0.5
        box.Color3 = Color3.fromRGB(255, 255, 255)
        box.Parent = ESPFolder
        activeBoxes[char] = box
    end
    if ChamsESP then
        local cham = Instance.new("Highlight")
        cham.Name = "SLR_Chams"
        cham.Adornee = char
        cham.FillTransparency = chamsFill
        cham.OutlineTransparency = chamsOutline
        cham.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        cham.FillColor = chamsFillColor
        cham.OutlineColor = chamsOutlineColor
        cham.Parent = ESPFolder
        activeChams[char] = cham
    end
    if ShowStatus then
        local bb = Instance.new("BillboardGui")
        bb.Name = "SLR_Status"
        bb.Adornee = head
        bb.Size = UDim2.new(0, 250, 0, 50)
        bb.StudsOffset = Vector3.new(0, 2.5, 0)
        bb.AlwaysOnTop = true
        bb.Parent = ESPFolder
        local txt = Instance.new("TextLabel")
        txt.Name = "StatusText"
        txt.Size = UDim2.new(1, 0, 1, 0)
        txt.BackgroundTransparency = 1
        txt.RichText = true
        txt.TextStrokeTransparency = 0
        txt.TextSize = 11
        txt.Font = Enum.Font.GothamSemibold
        txt.Parent = bb
        activeLabels[char] = txt
    end
end

local function refreshAllESP()
    for _, v in ipairs(ESPFolder:GetChildren()) do v:Destroy() end
    activeLabels, activeChams, activeBoxes = {}, {}, {}
    if MasterESP then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then applyESP(plr.Character) end
        end
    end
end

RunService.RenderStepped:Connect(function()
    if not MasterESP then return end
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for char, txt in pairs(activeLabels) do
        if char.Parent and txt.Parent then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                local pct = (hum.Health / hum.MaxHealth) * 100
                local hpColor = "rgb(0, 255, 0)"
                if pct <= 50 and pct > 20 then hpColor = "rgb(255, 170, 0)"
                elseif pct <= 20 then hpColor = "rgb(255, 0, 0)" end
                local str = string.format('<font color="rgb(255,255,255)">%s |</font> <font color="%s">%d HP</font>', char.Name, hpColor, math.floor(hum.Health))
                if ShowStuds and myRoot then
                    local croot = char:FindFirstChild("HumanoidRootPart")
                    if croot then
                        local d = math.floor((myRoot.Position - croot.Position).Magnitude)
                        str = str .. string.format(' <font color="rgb(255,255,255)">| %d Studs</font>', d)
                    end
                end
                txt.Text = str
            end
        end
    end
end)

ESPSub:Toggle({ Name = "Enable ESP", Flag = "EnableESP", Callback = function(s) MasterESP = s; refreshAllESP() end })
ESPSub:Toggle({ Name = "Show Player Status", Flag = "ShowStatus", Callback = function(s) ShowStatus = s; refreshAllESP() end })
ESPSub:Toggle({ Name = "Show Boxes", Flag = "ShowBoxes", Callback = function(s) ShowBoxes = s; refreshAllESP() end })
ESPSub:Toggle({ Name = "Show Studs", Flag = "ShowStuds", Callback = function(s) ShowStuds = s; refreshAllESP() end })
ESPSub:Toggle({ Name = "Chams ESP", Flag = "ChamsESP", Callback = function(s) ChamsESP = s; refreshAllESP() end })

local ChamsSec = VisualTab:SubSection({ Name = "Chams Settings", OneColumn = true })
ChamsSec:Slider({ Name = "Fill Transparency", Min = 0, Max = 1, Float = 0.1, Default = 1, Flag = "ChamsFill", Callback = function(v)
    chamsFill = v
    for _, c in pairs(activeChams) do if c and c.Parent then c.FillTransparency = v end end
end })
ChamsSec:Slider({ Name = "Outline Transparency", Min = 0, Max = 1, Float = 0.1, Default = 0.3, Flag = "ChamsOutline", Callback = function(v)
    chamsOutline = v
    for _, c in pairs(activeChams) do if c and c.Parent then c.OutlineTransparency = v end end
end })
ChamsSec:Colorpicker({ Name = "Fill Color", Flag = "ChamsFillColor", Callback = function(c)
    chamsFillColor = c
    for _, ch in pairs(activeChams) do if ch and ch.Parent then ch.FillColor = c end end
end })
ChamsSec:Colorpicker({ Name = "Outline Color", Flag = "ChamsOutlineColor", Callback = function(c)
    chamsOutlineColor = c
    for _, ch in pairs(activeChams) do if ch and ch.Parent then ch.OutlineColor = c end end
end })

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        if MasterESP then applyESP(char) end
    end)
    plr.CharacterRemoving:Connect(function(char) removeESP(char) end)
end)
Players.PlayerRemoving:Connect(function(plr)
    if plr.Character then removeESP(plr.Character) end
end)

-- ============================================================
-- TAB: TELEPORT
-- ============================================================
local TeleportTab = Window:Tab({ Name = "Teleport", Icon = "map-pin" })
local TPSec = TeleportTab:SubSection({ Name = "Teleport Locations", Default = true })

local locNames = {}
for _, loc in ipairs(Locations) do table.insert(locNames, loc[1]) end
local selectedLoc = nil

TPSec:Dropdown({ Name = "Teleport To", Options = locNames, Flag = "SelectedLoc", Callback = function(opt)
    selectedLoc = nil
    if opt and opt[1] then
        for _, loc in ipairs(Locations) do if loc[1] == opt[1] then selectedLoc = loc; break end end
    end
end })

TPSec:Button({ Name = "Teleport", Callback = function()
    if not selectedLoc then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local targetPos = Vector3.new(selectedLoc[2], selectedLoc[3] + 3, selectedLoc[4])
    local dist = (hrp.Position - targetPos).Magnitude
    local travelTime = math.clamp(dist / 100, 0.5, 15)

    local collideStates = {}
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            collideStates[part] = part.CanCollide
            part.CanCollide = false
        end
    end

    local tweenInfo = TweenInfo.new(travelTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    local tween = TweenService:Create(hrp, tweenInfo, { CFrame = CFrame.new(targetPos) })
    tween:Play()
    tween.Completed:Connect(function()
        for part, state in pairs(collideStates) do
            if part and part.Parent then part.CanCollide = state end
        end
    end)
end })

-- ============================================================
-- BOOT NOTIF
-- ============================================================
Library:Notification({
    Name = "Evenesce | SLR",
    Description = "Loaded. Press RightCTRL to toggle.",
    Icon = "check",
    Duration = 6
})
