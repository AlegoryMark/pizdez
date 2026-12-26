-- ModuleScript: Abyssal
-- Path: ReplicatedStorage/Emotes/Defs/Abyssal

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 74656479777829,
        Looped = false,
        Stun = "Slowed",
        StunAttribute = 2,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://115486638298828",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, u9, p10, p11, p12) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            u9.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Destroying:Once(function() -- Line: 16
                -- upvalues: u9 (copy)
                u9:Stop(0.08);
            end);
            table.insert(p8, Accessory);
            table.insert(p8, u9);
            local Abyssal = props.Abyssal;
            local HumanoidRootPart = u2.HumanoidRootPart;
            local Accessory2 = Instance.new("Accessory");
            Accessory2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory2);
            Accessory2.Name = "AbyssalProps";
            local v13 = Abyssal.Props:Clone();
            local v14 = HumanoidRootPart.CFrame * Abyssal:GetAttribute("SourceRoot"):Inverse();
            local v15 = {};

            for _, descendant in ipairs(v13:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = v14 * descendant.CFrame;
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                    v15[descendant:GetAttribute("ImportLinkId")] = descendant;
                end;
            end;

            v13.Parent = Accessory2;

            for _, child in ipairs(Abyssal.Joints:GetChildren()) do
                local v16 = child:Clone();
                v16.Part0 = u2[v16:GetAttribute("LimbName")];
                v16.Part1 = v15[v16:GetAttribute("LinkId")];
                v16.Parent = v16.Part0;
                v16:SetAttribute("EmoteProperty", true);
                table.insert(p8, v16);
            end;

            Accessory2.Parent = u2;
        end
    };
end;