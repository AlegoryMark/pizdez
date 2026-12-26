-- ModuleScript: Emit
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/Lightning/Emit

-- Decompiled with Potassium's decompiler.

local Shared = require(script.Parent.Parent.Parent:WaitForChild("Shared"));
local TimeUtils = Shared.TimeUtils;
local MoveBatch = Shared.MoveBatch;
local Thrown = workspace:WaitForChild("Thrown");
local Parts = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Parts;
local Random = Shared.MathUtils.Random;
local v1 = {};
local u2 = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers").PartCache).new(100);

local function SafeUnit(p3: vector) -- Line: 72
    local Magnitude = p3.Magnitude;

    return Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p3 / Magnitude;
end;

local function Basis(p4: vector) -- Line: 78
    local Magnitude = p4.Magnitude;
    local v5 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p4 / Magnitude;
    local v6 = Vector3.new(0, 1, 0);
    local v7 = v5:Dot(v6);
    local v8 = v5:Cross(math.abs(v7) > 0.95 and Vector3.new(1, 0, 0) or v6);
    local Magnitude2 = v8.Magnitude;
    local v9 = Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v8 / Magnitude2;
    local v10 = v9:Cross(v5);
    local Magnitude3 = v10.Magnitude;

    if Magnitude3 < 1e-6 then
        return v9, Vector3.new(0, -1, 0);
    end;

    return v9, v10 / Magnitude3;
end;

local function HashSigned(p11: number) -- Line: 86
    return math.sin(p11) * 43758.5453123 % 1 * 2 - 1;
end;

local function RandomUnitDir() -- Line: 90
    -- upvalues: Random (copy)
    local v12 = Random:NextNumber();
    local v13 = Random:NextNumber();
    local v14 = 6.283185307179586 * v12;
    local v15 = 2 * v13 - 1;
    local math_max_ret = math.max(0, 1 - v15 * v15);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v16 = math_sqrt_ret * math.cos(v14);
    local v17 = math_sqrt_ret * math.sin(v14);

    return Vector3.new(v16, v15, v17);
end;

local function RandomDirInCone(p18: vector, p19: number) -- Line: 99
    -- upvalues: Basis (copy), Random (copy)
    local Magnitude = p18.Magnitude;
    local v20 = Magnitude < 1e-6 and Vector3.new(0, -1, 0) or p18 / Magnitude;

    if p19 <= 1e-6 then
        return v20;
    end;

    local v21, v22 = Basis(v20);
    local v23 = Random:NextNumber();
    local v24 = Random:NextNumber();
    local v25 = 1 - v23 * (1 - math.cos(p19));
    local math_max_ret = math.max(0, 1 - v25 * v25);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v26 = v24 * 3.141592653589793 * 2;
    local v27 = v20 * v25 + v21 * math.cos(v26) * math_sqrt_ret + v22 * math.sin(v26) * math_sqrt_ret;
    local Magnitude2 = v27.Magnitude;

    return Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v27 / Magnitude2;
end;

local function ResolveDirection(p28: table) -- Line: 112
    -- upvalues: Random (copy)
    local Direction = p28.Direction;

    if Direction == nil then
        Direction = p28.DirectionMode;
    end;

    if typeof(Direction) == "Vector3" then
        local Magnitude = Direction.Magnitude;

        return Magnitude < 1e-6 and Vector3.new(0, -1, 0) or Direction / Magnitude;
    end;

    if type(Direction) == "string" then
        if Direction == "Up" then
            return Vector3.new(0, 1, 0);
        end;

        if Direction == "Down" then
            return Vector3.new(0, -1, 0);
        end;

        if Direction == "Forward" then
            return Vector3.new(0, 0, -1);
        end;

        if Direction == "Backward" then
            return Vector3.new(0, 0, 1);
        end;

        if Direction == "Left" then
            return Vector3.new(-1, 0, 0);
        end;

        if Direction == "Right" then
            return Vector3.new(1, 0, 0);
        end;

        if Direction == "Random" then
            local v29 = Random:NextNumber();
            local v30 = Random:NextNumber();
            local v31 = 6.283185307179586 * v29;
            local v32 = 2 * v30 - 1;
            local math_max_ret = math.max(0, 1 - v32 * v32);
            local math_sqrt_ret = math.sqrt(math_max_ret);
            local v33 = math_sqrt_ret * math.cos(v31);
            local v34 = math_sqrt_ret * math.sin(v31);

            return Vector3.new(v33, v32, v34);
        end;

        if Direction == "Custom" then
            if typeof(p28.Direction) ~= "Vector3" then
                return Vector3.new(0, -1, 0);
            end;

            local Direction2 = p28.Direction;
            local Magnitude = Direction2.Magnitude;

            return Magnitude < 1e-6 and Vector3.new(0, -1, 0) or Direction2 / Magnitude;
        end;
    end;

    return Vector3.new(0, -1, 0);
end;

local function ResolveTarget(p35) -- Line: 132
    if typeof(p35) == "Vector3" then
        return p35;
    end;

    if typeof(p35) == "Instance" then
        if p35:IsA("BasePart") and p35.Parent then
            return p35.Position;
        end;

        if p35:IsA("Attachment") and p35.Parent then
            return p35.WorldPosition;
        end;
    end;

    return nil;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterDescendantsInstances = { workspace:WaitForChild("Map") };
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;

local function FindEnd(p36: vector, p37: table) -- Line: 145
    -- upvalues: RaycastParams_new_ret (copy), ResolveDirection (copy), Random (copy), RandomDirInCone (copy)
    local Target = p37.Target;

    if typeof(Target) ~= "Vector3" then
        if typeof(Target) == "Instance" then
            if Target:IsA("BasePart") and Target.Parent then
                Target = Target.Position;
            elseif Target:IsA("Attachment") and Target.Parent then
                Target = Target.WorldPosition;
            else
                Target = nil;
            end;
        else
            Target = nil;
        end;
    end;

    if Target then
        return Target;
    end;

    local v38 = p37.RayParams or RaycastParams_new_ret;
    local v39 = ResolveDirection(p37);
    local v40 = p37.Distance or 160;

    if typeof(v40) == "table" then
        v40 = Random:NextNumber(v40.Min, v40.Max);
    end;

    local v41 = p37.SurfaceOffset or 0.05;
    local v42 = p37.Spread or p37.SpreadAngle;
    local v43 = v42 and (v42.Min or 0) or 0;
    local v44 = v42 and (v42.Max or 18) or 18;

    if v44 >= v43 then
        local v45 = v43;
        v43 = v44;
        v44 = v45;
    end;

    local math_max_ret = math.max(0, v44);
    local math_rad_ret = math.rad(math_max_ret);
    local math_min_ret = math.min(180, v43);
    local math_rad_ret2 = math.rad(math_min_ret);
    local v46 = p37.StrictDirection == true and workspace:Raycast(p36, v39 * v40, v38);

    if v46 then
        return v46.Position + v46.Normal * v41;
    end;

    local v47 = p37.SearchSamples or 30;

    if v43 <= 0 or v47 <= 1 then
        local v48 = workspace:Raycast(p36, v39 * v40, v38);

        if v48 then
            return v48.Position + v48.Normal * v41;
        end;

        return p36 + v39 * v40;
    end;

    local v49 = (1 / 0);
    local v50 = nil;

    for i = 1, v47 do
        local v51 = math_rad_ret + Random:NextNumber() * (math_rad_ret2 - math_rad_ret);
        local v52 = workspace:Raycast(p36, RandomDirInCone(v39, v51) * v40, v38);
        local v53;

        if v52 then
            local Magnitude = (v52.Position - p36).Magnitude;

            if Magnitude < v49 then
                v50 = v52;
                v53 = i;
                v49 = Magnitude;
            else
                v53 = i;
            end;
        else
            v53 = i;
        end;
    end;

    if v50 then
        return v50.Position + v50.Normal * v41;
    end;

    return p36 + RandomDirInCone(v39, math_rad_ret + Random:NextNumber() * (math_rad_ret2 - math_rad_ret)) * v40;
end;

local function ResolveSource(p54) -- Line: 194
    if typeof(p54) == "Vector3" then
        return 1, p54, nil;
    end;

    if typeof(p54) == "Instance" then
        if p54:IsA("BasePart") and p54.Parent then
            return 2, p54.Position, p54;
        end;

        if p54:IsA("Attachment") and p54.Parent then
            return 3, p54.WorldPosition, p54;
        end;

        if p54:IsA("Model") and p54.Parent then
            local PrimaryPart = p54.PrimaryPart;

            if PrimaryPart then
                return 2, PrimaryPart.Position, PrimaryPart;
            end;

            return 1, p54:GetPivot().Position, nil;
        end;
    end;

    return 0, Vector3.new(0, 0, 0), nil;
end;

local u55 = {};
local u56 = nil;

local function ReleaseBolt(p57: table) -- Line: 243
    -- upvalues: Parts (copy), u2 (copy)
    if p57.Dead then
        return;
    end;

    p57.Dead = true;
    local Group = p57.Group;
    local Model = Group.Model;

    for _, v in p57.SegParts do
        if v.Parent == Model and Model.Parent then
            v.Parent = Parts;
            u2:ReturnPart(v);
        else
            u2.Active[v] = nil;
        end;
    end;

    Group.Refs = Group.Refs - 1;

    if Group.Refs <= 0 and Model.Parent then
        Model:Destroy();
    end;
end;

local function Update(p58: number) -- Line: 262
    -- upvalues: u55 (copy), ReleaseBolt (copy), MoveBatch (copy)
    local os_clock_ret = os.clock();
    local v59 = 1;

    while v59 <= #u55 do
        local v60 = u55[v59];

        if v60.Dead then
            table.remove(u55, v59);
        else
            local v61 = os_clock_ret - v60.StartTime;
            local Life = v60.Life;

            if Life <= v61 then
                ReleaseBolt(v60);
                table.remove(u55, v59);
            else
                local SourceType = v60.SourceType;

                if SourceType == 2 then
                    local StartRef = v60.StartRef;

                    if StartRef and StartRef.Parent then
                        local Position = StartRef.Position;
                        v60.BPX[1] = Position.X;
                        v60.BPY[1] = Position.Y;
                        v60.BPZ[1] = Position.Z;
                    end;
                elseif SourceType == 3 then
                    local StartRef = v60.StartRef;

                    if StartRef and StartRef.Parent then
                        local WorldPosition = StartRef.WorldPosition;
                        v60.BPX[1] = WorldPosition.X;
                        v60.BPY[1] = WorldPosition.Y;
                        v60.BPZ[1] = WorldPosition.Z;
                    end;
                end;

                local FadeTime = v60.FadeTime;
                local v62 = Life - FadeTime;
                local v63 = 1 - (v62 >= v61 and 0 or math.clamp((v61 - v62) / FadeTime, 0, 1));
                local SegCount = v60.SegCount;
                local SegParts = v60.SegParts;
                local SegBaseThick = v60.SegBaseThick;
                local SegPhase = v60.SegPhase;

                if v63 <= 0 then
                    for i = 1, SegCount do
                        SegParts[i].Size = vector.create(0.001, SegParts[i].Size.Y, 0.001);
                        local _ = i;
                    end;

                    v59 = v59 + 1;
                else
                    local BPX = v60.BPX;
                    local BPY = v60.BPY;
                    local BPZ = v60.BPZ;
                    local PtsX = v60.PtsX;
                    local PtsY = v60.PtsY;
                    local PtsZ = v60.PtsZ;
                    local Chaos = v60.Chaos;
                    local v64 = v61 * v60.FlickerRate;
                    local math_floor_ret = math.floor(v64);
                    local v65 = math_floor_ret + 1;
                    local v66 = v64 - math_floor_ret;
                    local v67 = v66 * v66 * (3 - 2 * v66);
                    local v68 = 1 - v67;
                    local RightX = v60.RightX;
                    local RightY = v60.RightY;
                    local RightZ = v60.RightZ;
                    local UpX = v60.UpX;
                    local UpY = v60.UpY;
                    local UpZ = v60.UpZ;
                    local PointCount = v60.PointCount;
                    local v69 = 2 / SegCount;
                    PtsX[1] = BPX[1];
                    PtsY[1] = BPY[1];
                    PtsZ[1] = BPZ[1];
                    PtsX[PointCount] = BPX[PointCount];
                    PtsY[PointCount] = BPY[PointCount];
                    PtsZ[PointCount] = BPZ[PointCount];

                    for i = 2, PointCount - 1 do
                        local v70 = 1 - math.abs((i - 1) * v69 - 1);
                        local v71 = Chaos * (v70 * 0.9 * v70 + 0.1);
                        local v72 = v71 * 0.55;
                        local v73 = i * 41 + math_floor_ret * 137;
                        local v74 = i * 19 + math_floor_ret * 311;
                        local v75 = i * 41 + v65 * 137;
                        local v76 = i * 19 + v65 * 311;
                        local v77 = (math.sin(v73 + 1.1) * 43758.5453123 % 1 * 2 - 1) * v71 + (math.sin(v74 + 5.1) * 43758.5453123 % 1 * 2 - 1) * v72;
                        local v78 = (math.sin(v73 + 2.2) * 43758.5453123 % 1 * 2 - 1) * v71 + (math.sin(v74 + 7.2) * 43758.5453123 % 1 * 2 - 1) * v72;
                        local v79 = (math.sin(v75 + 1.1) * 43758.5453123 % 1 * 2 - 1) * v71 + (math.sin(v76 + 5.1) * 43758.5453123 % 1 * 2 - 1) * v72;
                        local v80 = (math.sin(v75 + 2.2) * 43758.5453123 % 1 * 2 - 1) * v71 + (math.sin(v76 + 7.2) * 43758.5453123 % 1 * 2 - 1) * v72;
                        local v81 = v77 * v68 + v79 * v67;
                        local v82 = v78 * v68 + v80 * v67;
                        PtsX[i] = BPX[i] + RightX * v81 + UpX * v82;
                        PtsY[i] = BPY[i] + RightY * v81 + UpY * v82;
                        PtsZ[i] = BPZ[i] + RightZ * v81 + UpZ * v82;
                        local _ = i;
                    end;

                    local v83 = v61 * v60.PulseSpeed;
                    local v84 = v83 * 1.9;
                    local PulseStrength = v60.PulseStrength;
                    local SizePulse = v60.SizePulse;

                    for i = 1, SegCount do
                        local v85 = PtsX[i];
                        local v86 = PtsY[i];
                        local v87 = PtsZ[i];
                        local v88 = PtsX[i + 1];
                        local v89 = PtsY[i + 1];
                        local v90 = PtsZ[i + 1];
                        local v91 = v88 - v85;
                        local v92 = v89 - v86;
                        local v93 = v90 - v87;
                        local v94 = v91 * v91 + v92 * v92 + v93 * v93;
                        local v95 = SegParts[i];
                        local v96;

                        if v94 >= 0.0001 then
                            local math_sqrt_ret = math.sqrt(v94);
                            local v97 = SegPhase[i];
                            local math_sin_ret = math.sin(v83 + v97);
                            local math_sin_ret2 = math.sin(v84 + v97 * 2.1);
                            local v98 = math.abs(math_sin_ret) * PulseStrength + 1 + math.abs(math_sin_ret2) * SizePulse;
                            local math_max_ret = math.max(0.001, SegBaseThick[i] * v98 * v63);
                            v95.Size = Vector3.new(math_max_ret, math_max_ret, math_sqrt_ret);
                            local v99 = 1 / math_sqrt_ret;
                            MoveBatch.Push(v95, CFrame.lookAlong(Vector3.new((v85 + v88) * 0.5, (v86 + v89) * 0.5, (v87 + v90) * 0.5), (Vector3.new(v91 * v99, v92 * v99, v93 * v99))));
                            v96 = i;
                        else
                            v95.Size = vector.create(0.001, v95.Size.Y, 0.001);
                            v96 = i;
                        end;
                    end;

                    v59 = v59 + 1;
                end;
            end;
        end;
    end;
end;

local function EnsureMaster() -- Line: 385
    -- upvalues: u56 (ref), TimeUtils (copy), Update (copy), u55 (copy)
    if u56 and u56:IsAlive() then
        return;
    end;

    u56 = TimeUtils.ScheduleHot(function(p100) -- Line: 387
        -- upvalues: Update (ref), u55 (ref), u56 (ref)
        local success, result = pcall(Update, p100);

        if not success then
            warn((`[Vermillion.Lightning] update error: {tostring(result)}`));
        end;

        if #u55 ~= 0 then
            return nil;
        end;

        u56 = nil;

        return false;
    end);
end;

local function ApplyHighlight(p101: userdata, p102: any) -- Line: 398
    if not p102 then
        return nil, 0, 0;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p101;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    local v103, v104;

    if typeof(p102) == "table" then
        local v105;

        if typeof(p102.FillColor) == "Color3" then
            v105 = p102.FillColor;
        else
            v105 = Color3.fromRGB(255, 255, 255);
        end;

        Highlight.FillColor = v105;
        local v106;

        if typeof(p102.OutlineColor) == "Color3" then
            v106 = p102.OutlineColor;
        else
            v106 = Color3.fromRGB(120, 180, 255);
        end;

        Highlight.OutlineColor = v106;
        v103 = typeof(p102.FillTransparency) ~= "number" and 0.4 or p102.FillTransparency;
        v104 = typeof(p102.OutlineTransparency) ~= "number" and 0 or p102.OutlineTransparency;

        if typeof(p102.DepthMode) == "EnumItem" then
            Highlight.DepthMode = p102.DepthMode;
        end;
    else
        Highlight.FillColor = Color3.fromRGB(255, 255, 255);
        Highlight.OutlineColor = Color3.fromRGB(120, 180, 255);
        v103 = 0.4;
        v104 = 0;
    end;

    Highlight.FillTransparency = v103;
    Highlight.OutlineTransparency = v104;
    Highlight.Parent = p101;

    return Highlight, v103, v104;
end;

local function NewGroup(p107: table) -- Line: 422
    -- upvalues: Thrown (copy), ApplyHighlight (copy)
    local Model = Instance.new("Model");
    Model.Parent = Thrown;

    return {
        Refs = 0,
        Model = Model,
        Highlight = ApplyHighlight(Model, p107.Highlight)
    };
end;

local u108 = nil;

local function SpawnBranch(p109: vector, p110: vector, p111: table, p112: table, p113: table) -- Line: 433
    -- upvalues: Random (copy), RandomDirInCone (copy), u108 (ref)
    local math_floor_ret = math.floor(p112.Count or 0);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret <= 0 then
        return;
    end;

    local math_max_ret2 = math.max(0.1, p112.Length or 0.4);
    local math_max_ret3 = math.max(0.2, p112.ThicknessScale or 0.6);
    local math_max_ret4 = math.max(0, p112.Spread or 35);
    local math_rad_ret = math.rad(math_max_ret4);
    local v114 = p111.Distance or 160;

    if typeof(v114) == "table" then
        v114 = Random:NextNumber(v114.Min, v114.Max);
    end;

    local v115 = v114 * math_max_ret2;
    local v116 = p111.Thickness or 0.25;

    for i = 1, math_max_ret do
        local v117 = RandomDirInCone(p110, math_rad_ret);
        local v118 = {
            Direction = v117,
            Target = p109 + v117 * (v115 * (0.7 + Random:NextNumber() * 0.6)),
            Color = p111.Color
        };
        local math_floor_ret2 = math.floor((p111.Segments or 22) * 0.55);
        v118.Segments = math.max(8, math_floor_ret2);
        v118.Thickness = v116 * math_max_ret3;
        v118.Arc = (p111.Arc or (p111.ArcStrength or 9)) * 0.7;
        v118.ArcDetail = p111.ArcDetail;
        v118.Chaos = (p111.Chaos or (p111.Wobble or 1.1)) * 0.9;
        v118.FlickerRate = p111.FlickerRate or p111.JitterRate;
        v118.Life = p111.Life;
        v118.FadeTime = p111.FadeTime or p111.DisappearTime;
        v118.PulseSpeed = p111.PulseSpeed;
        v118.PulseStrength = p111.PulseStrength;
        v118.SizePulse = p111.SizePulse;
        v118.Highlight = p111.Highlight;
        u108(p109, v118, p113);
        local _ = i;
    end;
end;

u108 = function(p119: any, p120: table, p121: table?) -- Line: 473
    -- upvalues: ResolveSource (copy), FindEnd (copy), Basis (copy), Random (copy), Thrown (copy), ApplyHighlight (copy), u2 (copy), u55 (copy), u56 (ref), TimeUtils (copy), Update (copy), SpawnBranch (copy)
    local v122, v123, v124 = ResolveSource(p119);

    if v122 == 0 then
        return;
    end;

    local v125 = FindEnd(v123, p120);
    local v126 = v125 - v123;
    local Magnitude = v126.Magnitude;

    if Magnitude >= 1e-6 then
        local Magnitude2 = v126.Magnitude;
        local v127 = Magnitude2 < 1e-6 and Vector3.new(0, -1, 0) or v126 / Magnitude2;
        local v128, v129 = Basis(v127);
        local math_floor_ret = math.floor(p120.Segments or 22);
        local math_max_ret = math.max(2, math_floor_ret);
        local v130 = math_max_ret + 1;
        local v131 = p120.Thickness or 0.25;
        local v132 = p120.Color or Color3.fromRGB(220, 235, 255);
        local math_clamp_ret = math.clamp(p120.ArcDetail or 2, 1, 4);
        local v133 = p120.Life or {
            Min = 0.15,
            Max = 0.22
        };
        local v134 = Random:NextNumber(v133.Min, v133.Max);
        local v135 = p120.FadeTime or (p120.DisappearTime or 0.12);
        local math_max_ret2 = math.max(0.01, v134);
        local math_clamp_ret2 = math.clamp(v135, 0, math_max_ret2);
        local v136 = (p120.Arc or (p120.ArcStrength or 9)) * (p120.ArcVariance or (p120.ArcRandomness or 1.15)) * (0.75 + Random:NextNumber() * 0.7);
        local v137 = Random:NextNumber() * 3.141592653589793 * 2;
        local v138 = v128 * math.cos(v137) + v129 * math.sin(v137);
        local Magnitude3 = v138.Magnitude;
        local v139 = Magnitude3 < 1e-6 and Vector3.new(0, -1, 0) or v138 / Magnitude3;
        local v140 = v128 * math.cos(v137 + 1.5707963267948966) + v129 * math.sin(v137 + 1.5707963267948966);
        local Magnitude4 = v140.Magnitude;
        local v141 = Magnitude4 < 1e-6 and Vector3.new(0, -1, 0) or v140 / Magnitude4;
        local v142 = Random:NextNumber() * 3.141592653589793 * 2;
        local v143 = Random:NextNumber() * 3.141592653589793 * 2;
        local table_create_ret = table.create(v130);
        local table_create_ret2 = table.create(v130);
        local table_create_ret3 = table.create(v130);

        for i = 0, math_max_ret do
            local v144 = (i / math_max_ret) ^ 2;
            local v145 = math.sin(3.141592653589793 * v144) ^ 0.7;
            local v146 = v123 + v127 * (Magnitude * v144) + v139 * (v145 * v136 * 0.95) + v141 * (v145 * v136 * 0.55) + v139 * (v145 * math.sin(3.141592653589793 * v144 * math_clamp_ret + v142) * (v136 * 0.18)) + v141 * (v145 * math.sin(3.141592653589793 * v144 * (math_clamp_ret + 1) + v143) * (v136 * 0.14));
            table_create_ret[i + 1] = v146.X;
            table_create_ret2[i + 1] = v146.Y;
            table_create_ret3[i + 1] = v146.Z;
            local _ = i;
        end;

        table_create_ret[1] = v123.X;
        table_create_ret2[1] = v123.Y;
        table_create_ret3[1] = v123.Z;
        table_create_ret[v130] = v125.X;
        table_create_ret2[v130] = v125.Y;
        table_create_ret3[v130] = v125.Z;

        if not p121 then
            local Model = Instance.new("Model");
            Model.Parent = Thrown;
            p121 = {
                Refs = 0,
                Model = Model,
                Highlight = ApplyHighlight(Model, p120.Highlight)
            };
        end;

        p121.Refs = p121.Refs + 1;
        local Model = p121.Model;
        local Highlight = p121.Highlight;
        local table_create_ret4 = table.create(math_max_ret);
        local table_create_ret5 = table.create(math_max_ret);
        local table_create_ret6 = table.create(math_max_ret);

        for i = 1, math_max_ret do
            local math_max_ret3 = math.max(0.03, v131 - v131 / math_max_ret * (i - 1));
            local Part = u2:GetPart();
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = 288;
            Part.Color = v132;
            Part.Transparency = 0;
            Part.Parent = Model;
            table_create_ret4[i] = Part;
            table_create_ret5[i] = math_max_ret3;
            table_create_ret6[i] = i * 0.6;
            local _ = i;
        end;

        local table_create_ret7 = table.create(v130);
        local table_create_ret8 = table.create(v130);
        local table_create_ret9 = table.create(v130);
        local v147 = {
            Dead = false,
            StartTime = os.clock(),
            Life = v134,
            FadeTime = math_clamp_ret2,
            SegCount = math_max_ret,
            PointCount = v130,
            SegParts = table_create_ret4,
            SegBaseThick = table_create_ret5,
            SegPhase = table_create_ret6,
            BPX = table_create_ret,
            BPY = table_create_ret2,
            BPZ = table_create_ret3,
            PtsX = table_create_ret7,
            PtsY = table_create_ret8,
            PtsZ = table_create_ret9,
            SourceType = v122,
            StartRef = v124,
            SizePulse = p120.SizePulse or 0.18,
            PulseSpeed = p120.PulseSpeed or 28,
            PulseStrength = p120.PulseStrength or 0.7,
            Chaos = p120.Chaos or (p120.Wobble or 1.1),
            FlickerRate = p120.FlickerRate or (p120.JitterRate or 55),
            RightX = v128.X,
            RightY = v128.Y,
            RightZ = v128.Z,
            UpX = v129.X,
            UpY = v129.Y,
            UpZ = v129.Z,
            Model = Model,
            Highlight = Highlight,
            Group = p121
        };
        table.insert(u55, v147);

        if not (u56 and u56:IsAlive()) then
            u56 = TimeUtils.ScheduleHot(function(p148) -- Line: 387
                -- upvalues: Update (ref), u55 (ref), u56 (ref)
                local success, result = pcall(Update, p148);

                if not success then
                    warn((`[Vermillion.Lightning] update error: {tostring(result)}`));
                end;

                if #u55 ~= 0 then
                    return nil;
                end;

                u56 = nil;

                return false;
            end);
        end;

        if p120.Branches and type(p120.Branches) == "table" then
            SpawnBranch(v123, v127, p120, p120.Branches, p121);
        end;

        return v147;
    end;
end;

local function MakeHandle(u149: table) -- Line: 589
    -- upvalues: ReleaseBolt (copy)
    local u150 = false;

    return {
        Destroy = function(p151) -- Line: 592, Name: Destroy
            -- upvalues: u150 (ref), u149 (copy), ReleaseBolt (ref)
            if u150 then
                return;
            end;

            u150 = true;

            for _, v in u149 do
                ReleaseBolt(v);
            end;

            table.clear(u149);
        end,

        IsAlive = function(p152) -- Line: 598, Name: IsAlive
            -- upvalues: u150 (ref)
            return not u150;
        end
    };
end;

v1.SpawnBolt = u108;

function v1.AcquireGroup(p153: table?) -- Line: 604
    -- upvalues: Thrown (copy), ApplyHighlight (copy)
    local Model = Instance.new("Model");
    Model.Parent = Thrown;
    local v154 = {
        Refs = 0,
        Model = Model,
        Highlight = ApplyHighlight(Model, (p153 or {}).Highlight)
    };
    v154.Refs = v154.Refs + 1;

    return v154;
end;

function v1.ReleaseGroup(p155) -- Line: 610
    if not p155 then
        return;
    end;

    p155.Refs = p155.Refs - 1;

    if p155.Refs <= 0 and p155.Model.Parent then
        p155.Model:Destroy();
    end;
end;

function v1.Emit(p156: any, p157: table?, p158: any) -- Line: 618
    -- upvalues: u108 (ref), MakeHandle (copy)
    local v159 = u108(p156, p157 or {}, p158);

    return MakeHandle(v159 and { v159 } or {});
end;

function v1.Burst(p160: any, p161: number?, p162: table?) -- Line: 625
    -- upvalues: Thrown (copy), ApplyHighlight (copy), u108 (ref), MakeHandle (copy)
    local v163 = p162 or {};
    local math_floor_ret = math.floor(p161 or 3);
    local math_max_ret = math.max(1, math_floor_ret);
    local Model = Instance.new("Model");
    Model.Parent = Thrown;
    local v164 = {
        Refs = 0,
        Model = Model,
        Highlight = ApplyHighlight(Model, v163.Highlight)
    };
    local v165 = {};

    for i = 1, math_max_ret do
        local v166 = u108(p160, v163, v164);
        local v167;

        if v166 then
            table.insert(v165, v166);
            v167 = i;
        else
            v167 = i;
        end;
    end;

    if v164.Refs <= 0 and v164.Model.Parent then
        v164.Model:Destroy();
    end;

    return MakeHandle(v165);
end;

return v1;