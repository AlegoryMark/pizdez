-- ModuleScript: Monster Mash Potion
-- Path: ReplicatedStorage/Emotes/Defs/Monster Mash Potion

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Animation = 35654637,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://35930009",
                Looped = true,
                Volume = 0.25,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.potion:Clone();
            v11.Parent = u2;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2["Right Arm"];
            Weld.Part1 = v11;
            Weld.C0 = CFrame.new(-0.100006104, -1, 0.499969482, 1, 0, 0, 0, -1.00000012, -2.79396772e-9, 0, -2.79396772e-9, -1);
            Weld.Parent = v11;

            for _, v in pairs({ Weld, v11 }) do
                v:SetAttribute("EmoteProperty", true);
                table.insert(p8, v);
            end;
        end
    };
end;