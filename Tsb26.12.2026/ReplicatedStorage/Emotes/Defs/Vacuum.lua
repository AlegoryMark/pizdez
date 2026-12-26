-- ModuleScript: Vacuum
-- Path: ReplicatedStorage/Emotes/Defs/Vacuum

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 94748623142602,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 3,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://109807173427004",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            p9.Priority = Enum.AnimationPriority.Action4;
            p9.Looped = true;
            local Vacuum = props.Vacuum;
            local HumanoidRootPart = u2.HumanoidRootPart;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "VacuumProps";
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u2;
            table.insert(p8, Accessory);
            local v10 = Vacuum.Prop:Clone();
            v10.Name = Vacuum:GetAttribute("PropName");
            local v11 = HumanoidRootPart.CFrame * Vacuum:GetAttribute("PropOffset");

            for _, descendant in ipairs(v10:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = v11 * Vacuum.Prop.PrimaryPart.CFrame:ToObjectSpace(descendant.CFrame);
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                end;
            end;

            v10.Parent = Accessory;
            local v12 = Vacuum.Joint:Clone();
            v12.Name = Vacuum.Joint:GetAttribute("MotorName");
            local PrimaryPart = v10.PrimaryPart;
            v12.Part0 = HumanoidRootPart;
            v12.Part1 = PrimaryPart;
            v12:SetAttribute("EmoteProperty", true);
            v12.Parent = HumanoidRootPart;
            table.insert(p8, v12);
        end
    };
end;