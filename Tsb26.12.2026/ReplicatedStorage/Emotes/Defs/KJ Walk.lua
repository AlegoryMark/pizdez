-- ModuleScript: KJ Walk
-- Path: ReplicatedStorage/Emotes/Defs/KJ Walk

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
game:GetService("TweenService");

local function own(p1, u2) -- Line: 4
    if typeof(u2) == "Instance" and u2:IsA("AnimationTrack") then
        local Accessory = Instance.new("Accessory");
        Accessory.Destroying:Once(function() -- Line: 7
            -- upvalues: u2 (copy)
            u2:Stop(0.15);
        end);
        table.insert(p1, Accessory);
    elseif typeof(u2) == "Instance" then
        u2:SetAttribute("EmoteProperty", true);
    end;

    table.insert(p1, u2);

    return u2;
end;

local function loadTrack(p3, p4) -- Line: 18
    -- upvalues: own (copy)
    local v5 = p3.play((tonumber(p4.AnimationId:match("%d+"))));
    v5.Priority = Enum.AnimationPriority.Action4;
    own(p3.cleanup, v5);

    return v5;
end;

local function sound(p6, p7, p8) -- Line: 25
    -- upvalues: own (copy)
    local u9 = p6.asset[p7]:Clone();
    u9.Name = "October_" .. p7;
    u9.Looped = p8 or false;
    u9.SoundGroup = game.SoundService:FindFirstChild("Sounds");
    u9.Parent = p6.char:FindFirstChild("Torso") or p6.char.HumanoidRootPart;
    own(p6.cleanup, u9);

    if not p8 then
        u9.Ended:Once(function() -- Line: 33
            -- upvalues: u9 (copy)
            u9:Destroy();
        end);
    end;

    return u9;
end;

local function attach(p10, p11) -- Line: 40
    -- upvalues: own (copy)
    local char = p10.char;
    local asset = p10.asset;
    local v12 = own(p10.cleanup, Instance.new("Accessory"));
    v12.Name = p10.name .. "Props";
    local v13 = asset.Prop:Clone();
    v13.Name = p11;
    local v14 = asset.Joints:GetChildren()[1];
    local Attribute = v14:GetAttribute("SourceLimb");
    local v15 = char[v14:GetAttribute("LimbName")].CFrame * Attribute:Inverse();
    local Descendants = v13:GetDescendants();

    if v13:IsA("BasePart") then
        table.insert(Descendants, v13);
    end;

    local v16;

    if p10.name == "Run ones" then
        v16 = v13:FindFirstChild("Television");
    else
        v16 = false;
    end;

    if v16 then
        p10.hiddenTV = {};
    end;

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            v.CFrame = v15 * v.CFrame;
            v.Anchored = false;
            v.Massless = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;

            if v16 and v:IsDescendantOf(v16) then
                p10.hiddenTV[v] = v.Transparency;
                v.Transparency = 1;
            end;
        end;
    end;

    v13.Parent = v12;

    for _, child in ipairs(asset.Joints:GetChildren()) do
        local v17 = child:Clone();
        v17.Part0 = char[v17:GetAttribute("LimbName")];
        v17.Part1 = v13:FindFirstChild(v17:GetAttribute("PartName"), true);

        if v13:IsA("BasePart") and v13.Name == v17:GetAttribute("PartName") then
            v17.Part1 = v13;
        end;

        own(p10.cleanup, v17);
        v17.Parent = v17.Part0;
        p10.joints = p10.joints or {};
        table.insert(p10.joints, v17);
    end;

    v12.Parent = char;
    p10.holder = v12;
    p10.prop = v13;

    return v12, v13;
end;

local function hideBody(p18) -- Line: 87
    local CurrentWeapon = p18.char:FindFirstChild("CurrentWeapon");
    local u19 = {};

    for _, descendant in ipairs(p18.char:GetDescendants()) do
        local v20 = descendant:FindFirstAncestorWhichIsA("Model");
        local v21;

        if v20 then
            if v20 == p18.char then
                v21 = false;
            else
                v21 = v20:GetAttribute("ZombieWeapon") or CurrentWeapon and CurrentWeapon:IsA("StringValue") and v20.Name == CurrentWeapon.Value;
            end;
        else
            v21 = v20;
        end;

        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and (descendant.Transparency < 1 and not (descendant:IsDescendantOf(p18.holder) or v21)) then
            u19[descendant] = descendant.Transparency;
            descendant.Transparency = 1;
        end;
    end;

    p18.holder.Destroying:Once(function() -- Line: 98
        -- upvalues: u19 (copy)
        for i, v in pairs(u19) do
            if i.Parent then
                i.Transparency = v;
            end;
        end;
    end);
end;

return function(p22, u23, p24, p25, p26, p27, u28) -- Line: 107
    -- upvalues: own (copy), attach (copy), hideBody (copy), RunService (copy)
    local script = p22.script;

    return {
        Animation = 92537491135043,
        Looped = true,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://80203582011317",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p29, p30, p31, p32, u33) -- Line: 118, Name: Startup
            -- upvalues: script (copy), u23 (copy), u28 (copy), own (ref), attach (ref), hideBody (ref), RunService (ref)
            local hideWeapons = require(script.EmoteHelpers).hideWeapons;
            table.insert(p29, hideWeapons(u23));
            local hideCosmetics = require(script.EmoteHelpers).hideCosmetics;
            table.insert(p29, hideCosmetics(u23));
            local v34 = {
                name = "KJ Walk",
                char = u23,
                asset = script.VFX.RealAssets.OctoberEmotes["KJ Walk"],
                track = p30,
                cleanup = p29,
                intcheck = u33,
                play = u28
            };
            p30.Priority = Enum.AnimationPriority.Action4;
            own(p29, p30);
            own(p29, u23.Humanoid.Died:Once(function() -- Line: 124
                -- upvalues: u33 (copy)
                u33();
            end));
            attach(v34, "StickRig");
            p30.Looped = true;
            hideBody(v34);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "KJ Walk",
                AnimSent = 92537491135043,
                Character = u23,
                RealBind = v34.holder
            });
            local u35 = own(p29, Instance.new("BodyVelocity"));
            u35.MaxForce = Vector3.new(100000, 0, 100000);
            u35.P = 1250;

            if not game.Players:GetPlayerFromCharacter(u23) then
                u35.Name = "KJWalkForward";
                u35.Parent = u23.HumanoidRootPart;
                local u36 = nil;
                u36 = own(p29, RunService.Heartbeat:Connect(function() -- Line: 151
                    -- upvalues: u23 (ref), u36 (ref), u35 (copy)
                    local v37 = u23.Parent and u23:FindFirstChild("HumanoidRootPart");

                    if not v37 then
                        u36:Disconnect();

                        return;
                    end;

                    local v38 = v37.CFrame.LookVector * Vector3.new(1, 0, 1);
                    u35.Velocity = v38.Magnitude > 0.01 and v38.Unit * 4.5 or Vector3.new(0, 0, 0);
                end));

                return;
            end;

            u35.Name = "moveme";
            u35:SetAttribute("Speed", 4.5);
            u35:SetAttribute("Fallout", 1);
            u35:SetAttribute("End", 0);
            u35:SetAttribute("NoY", true);
            u35.Parent = u23.HumanoidRootPart;
        end
    };
end;