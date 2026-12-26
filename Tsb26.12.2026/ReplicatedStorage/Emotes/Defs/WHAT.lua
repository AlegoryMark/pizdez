-- ModuleScript: WHAT
-- Path: ReplicatedStorage/Emotes/Defs/WHAT

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 18450685221,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://18450667599",
                Volume = 1,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props["bad to the bone"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            m6d.Part0 = u2.HumanoidRootPart;
            m6d.Part1 = v11.Top;
            m6d.Name = "Top";
            m6d.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end,

        Keyframes = {
            freeze = function(p12, p13, p14) -- Line: 24
                p14:AdjustSpeed(0);
            end
        }
    };
end;