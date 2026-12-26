-- ModuleScript: Amazing Four
-- Path: ReplicatedStorage/Emotes/Defs/Amazing Four

-- Decompiled with Potassium's decompiler.

return function(u1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local EmoteHelpers = require(u1.script.EmoteHelpers);
    local u8 = nil;
    u8 = {
        Animation = 136132223249840,
        GhostAnimation = 103792953089149,
        FireAnimation = 115612514134428,
        RockAnimation = 115588033032808,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p9, p10, p11, p12, p13) -- Line: 5, Name: Startup
            -- upvalues: u1 (copy), u2 (copy), EmoteHelpers (copy), u3 (copy), u8 (ref)
            u1.createHand("Left", p9, u2);
            u1.createHand("Right", p9, u2);
            EmoteHelpers.callFriends(u1, u2, u3, p9, p13, "Amazing Four", u8.Animation, { u8.GhostAnimation, u8.FireAnimation, u8.RockAnimation });
        end
    };

    return u8;
end;