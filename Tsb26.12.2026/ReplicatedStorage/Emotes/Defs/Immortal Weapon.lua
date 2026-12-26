-- ModuleScript: Immortal Weapon
-- Path: ReplicatedStorage/Emotes/Defs/Immortal Weapon

-- Decompiled with Potassium's decompiler.

local function graft(p1, p2, p3) -- Line: 4
    local v4 = p2:FindFirstChild("Right Arm");
    local v5 = p2:FindFirstChild("Left Arm");
    local v6 = p2:FindFirstChildOfClass("Humanoid");

    if not (v4 and (v5 and (p2.Parent and (v6 and v6.Health > 0)))) then
        return;
    end;

    for _, child in ipairs(p2:GetChildren()) do
        if child.Name == "ArmAura" and child:GetAttribute("EmoteAura") == p3 then
            return;
        end;
    end;

    local v7 = p1:Clone();
    local LA = v7.LA;
    local CFrame = v5.CFrame;
    v7.RA.CFrame = v4.CFrame;
    LA.CFrame = CFrame;
    local Attach = v7.LA.Attach;
    v7.RA.Attach.Part0 = v4;
    Attach.Part0 = v5;
    v7:SetAttribute("EmoteAura", p3);
    v7.Parent = p2;
end;

return function(p8, u9, p10, p11, p12, u13, p14) -- Line: 22
    -- upvalues: graft (copy)
    local clean = p8.clean;
    local Kit = p8.script.VFX.VfxMods.ImmortalWeapon.Kit;

    return {
        Animation = 84562417816497,
        Looped = false,
        Limited = true,
        Preview = 99461872177041,
        AuraEffect = true,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p15, p16) -- Line: 36, Name: Startup
            -- upvalues: clean (copy), u9 (copy), u13 (copy), graft (ref), Kit (copy)
            clean(u9, u13);
            p16.Looped = false;
            p16.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p15, Accessory);
            Accessory.Parent = u9;
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                AnimSent = 84562417816497,
                Character = u9,
                vfxName = u13,
                RealBind = Accessory
            });
            local u17 = false;
            local u18 = {};

            local function grant() -- Line: 54
                -- upvalues: u17 (ref), u18 (copy), graft (ref), Kit (ref), u9 (ref), u13 (ref)
                if u17 then
                    return;
                end;

                u17 = true;

                for _, v in ipairs(u18) do
                    v:Disconnect();
                end;

                graft(Kit.ArmAura, u9, u13);
            end;

            local MarkerReachedSignal = p16:GetMarkerReachedSignal("454");
            table.insert(u18, MarkerReachedSignal:Connect(grant));
            table.insert(u18, p16.Stopped:Connect(grant));
            task.delay(15, grant);
        end
    };
end;