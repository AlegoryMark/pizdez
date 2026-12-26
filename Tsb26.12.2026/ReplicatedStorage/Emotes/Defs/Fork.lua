-- ModuleScript: Fork
-- Path: ReplicatedStorage/Emotes/Defs/Fork

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Stun = "Slowed",
        Looped = true,
        Animation = 13727117367,

        Startup = function(p8, p9) -- Line: 5, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v10 = props.Fork.RightGrip:Clone();
            table.insert(p8, v10);
            local Motor6D = Instance.new("Motor6D");
            Motor6D.C0 = CFrame.new(
                -0.000549316406,
                -1.00001884,
                0.000057220459,
                -1.1920929e-7,
                1.00000012,
                0,
                1.00000012,
                -1.1920929e-7,
                0,
                0,
                0,
                -1.00000024
            );
            Motor6D.Part0 = u2["Left Arm"];
            Motor6D.Part1 = v10;
            Motor6D.Parent = v10;
            v10.Parent = u2;
            local v11 = props.Fork.Fork:Clone();
            table.insert(p8, v11);
            v10.Fork.Part0 = v10;
            v10:SetAttribute("EmoteProperty", true);
            v10.Fork.Part1 = v11;
            v11:SetAttribute("EmoteProperty", true);
            v11.Parent = u2;
            local v12 = ogsfx({
                SoundId = "rbxassetid://13727102947",
                Volume = 0.4,
                Looped = true,
                Parent = v11
            });
            table.insert(p8, v12);
            v12:Play();
        end
    };
end;