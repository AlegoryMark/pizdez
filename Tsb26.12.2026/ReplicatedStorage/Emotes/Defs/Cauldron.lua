-- ModuleScript: Cauldron
-- Path: ReplicatedStorage/Emotes/Defs/Cauldron

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local u8 = {};

    return {
        Animation = 79538016030016,
        Idle = 86817912352723,
        IdleLooped = true,
        IdleEase = 0.05,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://127646219769236",
                Volume = 1
            } },
        IdleSound = {
            SoundId = "rbxassetid://102379945585804",
            Volume = 1,
            Looped = true
        },

        Startup = function(p9, p10, p11, p12, u13) -- Line: 15, Name: Startup
            -- upvalues: script (copy), u2 (copy), u8 (copy)
            local Cauldron = script.VFX.RealAssets.Cauldron;
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");
            local v14 = u2:FindFirstChildOfClass("Humanoid");

            if not (HumanoidRootPart and v14) then
                return;
            end;

            p10.Priority = Enum.AnimationPriority.Action4;
            local Attribute = Cauldron:GetAttribute("Offset");
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "CauldronProps";
            Accessory:SetAttribute("EmoteProperty", true);
            local v15 = Cauldron.Prop:Clone();
            v15.Name = "Cauldron";
            v15:PivotTo(HumanoidRootPart.CFrame * Attribute);

            for _, descendant in ipairs(v15:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                end;
            end;

            v15.Parent = Accessory;
            Accessory.Parent = u2;
            table.insert(p9, Accessory);
            local Weld = Instance.new("Weld");
            local HumanoidRootPart2 = v15.HumanoidRootPart;
            Weld.Part0 = HumanoidRootPart;
            Weld.Part1 = HumanoidRootPart2;
            Weld.C0 = Attribute;
            Weld.Parent = v15.HumanoidRootPart;
            Accessory:SetAttribute("Phase", "Start");
            Accessory:SetAttribute("PhaseStarted", workspace:GetServerTimeNow() - p10.TimePosition);
            local v16 = v15.AnimationController.Animator:LoadAnimation(Cauldron.ObjectStart);
            v16.Looped = false;
            v16:Play(0);
            v16.TimePosition = p10.TimePosition;
            u8.holder = Accessory;
            u8.prop = v15;
            u8.object = v16;
            u8.asset = Cauldron;
            table.insert(p9, v14.Died:Once(function() -- Line: 50
                -- upvalues: u13 (copy)
                u13();
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Cauldron",
                AnimSent = 79538016030016,
                Character = u2,
                RealBind = Accessory
            });
        end,

        IdleStarted = function(u17) -- Line: 61, Name: IdleStarted
            -- upvalues: u8 (copy)
            local holder = u8.holder;

            if not (holder and (holder.Parent and u8.prop.Parent)) then
                return;
            end;

            u17.Priority = Enum.AnimationPriority.Action4;
            u8.object:Stop(0);
            local u18 = u8.prop.AnimationController.Animator:LoadAnimation(u8.asset.ObjectIdle);
            u18.Looped = true;
            u18.Priority = Enum.AnimationPriority.Action4;
            u18:Play(0.05);
            u18.TimePosition = u17.TimePosition;
            u8.object = u18;
            holder:SetAttribute("PhaseStarted", workspace:GetServerTimeNow() - u17.TimePosition);
            holder:SetAttribute("Phase", "Idle");
            local u19 = u17.DidLoop:Connect(function() -- Line: 76
                -- upvalues: u18 (copy), u17 (copy)
                u18.TimePosition = u17.TimePosition;
            end);
            holder.Destroying:Once(function() -- Line: 79
                -- upvalues: u19 (copy)
                u19:Disconnect();
            end);
        end
    };
end;