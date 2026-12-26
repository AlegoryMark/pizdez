-- ModuleScript: Lightning
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/ZLib/Lightning

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Thrown = workspace:WaitForChild("Thrown");

local function unit(p1: vector) -- Line: 10
    local Magnitude = p1.Magnitude;

    return Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p1 / Magnitude;
end;

local function randRange(p2: table) -- Line: 18
    local v3 = p2.Min or 0;
    local v4 = p2.Max or 0;

    if v4 < v3 then
        local v5 = v4;
        v4 = v3;
        v3 = v5;
    end;

    return math.random(v3 * 100, v4 * 100) / 100;
end;

local function basis(p6: vector) -- Line: 25
    local Magnitude = p6.Magnitude;
    local v7 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p6 / Magnitude;
    local v8 = Vector3.new(0, 1, 0);
    local v9 = v7:Dot(v8);
    local v10 = v7:Cross(math.abs(v9) > 0.95 and Vector3.new(1, 0, 0) or v8);
    local Magnitude2 = v10.Magnitude;
    local v11 = Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v10 / Magnitude2;
    local v12 = v11:Cross(v7);
    local Magnitude3 = v12.Magnitude;

    return v11, Magnitude3 < 1e-6 and Vector3.new(0, -1, 0) or v12 / Magnitude3;
end;

local function fract(p13: number) -- Line: 36
    return p13 - math.floor(p13);
end;

local function hash01(p14: number) -- Line: 40
    local v15 = math.sin(p14) * 43758.5453123;

    return v15 - math.floor(v15);
end;

local function hashSigned(p16: number) -- Line: 44
    local v17 = math.sin(p16) * 43758.5453123;

    return (v17 - math.floor(v17)) * 2 - 1;
end;

local function randomUnitDir() -- Line: 48
    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local v18 = 6.283185307179586 * math_random_ret;
    local v19 = 2 * math_random_ret2 - 1;
    local math_max_ret = math.max(0, 1 - v19 * v19);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v20 = math_sqrt_ret * math.cos(v18);
    local v21 = math_sqrt_ret * math.sin(v18);

    return Vector3.new(v20, v19, v21);
end;

local function randomDirInCone(p22: vector, p23: number) -- Line: 57
    -- upvalues: basis (copy)
    local Magnitude = p22.Magnitude;
    local v24 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p22 / Magnitude;

    if p23 <= 1e-6 then
        return v24;
    end;

    local v25, v26 = basis(v24);
    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local v27 = 1 - math_random_ret * (1 - math.cos(p23));
    local math_max_ret = math.max(0, 1 - v27 * v27);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v28 = math_random_ret2 * 3.141592653589793 * 2;
    local v29 = math.cos(v28) * math_sqrt_ret;
    local v30 = math.sin(v28) * math_sqrt_ret;
    local v31 = v24 * v27 + v25 * v29 + v26 * v30;
    local Magnitude2 = v31.Magnitude;

    return Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v31 / Magnitude2;
end;

local function createSegment(p32: userdata, p33: number, p34: number, p35) -- Line: 74
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = 288;
    Part.Color = p35;
    Part.Size = Vector3.new(p33, p33, p34);
    Part.Parent = p32;

    return Part;
end;

local u36 = {};
local u37 = {};
local u38 = nil;

local function StartMasterLoop() -- Line: 92
    -- upvalues: u38 (ref), RunService (copy), u36 (copy), u37 (copy)
    if u38 then
        return;
    end;

    u38 = RunService.PreRender:Connect(function(p39) -- Line: 94
        -- upvalues: u36 (ref), u37 (ref), u38 (ref)
        for i = #u36, 1, -1 do
            local v40 = u36[i];
            local controller = v40.controller;
            v40.passed = v40.passed + p39;

            if v40.passed >= v40.interval then
                v40.passed = 0;
                controller:_spawnOnce();
            end;

            v40.timeLeft = v40.timeLeft - p39;
            local v41;

            if v40.timeLeft <= 0 or (not controller.Enabled or controller.Destroyed) then
                table.remove(u36, i);
                controller:Disable();
                v41 = i;
            else
                v41 = i;
            end;
        end;

        for i = #u37, 1, -1 do
            local v42 = u37[i];
            local start = v42.start;
            local model = v42.model;
            local parts = v42.parts;
            local life = v42.life;
            local disappear = v42.disappear;
            local pulseSpeed = v42.pulseSpeed;
            local Type = v42.Type;
            local startP = v42.startP;
            local v43 = os.clock() - start;

            if not model.Parent then
                table.remove(u37, i);

                return;
            end;

            local v44 = life - disappear >= v43 and 0 or math.clamp((v43 - (life - disappear)) / disappear, 0, 1);
            local v45 = v42.buildJitteredPoints(v43);
            local v46 = i;
            local v47 = 0;

            for i2 = 1, #v45 - 1 do
                v47 = v47 + (v45[i2 + 1] - v45[i2]).Magnitude;
                local _ = i2;
            end;

            local v48 = 1 - v44;
            local v49, v50 = v42.trimPolyline(v45, v47 * v48);

            if Type == 2 then
                if startP.Parent then
                    parts[1].Position = startP.Position;
                    v42.bp();
                end;
            elseif Type == 3 and startP.Parent then
                parts[1].Position = startP.WorldPosition;
                v42.bp();
            end;

            for i2 = 1, v42.segCount do
                local v51 = parts[i2];
                local part = v51.part;
                local v52;

                if i2 <= v50 - 1 then
                    local v53 = v49[i2];
                    local v54 = v49[i2 + 1];
                    local v55 = v54 - v53;
                    local Magnitude = v55.Magnitude;

                    if Magnitude >= 0.01 then
                        local math_sin_ret = math.sin(v43 * pulseSpeed + v51.phase);
                        local math_sin_ret2 = math.sin(v43 * (pulseSpeed * 1.9) + v51.phase * 2.1);
                        local v56 = 1 + math.abs(math_sin_ret) * v42.pulseStrength + math.abs(math_sin_ret2) * v42.sizePulse;
                        local v57 = v51.baseThick * v56 * math.max(0, v48);
                        local math_max_ret = math.max(0.03, v57);
                        part.Size = Vector3.new(math_max_ret, math_max_ret, Magnitude);
                        part.CFrame = CFrame.lookAlong((v53 + v54) * 0.5, v55 / Magnitude);
                        v52 = i2;
                    else
                        part.Size = Vector3.new(0.001, 0.001, 0.001);
                        part.CFrame = CFrame.new(v49[1]);
                        v52 = i2;
                    end;
                else
                    part.Size = Vector3.new(0.001, 0.001, 0.001);
                    part.CFrame = CFrame.new(v49[1]);
                    v52 = i2;
                end;
            end;

            if life <= v43 then
                table.remove(u37, v46);

                for _, v in parts do
                    v.part:Destroy();
                end;
            end;
        end;

        if #u36 == 0 and (#u37 == 0 and u38 ~= nil) then
            u38:Disconnect();
            u38 = nil;
        end;
    end);
end;

local u58 = {};
u58.__index = u58;

function u58.new(p59: vector, p60: string?, p61: vector?, p62: any) -- Line: 210
    -- upvalues: u58 (copy)
    local v63 = {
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
        StartPosition = p59,
        DirectionMode = p60 or "Down",
        Direction = p61 or Vector3.new(0, -1, 0),
        SpreadAngle = {
            Min = 0,
            Max = 18
        },
        Color = Color3.fromRGB(96, 160, 255),
        Life = {
            Min = 0.25,
            Max = 0.35
        },
        RayParams = p62
    };

    return setmetatable(v63, u58);
end;

function u58._BaseDirection(p64) -- Line: 241
    -- upvalues: basis (copy)
    local Direction = p64.Direction;
    local Magnitude = Direction.Magnitude;
    local v65 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or Direction / Magnitude;
    local v66, v67 = basis(v65);

    if p64.DirectionMode == "Up" then
        return v67;
    end;

    if p64.DirectionMode == "Down" then
        return -v67;
    end;

    if p64.DirectionMode == "Left" then
        return -v66;
    end;

    if p64.DirectionMode == "Right" then
        return v66;
    end;

    if p64.DirectionMode == "Backward" then
        return -v65;
    end;

    if p64.DirectionMode ~= "Random" then
        return v65;
    end;

    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local v68 = 6.283185307179586 * math_random_ret;
    local v69 = 2 * math_random_ret2 - 1;
    local math_max_ret = math.max(0, 1 - v69 * v69);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v70 = math_sqrt_ret * math.cos(v68);
    local v71 = math_sqrt_ret * math.sin(v68);

    return Vector3.new(v70, v69, v71);
end;

function u58._FindEnd(p72: table, p73: vector) -- Line: 262
    -- upvalues: randomDirInCone (copy)
    local RayParams = p72.RayParams;
    local v74 = p72:_BaseDirection();
    local Magnitude = v74.Magnitude;
    local v75 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or v74 / Magnitude;
    local v76 = p72.SpreadAngle.Min or 0;
    local v77 = p72.SpreadAngle.Max or 0;

    if v77 < v76 then
        local v78 = v77;
        v77 = v76;
        v76 = v78;
    end;

    local v79 = v77 > 180 and 180 or v77;
    local math_rad_ret = math.rad(v76 < 0 and 0 or v76);
    local math_rad_ret2 = math.rad(v79);
    local v80 = p72.StrictDirection == true and workspace:Raycast(p73, v75 * p72.MaxDistance, RayParams);

    if v80 then
        return v80.Position + v80.Normal * p72.SurfaceOffset;
    end;

    if v79 <= 0 or (p72.SearchSamples or 0) <= 1 then
        local v81 = workspace:Raycast(p73, v75 * p72.MaxDistance, RayParams);

        if v81 then
            return v81.Position + v81.Normal * p72.SurfaceOffset;
        end;

        return p73 + v75 * p72.MaxDistance;
    end;

    local v82 = (1 / 0);
    local v83 = nil;

    for i = 1, p72.SearchSamples do
        local v84 = randomDirInCone(v75, math_rad_ret + math.random() * (math_rad_ret2 - math_rad_ret));
        local v85 = workspace:Raycast(p73, v84 * p72.MaxDistance, RayParams);
        local v86;

        if v85 then
            local Magnitude2 = (v85.Position - p73).Magnitude;

            if Magnitude2 < v82 then
                v83 = v85;
                v86 = i;
                v82 = Magnitude2;
            else
                v86 = i;
            end;
        else
            v86 = i;
        end;
    end;

    if v83 then
        return v83.Position + v83.Normal * p72.SurfaceOffset;
    end;

    return p73 + randomDirInCone(v75, 3.141592653589793) * p72.MaxDistance;
end;

function u58.Generate(p87, p88) -- Line: 314
    -- upvalues: basis (copy), u37 (copy), u38 (ref), RunService (copy), u36 (copy)
    local Model = p88.Model;

    if not (Model and Model.Parent) then
        return;
    end;

    local StartPosition = p87.StartPosition;
    local u89 = typeof(StartPosition) == "Vector3" and 1 or (typeof(StartPosition) == "Instance" and (StartPosition.Parent and StartPosition:IsA("BasePart")) and 2 or (typeof(StartPosition) == "Instance" and (StartPosition.Parent and StartPosition:IsA("Attachment")) and 3 or nil));

    if u89 then
        local u90 = u89 == 1 and StartPosition or u89 == 2 and StartPosition.Position;

        if not u90 then
            if u89 == 3 then
                u90 = StartPosition.WorldPosition;
            else
                u90 = false;
            end;
        end;

        local v91 = p87:_FindEnd(u90) - u90;
        local Magnitude = v91.Magnitude;
        local Magnitude2 = v91.Magnitude;
        local u92 = Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v91 / Magnitude2;
        local u93, u94 = basis(u92);
        local math_floor_ret = math.floor(p87.Segments);
        local math_max_ret = math.max(2, math_floor_ret);
        local Wobble = p87.Wobble;
        local JitterRate = p87.JitterRate;
        local PulseSpeed = p87.PulseSpeed;
        local PulseStrength = p87.PulseStrength;
        local SizePulse = p87.SizePulse;
        local Life = p87.Life;
        local v95 = Life.Min or 0;
        local v96 = Life.Max or 0;

        if v96 < v95 then
            local v97 = v96;
            v96 = v95;
            v95 = v97;
        end;

        local v98 = math.random(v95 * 100, v96 * 100) / 100;
        local DisappearTime = p87.DisappearTime;
        local math_max_ret2 = math.max(0.01, v98);
        local math_clamp_ret = math.clamp(DisappearTime, 0, math_max_ret2);
        local math_clamp_ret2 = math.clamp(p87.ArcDetail or 2, 1, 4);
        local math_clamp_ret3 = math.clamp(p87.StartBendPower or 0.7, 0.35, 1);
        local math_clamp_ret4 = math.clamp(p87.StartTightness or 2, 1, 4);
        local u99 = p87.ArcStrength * (p87.ArcRandomness or 1) * (0.75 + math.random() * 0.7);
        local v100 = math.random() * 3.141592653589793 * 2;
        local v101 = u93 * math.cos(v100) + u94 * math.sin(v100);
        local Magnitude3 = v101.Magnitude;
        local u102 = Magnitude3 < 1e-6 and Vector3.new(0, -1, 0) or v101 / Magnitude3;
        local v103 = u93 * math.cos(v100 + 1.5707963267948966) + u94 * math.sin(v100 + 1.5707963267948966);
        local Magnitude4 = v103.Magnitude;
        local u104 = Magnitude4 < 1e-6 and Vector3.new(0, -1, 0) or v103 / Magnitude4;
        local u105 = math.random() * 3.141592653589793 * 2;
        local u106 = math.random() * 3.141592653589793 * 2;
        local table_create_ret = table.create(math_max_ret + 1);

        local function buildFirstBasePoint() -- Line: 386
            -- upvalues: u89 (copy), StartPosition (copy), u90 (ref), table_create_ret (copy)
            if u89 == 2 then
                if StartPosition.Parent then
                    u90 = StartPosition.Position;
                end;
            elseif u89 == 3 and StartPosition.Parent then
                u90 = StartPosition.WorldPosition;
            end;

            table_create_ret[1] = u90;
        end;

        (function() -- Line: 363, Name: buildBasePoints
            -- upvalues: math_max_ret (copy), math_clamp_ret4 (copy), u90 (ref), u92 (copy), Magnitude (copy), math_clamp_ret3 (copy), math_clamp_ret2 (copy), u105 (copy), u106 (copy), u102 (copy), u99 (copy), u104 (copy), table_create_ret (copy)
            for i = 0, math_max_ret do
                local v107 = (i / math_max_ret) ^ math_clamp_ret4;
                local v108 = math.sin(3.141592653589793 * v107) ^ math_clamp_ret3;
                local math_sin_ret = math.sin(3.141592653589793 * v107 * math_clamp_ret2 + u105);
                local math_sin_ret2 = math.sin(3.141592653589793 * v107 * (math_clamp_ret2 + 1) + u106);
                table_create_ret[i + 1] = u90 + u92 * (Magnitude * v107) + u102 * (v108 * u99 * 0.95) + u104 * (v108 * u99 * 0.55) + u102 * (v108 * math_sin_ret * (u99 * 0.18)) + u104 * (v108 * math_sin_ret2 * (u99 * 0.14));
                local _ = i;
            end;
        end)();
        local table_create_ret2 = table.create(math_max_ret);

        for i = 1, math_max_ret do
            local math_max_ret3 = math.max(0.03, p87.Thickness - p87.Thickness / math_max_ret * (i - 1));
            local Color = p87.Color;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = 288;
            Part.Color = Color;
            Part.Size = Vector3.new(math_max_ret3, math_max_ret3, 0.2);
            Part.Parent = Model;
            table_create_ret2[i] = {
                part = Part,
                baseThick = math_max_ret3,
                phase = i * 0.6
            };
            local _ = i;
        end;

        local v130 = {
            start = os.clock(),
            segCount = math_max_ret,
            parts = table_create_ret2,

            buildJitteredPoints = function(p109: number) -- Line: 408, Name: buildJitteredPoints
                -- upvalues: JitterRate (copy), table_create_ret (copy), math_max_ret (copy), Wobble (copy), u93 (copy), u94 (copy)
                local math_floor_ret2 = math.floor(p109 * JitterRate);
                local table_create_ret3 = table.create(#table_create_ret);
                table_create_ret3[1] = table_create_ret[1];
                table_create_ret3[#table_create_ret] = table_create_ret[#table_create_ret];

                for i = 2, #table_create_ret - 1 do
                    local v110 = 1 - math.abs((i - 1) / math_max_ret * 2 - 1);
                    local v111 = Wobble * (v110 * v110 * 0.9 + 0.1);
                    local v112 = i * 41 + math_floor_ret2 * 137;
                    local v113 = i * 19 + math_floor_ret2 * 311;
                    local v114 = math.sin(v112 + 1.1) * 43758.5453123;
                    local v115 = ((v114 - math.floor(v114)) * 2 - 1) * v111;
                    local v116 = math.sin(v112 + 2.2) * 43758.5453123;
                    local v117 = ((v116 - math.floor(v116)) * 2 - 1) * v111;
                    local v118 = math.sin(v113 + 5.1) * 43758.5453123;
                    local v119 = ((v118 - math.floor(v118)) * 2 - 1) * (v111 * 0.55);
                    local v120 = math.sin(v113 + 7.2) * 43758.5453123;
                    local v121 = ((v120 - math.floor(v120)) * 2 - 1) * (v111 * 0.55);
                    table_create_ret3[i] = table_create_ret[i] + u93 * (v115 + v119) + u94 * (v117 + v121);
                    local _ = i;
                end;

                return table_create_ret3;
            end,

            trimPolyline = function(p122: table, p123: number) -- Line: 435, Name: trimPolyline
                local table_create_ret3 = table.create(#p122);
                table_create_ret3[1] = p122[1];
                local v124 = 1;

                for i = 1, #p122 - 1 do
                    if p123 <= 0 then
                        break;
                    end;

                    local v125 = p122[i];
                    local v126 = p122[i + 1];
                    local v127 = v126 - v125;
                    local Magnitude5 = v127.Magnitude;
                    local v128;

                    if Magnitude5 > 1e-6 then
                        if Magnitude5 > p123 then
                            local v129 = v124 + 1;
                            table_create_ret3[v129] = v125 + v127 / Magnitude5 * p123;

                            return table_create_ret3, v129;
                        end;

                        v124 = v124 + 1;
                        table_create_ret3[v124] = v126;
                        p123 = p123 - Magnitude5;
                        v128 = i;
                    else
                        v128 = i;
                    end;
                end;

                return table_create_ret3, v124;
            end,

            basePoints = table_create_ret,
            life = v98,
            disappear = math_clamp_ret,
            model = Model,
            sizePulse = SizePulse,
            pulseSpeed = PulseSpeed,
            pulseStrength = PulseStrength,
            Type = u89
        };

        if u89 == 2 or u89 == 3 then
            v130.startP = p87.StartPosition;
            v130.bp = buildFirstBasePoint;
        end;

        table.insert(u37, v130);

        if not u38 then
            u38 = RunService.PreRender:Connect(function(p131) -- Line: 94
                -- upvalues: u36 (ref), u37 (ref), u38 (ref)
                for i = #u36, 1, -1 do
                    local v132 = u36[i];
                    local controller = v132.controller;
                    v132.passed = v132.passed + p131;

                    if v132.passed >= v132.interval then
                        v132.passed = 0;
                        controller:_spawnOnce();
                    end;

                    v132.timeLeft = v132.timeLeft - p131;
                    local v133;

                    if v132.timeLeft <= 0 or (not controller.Enabled or controller.Destroyed) then
                        table.remove(u36, i);
                        controller:Disable();
                        v133 = i;
                    else
                        v133 = i;
                    end;
                end;

                for i = #u37, 1, -1 do
                    local v134 = u37[i];
                    local start = v134.start;
                    local model = v134.model;
                    local parts = v134.parts;
                    local life = v134.life;
                    local disappear = v134.disappear;
                    local pulseSpeed = v134.pulseSpeed;
                    local Type = v134.Type;
                    local startP = v134.startP;
                    local v135 = os.clock() - start;

                    if not model.Parent then
                        table.remove(u37, i);

                        return;
                    end;

                    local v136 = life - disappear >= v135 and 0 or math.clamp((v135 - (life - disappear)) / disappear, 0, 1);
                    local v137 = v134.buildJitteredPoints(v135);
                    local v138 = i;
                    local v139 = 0;

                    for i2 = 1, #v137 - 1 do
                        v139 = v139 + (v137[i2 + 1] - v137[i2]).Magnitude;
                        local _ = i2;
                    end;

                    local v140 = 1 - v136;
                    local v141, v142 = v134.trimPolyline(v137, v139 * v140);

                    if Type == 2 then
                        if startP.Parent then
                            parts[1].Position = startP.Position;
                            v134.bp();
                        end;
                    elseif Type == 3 and startP.Parent then
                        parts[1].Position = startP.WorldPosition;
                        v134.bp();
                    end;

                    for i2 = 1, v134.segCount do
                        local v143 = parts[i2];
                        local part = v143.part;
                        local v144;

                        if i2 <= v142 - 1 then
                            local v145 = v141[i2];
                            local v146 = v141[i2 + 1];
                            local v147 = v146 - v145;
                            local Magnitude5 = v147.Magnitude;

                            if Magnitude5 >= 0.01 then
                                local math_sin_ret = math.sin(v135 * pulseSpeed + v143.phase);
                                local math_sin_ret2 = math.sin(v135 * (pulseSpeed * 1.9) + v143.phase * 2.1);
                                local v148 = 1 + math.abs(math_sin_ret) * v134.pulseStrength + math.abs(math_sin_ret2) * v134.sizePulse;
                                local v149 = v143.baseThick * v148 * math.max(0, v140);
                                local math_max_ret3 = math.max(0.03, v149);
                                part.Size = Vector3.new(math_max_ret3, math_max_ret3, Magnitude5);
                                part.CFrame = CFrame.lookAlong((v145 + v146) * 0.5, v147 / Magnitude5);
                                v144 = i2;
                            else
                                part.Size = Vector3.new(0.001, 0.001, 0.001);
                                part.CFrame = CFrame.new(v141[1]);
                                v144 = i2;
                            end;
                        else
                            part.Size = Vector3.new(0.001, 0.001, 0.001);
                            part.CFrame = CFrame.new(v141[1]);
                            v144 = i2;
                        end;
                    end;

                    if life <= v135 then
                        table.remove(u37, v138);

                        for _, v in parts do
                            v.part:Destroy();
                        end;
                    end;
                end;

                if #u36 == 0 and (#u37 == 0 and u38 ~= nil) then
                    u38:Disconnect();
                    u38 = nil;
                end;
            end);
        end;

        return Model;
    end;
end;

local u150 = {};
u150.__index = u150;

function u150.new(p151: userdata?, p152: vector, p153: vector, p154: number?, p155: number?) -- Line: 496
    -- upvalues: u150 (copy), Thrown (copy)
    local v156 = setmetatable({}, u150);
    v156.Config = p151 or {};
    v156.Position = p152;
    v156.Direction = p153;
    v156.A = p154;
    v156.B = p155;
    v156.Enabled = false;
    local Model = Instance.new("Model");
    v156.Model = Model;
    Model.Parent = Thrown;

    return v156;
end;

function u150._applyConfig(p157, p158) -- Line: 510
    for i, v in pairs(p157.Config) do
        p158[i] = v;
    end;
end;

function u150._spawnOnce(p159) -- Line: 516
    -- upvalues: u58 (copy)
    local v160 = u58.new(p159.Position, p159.Config.DirectionMode or "Forward", p159.Direction, p159.Config.RayParams);
    p159:_applyConfig(v160);
    v160.StartPosition = p159.Position;
    v160.Direction = p159.Direction;
    v160:Generate(p159);
end;

function u150.Emit(p161) -- Line: 524
    local v162 = tonumber(p161.A) or 1;

    for i = 1, v162 < 1 and 1 or v162 do
        p161:_spawnOnce();
        local _ = i;
    end;
end;

function u150.Enable(p163) -- Line: 532
    -- upvalues: u36 (copy), u38 (ref), RunService (copy), u37 (copy)
    local v164 = tonumber(p163.A) or 10;
    local v165 = tonumber(p163.B) or 1;
    p163.Enabled = true;
    local v166 = 1 / (v164 <= 0 and 10 or v164);
    local v167 = {
        controller = p163,
        timeLeft = v165 <= 0 and 1 or v165,
        passed = v166 + 1,
        last = os.clock(),
        interval = v166
    };
    table.insert(u36, v167);

    if u38 then
        return;
    end;

    u38 = RunService.PreRender:Connect(function(p168) -- Line: 94
        -- upvalues: u36 (ref), u37 (ref), u38 (ref)
        for i = #u36, 1, -1 do
            local v169 = u36[i];
            local controller = v169.controller;
            v169.passed = v169.passed + p168;

            if v169.passed >= v169.interval then
                v169.passed = 0;
                controller:_spawnOnce();
            end;

            v169.timeLeft = v169.timeLeft - p168;
            local v170;

            if v169.timeLeft <= 0 or (not controller.Enabled or controller.Destroyed) then
                table.remove(u36, i);
                controller:Disable();
                v170 = i;
            else
                v170 = i;
            end;
        end;

        for i = #u37, 1, -1 do
            local v171 = u37[i];
            local start = v171.start;
            local model = v171.model;
            local parts = v171.parts;
            local life = v171.life;
            local disappear = v171.disappear;
            local pulseSpeed = v171.pulseSpeed;
            local Type = v171.Type;
            local startP = v171.startP;
            local v172 = os.clock() - start;

            if not model.Parent then
                table.remove(u37, i);

                return;
            end;

            local v173 = life - disappear >= v172 and 0 or math.clamp((v172 - (life - disappear)) / disappear, 0, 1);
            local v174 = v171.buildJitteredPoints(v172);
            local v175 = i;
            local v176 = 0;

            for i2 = 1, #v174 - 1 do
                v176 = v176 + (v174[i2 + 1] - v174[i2]).Magnitude;
                local _ = i2;
            end;

            local v177 = 1 - v173;
            local v178, v179 = v171.trimPolyline(v174, v176 * v177);

            if Type == 2 then
                if startP.Parent then
                    parts[1].Position = startP.Position;
                    v171.bp();
                end;
            elseif Type == 3 and startP.Parent then
                parts[1].Position = startP.WorldPosition;
                v171.bp();
            end;

            for i2 = 1, v171.segCount do
                local v180 = parts[i2];
                local part = v180.part;
                local v181;

                if i2 <= v179 - 1 then
                    local v182 = v178[i2];
                    local v183 = v178[i2 + 1];
                    local v184 = v183 - v182;
                    local Magnitude = v184.Magnitude;

                    if Magnitude >= 0.01 then
                        local math_sin_ret = math.sin(v172 * pulseSpeed + v180.phase);
                        local math_sin_ret2 = math.sin(v172 * (pulseSpeed * 1.9) + v180.phase * 2.1);
                        local v185 = 1 + math.abs(math_sin_ret) * v171.pulseStrength + math.abs(math_sin_ret2) * v171.sizePulse;
                        local v186 = v180.baseThick * v185 * math.max(0, v177);
                        local math_max_ret = math.max(0.03, v186);
                        part.Size = Vector3.new(math_max_ret, math_max_ret, Magnitude);
                        part.CFrame = CFrame.lookAlong((v182 + v183) * 0.5, v184 / Magnitude);
                        v181 = i2;
                    else
                        part.Size = Vector3.new(0.001, 0.001, 0.001);
                        part.CFrame = CFrame.new(v178[1]);
                        v181 = i2;
                    end;
                else
                    part.Size = Vector3.new(0.001, 0.001, 0.001);
                    part.CFrame = CFrame.new(v178[1]);
                    v181 = i2;
                end;
            end;

            if life <= v172 then
                table.remove(u37, v175);

                for _, v in parts do
                    v.part:Destroy();
                end;
            end;
        end;

        if #u36 == 0 and (#u37 == 0 and u38 ~= nil) then
            u38:Disconnect();
            u38 = nil;
        end;
    end);
end;

function u150.Disable(p187) -- Line: 556
    p187.Enabled = false;
end;

function u150.Destroy(p188) -- Line: 560
    if p188.Destroyed then
        return;
    end;

    p188.Destroyed = true;

    if p188.Model and p188.Model.Parent then
        p188.Model:Destroy();
    end;

    p188.Model = nil;
    p188:Disable();
end;

local v189 = {};
v189.__index = v189;
setmetatable(v189, {
    __call = function(p190: any, p191: userdata?, p192: vector, p193: vector, p194: number?, p195: number?) -- Line: 574, Name: __call
        -- upvalues: u150 (copy)
        return u150.new(p191, p192, p193, p194, p195);
    end
});

return v189;