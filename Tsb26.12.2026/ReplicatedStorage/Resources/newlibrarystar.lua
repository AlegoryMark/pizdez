-- ModuleScript: newlibrarystar
-- Path: ReplicatedStorage/Resources/newlibrarystar

-- Decompiled with Potassium's decompiler.

local Modules = script:WaitForChild("Modules");

return {
    particles = require(Modules.Particles),
    screen = require(Modules.Screen),
    light = require(Modules.Light),
    effects = require(Modules.Effects),
    highlight = require(Modules.Highlight),
    util = require(Modules.Util)
};