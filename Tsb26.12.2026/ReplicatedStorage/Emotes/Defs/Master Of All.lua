-- ModuleScript: Master Of All
-- Path: ReplicatedStorage/Emotes/Defs/Master Of All

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 93867582329446,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://93375624149397",
                Volume = 1,
                Looped = true,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10, p11, p12) -- Line: 12, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local hideWeapons = require(script.EmoteHelpers).hideWeapons;
            table.insert(p8, hideWeapons(u2));
        end
    };
end;