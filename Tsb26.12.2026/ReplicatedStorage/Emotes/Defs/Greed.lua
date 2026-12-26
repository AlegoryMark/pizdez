-- ModuleScript: Greed
-- Path: ReplicatedStorage/Emotes/Defs/Greed

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 122887697782216,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1.6,
        Sounds = { {
                SoundId = "rbxassetid://80873338449533",
                Volume = 0.25,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Chest:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Motor6D = v11.Motor6D;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            p10.md = Motor6D;
            Motor6D.Part0 = u2.PrimaryPart;
            Motor6D.Part1 = v11;
            Motor6D.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end
    };
end;