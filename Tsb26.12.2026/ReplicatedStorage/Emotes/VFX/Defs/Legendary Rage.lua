-- ModuleScript: Legendary Rage
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Legendary Rage

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy)
            task.spawn(require(script.VfxMods.LegendaryRage).Visuals, {
                Character = p2.Char,
                RealBind = p2.Bind
            });
        end
    };
end;