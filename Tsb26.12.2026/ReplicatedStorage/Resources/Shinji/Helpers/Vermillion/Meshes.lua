-- ModuleScript: Meshes
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Meshes

-- Decompiled with Potassium's decompiler.

local Emit = require(script:WaitForChild("Emit"));
local Toggle = require(script:WaitForChild("Toggle"));

return table.freeze({
    Emit = Emit.QuickEmit,
    QuickEmit = Emit.QuickEmit,
    GroupEmit = Emit.GroupEmit,
    NewEmitter = Emit.new,
    Enable = Toggle.Enable,
    Disable = Toggle.Disable
});