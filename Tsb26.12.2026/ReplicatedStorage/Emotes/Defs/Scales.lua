-- ModuleScript: Scales
-- Path: ReplicatedStorage/Emotes/Defs/Scales

-- Decompiled with Potassium's decompiler.

local CFrame_new_ret = CFrame.new(-0.6908, -0.1824, -1.0275, 0, 0, 1, 0, 1, 0, -1, 0, 0);

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 3
    -- upvalues: CFrame_new_ret (copy)
    local script = p1.script;

    return {
        Animation = 114313087795748,
        VictimAnimation = 89416035080589,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,

        Startup = function(p8, p9) -- Line: 7, Name: Startup
            -- upvalues: u2 (copy), script (copy), CFrame_new_ret (ref)
            p9.Priority = Enum.AnimationPriority.Action4;
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart then
                return;
            end;

            local v10 = script.VFX.RealAssets.Scales["Scales of Justice"]:Clone();
            v10:SetAttribute("EmoteProperty", true);
            local Motor6D = Instance.new("Motor6D");
            Motor6D.Name = "1";
            Motor6D.Part0 = HumanoidRootPart;
            Motor6D.Part1 = v10["1"];
            Motor6D.C0 = CFrame_new_ret;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, v10);
            table.insert(p8, Motor6D);
            v10.Parent = u2;
            Motor6D.Parent = HumanoidRootPart;
        end,

        Sounds = { {
                SoundId = "rbxassetid://91195333001900",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } }
    };
end;