-- ModuleScript: ActionCheck
-- Path: ReplicatedStorage/ActionCheck

-- Decompiled with Potassium's decompiler.

local v1 = {};
local PSPlus = require(game.ReplicatedStorage:WaitForChild("PSPlus"));

function v1.Check(p2, p3, p4) -- Line: 4
    -- upvalues: PSPlus (copy)
    local v5 = p4 or {};
    local ultimate = v5.ultimate;

    if p3:FindFirstChild("WitchBroom") and not table.find(v5, "Emote") then
        return;
    end;

    local v6 = false;

    if p3:FindFirstChild("ShinjiLock") and not (table.find(v5, "Emote") or table.find(v5, "Run")) then
        return;
    end;

    local v7 = p3:FindFirstChild("Freeze") or p3:FindFirstChild("Slowed");

    if v7 and (v7.Name == "Slowed" and (p3:FindFirstChild("CanWalk") and table.find(v5, "Run"))) then
        v7 = nil;
    end;

    if v7 and (p3:GetAttribute("Hiding") and (p3:GetAttribute("HideInside") and (type(v5[1]) == "string" and not (ultimate or table.find({ "M1", "Block", "Dashh", "Emote", "Run", "Burst", "Ragdoll", "FakeRagdoll", "Trashcan" }, v5[1]))))) then
        local v8 = true;

        for _, child in ipairs(p3:GetChildren()) do
            if not (child.Name ~= "Freeze" and child.Name ~= "Slowed" or child:GetAttribute("HideLock")) then
                v8 = false;
                break;
            end;
        end;

        if v8 then
            v7 = nil;
        end;
    end;

    if v7 and (p3:GetAttribute("InMech") and not (p3:FindFirstChild("FinalDeath") or (p3:FindFirstChild("AbsoluteImmortal") or (p3:GetAttribute("Finisherd") or (p3:FindFirstChild("RootAnchor") or (p3:FindFirstChild("CanEscape") or v7:GetAttribute("Forced"))))))) then
        v7 = nil;
    end;

    if v7 and (p3:FindFirstChild("WitchCamera") and not v7:GetAttribute("Forced")) then
        v7 = nil;
    end;

    if p3:FindFirstChild("WitchCamera") and p3:GetAttribute("Stunned") then
        return;
    end;

    if p3:FindFirstChild("WitchCamera") then
        local v9 = false;

        for _, v in pairs(v5) do
            if v == "Wand" or (v == "Pumpkin Bombs" or (v == "Acid Rain" or (v == "Sky Slam" or v == "Hex Bolt"))) then
                v9 = true;
            end;
        end;

        if not v9 then
            return;
        end;
    end;

    if v7 and (v7.Name == "Freeze" and (v7:GetAttribute("OverrideByDeath") and table.find(v5, "Death Blow"))) then
        v7 = nil;
    end;

    if v7 and (p3:FindFirstChild("DoingEmote") and table.find(v5, "Dashh")) then
        v7 = nil;
    end;

    local v10 = p3:FindFirstChildOfClass("ForceField");

    if table.find(v5, "Emote") and (v7 and (v10 and v10:GetAttribute("Emote"))) then
        v7 = nil;
    end;

    if v7 and not table.find(v5, "FakeRagdoll") then
        return;
    end;

    if p3:GetAttribute("NoUp") then
        table.insert(v5, "Ragdoll");
    end;

    if not ((not p3:FindFirstChild("Ragdoll") or table.find(v5, "Ragdoll")) and p3.Humanoid.Health > 0 or ultimate and p3:GetAttribute("Character") == "Zombie") then
        return;
    end;

    if p3:GetAttribute("Blocking") and not table.find(v5, "Block") then
        return;
    end;

    local CurrentWeapon = p3:FindFirstChild("CurrentWeapon");

    if CurrentWeapon and (CurrentWeapon.Value == "Sniper" and (table.find(v5, "Block") or (table.find(v5, "Dashh") or table.find(v5, "M1")))) then
        return;
    end;

    if PSPlus.on("NoAttack", p3) and not table.find(v5, "Emote") then
        return;
    end;

    if (p3:GetAttribute("CircusSpectator") or p3:HasTag("InParty")) and not (table.find(v5, "Emote") or (table.find(v5, "Run") or table.find(v5, "Dashh"))) then
        return;
    end;

    if workspace:GetAttribute("VIPServer") and not (table.find(v5, "Emote") or table.find(v5, "Run")) then
        v6 = workspace:GetAttribute("RoundOngoing") and (workspace:GetAttribute("RoundType") == 2 and not p3:GetAttribute("CanAttack")) and true or v6;
        local Tagged = game:GetService("CollectionService"):GetTagged("NoAttackPS");

        if #Tagged > 0 then
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            OverlapParams_new_ret.FilterDescendantsInstances = Tagged;

            for _, v in pairs(workspace:GetPartsInPart(p3.PrimaryPart, OverlapParams_new_ret)) do
                if table.find(Tagged, v) then
                    v6 = true;
                    break;
                end;
            end;
        end;
    end;

    if workspace:GetAttribute("GlobalStun") and not table.find(v5, "Emote") then
        return;
    end;

    if v6 then
        return;
    end;

    local Torso = p3:FindFirstChild("Torso");
    local PrimaryPart = p3.PrimaryPart;

    if Torso and (PrimaryPart and (Torso.Position - PrimaryPart.Position).magnitude > 5) then
        local v11 = true;
        local v12 = p3:FindFirstChildOfClass("Humanoid");

        if v12 then
            local v13 = { 18182456608, 16065180813, 14901894832, 13632671563, 13633468484, 71181015443030, 18182425133, 136370737633649 };

            for _, v in pairs(v12:GetPlayingAnimationTracks()) do
                local string_match_ret = string.match(v.Animation.AnimationId, "%d+");
                local v14 = tonumber(string_match_ret);

                if table.find(v13, v14) then
                    v11 = false;
                    break;
                end;
            end;
        end;

        if not v11 then
            return;
        end;
    end;

    return true;
end;

return v1;