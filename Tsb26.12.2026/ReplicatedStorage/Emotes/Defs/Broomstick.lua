-- ModuleScript: Broomstick
-- Path: ReplicatedStorage/Emotes/Defs/Broomstick

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local mainFunction = p1.mainFunction;

    return {
        Animation = 84303828924826,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        StunAttribute = 0.9,
        Sounds = { {
                SoundId = "rbxassetid://138154662255338",
                Volume = 0.5,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: mainFunction (copy), u2 (copy)
            mainFunction({
                name = "Witch Flight",
                char = u2,
                cleanup = p8
            });
        end
    };
end;