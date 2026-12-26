-- ModuleScript: UFO
-- Path: ReplicatedStorage/Emotes/Defs/UFO

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Animation = 17268633540,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://1835904215",
                Volume = 0.5,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.UFO:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local UFO = v11.UFO;
            UFO:SetAttribute("EmoteProperty", true);
            table.insert(p8, UFO);
            p10.md = UFO;
            UFO.Part0 = u2.PrimaryPart;
            UFO.Part1 = v11;
            UFO.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            p10.handle = v11;
        end
    };
end;