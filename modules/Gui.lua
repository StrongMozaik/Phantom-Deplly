local UIS = game:GetService("UserInputService")
local Main = Instance.new("Frame") -- (Skrócony kod dla czytelności, użyj swojej bazy GUI)

-- Dodaj do listy:
AddToggle("Smart Aimbot", "AimbotEnabled")
AddSlider("Smoothness", 0.1, 1.0, "AimSmooth")
AddSlider("FOV", 30, 600, "FOV")
AddToggle("No Recoil (Safe)", "NoRecoil") -- Funkcja pod PF
AddToggle("Box ESP", "BoxVisible")
AddToggle("Nametags (White)", "NametagsVisible")
AddToggle("Stretched Res", "StretchedRes")
