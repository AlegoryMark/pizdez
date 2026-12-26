-- ModuleScript: AfterImage
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/AfterImage

-- Decompiled with Potassium's decompiler.

local Emit = require(script:WaitForChild("Emit"));
local Toggle = require(script:WaitForChild("Toggle"));

return setmetatable({
    Emit = Emit.Emit,
    Enable = Toggle.Enable,
    Disable = Toggle.Disable
}, {
    __call = function(p1, p2, p3) -- Line: 14, Name: __call
        -- upvalues: Emit (copy)
        return Emit.Emit(p2, p3);
    end
});