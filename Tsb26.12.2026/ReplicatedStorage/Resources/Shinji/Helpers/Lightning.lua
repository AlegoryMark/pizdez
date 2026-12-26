-- ModuleScript: Lightning
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Lightning

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Thrown = workspace:WaitForChild("Thrown");
local Parts = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Parts;
local u1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers").PartCache).new(100);

local function unit(p2: vector) -- Line: 13
    local Magnitude = p2.Magnitude;

    return Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p2 / Magnitude;
end;

local function randRange(p3: table) -- Line: 21
    local v4 = p3.Min or 0;
    local v5 = p3.Max or 0;

    if v5 < v4 then
        local v6 = v5;
        v5 = v4;
        v4 = v6;
    end;

    return math.random(v4 * 100, v5 * 100) / 100;
end;

local function basis(p7: vector) -- Line: 28
    local Magnitude = p7.Magnitude;
    local v8 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p7 / Magnitude;
    local v9 = Vector3.new(0, 1, 0);
    local v10 = v8:Dot(v9);
    local v11 = v8:Cross(math.abs(v10) > 0.95 and Vector3.new(1, 0, 0) or v9);
    local Magnitude2 = v11.Magnitude;
    local v12 = Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v11 / Magnitude2;
    local v13 = v12:Cross(v8);
    local Magnitude3 = v13.Magnitude;

    return v12, Magnitude3 < 1e-6 and Vector3.new(0, -1, 0) or v13 / Magnitude3;
end;

local function fract(p14: number) -- Line: 39
    return p14 - math.floor(p14);
end;

local function hash01(p15: number) -- Line: 43
    local v16 = math.sin(p15) * 43758.5453123;

    return v16 - math.floor(v16);
end;

local function hashSigned(p17: number) -- Line: 47
    local v18 = math.sin(p17) * 43758.5453123;

    return (v18 - math.floor(v18)) * 2 - 1;
end;

local function randomUnitDir() -- Line: 51
    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local v19 = 6.283185307179586 * math_random_ret;
    local v20 = 2 * math_random_ret2 - 1;
    local math_max_ret = math.max(0, 1 - v20 * v20);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v21 = math_sqrt_ret * math.cos(v19);
    local v22 = math_sqrt_ret * math.sin(v19);

    return vector.create(v21, v20, v22);
end;

local function randomDirInCone(p23: vector, p24: number) -- Line: 60
    -- upvalues: basis (copy)
    local Magnitude = p23.Magnitude;
    local v25 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p23 / Magnitude;

    if p24 <= 1e-6 then
        return v25;
    end;

    local v26, v27 = basis(v25);
    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local v28 = 1 - math_random_ret * (1 - math.cos(p24));
    local math_max_ret = math.max(0, 1 - v28 * v28);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v29 = math_random_ret2 * 3.141592653589793 * 2;
    local v30 = math.cos(v29) * math_sqrt_ret;
    local v31 = math.sin(v29) * math_sqrt_ret;
    local v32 = v25 * v28 + v26 * v30 + v27 * v31;
    local Magnitude2 = v32.Magnitude;

    return Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v32 / Magnitude2;
end;

local function createSegment(p33: userdata, p34: number, p35: number, p36, p37: any) -- Line: 77
    local Part = p37:GetPart();
    Part.Transparency = 0;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = 288;
    Part.Color = p36;
    Part.Size = vector.create(p34, p34, p35);
    Part.Parent = p33;

    return Part;
end;

local u38 = {};
local u39 = {};
local u40 = nil;

local function StartMasterLoop() -- Line: 96
    -- upvalues: u40 (ref), RunService (copy), u38 (copy), u39 (copy), Parts (copy), u1 (copy)
    if u40 then
        return;
    end;

    u40 = true;
    RunService:BindToRenderStep("PartLightning", Enum.RenderPriority.Character.Value + 1, function(p41) -- Line: 99
        -- upvalues: u38 (ref), u39 (ref), Parts (ref), u1 (ref), u40 (ref), RunService (ref)
        for i = #u38, 1, -1 do
            local v42 = u38[i];
            local controller = v42.controller;
            local v43;

            if controller.Destroyed then
                table.remove(u38, i);
                v43 = i;
            elseif controller.E >= controller.C then
                table.remove(u38, i);
                controller:Destroy();
                v43 = i;
            else
                controller.E = controller.E + p41;
                v42.timeLeft = v42.timeLeft - p41;
                v42.passed = v42.passed + p41;

                if controller.Enabled then
                    if v42.timeLeft <= 0 then
                        controller:Disable();
                        v43 = i;
                    elseif v42.passed >= v42.interval then
                        v42.passed = 0;
                        controller:_spawnOnce();
                        v43 = i;
                    else
                        v43 = i;
                    end;
                else
                    v43 = i;
                end;
            end;
        end;

        for i = #u39, 1, -1 do
            local v44 = u39[i];
            local start = v44.start;
            local model = v44.model;
            local parts = v44.parts;
            local life = v44.life;
            local disappear = v44.disappear;
            local pulseSpeed = v44.pulseSpeed;
            local Type = v44.Type;
            local Type2 = v44.Type2;
            local startP = v44.startP;
            local targetP = v44.targetP;
            local v45 = os.clock() - start;
            local v46;

            if model.Parent then
                if Type == 2 then
                    if startP.Parent then
                        parts[1].Position = startP.Position;
                    end;
                elseif Type == 3 and startP.Parent then
                    parts[1].Position = startP.WorldPosition;
                end;

                if Type2 == 2 then
                    if targetP.Parent then
                        parts[#parts].Position = targetP.Position;
                    end;
                elseif Type2 == 3 and targetP.Parent then
                    parts[#parts].Position = targetP.WorldPosition;
                end;

                if v44.bp then
                    v44.bp();
                end;

                local v47 = life - disappear >= v45 and 0 or math.clamp((v45 - (life - disappear)) / disappear, 0, 1);
                local v48 = v44.buildJitteredPoints(v45);
                v46 = i;
                local v49 = 0;

                for i2 = 1, #v48 - 1 do
                    v49 = v49 + (v48[i2 + 1] - v48[i2]).Magnitude;
                    local _ = i2;
                end;

                local v50 = 1 - v47;
                local v51, v52 = v44.trimPolyline(v48, v49 * v50);

                for i2 = 1, v44.segCount do
                    local v53 = parts[i2];
                    local part = v53.part;
                    local v54;

                    if i2 <= v52 - 1 then
                        local v55 = v51[i2];
                        local v56 = v51[i2 + 1];
                        local v57 = v56 - v55;
                        local Magnitude = v57.Magnitude;

                        if Magnitude >= 0.01 then
                            local math_sin_ret = math.sin(v45 * pulseSpeed + v53.phase);
                            local math_sin_ret2 = math.sin(v45 * (pulseSpeed * 1.9) + v53.phase * 2.1);
                            local v58 = 1 + math.abs(math_sin_ret) * v44.pulseStrength + math.abs(math_sin_ret2) * v44.sizePulse;
                            local v59 = v53.baseThick * v58 * math.max(0, v50);
                            local math_max_ret = math.max(0.03, v59);
                            part.Size = vector.create(math_max_ret, math_max_ret, Magnitude);
                            part.CFrame = CFrame.lookAlong((v55 + v56) * 0.5, v57 / Magnitude);
                            v54 = i2;
                        else
                            part.Size = Vector3.new(0.001, 0.001, 0.001);
                            part.CFrame = CFrame.new(v51[1]);
                            v54 = i2;
                        end;
                    else
                        part.Size = Vector3.new(0.001, 0.001, 0.001);
                        part.CFrame = CFrame.new(v51[1]);
                        v54 = i2;
                    end;
                end;

                if life <= v45 then
                    table.remove(u39, v46);

                    for _, v in parts do
                        local part = v.part;
                        part.Parent = Parts;
                        u1:ReturnPart(part);
                    end;
                end;
            else
                table.remove(u39, i);
                v46 = i;
            end;
        end;

        if #u38 == 0 and (#u39 == 0 and u40) then
            RunService:UnbindFromRenderStep("PartLightning");
            u40 = nil;
        end;
    end);
end;

local u60 = {};
u60.__index = u60;

function u60.new(p61: vector, p62: string?, p63: vector?, p64: any, p65: any) -- Line: 235
    -- upvalues: u60 (copy)
    local v66 = {
        MaxDistance = 160,
        SearchSamples = 30,
        SurfaceOffset = 0.05,
        StrictDirection = false,
        Segments = 16,
        Thickness = 0.35,
        ArcStrength = 12,
        ArcRandomness = 1.15,
        ArcDetail = 2,
        StartBendPower = 0.7,
        StartTightness = 2,
        Wobble = 0.7,
        JitterRate = 38,
        PulseSpeed = 22,
        PulseStrength = 0.5,
        SizePulse = 0.18,
        DisappearTime = 0.2,
        StartPosition = p61,
        DirectionMode = p62 or "Down",
        Direction = p63 or Vector3.new(0, -1, 0),
        SpreadAngle = {
            Min = 0,
            Max = 18
        },
        Color = Color3.fromRGB(96, 160, 255),
        Life = {
            Min = 0.25,
            Max = 0.35
        },
        RayParams = p64,
        TargetPosition = p65
    };

    return setmetatable(v66, u60);
end;

function u60._BaseDirection(p67) -- Line: 267
    -- upvalues: basis (copy)
    local Direction = p67.Direction;
    local Magnitude = Direction.Magnitude;
    local v68 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or Direction / Magnitude;
    local v69, v70 = basis(v68);
    local DirectionMode = p67.DirectionMode;

    if DirectionMode == "Up" then
        return v70;
    end;

    if DirectionMode == "Down" then
        return -v70;
    end;

    if DirectionMode == "Left" then
        return -v69;
    end;

    if DirectionMode == "Right" then
        return v69;
    end;

    if DirectionMode == "Backward" then
        return -v68;
    end;

    if DirectionMode ~= "Random" then
        return v68;
    end;

    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local v71 = 6.283185307179586 * math_random_ret;
    local v72 = 2 * math_random_ret2 - 1;
    local math_max_ret = math.max(0, 1 - v72 * v72);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v73 = math_sqrt_ret * math.cos(v71);
    local v74 = math_sqrt_ret * math.sin(v71);

    return vector.create(v73, v72, v74);
end;

function u60._FindEnd(p75: table, p76: vector) -- Line: 290
    -- upvalues: randomDirInCone (copy)
    local RayParams = p75.RayParams;
    local v77 = p75:_BaseDirection();
    local Magnitude = v77.Magnitude;
    local v78 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or v77 / Magnitude;
    local v79 = p75.SpreadAngle.Min or 0;
    local v80 = p75.SpreadAngle.Max or 0;

    if v80 < v79 then
        local v81 = v80;
        v80 = v79;
        v79 = v81;
    end;

    local v82 = v80 > 180 and 180 or v80;
    local math_rad_ret = math.rad(v79 < 0 and 0 or v79);
    local math_rad_ret2 = math.rad(v82);
    local v83 = p75.StrictDirection == true and workspace:Raycast(p76, v78 * p75.MaxDistance, RayParams);

    if v83 then
        return v83.Position + v83.Normal * p75.SurfaceOffset;
    end;

    if v82 <= 0 or (p75.SearchSamples or 0) <= 1 then
        local v84 = workspace:Raycast(p76, v78 * p75.MaxDistance, RayParams);

        if v84 then
            return v84.Position + v84.Normal * p75.SurfaceOffset;
        end;

        return p76 + v78 * p75.MaxDistance;
    end;

    local v85 = (1 / 0);
    local v86 = nil;

    for i = 1, p75.SearchSamples do
        local v87 = randomDirInCone(v78, math_rad_ret + math.random() * (math_rad_ret2 - math_rad_ret));
        local v88 = workspace:Raycast(p76, v87 * p75.MaxDistance, RayParams);
        local v89;

        if v88 then
            local Magnitude2 = (v88.Position - p76).Magnitude;

            if Magnitude2 < v85 then
                v86 = v88;
                v89 = i;
                v85 = Magnitude2;
            else
                v89 = i;
            end;
        else
            v89 = i;
        end;
    end;

    if v86 then
        return v86.Position + v86.Normal * p75.SurfaceOffset;
    end;

    return p76 + randomDirInCone(v78, math_rad_ret2) * p75.MaxDistance;
end;

function u60.Generate(p90, p91) -- Line: 342
    -- upvalues: basis (copy), u1 (copy), u39 (copy), u40 (ref), RunService (copy), u38 (copy), Parts (copy)
    local Model = p91.Model;

    if not (Model and Model.Parent) then
        return;
    end;

    local StartPosition = p90.StartPosition;
    local TargetPosition = p90.TargetPosition;
    local u92 = typeof(StartPosition) == "Vector3" and 1 or (typeof(StartPosition) == "Instance" and (StartPosition.Parent and StartPosition:IsA("BasePart")) and 2 or (typeof(StartPosition) == "Instance" and (StartPosition.Parent and StartPosition:IsA("Attachment")) and 3 or nil));

    if u92 then
        local u93 = typeof(TargetPosition) == "Vector3" and 1 or (typeof(TargetPosition) == "Instance" and (TargetPosition.Parent and TargetPosition:IsA("BasePart")) and 2 or (typeof(TargetPosition) == "Instance" and (TargetPosition.Parent and TargetPosition:IsA("Attachment")) and 3 or nil));
        local u94 = u92 == 1 and StartPosition or u92 == 2 and StartPosition.Position;

        if not u94 then
            if u92 == 3 then
                u94 = StartPosition.WorldPosition;
            else
                u94 = false;
            end;
        end;

        local u95 = u93 == 1 and TargetPosition or u93 == 2 and TargetPosition.Position or (u93 == 3 and TargetPosition.WorldPosition or p90:_FindEnd(u94));
        local v96 = u95 - u94;
        local Magnitude = v96.Magnitude;
        local Magnitude2 = v96.Magnitude;
        local u97 = Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v96 / Magnitude2;
        local u98, u99 = basis(u97);
        local math_floor_ret = math.floor(p90.Segments);
        local math_max_ret = math.max(2, math_floor_ret);
        local Wobble = p90.Wobble;
        local JitterRate = p90.JitterRate;
        local PulseSpeed = p90.PulseSpeed;
        local PulseStrength = p90.PulseStrength;
        local SizePulse = p90.SizePulse;
        local Life = p90.Life;
        local v100 = Life.Min or 0;
        local v101 = Life.Max or 0;

        if v101 >= v100 then
            local v102 = v100;
            v100 = v101;
            v101 = v102;
        end;

        local v103 = math.random(v101 * 100, v100 * 100) / 100;
        local DisappearTime = p90.DisappearTime;
        local math_max_ret2 = math.max(0.01, v103);
        local math_clamp_ret = math.clamp(DisappearTime, 0, math_max_ret2);
        local math_clamp_ret2 = math.clamp(p90.ArcDetail or 2, 1, 4);
        local math_clamp_ret3 = math.clamp(p90.StartBendPower or 0.7, 0.35, 1);
        local math_clamp_ret4 = math.clamp(p90.StartTightness or 2, 1, 4);
        local u104 = p90.ArcStrength * (p90.ArcRandomness or 1) * (0.75 + math.random() * 0.7);
        local v105 = math.random() * 3.141592653589793 * 2;
        local v106 = u98 * math.cos(v105) + u99 * math.sin(v105);
        local Magnitude3 = v106.Magnitude;
        local u107 = Magnitude3 < 1e-6 and Vector3.new(0, -1, 0) or v106 / Magnitude3;
        local v108 = u98 * math.cos(v105 + 1.5707963267948966) + u99 * math.sin(v105 + 1.5707963267948966);
        local Magnitude4 = v108.Magnitude;
        local u109 = Magnitude4 < 1e-6 and Vector3.new(0, -1, 0) or v108 / Magnitude4;
        local u110 = math.random() * 3.141592653589793 * 2;
        local u111 = math.random() * 3.141592653589793 * 2;
        local table_create_ret = table.create(math_max_ret + 1);

        local function buildFirstBasePoint() -- Line: 413
            -- upvalues: u92 (copy), StartPosition (copy), u94 (ref), u93 (copy), TargetPosition (copy), u95 (ref), table_create_ret (copy)
            if u92 == 2 then
                if StartPosition.Parent then
                    u94 = StartPosition.Position;
                end;
            elseif u92 == 3 and StartPosition.Parent then
                u94 = StartPosition.WorldPosition;
            end;

            if u93 == 2 then
                if TargetPosition.Parent then
                    u95 = TargetPosition.Position;
                end;
            elseif u93 == 3 and TargetPosition.Parent then
                u95 = TargetPosition.WorldPosition;
            end;

            table_create_ret[1] = u94;
            table_create_ret[#table_create_ret] = u95;
        end;

        (function() -- Line: 390, Name: buildBasePoints
            -- upvalues: math_max_ret (copy), math_clamp_ret4 (copy), u94 (ref), u97 (copy), Magnitude (copy), math_clamp_ret3 (copy), math_clamp_ret2 (copy), u110 (copy), u111 (copy), u107 (copy), u104 (copy), u109 (copy), table_create_ret (copy)
            for i = 0, math_max_ret do
                local v112 = (i / math_max_ret) ^ math_clamp_ret4;
                local v113 = math.sin(3.141592653589793 * v112) ^ math_clamp_ret3;
                local math_sin_ret = math.sin(3.141592653589793 * v112 * math_clamp_ret2 + u110);
                local math_sin_ret2 = math.sin(3.141592653589793 * v112 * (math_clamp_ret2 + 1) + u111);
                table_create_ret[i + 1] = u94 + u97 * (Magnitude * v112) + u107 * (v113 * u104 * 0.95) + u109 * (v113 * u104 * 0.55) + u107 * (v113 * math_sin_ret * (u104 * 0.18)) + u109 * (v113 * math_sin_ret2 * (u104 * 0.14));
                local _ = i;
            end;
        end)();
        local table_create_ret2 = table.create(math_max_ret);

        for i = 1, math_max_ret do
            local math_max_ret3 = math.max(0.03, p90.Thickness - p90.Thickness / math_max_ret * (i - 1));
            local Color = p90.Color;
            local Part = u1:GetPart();
            Part.Transparency = 0;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = 288;
            Part.Color = Color;
            Part.Size = vector.create(math_max_ret3, math_max_ret3, 0.2);
            Part.Parent = Model;
            table_create_ret2[i] = {
                part = Part,
                baseThick = math_max_ret3,
                phase = i * 0.6
            };
            local _ = i;
        end;

        local v135 = {
            start = os.clock(),
            segCount = math_max_ret,
            parts = table_create_ret2,

            buildJitteredPoints = function(p114: number) -- Line: 445, Name: buildJitteredPoints
                -- upvalues: JitterRate (copy), table_create_ret (copy), math_max_ret (copy), Wobble (copy), u98 (copy), u99 (copy)
                local math_floor_ret2 = math.floor(p114 * JitterRate);
                local table_create_ret3 = table.create(#table_create_ret);
                table_create_ret3[1] = table_create_ret[1];
                table_create_ret3[#table_create_ret] = table_create_ret[#table_create_ret];

                for i = 2, #table_create_ret - 1 do
                    local v115 = 1 - math.abs((i - 1) / math_max_ret * 2 - 1);
                    local v116 = Wobble * (v115 * v115 * 0.9 + 0.1);
                    local v117 = i * 41 + math_floor_ret2 * 137;
                    local v118 = i * 19 + math_floor_ret2 * 311;
                    local v119 = math.sin(v117 + 1.1) * 43758.5453123;
                    local v120 = ((v119 - math.floor(v119)) * 2 - 1) * v116;
                    local v121 = math.sin(v117 + 2.2) * 43758.5453123;
                    local v122 = ((v121 - math.floor(v121)) * 2 - 1) * v116;
                    local v123 = math.sin(v118 + 5.1) * 43758.5453123;
                    local v124 = ((v123 - math.floor(v123)) * 2 - 1) * (v116 * 0.55);
                    local v125 = math.sin(v118 + 7.2) * 43758.5453123;
                    local v126 = ((v125 - math.floor(v125)) * 2 - 1) * (v116 * 0.55);
                    table_create_ret3[i] = table_create_ret[i] + u98 * (v120 + v124) + u99 * (v122 + v126);
                    local _ = i;
                end;

                return table_create_ret3;
            end,

            trimPolyline = function(p127: table, p128: number) -- Line: 472, Name: trimPolyline
                local table_create_ret3 = table.create(#p127);
                table_create_ret3[1] = p127[1];
                local v129 = 1;

                for i = 1, #p127 - 1 do
                    if p128 <= 0 then
                        break;
                    end;

                    local v130 = p127[i];
                    local v131 = p127[i + 1];
                    local v132 = v131 - v130;
                    local Magnitude5 = v132.Magnitude;
                    local v133;

                    if Magnitude5 > 1e-6 then
                        if Magnitude5 > p128 then
                            local v134 = v129 + 1;
                            table_create_ret3[v134] = v130 + v132 / Magnitude5 * p128;

                            return table_create_ret3, v134;
                        end;

                        v129 = v129 + 1;
                        table_create_ret3[v129] = v131;
                        p128 = p128 - Magnitude5;
                        v133 = i;
                    else
                        v133 = i;
                    end;
                end;

                return table_create_ret3, v129;
            end,

            basePoints = table_create_ret,
            life = v103,
            disappear = math_clamp_ret,
            model = Model,
            sizePulse = SizePulse,
            pulseSpeed = PulseSpeed,
            pulseStrength = PulseStrength,
            Type = u92,
            Type2 = u93
        };

        if u92 == 2 or u92 == 3 then
            v135.startP = p90.StartPosition;
            v135.bp = buildFirstBasePoint;
        end;

        if u93 == 2 or u93 == 3 then
            v135.targetP = p90.TargetPosition;
            v135.bp = buildFirstBasePoint;
        end;

        table.insert(u39, v135);

        if not u40 then
            u40 = true;
            RunService:BindToRenderStep("PartLightning", Enum.RenderPriority.Character.Value + 1, function(p136) -- Line: 99
                -- upvalues: u38 (ref), u39 (ref), Parts (ref), u1 (ref), u40 (ref), RunService (ref)
                for i = #u38, 1, -1 do
                    local v137 = u38[i];
                    local controller = v137.controller;
                    local v138;

                    if controller.Destroyed then
                        table.remove(u38, i);
                        v138 = i;
                    elseif controller.E >= controller.C then
                        table.remove(u38, i);
                        controller:Destroy();
                        v138 = i;
                    else
                        controller.E = controller.E + p136;
                        v137.timeLeft = v137.timeLeft - p136;
                        v137.passed = v137.passed + p136;

                        if controller.Enabled then
                            if v137.timeLeft <= 0 then
                                controller:Disable();
                                v138 = i;
                            elseif v137.passed >= v137.interval then
                                v137.passed = 0;
                                controller:_spawnOnce();
                                v138 = i;
                            else
                                v138 = i;
                            end;
                        else
                            v138 = i;
                        end;
                    end;
                end;

                for i = #u39, 1, -1 do
                    local v139 = u39[i];
                    local start = v139.start;
                    local model = v139.model;
                    local parts = v139.parts;
                    local life = v139.life;
                    local disappear = v139.disappear;
                    local pulseSpeed = v139.pulseSpeed;
                    local Type = v139.Type;
                    local Type2 = v139.Type2;
                    local startP = v139.startP;
                    local targetP = v139.targetP;
                    local v140 = os.clock() - start;
                    local v141;

                    if model.Parent then
                        if Type == 2 then
                            if startP.Parent then
                                parts[1].Position = startP.Position;
                            end;
                        elseif Type == 3 and startP.Parent then
                            parts[1].Position = startP.WorldPosition;
                        end;

                        if Type2 == 2 then
                            if targetP.Parent then
                                parts[#parts].Position = targetP.Position;
                            end;
                        elseif Type2 == 3 and targetP.Parent then
                            parts[#parts].Position = targetP.WorldPosition;
                        end;

                        if v139.bp then
                            v139.bp();
                        end;

                        local v142 = life - disappear >= v140 and 0 or math.clamp((v140 - (life - disappear)) / disappear, 0, 1);
                        local v143 = v139.buildJitteredPoints(v140);
                        v141 = i;
                        local v144 = 0;

                        for i2 = 1, #v143 - 1 do
                            v144 = v144 + (v143[i2 + 1] - v143[i2]).Magnitude;
                            local _ = i2;
                        end;

                        local v145 = 1 - v142;
                        local v146, v147 = v139.trimPolyline(v143, v144 * v145);

                        for i2 = 1, v139.segCount do
                            local v148 = parts[i2];
                            local part = v148.part;
                            local v149;

                            if i2 <= v147 - 1 then
                                local v150 = v146[i2];
                                local v151 = v146[i2 + 1];
                                local v152 = v151 - v150;
                                local Magnitude5 = v152.Magnitude;

                                if Magnitude5 >= 0.01 then
                                    local math_sin_ret = math.sin(v140 * pulseSpeed + v148.phase);
                                    local math_sin_ret2 = math.sin(v140 * (pulseSpeed * 1.9) + v148.phase * 2.1);
                                    local v153 = 1 + math.abs(math_sin_ret) * v139.pulseStrength + math.abs(math_sin_ret2) * v139.sizePulse;
                                    local v154 = v148.baseThick * v153 * math.max(0, v145);
                                    local math_max_ret3 = math.max(0.03, v154);
                                    part.Size = vector.create(math_max_ret3, math_max_ret3, Magnitude5);
                                    part.CFrame = CFrame.lookAlong((v150 + v151) * 0.5, v152 / Magnitude5);
                                    v149 = i2;
                                else
                                    part.Size = Vector3.new(0.001, 0.001, 0.001);
                                    part.CFrame = CFrame.new(v146[1]);
                                    v149 = i2;
                                end;
                            else
                                part.Size = Vector3.new(0.001, 0.001, 0.001);
                                part.CFrame = CFrame.new(v146[1]);
                                v149 = i2;
                            end;
                        end;

                        if life <= v140 then
                            table.remove(u39, v141);

                            for _, v in parts do
                                local part = v.part;
                                part.Parent = Parts;
                                u1:ReturnPart(part);
                            end;
                        end;
                    else
                        table.remove(u39, i);
                        v141 = i;
                    end;
                end;

                if #u38 == 0 and (#u39 == 0 and u40) then
                    RunService:UnbindFromRenderStep("PartLightning");
                    u40 = nil;
                end;
            end);
        end;

        return Model;
    end;
end;

local u155 = {};
u155.__index = u155;

function u155.new(p156: userdata?, p157: vector, p158: vector, p159: number?, p160: number?, p161: number?, p162: vector) -- Line: 535
    -- upvalues: u155 (copy), Thrown (copy)
    local v163 = setmetatable({}, u155);
    v163.Config = p156 or {};
    v163.Position = p157;
    v163.Direction = p158;
    v163.A = p159;
    v163.B = p161;
    v163.Enabled = false;
    v163.Target = p162;
    v163.C = p160;
    v163.E = 0;
    local Model = Instance.new("Model");
    v163.Model = Model;
    Model.Parent = Thrown;

    return v163;
end;

function u155._applyConfig(p164, p165) -- Line: 552
    for i, v in pairs(p164.Config) do
        p165[i] = v;
    end;
end;

function u155._spawnOnce(p166) -- Line: 558
    -- upvalues: u60 (copy)
    local Direction = p166.Direction;
    local v167;

    if typeof(Direction) == "Vector3" and Direction then
        v167 = Direction;
    elseif typeof(Direction) == "Instance" then
        v167 = Direction.Parent and Direction.CFrame.LookVector;
    else
        v167 = false;
    end;

    local v168 = u60.new(p166.Position, p166.Config.DirectionMode or "Forward", v167, p166.Config.RayParams, p166.Target);
    p166:_applyConfig(v168);
    v168:Generate(p166);
end;

function u155.Emit(p169) -- Line: 566
    local v170 = tonumber(p169.A) or 1;

    for i = 1, v170 < 1 and 1 or v170 do
        p169:_spawnOnce();
        local _ = i;
    end;
end;

function u155.Enable(p171) -- Line: 574
    -- upvalues: u38 (copy), u40 (ref), RunService (copy), u39 (copy), Parts (copy), u1 (copy)
    if p171.Enabled then
        return;
    end;

    local v172 = tonumber(p171.A) or 10;
    local v173 = tonumber(p171.B) or 1;
    p171.Enabled = true;
    local v174 = 1 / (v172 <= 0 and 10 or v172);
    local v175 = {
        controller = p171,
        timeLeft = v173 <= 0 and 1 or v173,
        passed = v174 + 1,
        last = os.clock(),
        interval = v174
    };
    table.insert(u38, v175);

    if u40 then
        return;
    end;

    u40 = true;
    RunService:BindToRenderStep("PartLightning", Enum.RenderPriority.Character.Value + 1, function(p176) -- Line: 99
        -- upvalues: u38 (ref), u39 (ref), Parts (ref), u1 (ref), u40 (ref), RunService (ref)
        for i = #u38, 1, -1 do
            local v177 = u38[i];
            local controller = v177.controller;
            local v178;

            if controller.Destroyed then
                table.remove(u38, i);
                v178 = i;
            elseif controller.E >= controller.C then
                table.remove(u38, i);
                controller:Destroy();
                v178 = i;
            else
                controller.E = controller.E + p176;
                v177.timeLeft = v177.timeLeft - p176;
                v177.passed = v177.passed + p176;

                if controller.Enabled then
                    if v177.timeLeft <= 0 then
                        controller:Disable();
                        v178 = i;
                    elseif v177.passed >= v177.interval then
                        v177.passed = 0;
                        controller:_spawnOnce();
                        v178 = i;
                    else
                        v178 = i;
                    end;
                else
                    v178 = i;
                end;
            end;
        end;

        for i = #u39, 1, -1 do
            local v179 = u39[i];
            local start = v179.start;
            local model = v179.model;
            local parts = v179.parts;
            local life = v179.life;
            local disappear = v179.disappear;
            local pulseSpeed = v179.pulseSpeed;
            local Type = v179.Type;
            local Type2 = v179.Type2;
            local startP = v179.startP;
            local targetP = v179.targetP;
            local v180 = os.clock() - start;
            local v181;

            if model.Parent then
                if Type == 2 then
                    if startP.Parent then
                        parts[1].Position = startP.Position;
                    end;
                elseif Type == 3 and startP.Parent then
                    parts[1].Position = startP.WorldPosition;
                end;

                if Type2 == 2 then
                    if targetP.Parent then
                        parts[#parts].Position = targetP.Position;
                    end;
                elseif Type2 == 3 and targetP.Parent then
                    parts[#parts].Position = targetP.WorldPosition;
                end;

                if v179.bp then
                    v179.bp();
                end;

                local v182 = life - disappear >= v180 and 0 or math.clamp((v180 - (life - disappear)) / disappear, 0, 1);
                local v183 = v179.buildJitteredPoints(v180);
                v181 = i;
                local v184 = 0;

                for i2 = 1, #v183 - 1 do
                    v184 = v184 + (v183[i2 + 1] - v183[i2]).Magnitude;
                    local _ = i2;
                end;

                local v185 = 1 - v182;
                local v186, v187 = v179.trimPolyline(v183, v184 * v185);

                for i2 = 1, v179.segCount do
                    local v188 = parts[i2];
                    local part = v188.part;
                    local v189;

                    if i2 <= v187 - 1 then
                        local v190 = v186[i2];
                        local v191 = v186[i2 + 1];
                        local v192 = v191 - v190;
                        local Magnitude = v192.Magnitude;

                        if Magnitude >= 0.01 then
                            local math_sin_ret = math.sin(v180 * pulseSpeed + v188.phase);
                            local math_sin_ret2 = math.sin(v180 * (pulseSpeed * 1.9) + v188.phase * 2.1);
                            local v193 = 1 + math.abs(math_sin_ret) * v179.pulseStrength + math.abs(math_sin_ret2) * v179.sizePulse;
                            local v194 = v188.baseThick * v193 * math.max(0, v185);
                            local math_max_ret = math.max(0.03, v194);
                            part.Size = vector.create(math_max_ret, math_max_ret, Magnitude);
                            part.CFrame = CFrame.lookAlong((v190 + v191) * 0.5, v192 / Magnitude);
                            v189 = i2;
                        else
                            part.Size = Vector3.new(0.001, 0.001, 0.001);
                            part.CFrame = CFrame.new(v186[1]);
                            v189 = i2;
                        end;
                    else
                        part.Size = Vector3.new(0.001, 0.001, 0.001);
                        part.CFrame = CFrame.new(v186[1]);
                        v189 = i2;
                    end;
                end;

                if life <= v180 then
                    table.remove(u39, v181);

                    for _, v in parts do
                        local part = v.part;
                        part.Parent = Parts;
                        u1:ReturnPart(part);
                    end;
                end;
            else
                table.remove(u39, i);
                v181 = i;
            end;
        end;

        if #u38 == 0 and (#u39 == 0 and u40) then
            RunService:UnbindFromRenderStep("PartLightning");
            u40 = nil;
        end;
    end);
end;

function u155.Disable(p195) -- Line: 597
    p195.Enabled = false;
end;

function u155.Destroy(p196) -- Line: 601
    -- upvalues: Parts (copy), u1 (copy)
    if p196.Destroyed then
        return;
    end;

    if p196.Model and p196.Model.Parent then
        for _, child in p196.Model:GetChildren() do
            if child:IsA("BasePart") then
                child.Parent = Parts;
                u1:ReturnPart(child);
            end;
        end;

        p196.Model:Destroy();
    end;

    p196:Disable();
    table.clear(p196);
    p196.Destroyed = true;
end;

local v197 = {};
v197.__index = v197;
setmetatable(v197, {
    __call = function(p198: any, p199: userdata?, p200: vector, p201: vector, p202: number?, p203: number?, p204: number?, p205: number, p206: vector) -- Line: 621, Name: __call
        -- upvalues: u155 (copy)
        return u155.new(p199, p200, p201, p202, p203, p204, p205, p206);
    end
});

return v197;