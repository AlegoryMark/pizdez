-- ModuleScript: Head Spin
-- Path: ReplicatedStorage/Emotes/Defs/Head Spin

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 15090032390,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15089965760",
                Volume = 0.65,
                Looped = false
            } },
        Keyframes = {
            start = function() -- Line: 14
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://1846628770",
                    Volume = 0.65,
                    TimePosition = 25.55,
                    Looped = false,
                    Parent = u2.PrimaryPart
                }):Resume();
            end
        }
    };
end;