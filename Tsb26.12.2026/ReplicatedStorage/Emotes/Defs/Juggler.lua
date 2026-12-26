-- ModuleScript: Juggler
-- Path: ReplicatedStorage/Emotes/Defs/Juggler

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local alwayscall = p1.alwayscall;
    local props = p1.props;

    return {
        Animation = 119367166308066,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://121999038626924",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), alwayscall (copy), u2 (copy)
            for _, child in pairs(props.Juggling:GetChildren()) do
                alwayscall({
                    cleanup = p8,
                    char = u2,
                    object = child,
                    part0 = u2.Torso,
                    part1 = tostring(child),
                    mind = p10,
                    parent = u2.Torso
                });
            end;
        end
    };
end;