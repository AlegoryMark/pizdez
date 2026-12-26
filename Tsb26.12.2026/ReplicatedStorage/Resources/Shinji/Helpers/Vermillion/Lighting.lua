-- ModuleScript: Lighting
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting

-- Decompiled with Potassium's decompiler.

local ColorCorrection = require(script:WaitForChild("ColorCorrection"));
local PointLight = require(script:WaitForChild("PointLight"));
local SpotLight = require(script:WaitForChild("SpotLight"));
local Highlight = require(script:WaitForChild("Highlight"));
local Atmosphere = require(script:WaitForChild("Atmosphere"));
local Lighting = require(script:WaitForChild("Lighting"));

return table.freeze({
    Flash = ColorCorrection.Flash,
    PointLight = PointLight.Spawn,
    SpotLight = SpotLight.Spawn,
    Highlight = Highlight.Solid,
    HighlightFlash = Highlight.Flash,
    HighlightSequence = Highlight.Sequence,
    HighlightStrobe = Highlight.Strobe,
    Atmosphere = Atmosphere.Apply,
    Set = Lighting.Set,
    Tween = Lighting.Tween
});