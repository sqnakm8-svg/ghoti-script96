-- [[ QOTI HUB V25 | THE ULTIMATE MERGE - حقوق قوطي ]] --

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "QotiHub_V25_Final"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()

-- متغيرات التحكم الشاملة
_G.SilentAim = false
_G.Reach = false
_G.AntiVoid = false
_G.GodMode = false
_G.Noclip = false
_G.ESP = false
_G.AntiGrip = false
_G.ReflectFling = false

-- الإطار الرئيسي (تصميم احترافي)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 650, 0, 480)
Main.Position = UDim2.new(0.5, -325, 0.5, -240)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
local Stroke = Instance.new("UIStroke", Main); Stroke.Color = Color3.fromRGB(255, 0, 50); Stroke.Thickness = 2

-- القائمة الجانبية (Sidebar)
local SideBar = Instance.new("Frame", Main)
SideBar.Size = UDim2.new(0, 170, 1, 0); SideBar.BackgroundColor3 = Color3.fromRGB(5, 5, 7)
Instance.new("UICorner", SideBar)

local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1, -180, 1, -20); Container.Position = UDim2.new(0, 175, 0, 10); Container.BackgroundTransparency = 1

local function createPage()
    local F = Instance.new("ScrollingFrame", Container)
    F.Size = UDim2.new(1, 0, 1, 0); F.BackgroundTransparency = 1; F.Visible = false; F.CanvasSize = UDim2.new(0,0,0,1200); F.ScrollBarThickness = 2
    Instance.new("UIListLayout", F).Padding = UDim.new(0, 10)
    return F
end

-- تعريف الصفحات (دمج الأقسام)
local CombatPage = createPage()
local VisualPage = createPage()
local ShieldPage = createPage()
local AdminPage = createPage()
local ModsPage = createPage()
local CreditsPage = createPage()

-- دالة التوجيه والإضافة
function addToggle(parent, text, callback)
    local B = Instance.new("TextButton", parent)
    B.Size = UDim2.new(1, -10, 0, 40); B.BackgroundColor3 = Color3.fromRGB(25, 25, 30); B.Text = "  " .. text
    B.TextColor3 = Color3.fromRGB(255, 255, 255); B.Font = Enum.Font.Gotham; B.TextSize = 14; B.TextXAlignment = Enum.TextXAlignment.Left; Instance.new("UICorner", B)
    local s = false
    B.MouseButton1Click:Connect(function() s = not s; B.BackgroundColor3 = s and Color3.fromRGB(255, 0, 50) or Color3.fromRGB(25, 25, 30); callback(s) end)
end

function addTab(name, page, pos)
    local T = Instance.new("TextButton", SideBar)
    T.Size = UDim2.new(1, -10, 0, 40); T.Position = UDim2.new(0, 5, 0, pos)
    T.Text = name; T.BackgroundColor3 = Color3.fromRGB(15, 15, 20); T.TextColor3 = Color3.fromRGB(255, 255, 255); T.Font = Enum.Font.GothamBold; Instance.new("UICorner", T)
    T.MouseButton1Click:Connect(function() 
        CombatPage.Visible = false; VisualPage.Visible = false; ShieldPage.Visible = false; AdminPage.Visible = false; ModsPage.Visible = false; CreditsPage.Visible = false
        page.Visible = true 
    end)
end

addTab("⚔️ قتال (V23)", CombatPage, 50)
addTab("👁️ كشف (ESP)", VisualPage, 100)
addTab("🛡️ حماية (V24)", ShieldPage, 150)
addTab("👑 أدمن & طيران", AdminPage, 200)
addTab("⚙️ ميزات الماب", ModsPage, 250)
addTab("📜 الحقوق", CreditsPage, 300)

-- --- [ الأكواد المدمجة والمطورة ] ---

-- قتال
addToggle(CombatPage, "سيلنت ايم مغناطيسي", function(v) _G.SilentAim = v end)
addToggle(CombatPage, "تكبير الهيت بوكس", function(v)
    task.spawn(function()
        while true do task.wait(1)
            if not v then break end
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character then p.Character.HumanoidRootPart.Size = Vector3.new(12,12,12); p.Character.HumanoidRootPart.Transparency = 0.7 end
            end
        end
    end)
end)

-- كشف
addToggle(VisualPage, "كشف اللاعبين (ESP)", function(v)
    _G.ESP = v
    game:GetService("RunService").RenderStepped:Connect(function()
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player and p.Character then
                local hl = p.Character:FindFirstChild("QotiESP") or Instance.new("Highlight", p.Character)
                hl.Name = "QotiESP"; hl.Enabled = _G.ESP; hl.FillColor = Color3.fromRGB(255, 0, 50)
            end
        end
    end)
end)
addToggle(VisualPage, "بعد الشاشة (FOV 120)", function(v) camera.FieldOfView = v and 120 or 70 end)

-- حماية (V24)
addToggle(ShieldPage, "مانع الإمساك (Anti-Grip)", function(v)
    _G.AntiGrip = v
    task.spawn(function()
        while _G.AntiGrip do
            pcall(function()
                for _, p in pairs(game.Players:GetPlayers()) do
                    if p ~= player and p.Character and p.Character:FindFirstChild("Grip") then
                        if p.Character.Grip:FindFirstChild("Target") and p.Character.Grip.Target.Value == char then
                            p.Character.Grip:Destroy()
                        end
                    end
                end
            end)
            task.wait(0.1)
        end
    end)
end)
addToggle(ShieldPage, "تطير من يقترب (Reflect)", function(v) _G.ReflectFling = v end)

-- أدمن
addToggle(AdminPage, "خلود (God Mode)", function(v) _G.GodMode = v task.spawn(function() while _G.GodMode do hum.Health = 100 task.wait() end end) end)
addToggle(AdminPage, "طيران (Fly)", function(v) 
    _G.Fl = v
    local bv = Instance.new("BodyVelocity", root)
    bv.MaxForce = Vector3.new(1e6,1e6,1e6)
    task.spawn(function() while _G.Fl do bv.Velocity = camera.CFrame.LookVector * 100 task.wait() end bv:Destroy() end)
end)

-- ميزات الماب
addToggle(ModsPage, "حبل الأسهم الذهبية", function(v)
    _G.Reach = v
    task.spawn(function()
        while _G.Reach do
            local grip = char:FindFirstChild("Grip") or player.Backpack:FindFirstChild("Grip")
            if grip then 
                grip.Distance.Value = 2000
                if grip:FindFirstChild("Line") then grip.Line.Texture = "rbxassetid://6682583464"; grip.Line.Color = Color3.fromRGB(255,215,0) end
            end
            task.wait(1)
        end
    end)
end)
addToggle(ModsPage, "العودة من الماء تلقائياً", function(v)
    _G.AntiVoid = v
    task.spawn(function()
        while _G.AntiVoid do
            if root.Position.Y < 3 or hum.FloorMaterial == Enum.Material.Water then
                root.CFrame = CFrame.new(0, 30, 0); root.Velocity = Vector3.new(0,0,0)
            end
            task.wait(0.1)
        end
    end)
end)

-- الحقوق (حساباتك)
local Creds = Instance.new("TextLabel", CreditsPage)
Creds.Size = UDim2.new(1, 0, 0, 150); Creds.BackgroundTransparency = 1; Creds.TextColor3 = Color3.fromRGB(255, 215, 0)
Creds.Text = "صناعة وتطوير: قوطي\n\nTikTok: k22v8_8\nTelegram: k22v8\n\nإصدار V25 المدمج"; Creds.Font = Enum.Font.GothamBold; Creds.TextSize = 20

-- محركات النظام
game:GetService("RunService").Stepped:Connect(function()
    if _G.ReflectFling then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                if (root.Position - p.Character.HumanoidRootPart.Position).Magnitude < 10 then
                    p.Character.HumanoidRootPart.Velocity = Vector3.new(0, 1000, 0)
                end
            end
        end
    end
end)

-- زر الفتح/الإغلاق
local Toggle = Instance.new("TextButton", ScreenGui)
Toggle.Size = UDim2.new(0, 60, 0, 60); Toggle.Position = UDim2.new(0, 10, 0.5, 0)
Toggle.Text = "قوطي"; Toggle.BackgroundColor3 = Color3.fromRGB(0,0,0); Toggle.TextColor3 = Color3.fromRGB(255,0,50)
Instance.new("UICorner", Toggle); Instance.new("UIStroke", Toggle).Color = Color3.fromRGB(255,0,50)
Toggle.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

CombatPage.Visible = true
print("QOTI HUB V25: تم دمج جميع المميزات بنجاح!")
