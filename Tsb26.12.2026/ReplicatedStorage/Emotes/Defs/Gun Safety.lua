-- ModuleScript: Gun Safety
-- Path: ReplicatedStorage/Emotes/Defs/Gun Safety

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 129722512665420,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://130627465104635",
                Volume = 0.8
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.gun1:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Motor6D = v11.Motor6D;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            p10.md = Motor6D;
            Motor6D.Part0 = u2["Right Arm"];
            Motor6D.Part1 = v11;
            Motor6D.Parent = u2["Right Arm"];
            v11.Parent = u2;
            local v12 = props.gun2:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Motor6D2 = v12.Motor6D;
            Motor6D2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D2);
            p10.md = Motor6D2;
            Motor6D2.Part0 = u2.PrimaryPart;
            Motor6D2.Part1 = v12;
            Motor6D2.Parent = u2.PrimaryPart;
            v12.Parent = u2;
        end
    };
end;