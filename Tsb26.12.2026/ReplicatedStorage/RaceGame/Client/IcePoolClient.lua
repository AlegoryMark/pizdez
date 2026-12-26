-- LocalScript: IcePoolClient
-- Path: ReplicatedStorage/RaceGame/Client/IcePoolClient

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local MovieeRockDebri = require(KartShared:WaitForChild("MovieeRockDebri"));
local IceSmash = require(KartShared:WaitForChild("IceSmash"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local Spike = RaceGame:WaitForChild("IceAssets"):WaitForChild("Spike");
local CameraShake = RaceGame:WaitForChild("LightningAssets"):WaitForChild("LightningStrike"):WaitForChild("CameraShake");
local Part_Icles = require(game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("Part_Icles"));
Part_Icles:Activate();
local Exponential = Enum.EasingStyle.Exponential;
local u1 = { 0.03, 0.1 };
local u2 = {
    count = 8,
    sizeSkew = 1.8,
    thickness = 0.12,
    transparency = 0.2,
    gravity = 140,
    fadeTime = 0.5,
    size = { 1.4, 4.2 },
    color = Color3.fromRGB(165, 220, 255),
    material = Enum.Material.Glass,
    outward = { 16, 36 },
    upward = { 26, 48 },
    fast = {
        count = 3,
        outward = { 45, 65 },
        upward = { 55, 75 }
    },
    lieFor = { 0.6, 1.4 }
};
local Folder = Instance.new("Folder");
Folder.Name = "IceEffects";
Folder.Parent = workspace;
local Random_new_ret = Random.new();
local TweenInfo_new_ret = TweenInfo.new(u2.fadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

local function addSpike(p3, p4, p5) -- Line: 55
    -- upvalues: KartConfig (copy), Spike (copy), u1 (copy)
    local Random_new_ret2 = Random.new(p4 + 1);
    local IceSpikeHeight = KartConfig.IceSpikeHeight;
    local v6 = Spike:Clone();
    v6:ScaleTo(IceSpikeHeight / v6:WaitForChild("Shell").Size.Y);
    local v7 = Random_new_ret2:NextNumber(0, 6.283185307179586);
    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local math_cos_ret = math.cos(v7);
    local math_sin_ret = math.sin(v7);
    local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
    local v8 = Random_new_ret2:NextNumber(0, KartConfig.IceSpikeTilt);
    local v9 = p3 * CFrame_fromAxisAngle(Vector3_new_ret, (math.rad(v8))) * CFrame.Angles(0, Random_new_ret2:NextNumber(0, 6.283185307179586), 0);
    v6:PivotTo(v9);
    local v10 = {
        sinksAt = (1 / 0),
        sinkCrater = nil,
        sunk = false,
        model = v6,
        parts = {},
        glints = {},
        lights = {},
        ground = p3 * CFrame.new(0, 0.3, 0),
        width = v6.Shell.Size.X
    };
    local v11 = math.floor(p4 * 1000) % 2147483000 + 1;
    v10.seed = math.max(1, v11);

    for _, descendant in v6:GetDescendants() do
        if descendant:IsA("BasePart") and not descendant:GetAttribute("GlintZone") then
            local v12 = v9:ToObjectSpace(descendant.CFrame);
            local UpVector = v12.UpVector;
            local v13 = (v12.Y + UpVector.Y * descendant.Size.Y * 0.35 / 2 + 0.3) / math.max(UpVector.Y, 0.2);
            local v14 = descendant.Name == "Shell";
            local parts = v10.parts;
            local v15 = {
                part = descendant,
                final = descendant.CFrame,
                size = descendant.Size,
                hidden = v9 * (v12 - UpVector * v13) * CFrame.Angles(0, -0.3490658503988659, 0),
                hiddenSize = descendant.Size * 0.35,
                lag = v14 and 0 or Random_new_ret2:NextNumber(u1[1], u1[2]),
                riseTime = KartConfig.IceSpikeRiseTime * (v14 and 1 or 0.8)
            };
            table.insert(parts, v15);
        elseif descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            table.insert(v10.glints, descendant);
        elseif descendant:IsA("Light") then
            table.insert(v10.lights, {
                light = descendant,
                brightness = descendant.Brightness
            });
        end;
    end;

    v6.Parent = p5;

    return v10;
end;

local function crater(p16) -- Line: 107
    -- upvalues: KartConfig (copy), Folder (copy), CollectionService (copy), MovieeRockDebri (copy)
    if KartConfig.IceCraterRadius <= 0 or p16.sunk then
        return;
    end;

    local v17 = { Folder, workspace:FindFirstChild("IcePools"), workspace:FindFirstChild("Karts") };

    for _, v in CollectionService:GetTagged("KartDummy") do
        table.insert(v17, v);
    end;

    local KartCrater = MovieeRockDebri.KartCrater;
    local v18 = {
        Position = p16.ground.Position,
        Radius = KartConfig.IceCraterRadius,
        ChunkScale = KartConfig.IceCraterChunk,
        IgnoreList = v17
    };
    local v19 = p16.sinksAt - workspace:GetServerTimeNow();
    v18.LifeTime = math.max(v19, 0) + 3 + KartConfig.IcePoolFadeTime + 0.5;
    local success, result = pcall(KartCrater, v18);

    if success then
        p16.sinkCrater = result;

        return;
    end;

    warn("[IcePoolClient] the crater didn\'t appear: " .. tostring(result));
end;

local function sinkCrater(p20) -- Line: 130
    local sinkCrater = p20.sinkCrater;

    if sinkCrater then
        p20.sinkCrater = nil;
        sinkCrater();
    end;
end;

local u21 = {};

local function fadeAway(u22, p23) -- Line: 140
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), u2 (copy)
    task.delay(p23, function() -- Line: 141
        -- upvalues: u22 (copy), TweenService (ref), TweenInfo_new_ret (ref), u2 (ref)
        if not u22.Parent then
            return;
        end;

        TweenService:Create(u22, TweenInfo_new_ret, {
            Transparency = 1,
            Size = u22.Size * 0.3
        }):Play();
        task.delay(u2.fadeTime + 0.05, function() -- Line: 146
            -- upvalues: u22 (ref)
            u22:Destroy();
        end);
    end);
end;

local function flingBit(p24, p25, p26) -- Line: 152
    -- upvalues: Random_new_ret (copy), u2 (copy), u21 (copy)
    local ground = p24.ground;
    local v27 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local math_cos_ret = math.cos(v27);
    local math_sin_ret = math.sin(v27);
    local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
    local v28 = u2.size[1] + (u2.size[2] - u2.size[1]) * Random_new_ret:NextNumber() ^ u2.sizeSkew;
    local Part = Instance.new("Part");
    Part.Name = "Bit";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    local math_max_ret = math.max(u2.thickness, v28 * 0.07);
    local v29 = v28 * Random_new_ret:NextNumber(0.7, 1);
    Part.Size = Vector3.new(math_max_ret, v28, v29);
    Part.Color = u2.color;
    Part.Material = u2.material;
    Part.Transparency = u2.transparency;
    Part.CFrame = ground * CFrame.new(Vector3_new_ret * p24.width * 0.35) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
    Part.Parent = p24.model;
    local v30 = Vector3_new_ret * Random_new_ret:NextNumber(p25[1], p25[2]);
    local v31 = Random_new_ret:NextNumber(p26[1], p26[2]);
    local v32 = {
        bounced = false,
        part = Part,
        velocity = ground:VectorToWorldSpace(v30 + Vector3.new(0, v31, 0)),
        spinAxis = Random_new_ret:NextUnitVector(),
        spinSpeed = Random_new_ret:NextNumber(8, 18),
        ground = ground
    };
    table.insert(u21, v32);
end;

local function flingBits(p33) -- Line: 182
    -- upvalues: u2 (copy), flingBit (copy)
    for i = 1, u2.count do
        flingBit(p33, u2.outward, u2.upward);
        local _ = i;
    end;

    for i = 1, u2.fast.count do
        flingBit(p33, u2.fast.outward, u2.fast.upward);
        local _ = i;
    end;
end;

RunService.Heartbeat:Connect(function(p34) -- Line: 191
    -- upvalues: u2 (copy), u21 (copy), Random_new_ret (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local Vector3_new_ret = Vector3.new(0, -u2.gravity * p34, 0);

    for i = #u21, 1, -1 do
        local v35 = u21[i];
        local part = v35.part;
        local v36;

        if part.Parent then
            v35.velocity = v35.velocity + Vector3_new_ret;
            local v37 = (part.CFrame + v35.velocity * p34) * CFrame.fromAxisAngle(v35.spinAxis, v35.spinSpeed * p34);
            local UpVector = v35.ground.UpVector;
            local v38 = (v37.Position - v35.ground.Position):Dot(UpVector);
            local v39 = part.Size.X / 2;

            if v39 < v38 or v35.velocity:Dot(UpVector) >= 0 then
                part.CFrame = v37;
                v36 = i;
            elseif v35.bounced or v35.velocity.Magnitude <= 12 then
                table.remove(u21, i);
                part.CFrame = CFrame.new(v37.Position + UpVector * (v39 - v38)) * v35.ground.Rotation * CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), 1.5707963267948966);
                local v40 = Random_new_ret:NextNumber(u2.lieFor[1], u2.lieFor[2]);
                task.delay(v40, function() -- Line: 141
                    -- upvalues: part (copy), TweenService (ref), TweenInfo_new_ret (ref), u2 (ref)
                    if not part.Parent then
                        return;
                    end;

                    TweenService:Create(part, TweenInfo_new_ret, {
                        Transparency = 1,
                        Size = part.Size * 0.3
                    }):Play();
                    task.delay(u2.fadeTime + 0.05, function() -- Line: 146
                        -- upvalues: part (ref)
                        part:Destroy();
                    end);
                end);
                v36 = i;
            else
                v35.bounced = true;
                local velocity = v35.velocity;
                v35.velocity = (velocity - 2 * velocity:Dot(UpVector) * UpVector) * 0.35;
                v35.spinSpeed = v35.spinSpeed * 0.5;
                part.CFrame = v37 + UpVector * (v39 - v38);
                v36 = i;
            end;
        else
            table.remove(u21, i);
            v36 = i;
        end;
    end;
end);

local function startAmbience(p41) -- Line: 224
    -- upvalues: KartSfx (copy)
    if p41.ambience or p41.sunk then
        return;
    end;

    p41.ambience = KartSfx.loop("IceShardAmbience", p41.ground.Position, 1.5, {
        life = p41.model
    });
end;

local function stopAmbience(p42, p43) -- Line: 231
    if p42.ambience then
        p42.ambience.stop(p43);
        p42.ambience = nil;
    end;
end;

local function riseSpike(u44, p45) -- Line: 238
    -- upvalues: Exponential (copy), TweenService (copy), KartConfig (copy), VfxPlayer (copy), flingBits (copy), crater (copy), KartSfx (copy), CameraShake (copy), Folder (copy), Part_Icles (copy)
    for _, v in u44.parts do
        v.part.CFrame = v.hidden;
        v.part.Size = v.hiddenSize;
        local TweenInfo_new_ret2 = TweenInfo.new(v.riseTime, Exponential, Enum.EasingDirection.Out, 0, false, p45 + v.lag);
        TweenService:Create(v.part, TweenInfo_new_ret2, {
            CFrame = v.final,
            Size = v.size
        }):Play();
    end;

    local TweenInfo_new_ret2 = TweenInfo.new(KartConfig.IceSpikeRiseTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p45);

    for _, v in u44.lights do
        v.light.Brightness = 0;
        TweenService:Create(v.light, TweenInfo_new_ret2, {
            Brightness = v.brightness
        }):Play();
    end;

    task.delay(p45, function() -- Line: 250
        -- upvalues: u44 (copy), VfxPlayer (ref), flingBits (ref), crater (ref), KartSfx (ref), CameraShake (ref), Folder (ref), Part_Icles (ref)
        if u44.model.Parent then
            VfxPlayer.playAt("1102", u44.ground);

            for i = 1, 6 do
                local v46 = i / 6 * 3.141592653589793 * 2;
                local v47 = u44.width * 0.5;
                VfxPlayer.playAt("1102", u44.ground * CFrame.new(math.cos(v46) * v47, 0, math.sin(v46) * v47));
                local _ = i;
            end;

            flingBits(u44);
            crater(u44);
            KartSfx.play("IceShard", u44.ground.Position);
            local v48 = u44;

            if not (v48.ambience or v48.sunk) then
                v48.ambience = KartSfx.loop("IceShardAmbience", v48.ground.Position, 1.5, {
                    life = v48.model
                });
            end;

            local u49 = CameraShake:Clone();
            u49:SetAttribute("EmitDelay", 0);
            u49:PivotTo(CFrame.new(u44.ground.Position));
            u49.Parent = Folder;
            local v50 = Part_Icles:AbsoluteEmit(u49);
            local task_delay = task.delay;
            local v51 = tonumber(v50) or 0;
            task_delay(math.max(v51, 1.5) + 0.5, function() -- Line: 268
                -- upvalues: u49 (copy)
                u49:Destroy();
            end);
        end;
    end);
    task.delay(p45 + KartConfig.IceSpikeRiseTime, function() -- Line: 273
        -- upvalues: u44 (copy)
        for _, v in u44.glints do
            v.Enabled = true;
        end;
    end);
end;

local function sinkSpike(p52) -- Line: 280
    -- upvalues: KartConfig (copy), TweenService (copy)
    p52.sunk = true;
    local sinkCrater2 = p52.sinkCrater;

    if sinkCrater2 then
        p52.sinkCrater = nil;
        sinkCrater2();
    end;

    local v53 = KartConfig.IcePoolFadeTime * 0.7;

    if p52.ambience then
        p52.ambience.stop(v53);
        p52.ambience = nil;
    end;

    for _, v in p52.glints do
        v.Enabled = false;
    end;

    local TweenInfo_new_ret2 = TweenInfo.new(KartConfig.IcePoolFadeTime * 0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for _, v in p52.parts do
        TweenService:Create(v.part, TweenInfo_new_ret2, {
            CFrame = v.hidden,
            Size = v.hiddenSize
        }):Play();
    end;

    for _, v in p52.lights do
        TweenService:Create(v.light, TweenInfo_new_ret2, {
            Brightness = 0
        }):Play();
    end;
end;

local u54 = {};
local u55 = {};
local u56 = {};

local function newSpike(p57, p58, p59) -- Line: 300
    -- upvalues: Folder (copy), addSpike (copy), KartConfig (copy), riseSpike (copy), crater (copy), KartSfx (copy), u56 (copy)
    local Model = Instance.new("Model");
    Model.Name = "IceSpike";
    Model.Parent = Folder;
    local v60 = addSpike(p57, p58, Model);
    local ServerTimeNow = workspace:GetServerTimeNow();
    v60.sinksAt = p59 + KartConfig.IcePoolDuration;

    if ServerTimeNow - p59 < KartConfig.IcePoolGrowTime then
        riseSpike(v60, 0);
    else
        for _, v in v60.glints do
            v.Enabled = true;
        end;

        if ServerTimeNow < v60.sinksAt then
            crater(v60);

            if not (v60.ambience or v60.sunk) then
                v60.ambience = KartSfx.loop("IceShardAmbience", v60.ground.Position, 1.5, {
                    life = v60.model
                });
            end;
        end;
    end;

    u56[p58] = true;

    return Model, v60;
end;

IceSmash.Event:Connect(function(p61, u62, p63) -- Line: 322
    -- upvalues: u56 (copy), newSpike (copy), u55 (copy), sinkSpike (copy), KartConfig (copy)
    if typeof(u62) ~= "number" or u56[u62] then
        return;
    end;

    local u64, u65 = newSpike(p61 * CFrame.new(0, 0.03, 0), u62, p63);
    local u66 = {
        holder = u64,
        spike = u65
    };
    u55[u62] = u66;
    task.delay(3, function() -- Line: 329
        -- upvalues: u55 (ref), u62 (copy), u66 (copy), sinkSpike (ref), u65 (copy), KartConfig (ref), u64 (copy)
        if u55[u62] == u66 then
            u55[u62] = nil;
            sinkSpike(u65);
            task.delay(KartConfig.IcePoolFadeTime, function() -- Line: 333
                -- upvalues: u64 (ref)
                u64:Destroy();
            end);
        end;
    end);
end);

local function onPoolAdded(p67) -- Line: 340
    -- upvalues: u54 (copy), KartConfig (copy), u55 (copy), newSpike (copy), sinkSpike (copy)
    if not p67:IsA("BasePart") or u54[p67] then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v68 = p67:GetAttribute("LandTime") or ServerTimeNow;
    local v69 = p67:GetAttribute("Duration") or KartConfig.IcePoolDuration;
    local v70 = p67:GetAttribute("Seed") or 0;
    local v71 = u55[v70];
    local u72, u73;

    if v71 then
        u55[v70] = nil;
        u72 = v71.holder;
        u73 = v71.spike;
    else
        u72, u73 = newSpike(p67.CFrame, v70, v68);
    end;

    u54[p67] = {
        holder = u72,
        spike = u73
    };
    task.delay(math.max(v68 + v69 - ServerTimeNow, 0), function() -- Line: 358
        -- upvalues: u72 (ref), sinkSpike (ref), u73 (ref)
        if u72.Parent then
            sinkSpike(u73);
        end;
    end);
end;

CollectionService:GetInstanceAddedSignal("IcePool"):Connect(function(p74) -- Line: 365
    -- upvalues: onPoolAdded (copy)
    task.spawn(onPoolAdded, p74);
end);
CollectionService:GetInstanceRemovedSignal("IcePool"):Connect(function(p75) -- Line: 368
    -- upvalues: u54 (copy), u56 (copy)
    local v76 = u54[p75];

    if v76 then
        v76.spike.sunk = true;
        local spike = v76.spike;
        local sinkCrater2 = spike.sinkCrater;

        if sinkCrater2 then
            spike.sinkCrater = nil;
            sinkCrater2();
        end;

        v76.holder:Destroy();
    end;

    u54[p75] = nil;
    local Attribute = p75:GetAttribute("Seed");

    if Attribute then
        u56[Attribute] = nil;
    end;
end);

for _, v in CollectionService:GetTagged("IcePool") do
    task.spawn(onPoolAdded, v);
end;