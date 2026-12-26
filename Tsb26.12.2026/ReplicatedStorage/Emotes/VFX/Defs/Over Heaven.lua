-- ModuleScript: Over Heaven
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Over Heaven

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy)
            task.spawn(require(script.VfxMods.OverHeaven).Visuals, {
                Character = p2.Char,
                RealBind = p2.Bind
            });
        end
    };
end;