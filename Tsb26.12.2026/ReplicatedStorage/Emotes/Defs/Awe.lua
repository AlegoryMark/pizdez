-- ModuleScript: Awe
-- Path: ReplicatedStorage/Emotes/Defs/Awe

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 17863040703,
        Looped = false,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17822653772",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Cube:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Cube = v11.Cube;
            Cube:SetAttribute("EmoteProperty", true);
            table.insert(p8, Cube);
            p10.md = Cube;
            v11.Name = "Cube";
            Cube.Part0 = u2["Right Arm"];
            Cube.Part1 = v11;
            Cube.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;