-- ModuleScript: Bhop
-- Path: ReplicatedStorage/Emotes/Defs/Bhop

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Fix = true,
        HideWeapon = true,
        Looped = true,
        Animation = 18897499721,
        Stun = "Slowed",
        StunAttribute = 1,
        Keyframes = {},
        Sounds = { {
                SoundId = "rbxassetid://18844493172",
                ParentTorso = true,
                Volume = 0.5,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Plane:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Plane = v11.Plane;
            Plane:SetAttribute("EmoteProperty", true);
            table.insert(p8, Plane);
            p10.md = Plane;
            Plane.Part0 = u2["Right Arm"];
            Plane.Part1 = v11;
            Plane.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;