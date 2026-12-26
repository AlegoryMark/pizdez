-- ModuleScript: Effects
-- Path: ReplicatedStorage/RaceGame/ConfettiBurst/Effects

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Assets = script_Parent:WaitForChild("Assets");
local v1 = {};
local u2 = nil;
local u3 = {};
local u4 = {};
local u5 = nil;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;

local function timeScale() -- Line: 24
    -- upvalues: script_Parent (copy)
    local Attribute = script_Parent:GetAttribute("TimeScale");

    return (typeof(Attribute) ~= "number" or (Attribute <= 0 or not Attribute)) and 1 or Attribute;
end;

local function folder() -- Line: 29
    -- upvalues: u2 (ref)
    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "ConfettiFX";
        u2.Parent = workspace;
    end;

    return u2;
end;

local function characters() -- Line: 38
    -- upvalues: Players (copy)
    local v6 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            table.insert(v6, v.Character);
        end;
    end;

    return v6;
end;

local function quiet(p7) -- Line: 46
    p7.Anchored = true;
    p7.CanCollide = false;
    p7.CanQuery = false;
    p7.CanTouch = false;
    p7.CastShadow = false;
end;

local function randomDir(p8, p9) -- Line: 54
    local v10 = p8:NextNumber(-1, 1);
    local v11 = p8:NextNumber(0, 6.283185307179586);
    local math_sqrt_ret = math.sqrt(1 - v10 * v10);
    local v12 = math_sqrt_ret * math.cos(v11);
    local v13 = math_sqrt_ret * math.sin(v11);
    local v14 = Vector3.new(v12, v10, v13) + Vector3.new(0, 1, 0) * p9;

    return v14.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v14.Unit;
end;

local function facing(p15, p16, p17) -- Line: 63
    if p16.Magnitude < 0.001 then
        return CFrame.new(p15) * p17.Rotation;
    end;

    local Unit = p16.Unit;
    local v18 = math.abs(Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.lookAt(p15, p15 + Unit, v18);
end;

local function emitParticles(p19) -- Line: 70
    -- upvalues: Assets (copy), Config (copy), u2 (ref), script_Parent (copy)
    local v20 = Assets:FindFirstChild(Config.ParticleTemplate);

    if not v20 then
        return;
    end;

    local u21 = v20:Clone();
    u21.Anchored = true;
    u21.CanCollide = false;
    u21.CanQuery = false;
    u21.CanTouch = false;
    u21.CastShadow = false;
    u21.CFrame = CFrame.new(p19);

    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "ConfettiFX";
        u2.Parent = workspace;
    end;

    u21.Parent = u2;
    local Attribute = script_Parent:GetAttribute("TimeScale");
    local v22 = (typeof(Attribute) ~= "number" or (Attribute <= 0 or not Attribute)) and 1 or Attribute;
    local v23 = 0;

    for _, descendant in ipairs(u21:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.TimeScale = descendant.TimeScale * v22;
            local v24 = (descendant:GetAttribute("EmitCount") or 1) * Config.ParticleMultiplier + 0.5;
            local math_floor_ret = math.floor(v24);
            descendant:Emit((math.max(1, math_floor_ret)));
            local v25 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.001);
            v23 = math.max(v23, v25);
        end;
    end;

    task.delay(v23 + 0.5, function() -- Line: 87
        -- upvalues: u21 (copy)
        u21:Destroy();
    end);
end;

local function spawnTrails(p26, p27, p28) -- Line: 90
    -- upvalues: Config (copy), Assets (copy), randomDir (copy), u2 (ref), u3 (copy)
    local Trails = Config.Trails;
    local v29 = {};

    if type(Trails.Templates) == "table" then
        for _, v in ipairs(Trails.Templates) do
            local v30 = Assets:FindFirstChild(v);

            if v30 then
                table.insert(v29, v30);
            end;
        end;
    else
        for _, child in ipairs(Assets:GetChildren()) do
            if child.Name ~= Config.ParticleTemplate and (child:IsA("BasePart") and child:FindFirstChildWhichIsA("Trail", true)) then
                table.insert(v29, child);
            end;
        end;

        table.sort(v29, function(p31, p32) -- Line: 104
            return p31.Name < p32.Name;
        end);
    end;

    if #v29 == 0 then
        return;
    end;

    for i = 1, Trails.Count do
        local v33 = v29[(i - 1) % #v29 + 1]:Clone();
        v33.Anchored = true;
        v33.CanCollide = false;
        v33.CanQuery = false;
        v33.CanTouch = false;
        v33.CastShadow = false;
        local _ = i;
        local v34 = 0;
        local v35 = {};

        for _, descendant in ipairs(v33:GetDescendants()) do
            if descendant:IsA("Trail") and descendant.Enabled then
                descendant.Enabled = false;
                v34 = math.max(v34, descendant.Lifetime);
                table.insert(v35, descendant);
            end;
        end;

        local v36 = randomDir(p28, Trails.UpBias) * p28:NextNumber(Trails.SpeedMin, Trails.SpeedMax);
        local CFrame_new_ret = CFrame.new();
        local v37;

        if v36.Magnitude < 0.001 then
            v37 = CFrame.new(p26) * CFrame_new_ret.Rotation;
        else
            local Unit = v36.Unit;
            local v38 = math.abs(Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
            v37 = CFrame.lookAt(p26, p26 + Unit, v38);
        end;

        v33.CFrame = v37;

        if not (u2 and u2.Parent) then
            u2 = Instance.new("Folder");
            u2.Name = "ConfettiFX";
            u2.Parent = workspace;
        end;

        v33.Parent = u2;

        for _, v in ipairs(v35) do
            v.Enabled = true;
        end;

        local v39 = {
            kind = "trail",
            age = 0,
            nextRay = 0,
            part = v33,
            pos = p26,
            vel = v36,
            life = Trails.MaxLife,
            ground = p27,
            fade = v34 + 0.15,
            axis = randomDir(p28, 0),
            curl = p28:NextNumber(-Trails.Curl, Trails.Curl)
        };
        table.insert(u3, v39);
    end;
end;

local function spawnPieces(p40, p41, p42) -- Line: 131
    -- upvalues: Config (copy), randomDir (copy), u2 (ref), u3 (copy)
    local Pieces = Config.Pieces;

    for i = 1, Pieces.Count do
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
        Part.Size = Pieces.SizeMin:Lerp(Pieces.SizeMax, p42:NextNumber());
        Part.Color = Config.Colors[p42:NextInteger(1, #Config.Colors)];
        local CFrame_Angles_ret = CFrame.Angles(p42:NextNumber(0, 6.283185307179586), p42:NextNumber(0, 6.283185307179586), p42:NextNumber(0, 6.283185307179586));
        local v43 = p40 + randomDir(p42, 0) * p42:NextNumber(0, 0.8);
        Part.CFrame = CFrame.new(v43) * CFrame_Angles_ret;

        if not (u2 and u2.Parent) then
            u2 = Instance.new("Folder");
            u2.Name = "ConfettiFX";
            u2.Parent = workspace;
        end;

        Part.Parent = u2;
        local v44 = p42:NextNumber(0, 6.283185307179586);
        local v45 = {
            kind = "piece",
            age = 0,
            nextRay = 0,
            part = Part,
            pos = v43,
            rot = CFrame_Angles_ret,
            vel = randomDir(p42, Pieces.UpBias) * p42:NextNumber(Pieces.SpeedMin, Pieces.SpeedMax)
        };
        local v46 = p42:NextNumber(-1, 1);
        local v47 = p42:NextNumber(-1, 1);
        v45.spin = Vector3.new(v46, v47, p42:NextNumber(-1, 1)) * Pieces.Spin;
        v45.fall = p42:NextNumber(Pieces.FallMin, Pieces.FallMax);
        local math_cos_ret = math.cos(v44);
        local math_sin_ret = math.sin(v44);
        v45.swayDir = Vector3.new(math_cos_ret, 0, math_sin_ret);
        v45.swayAmp = p42:NextNumber(Pieces.SwayMin, Pieces.SwayMax);
        v45.swayFreq = p42:NextNumber(4, 8);
        v45.swayPhase = p42:NextNumber(0, 6.283185307179586);
        v45.ground = p41;
        v45.yaw = p42:NextNumber(0, 6.283185307179586);
        v45.tiltX = p42:NextNumber(-0.08, 0.08);
        v45.tiltZ = p42:NextNumber(-0.08, 0.08);
        v45.stay = Pieces.StayTime * p42:NextNumber(0.85, 1.15);
        table.insert(u3, v45);
        local _ = i;
    end;
end;

local function shrinkAway(u48, p49) -- Line: 164
    -- upvalues: TweenService (copy)
    if not (u48 and u48.Parent) then
        return;
    end;

    local Size = u48.Size;
    local v50 = TweenService:Create(u48, TweenInfo.new(p49, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = Vector3.new(0.01, Size.Y, 0.01)
    });
    v50.Completed:Once(function() -- Line: 168
        -- upvalues: u48 (copy)
        u48:Destroy();
    end);
    v50:Play();
end;

local function land(p51) -- Line: 172
    -- upvalues: Config (copy), u4 (copy), shrinkAway (copy)
    local Pieces = Config.Pieces;
    local part = p51.part;
    part.CFrame = CFrame.new(p51.pos.X, p51.ground + part.Size.Y * 0.5 + 0.01, p51.pos.Z) * CFrame.Angles(p51.tiltX, p51.yaw, p51.tiltZ);
    table.insert(u4, part);
    task.delay(p51.stay, function() -- Line: 177
        -- upvalues: u4 (ref), part (copy), shrinkAway (ref), Pieces (copy)
        local table_find_ret = table.find(u4, part);

        if table_find_ret then
            table.remove(u4, table_find_ret);
            shrinkAway(part, Pieces.ShrinkTime);
        end;
    end);

    while #u4 > Pieces.MaxOnGround do
        shrinkAway(table.remove(u4, 1), Pieces.ShrinkTime);
    end;
end;

local function step(p52) -- Line: 189
    -- upvalues: script_Parent (copy), Config (copy), u3 (copy), RaycastParams_new_ret (copy), characters (copy), land (copy), u5 (ref)
    local math_min_ret = math.min(p52, 0.05);
    local Attribute = script_Parent:GetAttribute("TimeScale");
    local v53 = math_min_ret * ((typeof(Attribute) ~= "number" or (Attribute <= 0 or not Attribute)) and 1 or Attribute);
    local os_clock_ret = os.clock();
    local Trails = Config.Trails;
    local Pieces = Config.Pieces;
    local v54 = false;

    for i = #u3, 1, -1 do
        local v55 = u3[i];
        v55.age = v55.age + v53;
        local v56;

        if v55.kind == "trail" then
            local v57 = (v55.vel - Vector3.new(0, Trails.Gravity * v53, 0)) * math.max(0, 1 - Trails.Drag * v53);

            if v55.curl ~= 0 then
                v57 = CFrame.fromAxisAngle(v55.axis, v55.curl * v53):VectorToWorldSpace(v57);
            end;

            v55.vel = v57;
            v55.pos = v55.pos + v57 * v53;

            if v57.Y < 0 and (v55.pos.Y < v55.ground + 8 and v55.nextRay <= os_clock_ret) then
                v55.nextRay = os_clock_ret + 0.08;

                if not v54 then
                    RaycastParams_new_ret.FilterDescendantsInstances = characters();
                    v54 = true;
                end;

                local v58 = workspace:Raycast(v55.pos + Vector3.new(0, 1, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);

                if v58 then
                    v55.ground = v58.Position.Y;
                end;
            end;

            local v59;

            if v57.Y < 0 then
                v59 = v55.pos.Y <= v55.ground + 0.1;
            else
                v59 = false;
            end;

            if v59 then
                v55.pos = Vector3.new(v55.pos.X, v55.ground + 0.1, v55.pos.Z);
            end;

            local part = v55.part;
            local pos = v55.pos;
            local CFrame2 = v55.part.CFrame;
            local v60;

            if v57.Magnitude < 0.001 then
                v60 = CFrame.new(pos) * CFrame2.Rotation;
            else
                local Unit = v57.Unit;
                local v61 = math.abs(Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                v60 = CFrame.lookAt(pos, pos + Unit, v61);
            end;

            part.CFrame = v60;

            if v59 or v55.age >= v55.life then
                table.remove(u3, i);
                local part2 = v55.part;
                task.delay(v55.fade, function() -- Line: 219
                    -- upvalues: part2 (copy)
                    part2:Destroy();
                end);
                v56 = i;
            else
                v56 = i;
            end;
        else
            local v62 = v55.vel - Vector3.new(0, Pieces.Gravity * v53, 0);
            local math_max_ret = math.max(0, 1 - Pieces.AirDrag * v53);
            local v63 = v62.X * math_max_ret;
            local math_max_ret2 = math.max(v62.Y, -v55.fall);
            local Vector3_new_ret = Vector3.new(v63, math_max_ret2, v62.Z * math_max_ret);
            v55.vel = Vector3_new_ret;
            local math_clamp_ret = math.clamp(-Vector3_new_ret.Y / v55.fall, 0, 1);
            local v64 = v55.swayDir * (v55.swayAmp * math.cos(v55.age * v55.swayFreq + v55.swayPhase) * math_clamp_ret);
            v55.pos = v55.pos + (Vector3_new_ret + v64) * v53;
            v55.rot = v55.rot * CFrame.Angles(v55.spin.X * v53, v55.spin.Y * v53, v55.spin.Z * v53);

            if Vector3_new_ret.Y < 0 and (v55.pos.Y < v55.ground + 8 and v55.nextRay <= os_clock_ret) then
                v55.nextRay = os_clock_ret + 0.1;

                if not v54 then
                    RaycastParams_new_ret.FilterDescendantsInstances = characters();
                    v54 = true;
                end;

                local v65 = workspace:Raycast(v55.pos + Vector3.new(0, 1, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);

                if v65 then
                    v55.ground = v65.Position.Y;
                end;
            end;

            if Vector3_new_ret.Y < 0 and v55.pos.Y <= v55.ground + v55.part.Size.Y * 0.5 + 0.02 then
                table.remove(u3, i);
                land(v55);
                v56 = i;
            else
                v55.part.CFrame = CFrame.new(v55.pos) * v55.rot;
                v56 = i;
            end;
        end;
    end;

    if #u3 == 0 and u5 then
        u5:Disconnect();
        u5 = nil;
    end;
end;

function v1.init() -- Line: 253
    -- upvalues: u2 (ref), ContentProvider (copy), Assets (copy)
    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "ConfettiFX";
        u2.Parent = workspace;
    end;

    task.spawn(function() -- Line: 255
        -- upvalues: ContentProvider (ref), Assets (ref)
        pcall(function() -- Line: 256
            -- upvalues: ContentProvider (ref), Assets (ref)
            ContentProvider:PreloadAsync({ Assets });
        end);
    end);
end;

function v1.play(p66, p67, p68) -- Line: 260
    -- upvalues: emitParticles (copy), spawnTrails (copy), spawnPieces (copy), u5 (ref), RunService (copy), step (copy)
    local Random_new = Random.new;

    if not p68 then
        local v69 = os.clock() * 1000;
        p68 = math.floor(v69);
    end;

    local v70 = Random_new(p68);
    emitParticles(p66);
    spawnTrails(p66, p67 or p66.Y - 2, v70);
    spawnPieces(p66, p67 or p66.Y - 6, v70);

    if not u5 then
        u5 = RunService.RenderStepped:Connect(step);
    end;
end;

return v1;