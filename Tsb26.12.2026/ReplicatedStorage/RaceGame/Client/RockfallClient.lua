-- LocalScript: RockfallClient
-- Path: ReplicatedStorage/RaceGame/Client/RockfallClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local CollectionService = game:GetService("CollectionService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local ArchQuake = require(KartShared:WaitForChild("ArchQuake"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local Course = require(KartShared:WaitForChild("Course"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local MovieeRockDebri = require(KartShared:WaitForChild("MovieeRockDebri"));
local RockfallEvent = KartShared:WaitForChild("RockfallEvent");
local RockfallAssets = RaceGame:WaitForChild("RockfallAssets");
local Karts = workspace:WaitForChild("Karts");
local Color3_fromRGB_ret = Color3.fromRGB(170, 172, 182);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 203, 217);
local u1 = { 1.3, 2 };
local Random_new_ret = Random.new();
local LocalPlayer = Players.LocalPlayer;
local Folder = Instance.new("Folder");
Folder.Name = "RockfallEffects";
Folder.Parent = workspace;
local u2 = {};
local u3 = {};
local u4 = {};

local function newRock(p5) -- Line: 50
    -- upvalues: RockfallAssets (copy), Random_new_ret (copy)
    local Children = RockfallAssets:GetChildren();
    local v6 = Children[Random_new_ret:NextInteger(1, #Children)]:Clone();
    v6.Size = v6.Size * p5;

    return v6;
end;

local function dustEmitter(p7, p8) -- Line: 57
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Dust";
    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
    ParticleEmitter.Color = ColorSequence.new(p7);
    ParticleEmitter.LightInfluence = 0.7;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    ParticleEmitter.EmissionDirection = p8.Direction or Enum.NormalId.Top;
    ParticleEmitter.SpreadAngle = p8.Spread or Vector2.new(180, 180);
    ParticleEmitter.Speed = NumberRange.new(p8.Speed[1], p8.Speed[2]);
    ParticleEmitter.Lifetime = NumberRange.new(p8.Lifetime[1], p8.Lifetime[2]);
    ParticleEmitter.Size = NumberSequence.new(p8.Size[1], p8.Size[2]);
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(p8.FadeIn, p8.Clear),
        NumberSequenceKeypoint.new(0.55, p8.Clear + (1 - p8.Clear) * 0.35),
        NumberSequenceKeypoint.new(1, 1)
    });
    ParticleEmitter.Drag = p8.Drag or 0;
    ParticleEmitter.Acceleration = p8.Acceleration or Vector3.new(0, 0, 0);
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-p8.Turn, p8.Turn);

    return ParticleEmitter;
end;

local function holderAt(p9, p10) -- Line: 84
    local Part = Instance.new("Part");
    Part.Name = "Dust";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = p10;
    Part.CFrame = p9;

    return Part;
end;

local function remove(p11) -- Line: 123
    -- upvalues: u2 (copy)
    local v12 = u2[p11];
    u2[p11] = nil;
    v12.part:Destroy();
    v12.shadow:Destroy();
end;

local function breakUp(p13, p14) -- Line: 130
    -- upvalues: EffectBudget (copy), Random_new_ret (copy), RockfallAssets (copy), u3 (copy), u1 (copy), Folder (copy)
    for i = 1, EffectBudget.low() and 1 or 3 do
        local v15 = p14 * Random_new_ret:NextNumber(0.2, 0.34);
        local Children = RockfallAssets:GetChildren();
        local v16 = Children[Random_new_ret:NextInteger(1, #Children)]:Clone();
        v16.Size = v16.Size * v15;
        v16.Name = "Bit";
        v16.CastShadow = false;
        local v17 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v17);
        local math_sin_ret = math.sin(v17);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v18 = {
            part = v16,
            from = p13 + Vector3_new_ret * p14 * 0.2 + Vector3.new(0, p14 * 0.25, 0)
        };
        local v19 = Vector3_new_ret * Random_new_ret:NextNumber(12, 32);
        local v20 = Random_new_ret:NextNumber(24, 44);
        v18.velocity = v19 + Vector3.new(0, v20, 0);
        v18.axis = Random_new_ret:NextUnitVector();
        v18.spin = Random_new_ret:NextNumber(4, 12);
        v18.turn = CFrame.fromEulerAngles(Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6), 0);
        v18.rest = p13.Y + v15 * 0.3;
        v18.at = os.clock();
        v18.lasts = Random_new_ret:NextNumber(u1[1], u1[2]);
        v18.size = v16.Size;
        table.insert(u3, v18);
        v16.CFrame = CFrame.new(u3[#u3].from);
        v16.Parent = Folder;
        local _ = i;
    end;
end;

local function leaveCrater(p21, p22) -- Line: 155
    -- upvalues: MovieeRockDebri (copy), KartConfig (copy), Folder (copy), EffectBudget (copy), u4 (copy)
    local KartCrater = MovieeRockDebri.KartCrater;
    local v23 = {
        Position = p21,
        Radius = p22 * KartConfig.RockCrater,
        ChunkScale = KartConfig.RockCraterChunk * (p22 / KartConfig.RockSize[2]) ^ 0.75,
        Shade = KartConfig.RockCraterShade,
        IgnoreList = { Folder }
    };
    local v24;

    if EffectBudget.low() then
        v24 = KartConfig.RockCraterTime / 2;
    else
        v24 = KartConfig.RockCraterTime;
    end;

    v23.LifeTime = v24;
    local success, result = pcall(KartCrater, v23);

    if success then
        if result then
            table.insert(u4, result);

            if #u4 > 40 then
                table.remove(u4, 1);
            end;
        end;

        return;
    end;

    warn("[RockfallClient] the crater didn\'t appear: " .. tostring(result));
end;

local function land(p25) -- Line: 174
    -- upvalues: KartSfx (copy), Random_new_ret (copy), KartConfig (copy), CameraShake (copy), EffectBudget (copy), dustEmitter (copy), Color3_fromRGB_ret2 (copy), Folder (copy), Debris (copy), breakUp (copy), leaveCrater (copy)
    local ground = p25.ground;
    local size = p25.size;
    KartSfx.play("RockHit", ground, {
        pitch = Random_new_ret:NextNumber(KartConfig.RockPitch[1], KartConfig.RockPitch[2]),
        volume = 0.6 + 0.4 * size / KartConfig.RockSize[2]
    });

    if not workspace.CurrentCamera:GetAttribute("Cutscene") then
        local table_clone_ret = table.clone(KartConfig.RockShake);
        table_clone_ret.Amplitude = table_clone_ret.Amplitude * (size / KartConfig.RockSize[2]);
        table_clone_ret.Position = ground;
        CameraShake.add(table_clone_ret);
    end;

    if not EffectBudget.near(ground, KartConfig.EffectRange) then
        return;
    end;

    local CFrame_new_ret = CFrame.new(ground + Vector3.new(0, 0.6, 0));
    local Vector3_new_ret = Vector3.new(size * 0.8, 0.2, size * 0.8);
    local Part = Instance.new("Part");
    Part.Name = "Dust";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3_new_ret;
    Part.CFrame = CFrame_new_ret;
    local v26 = EffectBudget.share();
    local v27 = dustEmitter(Color3_fromRGB_ret2, {
        Clear = 0.25,
        FadeIn = 0.05,
        Turn = 25,
        Drag = 3,
        Spread = Vector2.new(80, 80),
        Speed = { 14, 40 },
        Lifetime = { 1, 1.9 },
        Size = { size * 0.45, size * 1.15 }
    });
    v27.Parent = Part;
    Part.Parent = Folder;
    v27:Emit((math.ceil(20 * v26)));
    Debris:AddItem(Part, 2.2);
    breakUp(ground, size);
    leaveCrater(ground, size);
end;

local u28 = nil;
local u29 = nil;

local function goingOn(p30) -- Line: 205
    -- upvalues: KartConfig (copy), EffectBudget (copy)
    local Attribute = workspace:GetAttribute("RockfallFrom");
    local Attribute2 = workspace:GetAttribute("RockfallUntil");

    if not (Attribute and Attribute2) then
        return false;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v31;

    if Attribute - KartConfig.QuakeRocksAfter <= ServerTimeNow and ServerTimeNow < Attribute2 then
        v31 = EffectBudget.near(p30.middle, KartConfig.RockRange * 1.3);
    else
        v31 = false;
    end;

    return v31;
end;

local function startDust(p32) -- Line: 214
    -- upvalues: u29 (ref), Course (copy), dustEmitter (copy), Color3_fromRGB_ret (copy), EffectBudget (copy), Folder (copy)
    u29 = {};

    for i = 1, 4 do
        local v33 = Course.sample(p32.from + (p32.to - p32.from) * (i - 1) / 4);
        local v34 = Course.sample(p32.from + (p32.to - p32.from) * i / 4);
        local v35 = (v33 + v34) / 2 + Vector3.new(0, p32.height - 9, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v35, v35 + (v34 - v33) * Vector3.new(1, 0, 1));
        local Vector3_new_ret = Vector3.new(70, 1, (v34 - v33).Magnitude);
        local Part = Instance.new("Part");
        Part.Name = "Dust";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3_new_ret;
        Part.CFrame = CFrame_lookAt_ret;
        local v36 = dustEmitter(Color3_fromRGB_ret, {
            Clear = 0.86,
            FadeIn = 0.3,
            Turn = 8,
            Spread = Vector2.new(85, 85),
            Speed = { 0.4, 1.6 },
            Lifetime = { 3.5, 5.5 },
            Size = { 14, 26 }
        });
        v36.Rate = 3.5 * EffectBudget.share();
        v36.Parent = Part;
        Part.Parent = Folder;
        table.insert(u29, v36);
        local _ = i;
    end;
end;

local function atmosphere(p37) -- Line: 232
    -- upvalues: goingOn (copy), u29 (ref), startDust (copy), u28 (ref), KartSfx (copy), Debris (copy)
    local v38;

    if p37 == nil then
        v38 = false;
    else
        v38 = goingOn(p37);
    end;

    if not v38 or u29 then
        if not v38 and u29 then
            for _, v in u29 do
                v.Rate = 0;
                Debris:AddItem(v.Parent, 5.5);
            end;

            u29 = nil;

            if u28 then
                u28.stop(2);
                u28 = nil;
            end;
        end;

        return;
    end;

    startDust(p37);
    u28 = KartSfx.loop("RockfallLoop", p37.middle, 1.2);
end;

local function mySled() -- Line: 250
    -- upvalues: Karts (copy), LocalPlayer (copy), CollectionService (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
            if CollectionService:HasTag(child, "SledWrecked") then
                return nil;
            end;

            return child.PrimaryPart;
        end;
    end;

    return nil;
end;

local u39 = 0;
RunService.RenderStepped:Connect(function(p40) -- Line: 260
    -- upvalues: u39 (ref), atmosphere (copy), u29 (ref), ArchQuake (copy), u2 (copy), mySled (copy), KartConfig (copy), RockfallEvent (copy), land (copy), u3 (copy)
    u39 = u39 + p40;

    if u39 > 0.2 then
        u39 = 0;
        local v41;

        if workspace:GetAttribute("RockfallUntil") or u29 then
            v41 = ArchQuake.places();
        else
            v41 = nil;
        end;

        atmosphere(v41);
    end;

    if next(u2) then
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v42 = mySled();

        for i, v in u2 do
            local v43 = ServerTimeNow - v.dropAt;

            if v43 < 0 then
                local v44 = 1 + v43 / KartConfig.RockHang;
                local math_noise_ret = math.noise(ServerTimeNow * 19, i);
                local math_noise_ret2 = math.noise(i, ServerTimeNow * 23);
                local v45 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(ServerTimeNow * 21, 0, i)) * 0.35 * 2 * v44;
                v.part.CFrame = CFrame.new(v.top + v45 - Vector3.new(0, v.size * 0.12 * v44, 0)) * v.turn;
                v.decal.Transparency = 1 - 0.15 * v44;
            else
                local math_min_ret = math.min(0.5 * KartConfig.RockGravity * v43 * v43, v.height);
                local v46 = math_min_ret / v.height;
                v.part.CFrame = CFrame.new(v.top - Vector3.new(0, math_min_ret, 0)) * CFrame.fromAxisAngle(v.axis, v.spin * v43) * v.turn;
                v.decal.Transparency = 0.85 + -0.5 * v46;
                local v47 = v.size * (1.7 - 0.4 * v46);
                v.shadow.Size = Vector3.new(v47, 0.05, v47);
            end;

            if v42 and not (v.told or (v.takes - 0.12 >= v43 or v43 >= v.takes + 0.05)) then
                local v48 = v42.Position - v.ground;

                if (v48 * Vector3.new(1, 0, 1)).Magnitude <= v.size / 2 + KartConfig.RockReach and math.abs(v48.Y) <= 12 then
                    v.told = true;

                    if not v42.Parent:GetAttribute("Boulder") then
                        RockfallEvent:FireServer(i);
                    end;
                end;
            end;

            if v.takes <= v43 and not v.landed then
                v.landed = true;
                local shadow = v.shadow;
                v.part.Transparency = 1;
                shadow.Transparency = 1;
                v.decal.Transparency = 1;
                task.spawn(land, v);
            elseif v.takes + 0.05 < v43 then
                local v49 = u2[i];
                u2[i] = nil;
                v49.part:Destroy();
                v49.shadow:Destroy();
            end;
        end;
    end;

    if #u3 > 0 then
        local os_clock_ret = os.clock();

        for i = #u3, 1, -1 do
            local v50 = u3[i];
            local v51 = os_clock_ret - v50.at;
            local v52;

            if v50.lasts + 0.35 < v51 then
                v50.part:Destroy();
                u3[i] = u3[#u3];
                u3[#u3] = nil;
                v52 = i;
            else
                if not v50.down then
                    local v53 = v50.from + v50.velocity * v51 - Vector3.new(0, 60 * v51 * v51, 0);

                    if v53.Y <= v50.rest and v51 > 0.1 then
                        v50.down = true;
                        v53 = Vector3.new(v53.X, v50.rest, v53.Z);
                    end;

                    v50.part.CFrame = CFrame.new(v53) * CFrame.fromAxisAngle(v50.axis, v50.spin * v51) * v50.turn;
                end;

                if v50.lasts < v51 then
                    v50.part.Size = v50.size * math.max(1 - (v51 - v50.lasts) / 0.35, 0.02);
                    v52 = i;
                else
                    v52 = i;
                end;
            end;
        end;
    end;
end);
RockfallEvent.OnClientEvent:Connect(function(p54, p55, p56, p57, p58, p59) -- Line: 95, Name: make
    -- upvalues: EffectBudget (copy), KartConfig (copy), ArchQuake (copy), RockfallAssets (copy), Random_new_ret (copy), Folder (copy), u2 (copy)
    if not EffectBudget.near(p56, KartConfig.RockRange) then
        return;
    end;

    local Random_new_ret2 = Random.new(p59);
    local v60, v61 = ArchQuake.fall(p55, p56, p57);
    local Children = RockfallAssets:GetChildren();
    local v62 = Children[Random_new_ret:NextInteger(1, #Children)]:Clone();
    v62.Size = v62.Size * p57;
    v62.Name = "Rock";
    local CFrame_fromEulerAngles_ret = CFrame.fromEulerAngles(Random_new_ret2:NextNumber(-0.5, 0.5), Random_new_ret2:NextNumber(0, 6.283185307179586), Random_new_ret2:NextNumber(-0.5, 0.5));
    v62.CFrame = CFrame.new(p55) * CFrame_fromEulerAngles_ret;
    v62.Parent = Folder;
    local CFrame_new_ret = CFrame.new(p56 + Vector3.new(0, 0.12, 0));
    local Vector3_new_ret = Vector3.new(p57, 0.05, p57);
    local Part = Instance.new("Part");
    Part.Name = "Dust";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3_new_ret;
    Part.CFrame = CFrame_new_ret;
    Part.Name = "Shadow";
    local Decal = Instance.new("Decal");
    Decal.Face = Enum.NormalId.Top;
    Decal.Texture = "rbxassetid://13712004045";
    Decal.Color3 = Color3.new(0, 0, 0);
    Decal.Transparency = 1;
    Decal.Parent = Part;
    Part.Parent = Folder;
    u2[p54] = {
        part = v62,
        shadow = Part,
        decal = Decal,
        turn = CFrame_fromEulerAngles_ret,
        axis = Random_new_ret2:NextUnitVector(),
        spin = Random_new_ret2:NextNumber(0.8, 2.6),
        top = p55,
        ground = p56,
        size = p57,
        dropAt = p58,
        height = v60,
        takes = v61
    };
end);
workspace:GetAttributeChangedSignal("RaceState"):Connect(function() -- Line: 333
    -- upvalues: u2 (copy), u4 (copy)
    if workspace:GetAttribute("RaceState") ~= "Racing" then
        for i in table.clone(u2) do
            local v63 = u2[i];
            u2[i] = nil;
            v63.part:Destroy();
            v63.shadow:Destroy();
        end;

        for _, v in u4 do
            v();
        end;

        table.clear(u4);
    end;
end);