-- ModuleScript: Mop
-- Path: ReplicatedStorage/Emotes/Defs/Mop

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 14520410356,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14520228185",
                Volume = 0.9,
                TimePosition = 0,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Mop.Handle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local v12 = props.Mop.M6D:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Name = "Handle";
            v12.Part0 = u2["Left Arm"];
            v12.Part1 = v11;
            v12.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;