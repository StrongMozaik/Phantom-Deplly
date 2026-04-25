local PlaceId = game.PlaceId
local BaseURL = "https://raw.githubusercontent.com/TWOJA_NAZWA/Shadowly/main/"

local function Load(module)
    -- Jeśli PlaceId to Phantom Forces (292439477), szukaj w folderze PF
    local folder = (PlaceId == 292439477) and "PhantomForces/modules/" or "modules/"
    loadstring(game:HttpGet(BaseURL .. folder .. module .. ".lua"))()
end

Load("Settings")
Load("Aimbot")
Load("ESP")
Load("Visuals")
Load("Gui")
