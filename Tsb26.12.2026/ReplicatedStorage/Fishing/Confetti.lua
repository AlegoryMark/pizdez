-- ModuleScript: Confetti
-- Path: ReplicatedStorage/Fishing/Confetti

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Effects = require(script_Parent:WaitForChild("Effects"));
local v1 = {};
local u2 = {};
local u3 = {};
local u4 = nil;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;

local function assets() -- Line: 22
    -- upvalues: Effects (copy)
    return Effects.find("Confetti");
end;

local function ignoreList() -- Line: 26
    -- upvalues: Effects (copy), Players (copy)
    local v5 = { Effects.folder() };

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            table.insert(v5, v.Character);
        end;
    end;

    return v5;
end;

local function quiet(p6) -- Line: 34
    p6.Anchored = true;
    p6.CanCollide = false;
    p6.CanQuery = false;
    p6.CanTouch = false;
    p6.CastShadow = false;
end;

local function randomDir(p7, p8) -- Line: 42
    local v9 = p7:NextNumber(-1, 1);
    local v10 = p7:NextNumber(0, 6.283185307179586);
    local math_sqrt_ret = math.sqrt(1 - v9 * v9);
    local v11 = math_sqrt_ret * math.cos(v10);
    local v12 = math_sqrt_ret * math.sin(v10);
    local v13 = Vector3.new(v11, v9, v12) + Vector3.new(0, 1, 0) * p8;

    return v13.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v13.Unit;
end;

local function facing(p14, p15, p16) -- Line: 51
    if p15.Magnitude < 0.001 then
        return CFrame.new(p14) * p16.Rotation;
    end;

    local Unit = p15.Unit;
    local v17 = math.abs(Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.lookAt(p14, p14 + Unit, v17);
end;

local function scaleEmitter(p18, p19) -- Line: 58
    if p19 == 1 then
        return;
    end;

    local v20 = {};

    for _, v in ipairs(p18.Size.Keypoints) do
        table.insert(v20, NumberSequenceKeypoint.new(v.Time, v.Value * p19, v.Envelope * p19));
    end;

    p18.Size = NumberSequence.new(v20);
    p18.Speed = NumberRange.new(p18.Speed.Min * p19, p18.Speed.Max * p19);
    p18.Acceleration = p18.Acceleration * p19;
end;

local function emitParticles(p21, p22) -- Line: 69
    -- upvalues: Effects (copy), scaleEmitter (copy)
    local v23 = Effects.find("Confetti");

    if v23 then
        v23 = v23:FindFirstChild("confetti");
    end;

    if not v23 then
        return;
    end;

    local u24 = v23:Clone();
    u24.Anchored = true;
    u24.CanCollide = false;
    u24.CanQuery = false;
    u24.CanTouch = false;
    u24.CastShadow = false;
    u24.CFrame = CFrame.new(p22);
    u24.Parent = Effects.folder();
    local v25 = 0;

    for _, descendant in ipairs(u24:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            scaleEmitter(descendant, p21.ParticleScale or 1);
            local v26 = (descendant:GetAttribute("EmitCount") or 1) * (p21.Particles or 1) + 0.5;
            local math_floor_ret = math.floor(v26);
            descendant:Emit((math.max(1, math_floor_ret)));
            local v27 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.001);
            v25 = math.max(v25, v27);
        end;
    end;

    task.delay(v25 + 0.5, function() -- Line: 86
        -- upvalues: u24 (copy)
        u24:Destroy();
    end);
end;

local function spawnTrails(p28, p29, p30, p31) -- Line: 89
    -- upvalues: Effects (copy), randomDir (copy), u2 (copy)
    local Trails = p28.Trails;
    local v32 = Effects.find("Confetti");

    if not (Trails and v32) then
        return;
    end;

    local v33 = {};

    for _, child in ipairs(v32:GetChildren()) do
        if child.Name ~= "confetti" and (child:IsA("BasePart") and child:FindFirstChildWhichIsA("Trail", true)) then
            table.insert(v33, child);
        end;
    end;

    table.sort(v33, function(p34, p35) -- Line: 99
        return p34.Name < p35.Name;
    end);

    if #v33 == 0 then
        return;
    end;

    for i = 1, Trails.Count or 0 do
        local v36 = v33[(i - 1) % #v33 + 1]:Clone();
        v36.Anchored = true;
        v36.CanCollide = false;
        v36.CanQuery = false;
        v36.CanTouch = false;
        v36.CastShadow = false;
        local _ = i;
        local v37 = 0;
        local v38 = {};

        for _, descendant in ipairs(v36:GetDescendants()) do
            if descendant:IsA("Attachment") then
                descendant.Position = descendant.Position * (Trails.Width or 1);
            elseif descendant:IsA("Trail") and descendant.Enabled then
                descendant.Enabled = false;
                v37 = math.max(v37, descendant.Lifetime);
                table.insert(v38, descendant);
            end;
        end;

        local v39 = randomDir(p31, Trails.UpBias) * p31:NextNumber(Trails.SpeedMin, Trails.SpeedMax);
        local CFrame_new_ret = CFrame.new();
        local v40;

        if v39.Magnitude < 0.001 then
            v40 = CFrame.new(p29) * CFrame_new_ret.Rotation;
        else
            local Unit = v39.Unit;
            local v41 = math.abs(Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
            v40 = CFrame.lookAt(p29, p29 + Unit, v41);
        end;

        v36.CFrame = v40;
        v36.Parent = Effects.folder();

        for _, v in ipairs(v38) do
            v.Enabled = true;
        end;

        local v42 = {
            kind = "trail",
            age = 0,
            nextRay = 0,
            part = v36,
            pos = p29,
            vel = v39,
            life = Trails.MaxLife,
            ground = p30,
            fade = v37 + 0.15,
            axis = randomDir(p31, 0),
            curl = p31:NextNumber(-Trails.Curl, Trails.Curl),
            cfg = Trails
        };
        table.insert(u2, v42);
    end;
end;

local function spawnPieces(p43, p44, p45, p46) -- Line: 126
    -- upvalues: randomDir (copy), Effects (copy), u2 (copy)
    local Pieces = p43.Pieces;
    local v47 = p43.Colors or { Color3.new(1, 1, 1) };

    if not Pieces then
        return;
    end;

    for i = 1, Pieces.Count or 0 do
        local Part = Instance.new("Part");
        Part.Name = "Confetti";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Pieces.SizeMin:Lerp(Pieces.SizeMax, p46:NextNumber());
        Part.Color = v47[p46:NextInteger(1, #v47)];
        local CFrame_Angles_ret = CFrame.Angles(p46:NextNumber(0, 6.283185307179586), p46:NextNumber(0, 6.283185307179586), p46:NextNumber(0, 6.283185307179586));
        local v48 = p44 + randomDir(p46, 0) * p46:NextNumber(0, 0.4);
        Part.CFrame = CFrame.new(v48) * CFrame_Angles_ret;
        Part.Parent = Effects.folder();
        local v49 = p46:NextNumber(0, 6.283185307179586);
        local v50 = {
            kind = "piece",
            age = 0,
            nextRay = 0,
            part = Part,
            pos = v48,
            rot = CFrame_Angles_ret,
            cfg = Pieces,
            vel = randomDir(p46, Pieces.UpBias) * p46:NextNumber(Pieces.SpeedMin, Pieces.SpeedMax)
        };
        local v51 = p46:NextNumber(-1, 1);
        local v52 = p46:NextNumber(-1, 1);
        v50.spin = Vector3.new(v51, v52, p46:NextNumber(-1, 1)) * Pieces.Spin;
        v50.fall = p46:NextNumber(Pieces.FallMin, Pieces.FallMax);
        local math_cos_ret = math.cos(v49);
        local math_sin_ret = math.sin(v49);
        v50.swayDir = Vector3.new(math_cos_ret, 0, math_sin_ret);
        v50.swayAmp = p46:NextNumber(Pieces.SwayMin, Pieces.SwayMax);
        v50.swayFreq = p46:NextNumber(4, 8);
        v50.swayPhase = p46:NextNumber(0, 6.283185307179586);
        v50.ground = p45;
        v50.yaw = p46:NextNumber(0, 6.283185307179586);
        v50.tiltX = p46:NextNumber(-0.08, 0.08);
        v50.tiltZ = p46:NextNumber(-0.08, 0.08);
        v50.stay = Pieces.StayTime * p46:NextNumber(0.85, 1.15);
        table.insert(u2, v50);
        local _ = i;
    end;
end;

local function shrinkAway(u53, p54) -- Line: 161
    -- upvalues: TweenService (copy)
    if not (u53 and u53.Parent) then
        return;
    end;

    local Size = u53.Size;
    local v55 = TweenService:Create(u53, TweenInfo.new(p54, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = Vector3.new(0.01, Size.Y, 0.01)
    });
    v55.Completed:Once(function() -- Line: 165
        -- upvalues: u53 (copy)
        u53:Destroy();
    end);
    v55:Play();
end;

local function land(p56) -- Line: 169
    -- upvalues: u3 (copy), shrinkAway (copy)
    local cfg = p56.cfg;
    local part = p56.part;
    part.CFrame = CFrame.new(p56.pos.X, p56.ground + part.Size.Y * 0.5 + 0.01, p56.pos.Z) * CFrame.Angles(p56.tiltX, p56.yaw, p56.tiltZ);
    table.insert(u3, part);
    task.delay(p56.stay, function() -- Line: 174
        -- upvalues: u3 (ref), part (copy), shrinkAway (ref), cfg (copy)
        local table_find_ret = table.find(u3, part);

        if table_find_ret then
            table.remove(u3, table_find_ret);
            shrinkAway(part, cfg.ShrinkTime);
        end;
    end);

    while #u3 > (cfg.MaxOnGround or 60) do
        shrinkAway(table.remove(u3, 1), cfg.ShrinkTime);
    end;
end;

local function findGround(p57, p58, p59) -- Line: 186
    -- upvalues: RaycastParams_new_ret (copy)
    if p57.vel.Y < 0 and (p57.pos.Y < p57.ground + 8 and p57.nextRay <= p58) then
        p57.nextRay = p58 + p59;
        local v60 = workspace:Raycast(p57.pos + Vector3.new(0, 1, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);

        if v60 then
            p57.ground = v60.Position.Y;
        end;
    end;
end;

local function step(p61) -- Line: 194
    -- upvalues: RaycastParams_new_ret (copy), ignoreList (copy), u2 (copy), findGround (copy), land (copy), u4 (ref)
    local math_min_ret = math.min(p61, 0.05);
    local os_clock_ret = os.clock();
    RaycastParams_new_ret.FilterDescendantsInstances = ignoreList();

    for i = #u2, 1, -1 do
        local v62 = u2[i];
        local cfg = v62.cfg;
        v62.age = v62.age + math_min_ret;
        local v63;

        if v62.kind == "trail" then
            local v64 = (v62.vel - Vector3.new(0, cfg.Gravity * math_min_ret, 0)) * math.max(0, 1 - cfg.Drag * math_min_ret);

            if v62.curl ~= 0 then
                v64 = CFrame.fromAxisAngle(v62.axis, v62.curl * math_min_ret):VectorToWorldSpace(v64);
            end;

            v62.vel = v64;
            v62.pos = v62.pos + v64 * math_min_ret;
            findGround(v62, os_clock_ret, 0.08);
            local v65;

            if v64.Y < 0 then
                v65 = v62.pos.Y <= v62.ground + 0.1;
            else
                v65 = false;
            end;

            if v65 then
                v62.pos = Vector3.new(v62.pos.X, v62.ground + 0.1, v62.pos.Z);
            end;

            local part = v62.part;
            local pos = v62.pos;
            local CFrame2 = v62.part.CFrame;
            local v66;

            if v64.Magnitude < 0.001 then
                v66 = CFrame.new(pos) * CFrame2.Rotation;
            else
                local Unit = v64.Unit;
                local v67 = math.abs(Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                v66 = CFrame.lookAt(pos, pos + Unit, v67);
            end;

            part.CFrame = v66;

            if v65 or v62.age >= v62.life then
                table.remove(u2, i);
                local part2 = v62.part;
                task.delay(v62.fade, function() -- Line: 215
                    -- upvalues: part2 (copy)
                    part2:Destroy();
                end);
                v63 = i;
            else
                v63 = i;
            end;
        else
            local v68 = v62.vel - Vector3.new(0, cfg.Gravity * math_min_ret, 0);
            local math_max_ret = math.max(0, 1 - cfg.AirDrag * math_min_ret);
            local v69 = v68.X * math_max_ret;
            local math_max_ret2 = math.max(v68.Y, -v62.fall);
            local Vector3_new_ret = Vector3.new(v69, math_max_ret2, v68.Z * math_max_ret);
            v62.vel = Vector3_new_ret;
            local math_clamp_ret = math.clamp(-Vector3_new_ret.Y / v62.fall, 0, 1);
            local v70 = v62.swayDir * (v62.swayAmp * math.cos(v62.age * v62.swayFreq + v62.swayPhase) * math_clamp_ret);
            v62.pos = v62.pos + (Vector3_new_ret + v70) * math_min_ret;
            v62.rot = v62.rot * CFrame.Angles(v62.spin.X * math_min_ret, v62.spin.Y * math_min_ret, v62.spin.Z * math_min_ret);
            findGround(v62, os_clock_ret, 0.1);

            if Vector3_new_ret.Y < 0 and v62.pos.Y <= v62.ground + v62.part.Size.Y * 0.5 + 0.02 then
                table.remove(u2, i);
                land(v62);
                v63 = i;
            elseif v62.age > 8 then
                table.remove(u2, i);
                v62.part:Destroy();
                v63 = i;
            else
                v62.part.CFrame = CFrame.new(v62.pos) * v62.rot;
                v63 = i;
            end;
        end;
    end;

    if #u2 == 0 and u4 then
        u4:Disconnect();
        u4 = nil;
    end;
end;

function v1.play(p71, p72, p73) -- Line: 244
    -- upvalues: Config (copy), emitParticles (copy), spawnTrails (copy), spawnPieces (copy), u4 (ref), u2 (copy), RunService (copy), step (copy)
    local Confetti = Config.Confetti;

    if not Confetti then
        return;
    end;

    local Random_new_ret = Random.new(p73 or math.random(1, 1073741824));
    emitParticles(Confetti, p71);
    spawnTrails(Confetti, p71, p72 or p71.Y - 2, Random_new_ret);
    spawnPieces(Confetti, p71, p72 or p71.Y - 2, Random_new_ret);

    if not u4 and #u2 > 0 then
        u4 = RunService.RenderStepped:Connect(step);
    end;
end;

return v1;