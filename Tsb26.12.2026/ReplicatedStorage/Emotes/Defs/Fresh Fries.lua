-- ModuleScript: Fresh Fries
-- Path: ReplicatedStorage/Emotes/Defs/Fresh Fries

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 14406679583,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14406845410",
                Volume = 2,
                Looped = false
            } },
        Keyframes = {
            appear = function(p8) -- Line: 15
                for _, child in pairs(p8.fries:GetChildren()) do
                    if child.Name ~= "primary" then
                        child.Transparency = 0;
                    end;
                end;
            end,

            freeze = function(p9, p10, p11) -- Line: 23
                p11:AdjustSpeed(0);
            end,

            gone = function(p12) -- Line: 27
                p12.box:Destroy();
            end
        },

        Startup = function(p13, p14, p15) -- Line: 33, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v16 = props.Fries.Fries:Clone();
            v16:SetAttribute("EmoteProperty", true);
            table.insert(p13, v16);
            p15.fries = v16;
            local v17 = props.Fries.primary:Clone();
            v17:SetAttribute("EmoteProperty", true);
            table.insert(p13, v17);
            v17.Part0 = u2.PrimaryPart;
            v17.Part1 = v16.primary;
            v17.Parent = u2.PrimaryPart;
            v16.Parent = u2;
            local v18 = props.Fries.Model:Clone();
            v18:SetAttribute("EmoteProperty", true);
            table.insert(p13, v18);
            local v19 = props.Fries["primary part"]:Clone();
            v19:SetAttribute("EmoteProperty", true);
            table.insert(p13, v19);
            v19.Part0 = u2["Right Arm"];
            v19.Part1 = v18["primary part"];
            v19.Parent = u2["Right Arm"];
            v18.Parent = u2;
            p15.box = v18;
            local v20 = props.Fries.Chair:Clone();
            v20:SetAttribute("EmoteProperty", true);
            table.insert(p13, v20);
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v20;
            Weld.C0 = CFrame.new(
                -0.0262451172,
                -0.944903374,
                0.946708679,
                1,
                4.04431057e-6,
                -1.05499259e-6,
                -4.04430102e-6,
                1,
                8.92530261e-6,
                1.05502875e-6,
                -8.92529806e-6,
                1
            );
            Weld.Parent = v20;
            v20.Parent = u2;
            local v21 = props.Fries.Table:Clone();
            v21:SetAttribute("EmoteProperty", true);
            table.insert(p13, v21);
            local Weld2 = Instance.new("Weld");
            Weld2.Part0 = u2.PrimaryPart;
            Weld2.Part1 = v21;
            Weld2.C0 = CFrame.new(
                -0.0000152587891,
                -1.70007861,
                -2.60010529,
                1,
                4.04431057e-6,
                -1.05499259e-6,
                -4.04430102e-6,
                1,
                8.92530261e-6,
                1.05502875e-6,
                -8.92529806e-6,
                1
            );
            Weld2.Parent = v21;
            v21.Parent = u2;
        end
    };
end;