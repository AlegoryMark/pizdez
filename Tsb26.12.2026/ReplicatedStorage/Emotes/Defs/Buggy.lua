-- ModuleScript: Buggy
-- Path: ReplicatedStorage/Emotes/Defs/Buggy

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");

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

local function fadeSound(u18, u19, p20, p21, u22) -- Line: 87
    -- upvalues: TweenService (copy)
    u18.fades = u18.fades or {};

    if u18.fades[u19] then
        u18.fades[u19]:Cancel();
    end;

    if p20 > 0 and not u19.Playing then
        u19:Play();
    end;

    local u23 = TweenService:Create(u19, TweenInfo.new(p21, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Volume = p20
    });
    u18.fades[u19] = u23;
    u23.Completed:Once(function(p24) -- Line: 97
        -- upvalues: u18 (copy), u19 (copy), u23 (copy), u22 (copy)
        if u18.fades[u19] ~= u23 then
            return;
        end;

        u18.fades[u19] = nil;

        if p24 == Enum.PlaybackState.Completed and (u22 and u19.Parent) then
            u19:Stop();
        end;
    end);
    u23:Play();
end;

local function transitionSound(u25, p26) -- Line: 109
    -- upvalues: sound (copy), fadeSound (copy), own (copy), RunService (copy)
    local u27 = sound(u25, p26);
    local Volume = u27.Volume;
    u27.Volume = 0;
    fadeSound(u25, u27, Volume, 1);
    own(u25.cleanup, RunService.Heartbeat:Connect(function() -- Line: 114
        -- upvalues: u27 (copy), fadeSound (ref), u25 (copy)
        if not (u27.Parent and (u27.Playing and u27.IsLoaded)) then
            return;
        end;

        if u27.TimeLength - u27.TimePosition <= 1 and not u27:GetAttribute("FadingOut") then
            u27:SetAttribute("FadingOut", true);
            fadeSound(u25, u27, 0, 1);
        end;
    end));
end;

return function(p28, u29, p30, p31, p32, p33, u34) -- Line: 125
    -- upvalues: own (copy), attach (copy), fadeSound (copy), RunService (copy), transitionSound (copy)
    local script = p28.script;

    return {
        Animation = 80930817870522,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 2,
        HideWeapon = true,

        Startup = function(p35, u36, p37, p38, u39) -- Line: 134, Name: Startup
            -- upvalues: u29 (copy), script (copy), u34 (copy), own (ref), attach (ref), fadeSound (ref), RunService (ref), transitionSound (ref)
            local u40 = {
                name = "Buggy",
                char = u29,
                asset = script.VFX.RealAssets.OctoberEmotes.Buggy,
                track = u36,
                cleanup = p35,
                intcheck = u39,
                play = u34
            };
            u36.Priority = Enum.AnimationPriority.Action4;
            own(p35, u36);
            own(p35, u29.Humanoid.Died:Once(function() -- Line: 138
                -- upvalues: u39 (copy)
                u39();
            end));
            attach(u40, "Buggy");
            u36.Looped = true;
            local u41 = u40.play((tonumber(u40.asset.Walk.AnimationId:match("%d+"))));
            u41.Priority = Enum.AnimationPriority.Action4;
            own(u40.cleanup, u41);
            u41.Looped = true;
            local u42 = u40.asset.IdleSound:Clone();
            u42.Name = "October_IdleSound";
            u42.Looped = true;
            u42.SoundGroup = game.SoundService:FindFirstChild("Sounds");
            u42.Parent = u40.char:FindFirstChild("Torso") or u40.char.HumanoidRootPart;
            own(u40.cleanup, u42);
            local u43 = u40.asset.WalkingSound:Clone();
            u43.Name = "October_WalkingSound";
            u43.Looped = true;
            u43.SoundGroup = game.SoundService:FindFirstChild("Sounds");
            u43.Parent = u40.char:FindFirstChild("Torso") or u40.char.HumanoidRootPart;
            own(u40.cleanup, u43);
            local Volume = u42.Volume;
            local Volume2 = u43.Volume;
            u42.Volume = 0;
            u43.Volume = 0;
            fadeSound(u40, u42, Volume, 1.2);
            u40.holder.Destroying:Once(function() -- Line: 149
                -- upvalues: u40 (copy)
                for _, v in pairs(u40.fades or {}) do
                    v:Cancel();
                end;
            end);
            local u44 = false;
            local u45 = 0;
            local u46 = 0;
            local Position = u29.HumanoidRootPart.Position;
            local u47 = 0;
            own(p35, RunService.Heartbeat:Connect(function(p48) -- Line: 156
                -- upvalues: u39 (copy), u46 (ref), u29 (ref), u47 (ref), Position (ref), u44 (ref), u45 (ref), u40 (copy), u36 (copy), u41 (copy), fadeSound (ref), u42 (copy), transitionSound (ref), u43 (copy), Volume2 (copy), Volume (copy)
                if u39.interrupted then
                    return;
                end;

                u46 = u46 + p48;

                if u46 >= 0.12 then
                    local v49 = u29.Parent and u29:FindFirstChild("HumanoidRootPart");

                    if not v49 then
                        return;
                    end;

                    local Position2 = v49.Position;
                    u47 = ((Position2 - Position) * Vector3.new(1, 0, 1)).Magnitude / u46;
                    u46 = 0;
                    Position = Position2;
                end;

                local v50 = (u44 and 0.4 or 0.8) < u47;
                u45 = v50 == u44 and 0 or (u45 + p48 or 0);

                if u45 < 0.1 then
                    return;
                end;

                u44 = v50;
                u45 = 0;
                u40.holder:SetAttribute("Walking", u44);

                if u44 then
                    u36:AdjustWeight(0.001, 0.1);
                    u41:Play(0.1);
                    fadeSound(u40, u42, 0, 1.2, true);
                    transitionSound(u40, "StartWalkSound");
                    fadeSound(u40, u43, Volume2, 1.2);

                    return;
                end;

                u41:Stop(0.1);
                u36:AdjustSpeed(1);
                u36:AdjustWeight(1, 0.1);
                fadeSound(u40, u43, 0, 1.2, true);
                transitionSound(u40, "StopWalkSound");
                fadeSound(u40, u42, Volume, 1.2);
            end));
        end
    };
end;