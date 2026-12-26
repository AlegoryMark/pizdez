-- ModuleScript: Throne
-- Path: ReplicatedStorage/Emotes/Defs/Throne

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Fix = true,
        Idle = 18450698238,
        Animation = 18450697195,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://18450718148",
                Volume = 1,
                ParentTorso = true
            },
            [0.65] = {
                SoundId = "rbxassetid://18450718643",
                Volume = 0.4,
                ParentTorso = true,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Throne:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            m6d.Name = "Throne";
            m6d.Part0 = u2.HumanoidRootPart;
            m6d.Part1 = v11;
            m6d.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end,

        Keyframes = {}
    };
end;