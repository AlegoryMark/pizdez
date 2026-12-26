-- ModuleScript: Kicking My Feet
-- Path: ReplicatedStorage/Emotes/Defs/Kicking My Feet

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 122143558846408,
        Idle = 135379415562839,
        Looped = false,
        FixRotation = true,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://121331882801594",
                Volume = 1,
                ParentTorso = true
            },
            [1.167] = {
                SoundId = "rbxassetid://95578909033022",
                Volume = 0.3,
                Looped = true,
                ParentTorso = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Laptop:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2.PrimaryPart;
            m6d.Part1 = v11.MainLaptop;
            m6d.Name = "MainLaptop";
            m6d.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end
    };
end;