local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LP = game:GetService("Players").LocalPlayer
local Cache = {}

local function CreateDrawings()
    return {
        Box = Drawing.new("Square"),
        Outline = Drawing.new("Square"),
        Tag = Drawing.new("Text")
    }
end

-- PF trzyma graczy w workspace.Players
local PlayersFolder = workspace:FindFirstChild("Players")

RunService.RenderStepped:Connect(function()
    if not PlayersFolder then return end
    
    for _, team in pairs(PlayersFolder:GetChildren()) do -- Phantoms / Ghosts
        for _, char in pairs(team:GetChildren()) do
            if char:IsA("Model") and char.Name ~= LP.Name then
                local hrp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                
                if hrp then
                    local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        if not Cache[char] then 
                            Cache[char] = CreateDrawings()
                            Cache[char].Tag.Color = Color3.new(1,1,1)
                            Cache[char].Tag.Outline = true
                            Cache[char].Tag.Center = true
                        end
                        
                        local obj = Cache[char]
                        local dist = (Camera.CFrame.Position - hrp.Position).Magnitude
                        local size = (1/dist) * 2000
                        
                        -- Box
                        obj.Box.Visible = _G.SETTINGS.BoxVisible
                        obj.Box.Size = Vector2.new(size * 0.6, size)
                        obj.Box.Position = Vector2.new(pos.X - (size * 0.6)/2, pos.Y - size/2)
                        obj.Box.Color = _G.SETTINGS.AccentColor
                        
                        -- Tag
                        obj.Tag.Visible = _G.SETTINGS.NametagsVisible
                        obj.Tag.Text = char.Name .. " [" .. math.floor(dist) .. "m]"
                        obj.Tag.Position = Vector2.new(pos.X, pos.Y - size/2 - 15)
                    elseif Cache[char] then
                        for _,v in pairs(Cache[char]) do v.Visible = false end
                    end
                end
            end
        end
    end
end)
return true
