-- ModuleScript: Thinker
-- Path: ReplicatedStorage/Emotes/Defs/Thinker

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 15089930092,
        Looped = true,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15090345405",
                Volume = 1,
                Looped = false
            },
            [0.01] = {
                SoundId = "rbxassetid://1841319934",
                Volume = 0.65,
                Looped = true
            }
        },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 20
                p10:AdjustSpeed(0);
            end
        },

        Startup = function(p11, p12, p13) -- Line: 25, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v14 = props.ThinkerRock:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p11, v14);
            p13.Handle = v14;
            local Handle = v14.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p11, Handle);
            p13.md = Handle;
            v14.Name = "Handle";
            Handle.Part0 = u2.PrimaryPart;
            Handle.Part1 = v14;
            Handle.Parent = u2.PrimaryPart;
            v14.Parent = u2;
        end
    };
end;