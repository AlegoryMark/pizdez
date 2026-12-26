-- ModuleScript: Particles
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Particles

-- Decompiled with Potassium's decompiler.

local Specials = require(script:WaitForChild("Specials"));
local ParticleUtils = require(script:WaitForChild("ParticleUtils"));

return table.freeze({
    Freeze = Specials.Freeze,
    Slow = Specials.Slow,

    Cleanup = function(p1) -- Line: 4, Name: Cleanup
        -- upvalues: Specials (copy)
        Specials.Cleanup(p1);
    end,

    GetEmitters = ParticleUtils.GetEmitters,
    GetBeams = ParticleUtils.GetBeams,
    GetTrails = ParticleUtils.GetTrails,
    GetStreams = ParticleUtils.GetStreams
});