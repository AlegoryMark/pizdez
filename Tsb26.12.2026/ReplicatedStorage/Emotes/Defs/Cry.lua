-- ModuleScript: Cry
-- Path: ReplicatedStorage/Emotes/Defs/Cry

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 13874287198,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8, p9) -- Line: 7, Name: Startup
            -- upvalues: script (copy), u2 (copy), ogsfx (copy)
            local v10 = script.Crying:Clone();
            table.insert(p8, v10);
            v10.Parent = u2.Head;
            local v11 = ogsfx({
                SoundId = "rbxassetid://9113234042",
                TimePosition = 1,
                Looped = true,
                Volume = 7,
                Parent = u2.Head
            });
            v11:Resume();
            table.insert(p8, v11);
        end
    };
end;