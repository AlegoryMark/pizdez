-- ModuleScript: Sneaky
-- Path: ReplicatedStorage/Emotes/Defs/Sneaky

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 74577180389811,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 3,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://138480601903848",
                ParentTorso = true,
                Volume = 1,
                Looped = true,
                PlaybackSpeed = 0.92
            } },

        Startup = function(p8, p9) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            p9.Priority = Enum.AnimationPriority.Action4;
            p9.Looped = true;
            local Sneaky = props.Sneaky;
            local v10 = u2["Right Arm"];
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "SneakyProps";
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u2;
            table.insert(p8, Accessory);
            local v11 = Sneaky.Prop:Clone();
            v11.Name = Sneaky:GetAttribute("PropName");
            v11.CFrame = v10.CFrame * Sneaky:GetAttribute("PropOffset");
            v11.Anchored = false;
            v11.Massless = true;
            v11.CanCollide = false;
            v11.CanTouch = false;
            v11.CanQuery = false;
            v11.Parent = Accessory;
            local v12 = Sneaky.Joint:Clone();
            v12.Name = Sneaky.Joint:GetAttribute("MotorName");
            v12.Part0 = v10;
            v12.Part1 = v11;
            v12:SetAttribute("EmoteProperty", true);
            v12.Parent = v10;
            table.insert(p8, v12);
        end
    };
end;