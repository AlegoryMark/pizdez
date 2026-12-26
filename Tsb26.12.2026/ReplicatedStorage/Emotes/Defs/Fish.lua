-- ModuleScript: Fish
-- Path: ReplicatedStorage/Emotes/Defs/Fish

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 133621184333036,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",

        Startup = function(p8) -- Line: 6, Name: Startup
            -- upvalues: u2 (copy)
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                HumanoidRootPart = HumanoidRootPart:FindFirstChild("RootJoint");
            end;

            if not HumanoidRootPart then
                return;
            end;

            local C0 = HumanoidRootPart.C0;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "FishGroundOffset";
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Destroying:Once(function() -- Line: 14
                -- upvalues: HumanoidRootPart (copy), C0 (copy)
                if HumanoidRootPart.Parent then
                    HumanoidRootPart.C0 = C0;
                end;
            end);
            table.insert(p8, Accessory);
            Accessory.Parent = u2;
            HumanoidRootPart.C0 = CFrame.new(0, -2.45, 0) * C0;
        end,

        Sounds = { {
                SoundId = "rbxassetid://94065010653577",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } }
    };
end;