-- ModuleScript: Am Dead
-- Path: ReplicatedStorage/Emotes/Defs/Am Dead

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        HideWeapon = true,
        Idle = 16002449836,
        Animation = 16002448046,
        FixRotation = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16002440477",
                Volume = 2,
                TimePosition = 0.125,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Coffin:Clone();
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Coffin = v11.Coffin;
            cs:AddTag(Coffin, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Coffin.Part0 = u2.PrimaryPart;
            Coffin.Part1 = v11;
            Coffin.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end,

        End = { 16002450289, 1.767, {
                SoundId = "rbxassetid://16002440403",
                Volume = 2,
                Looped = false
            } }
    };
end;