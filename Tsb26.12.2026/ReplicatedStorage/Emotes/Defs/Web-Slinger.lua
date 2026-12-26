-- ModuleScript: Web-Slinger
-- Path: ReplicatedStorage/Emotes/Defs/Web-Slinger

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    local props = p1.props;
    local cs = p1.cs;

    return {
        Animation = 117471282943265,
        Idle = 133915139105956,
        Looped = false,
        Stun = "Freeze",
        HideWeapon = true,
        End = { 89084018360144, 1.0333333, {
                SoundId = "rbxassetid://111818875706746",
                Volume = 1,
                Looped = false
            } },
        Sounds = { {
                SoundId = "rbxassetid://76922559257897",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, u9, p10, p11, u12) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy), cs (copy), u7 (copy)
            u9.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Destroying:Once(function() -- Line: 17
                -- upvalues: u9 (copy)
                u9:Stop(0.08);
            end);
            table.insert(p8, Accessory);
            table.insert(p8, u9);
            u9.Looped = false;
            local v13 = props["Web-Slinger"];
            local HumanoidRootPart = u2.HumanoidRootPart;
            local u14 = false;
            local u15 = {};

            local function keep(p16) -- Line: 28
                -- upvalues: cs (ref), u2 (ref), u15 (copy)
                p16:SetAttribute("EmoteProperty", true);
                cs:AddTag(p16, "emoteendstuff" .. u2.Name);
                table.insert(u15, p16);

                return p16;
            end;

            local Accessory2 = Instance.new("Accessory");
            Accessory2:SetAttribute("EmoteProperty", true);
            cs:AddTag(Accessory2, "emoteendstuff" .. u2.Name);
            table.insert(u15, Accessory2);
            local Accessory3 = Instance.new("Accessory");
            Accessory3:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory3);
            Accessory3.Destroying:Once(function() -- Line: 38
                -- upvalues: u14 (ref), u12 (copy), u15 (copy)
                if u14 and u12.interrupted == "CancelEmote" then
                    return;
                end;

                for _, v in ipairs(u15) do
                    v:Destroy();
                end;
            end);
            Accessory2.Name = "Web-SlingerProps";
            local v17 = v13.Props:Clone();
            local v18 = HumanoidRootPart.CFrame * v13:GetAttribute("SourceRoot"):Inverse();
            local v19 = {};

            for _, descendant in ipairs(v17:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = v18 * descendant.CFrame;
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                    v19[descendant:GetAttribute("ImportLinkId")] = descendant;
                end;
            end;

            v17.Parent = Accessory2;

            for _, child in ipairs(v13.Joints:GetChildren()) do
                local v20 = child:Clone();
                v20.Part0 = u2[v20:GetAttribute("LimbName")];
                v20.Part1 = v19[v20:GetAttribute("LinkId")];
                v20.Parent = v20.Part0;
                v20:SetAttribute("EmoteProperty", true);
                cs:AddTag(v20, "emoteendstuff" .. u2.Name);
                table.insert(u15, v20);
            end;

            Accessory2:SetAttribute("WebHeightScale", 80);
            Accessory2.Parent = u2;
            table.insert(p8, u9.Stopped:Connect(function() -- Line: 69
                -- upvalues: u12 (copy), u7 (ref), u14 (ref)
                if u12.interrupted then
                    return;
                end;

                local v21 = u7(133915139105956);
                v21.Priority = Enum.AnimationPriority.Action4;
                v21.Looped = true;
                u14 = true;
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Web-Slinger",
                AnimSent = 117471282943265,
                Character = u2,
                RealBind = Accessory2
            });
        end
    };
end;