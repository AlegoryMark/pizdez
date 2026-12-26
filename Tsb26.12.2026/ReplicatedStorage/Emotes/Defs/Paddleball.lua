-- ModuleScript: Paddleball
-- Path: ReplicatedStorage/Emotes/Defs/Paddleball

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Idle = 16523084292,
        Animation = 16523080348,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://16523730144",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            },
            [0.45] = {
                SoundId = "rbxassetid://16523118734",
                Volume = 1,
                Looped = true,
                ParentTorso = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 21, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.paddle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            m6d.Part0 = u2["Right Arm"];
            m6d.Part1 = v11.Wood;
            m6d.Name = "Wood";
            m6d.Parent = u2["Right Arm"];
            v11.Parent = u2["Right Arm"];
        end,

        End = { 16523235955, 1.583, {
                SoundId = "rbxassetid://16523118347",
                Volume = 1,
                Looped = false
            } }
    };
end;