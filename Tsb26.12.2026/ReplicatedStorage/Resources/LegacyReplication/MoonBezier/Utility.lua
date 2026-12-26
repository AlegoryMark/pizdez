-- ModuleScript: Utility
-- Path: ReplicatedStorage/Resources/LegacyReplication/MoonBezier/Utility

-- Decompiled with Potassium's decompiler.

local v3 = {
    DelayDestruction = function(p1: number, u2: userdata) -- Line: 5, Name: DelayDestruction
        task.delay(p1, function() -- Line: 6
            -- upvalues: u2 (copy)
            u2:Destroy();
        end);
    end
};

for _, child in ipairs(script:GetChildren()) do
    if child:IsA("ModuleScript") then
        local v4 = require(child);

        for i, v in pairs(v4) do
            v3[i] = v;
        end;
    end;
end;

return v3;