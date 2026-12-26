-- ModuleScript: Bye Bye
-- Path: ReplicatedStorage/Emotes/Defs/Bye Bye

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        HideWeapon = true,
        Animation = 16047480326,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1835831314",
                Volume = 0.65,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end,

        Keyframes = {
            slow = function(p11, p12, p13) -- Line: 20
                p13:AdjustSpeed(0.135);
            end,

            back = function(p14, p15, p16) -- Line: 24
                p16:AdjustSpeed(1);
            end
        }
    };
end;