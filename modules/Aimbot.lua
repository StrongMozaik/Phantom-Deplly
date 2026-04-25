local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LP = game:GetService("Players").LocalPlayer

local function IsVisible(part)
    local cast = workspace:Raycast(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * 500, RaycastParams.new())
    return not cast or cast.Instance:IsDescendantOf(part.Parent)
end

RunService.RenderStepped:Connect(function()
    local IsPressed = UIS:IsMouseButtonPressed(_G.SETTINGS.AimKey)
    if _G.SETTINGS.AimbotEnabled and IsPressed then
        local target = nil
        local minDist = _G.SETTINGS.FOV
        
        for _, team in pairs(workspace.Players:GetChildren()) do
            for _, char in pairs(team:GetChildren()) do
                local head = char:FindFirstChild("Head")
                if head and IsVisible(head) then
                    local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
                    if onScreen then
                        local dist = (Vector2.new(pos.X, pos.Y) - UIS:GetMouseLocation()).Magnitude
                        if dist < minDist then
                            minDist = dist
                            target = head
                        end
                    end
                end
            end
        end
        
        if target then
            local pos = Camera:WorldToViewportPoint(target.Position)
            local mouse = UIS:GetMouseLocation()
            mousemoverel((pos.X - mouse.X) * (1 - _G.SETTINGS.AimSmooth), (pos.Y - mouse.Y) * (1 - _G.SETTINGS.AimSmooth))
        end
    end
end)
return true
