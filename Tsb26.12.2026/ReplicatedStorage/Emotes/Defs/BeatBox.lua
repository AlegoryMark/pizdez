-- ModuleScript: BeatBox
-- Path: ReplicatedStorage/Emotes/Defs/BeatBox

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, u7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;
    local u8 = nil;
    u8 = {
        Animation = 74256903296530,
        GemAnimation = 75510437017795,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u2 (copy), cs (copy), u4 (copy), u3 (copy), props (copy), u7 (copy), u8 (ref)
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart then
                return;
            end;

            if not u2:FindFirstChild("HideWeapon") then
                for _, child in u2:GetChildren() do
                    if child:GetAttribute("ZombieWeapon") then
                        local shared_cfolder_ret = shared.cfolder({
                            Name = "HideWeapon",
                            Parent = u2
                        });
                        cs:AddTag(shared_cfolder_ret, "emotestun" .. (u4 or (u3 or u2)).Name);
                        table.insert(p9, shared_cfolder_ret);
                        break;
                    end;
                end;
            end;

            local v12 = props.BeatBoxGem:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p9, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            p11.Handle = v12;
            local v13 = nil;
            local v14 = nil;

            for _, child in v12:GetChildren() do
                if child:IsA("BasePart") and child.Name == "handle" then
                    v14 = child;
                elseif child:IsA("Motor6D") then
                    v13 = child;
                end;
            end;

            v13:SetAttribute("EmoteProperty", true);
            table.insert(p9, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            p11.md = v13;
            v13.Part0 = HumanoidRootPart;
            v13.Part1 = v14;
            v13.Parent = HumanoidRootPart;
            v12.Parent = u2;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            Accessory.Parent = u2;
            local u15 = u7(u8.GemAnimation);
            u15.Looped = true;
            u15.Priority = Enum.AnimationPriority.Action4;
            u15:Play(0.1, 1, 1);
            u15.TimePosition = p10.TimePosition;
            Accessory.Destroying:Once(function() -- Line: 47
                -- upvalues: u15 (copy)
                u15:Stop(0.15);
            end);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "BeatBox",
                AnimSent = 74256903296530,
                Character = u2,
                RealBind = Accessory
            });
        end,

        Sounds = { {
                SoundId = "rbxassetid://126965784729989",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            }, {
                SoundId = "rbxassetid://137290440382140",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } }
    };

    return u8;
end;