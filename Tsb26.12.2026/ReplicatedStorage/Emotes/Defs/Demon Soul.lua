-- ModuleScript: Demon Soul
-- Path: ReplicatedStorage/Emotes/Defs/Demon Soul

-- Decompiled with Potassium's decompiler.

local function graft(p1, p2, p3) -- Line: 5
    local Torso = p2:FindFirstChild("Torso");

    if Torso then
        for _, child in ipairs(p2:GetChildren()) do
            if child.Name == "DemonSoulCosmetic" and child:GetAttribute("EmoteAura") then
                return;
            end;
        end;

        local v4 = p1:Clone();
        v4.Name = "DemonSoulCosmetic";

        for _, descendant in ipairs(v4:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CFrame = Torso.CFrame;
            elseif descendant:IsA("Beam") then
                descendant:SetAttribute("Look", descendant.Transparency);
                descendant.Transparency = NumberSequence.new(1);
            end;
        end;

        for _, descendant in ipairs(v4:GetDescendants()) do
            if descendant:IsA("Motor6D") and descendant:GetAttribute("AttachTo") then
                local v5 = p2:FindFirstChild(descendant:GetAttribute("AttachTo"));

                if v5 and v5:IsA("BasePart") then
                    descendant.Part0 = v5;
                elseif descendant.Part1 and descendant.Part1.Parent then
                    descendant.Part1:Destroy();
                end;
            end;
        end;

        v4:SetAttribute("Parts", #v4:GetDescendants());
        v4:SetAttribute("EmoteAura", p3);
        game:GetService("CollectionService"):AddTag(v4, "DemonSoulCosmetic");
        v4.Parent = p2;

        return v4;
    end;
end;

return function(p6, u7, p8, p9, p10, u11, p12) -- Line: 42
    -- upvalues: graft (copy)
    local clean = p6.clean;
    local Cosmetic = p6.script.VFX.VfxMods.DemonSoul.Kit.Cosmetic;
    local u13 = nil;
    u13 = {
        Animation = 70763061281627,
        Looped = false,
        Limited = true,
        AuraEffect = true,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p14, u15) -- Line: 54, Name: Startup
            -- upvalues: clean (copy), u7 (copy), u11 (copy), graft (ref), Cosmetic (copy), u13 (ref)
            clean(u7, u11);
            local u16 = false;

            local function give() -- Line: 57
                -- upvalues: u16 (ref), graft (ref), Cosmetic (ref), u7 (ref), u11 (ref)
                if not u16 then
                    u16 = true;
                    graft(Cosmetic, u7, u11);
                end;
            end;

            function u13.EndState(p17) -- Line: 63
                -- upvalues: u16 (ref), graft (ref), Cosmetic (ref), u7 (ref), u11 (ref)
                if p17 then
                    if not u16 then
                        u16 = true;
                        graft(Cosmetic, u7, u11);
                    end;
                else
                    u16 = true;
                end;
            end;

            u15.Looped = false;
            u15.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p14, Accessory);
            Accessory.Parent = u7;
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                AnimSent = 70763061281627,
                Character = u7,
                vfxName = u11,
                RealBind = Accessory
            });
            task.spawn(function() -- Line: 84
                -- upvalues: u7 (ref), u15 (copy), u16 (ref), graft (ref), Cosmetic (ref), u11 (ref)
                local RunService = game:GetService("RunService");
                local v18 = u7:FindFirstChildOfClass("Humanoid");
                local v19 = os.clock() + 15;
                local v20 = 0;
                local v21 = false;

                while os.clock() < v19 and (u7.Parent and (v18 and v18.Health > 0)) do
                    if u15.IsPlaying then
                        v20 = math.max(v20, u15.TimePosition);

                        if v20 >= 5.316666666666666 then
                            if not u16 then
                                u16 = true;
                                graft(Cosmetic, u7, u11);
                            end;

                            return;
                        end;

                        v21 = true;
                    elseif v21 then
                        return;
                    end;

                    RunService.Heartbeat:Wait();
                end;
            end);
        end
    };

    return u13;
end;