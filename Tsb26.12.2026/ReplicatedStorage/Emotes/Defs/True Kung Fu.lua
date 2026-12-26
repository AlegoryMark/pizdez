-- ModuleScript: True Kung Fu
-- Path: ReplicatedStorage/Emotes/Defs/True Kung Fu

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 96495335054210,
        Looped = false,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://78898077539751",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, u9, p10, p11, p12) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            u9.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Destroying:Once(function() -- Line: 15
                -- upvalues: u9 (copy)
                u9:Stop(0.08);
            end);
            table.insert(p8, Accessory);
            table.insert(p8, u9);
            local v13 = props["True Kung Fu"];
            local HumanoidRootPart = u2.HumanoidRootPart;
            local Accessory2 = Instance.new("Accessory");
            Accessory2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory2);
            Accessory2.Name = "True Kung FuProps";
            local v14 = v13.Props:Clone();
            local v15 = HumanoidRootPart.CFrame * v13:GetAttribute("SourceRoot"):Inverse();
            local LeftHandle = v14:FindFirstChild("LeftHandle");
            local v16 = {};

            for _, descendant in ipairs(v14:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = v15 * descendant.CFrame;
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                    v16[descendant:GetAttribute("ImportLinkId")] = descendant;
                    local v17 = LeftHandle and descendant:IsDescendantOf(LeftHandle) and "Left Arm" or "Right Arm";
                    require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm(descendant, u2[v17]);

                    if descendant:IsA("UnionOperation") then
                        descendant.UsePartColor = true;
                    end;
                end;
            end;

            v14.Parent = Accessory2;

            for _, child in ipairs(v13.Joints:GetChildren()) do
                local v18 = child:Clone();
                v18.Part0 = u2[v18:GetAttribute("LimbName")];
                v18.Part1 = v16[v18:GetAttribute("LinkId")];
                v18.Parent = v18.Part0;
                v18:SetAttribute("EmoteProperty", true);
                table.insert(p8, v18);
            end;

            Accessory2.Parent = u2;
        end
    };
end;