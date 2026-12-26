-- ModuleScript: BulletTime
-- Path: ReplicatedStorage/Resources/Zombie/SixFeetVFX/BulletTime

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    EventFrame = 233,
    Shots = { 233, 236, 241, 245, 249, 252, 255, 259, 263, 266, 269, 274, 278, 282, 285, 288, 292, 296, 298, 301, 306, 310, 314, 317 },
    PerShot = 2,
    QuietFrom = 316,
    QuietTo = 434,
    StreamFrom = 435,
    StreamUntil = 507,
    StreamEvery = 1,
    StreamPerShot = 3,
    StreamSpeed = 300,
    StreamAtVictim = true,
    StreamNearShare = 0.1,
    StreamNearDepth = NumberRange.new(0.3, 0.8),
    StreamNearScreen = 0.85,
    NearSparkCount = 0.5,
    NearSparkSize = 0.7,
    NearSparkWarm = 120,
    LightExtras = true,
    StreamScreen = 0.95,
    StreamDepth = NumberRange.new(0.75, 1.3),
    StreamPast = 40,
    StreamFov = 28,
    StreamRadius = 6,
    StreamScatter = 2.5,
    Fps = 60,
    Spread = 0,
    SpreadWidth = 4,
    SpreadTime = 0.15,
    AimAtCamera = true,
    SameDirection = true,
    PassWidth = 6,
    PassHeight = 3,
    PassSide = 0,
    DepthSpread = 1,
    DepthBias = 0.6,
    DepthNear = 13,
    DepthFar = 3,
    SlowShots = true,
    SlowFrom = 320,
    SlowUntil = 426,
    SlowEvery = 6,
    SlowPerShot = 1,
    CutFrame = 300,
    CameraGap = 10,
    PassOffset = 2.25,
    SpeedUpDelay = 0.8,
    SpeedUp = 16,
    SpeedSpread = NumberRange.new(0.8, 1.8),
    DashIntoVictim = true,
    ThroughVictim = true,
    ExitSpeed = 150,
    ExitDistance = NumberRange.new(2, 5),
    GlideSpeed = 8,
    GlideTime = 0.5,
    SlowSpeed = 4.2,
    ReleaseSpeed = 15,
    DriftShare = 0.5,
    FastSpeed = 75,
    FinalSpeed = 500,
    DashDelay = NumberRange.new(0, 0.05),
    NormalSpeed = 60,
    MinTimeScale = 0.04,
    SlowTrail = 0.05,
    FastTrail = 0.03,
    SlowHeat = true,
    LightShadows = false,
    GroundSpark = true,
    VictimHit = true,
    SparkPerFrame = 4,
    HitPerFrame = 10,
    SparkWarm = 260,
    HitWarm = 150,
    BodyWarm = 100,
    WarmBudget = 1,
    HeatStep = 0.01,
    TrailStep = 0.01,
    Reach = 400,
    Teleport = 6,
    MaxTime = 20
};

local function child(p2, p3, p4) -- Line: 91
    if p2 then
        for _, child in p2:GetChildren() do
            if child.Name == p3 and (p4 == nil or child:IsA(p4)) then
                return child;
            end;
        end;
    end;

    return nil;
end;

local function defaults() -- Line: 102
    -- upvalues: child (copy)
    local l_workspace = workspace;
    local v5;

    if l_workspace then
        v5 = nil;

        for _, child2 in l_workspace:GetChildren() do
            if child2.Name == "Skill ult 4 hitted" then
                v5 = child2;
                break;
            end;
        end;
    else
        v5 = nil;
    end;

    local v6;

    if v5 then
        v6 = nil;

        for _, child2 in v5:GetChildren() do
            if child2.Name == "DeagleArm" then
                v6 = child2;
                break;
            end;
        end;
    end;

    local v7;

    if v5 then
        v7 = nil;

        for _, child2 in v5:GetChildren() do
            if child2.Name == "Victim" then
                v7 = child2;
                break;
            end;
        end;
    end;

    local v8;

    if v5 then
        v8 = nil;

        for _, child2 in v5:GetChildren() do
            if child2.Name == "Cam" then
                v8 = child2;
                break;
            end;
        end;
    end;

    local v9 = {};

    for _, v in { { "Deagle", "Hammer" }, { "Deagle2", "Hammer2" } } do
        local v10 = v[1];
        local v11, v12;

        if v6 then
            v11 = v;
            v12 = nil;

            for _, child2 in v6:GetChildren() do
                if child2.Name == v10 then
                    v12 = child2;
                    break;
                end;
            end;
        else
            v11 = v;
        end;

        local v13 = child(child(v12, v11[2], "BasePart"), "e", "Attachment");

        if v13 then
            table.insert(v9, v13);
        end;
    end;

    local v14 = {
        Template = child(workspace, "Bullet", "BasePart"),
        Guide = child(v6, "BulletGuide", "BasePart"),
        Muzzles = v9,
        Target = child(v7, "Torso", "BasePart") or child(v7, "HumanoidRootPart", "BasePart"),
        CamPart = child(v8, "CamPart", "BasePart"),
        Spark = child(workspace, "Spark", "BasePart"),
        Hit = child(workspace, "Hit", "BasePart")
    };
    local v15 = {};
    local l_workspace2 = workspace;
    local v16;

    if l_workspace2 then
        v16 = nil;

        for _, child2 in l_workspace2:GetChildren() do
            if child2.Name == "VFX" then
                v16 = child2;
                break;
            end;
        end;
    end;

    local l_workspace3 = workspace;
    local v17;

    if l_workspace3 then
        v17 = nil;

        for _, child2 in l_workspace3:GetChildren() do
            if child2.Name == "animatevfx" then
                v17 = child2;
                break;
            end;
        end;
    end;

    v15[1], v15[2], v15[3], v15[4] = v6, v8, v16, v17;
    v14.Ignore = v15;

    return v14;
end;

local function schedule(p18) -- Line: 126
    local v19 = {};

    for _, v in p18.Shots do
        if v < p18.QuietFrom or p18.QuietTo < v then
            table.insert(v19, {
                Stream = false,
                Frame = v,
                Count = p18.PerShot
            });
        end;
    end;

    if p18.SlowShots and p18.SlowEvery > 0 then
        local SlowFrom = p18.SlowFrom;

        while SlowFrom <= p18.SlowUntil do
            table.insert(v19, {
                Stream = false,
                Frame = SlowFrom,
                Count = p18.SlowPerShot
            });
            SlowFrom = SlowFrom + p18.SlowEvery;
        end;
    end;

    local StreamFrom = p18.StreamFrom;

    while p18.StreamEvery > 0 and StreamFrom <= p18.StreamUntil do
        table.insert(v19, {
            Stream = true,
            Frame = StreamFrom,
            Count = p18.StreamPerShot
        });
        StreamFrom = StreamFrom + p18.StreamEvery;
    end;

    table.sort(v19, function(p20, p21) -- Line: 145
        return p20.Frame < p21.Frame;
    end);

    return v19;
end;

local function facing(p22, p23) -- Line: 151
    local v24 = math.abs(p23.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.lookAt(p22, p22 + p23, v24) * CFrame.Angles(0, 1.5707963267948966, 0);
end;

local function spread(p25, p26, p27) -- Line: 156
    local v28 = math.abs(p25.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), p25, v28);
    local v29 = math.cos(p26) + (1 - math.cos(p26)) * p27:NextNumber();
    local v30 = p27:NextNumber() * 2 * 3.141592653589793;
    local math_max_ret = math.max(1 - v29 * v29, 0);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v31 = math_sqrt_ret * math.cos(v30);
    local v32 = math_sqrt_ret * math.sin(v30);

    return CFrame_lookAt_ret:VectorToWorldSpace((Vector3.new(v31, v32, -v29)));
end;

local function reach(p33, p34, p35, p36) -- Line: 165
    local v37 = workspace:Raycast(p34, p35 * p33.Settings.Reach, p36 or p33.Params);

    if v37 then
        return v37.Distance, v37;
    end;

    return p33.Settings.Reach, nil;
end;

local function lens(p38) -- Line: 174
    local Target = p38.Target;

    if not (Target and Target.Parent) then
        return nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v39 = not (workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X > 1 and workspace_CurrentCamera.ViewportSize.Y > 1)) and 1.7777777777777777 or workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y;
    local v40 = {};
    local CamPart = p38.CamPart;

    if CamPart and CamPart.Parent then
        local v41;

        if workspace_CurrentCamera then
            v41 = (workspace_CurrentCamera.CFrame.Position - CamPart.Position).Magnitude < 0.5;
        else
            v41 = workspace_CurrentCamera;
        end;

        local v42 = {};
        local v43;

        if v41 then
            v43 = workspace_CurrentCamera.FieldOfView;
        else
            v43 = p38.Settings.StreamFov;
        end;

        v42[1], v42[2] = CamPart.CFrame, v43;
        table.insert(v40, v42);
    end;

    if workspace_CurrentCamera then
        table.insert(v40, { workspace_CurrentCamera.CFrame, workspace_CurrentCamera.FieldOfView });
    end;

    for _, v in v40 do
        local v44 = v[1];
        local v45 = math.rad(v[2]) / 2;
        local math_tan_ret = math.tan(v45);
        local v46 = math_tan_ret * v39;
        local v47 = v44:PointToObjectSpace(Target.Position);
        local v48 = -v47.Z;

        if v48 > 1 and (v48 < 80 and (math.abs(v47.X) < v48 * v46 and math.abs(v47.Y) < v48 * math_tan_ret)) then
            return v44, v48, v46, math_tan_ret;
        end;
    end;

    return nil;
end;

local function passPoint(p49, p50) -- Line: 207
    local v51 = Vector3.new(0, 0, 0);

    for _, v in p49.Muzzles do
        v51 = v51 + v.WorldPosition;
    end;

    local v52 = v51 / #p49.Muzzles - p49.Focus;
    local v53 = v52.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v52.Unit;
    local v54 = p50 - p49.Focus;
    local v55 = v54 - v53 * v54:Dot(v53);

    if v55.Magnitude < 0.001 then
        v55 = v53:Cross(math.abs(v53.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));
    end;

    return p49.Focus + v55.Unit * p49.Settings.PassOffset;
end;

local function lineOf(p56) -- Line: 223
    if not p56.Line then
        local v57 = Vector3.new(0, 0, 0);

        for _, v in p56.Muzzles do
            v57 = v57 + v.WorldPosition;
        end;

        local v58 = v57 / #p56.Muzzles;
        local v59;

        if p56.Target then
            v59 = p56.Target.Position - v58;
        else
            v59 = p56.Muzzles[1].WorldCFrame.LookVector;
        end;

        p56.Line = v59.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v59.Unit;
    end;

    return p56.Line;
end;

local function clearLens(p60, p61, p62) -- Line: 236
    if not p60.Focus then
        return p61;
    end;

    local v63 = p61 - p60.Focus;
    local v64 = v63 - p62 * v63:Dot(p62);
    local Magnitude = v64.Magnitude;
    local PassOffset = p60.Settings.PassOffset;

    if PassOffset <= Magnitude then
        return p61;
    end;

    if Magnitude < 0.001 then
        v64 = p62:Cross(math.abs(p62.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));
        Magnitude = 0;
    end;

    return p61 + v64.Unit * (PassOffset - Magnitude);
end;

local function passDistance(p65, p66, p67) -- Line: 254
    return (p65.Focus - p66):Dot(p67);
end;

local function passLine(p68) -- Line: 258
    -- upvalues: lineOf (copy)
    if not p68.PassLine then
        local v69 = Vector3.new(0, 0, 0);

        for _, v in p68.Muzzles do
            v69 = v69 + v.WorldPosition;
        end;

        local v70 = v69 / #p68.Muzzles;
        local RightVector = p68.CamPart.CFrame.RightVector;
        local Vector3_new_ret = Vector3.new(RightVector.X, 0, RightVector.Z);
        local Settings = p68.Settings;
        local v71 = p68.Focus + (Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit) * Settings.PassSide * (Settings.PassOffset + Settings.PassWidth) - v70;
        local v72;

        if v71.Magnitude > 0.001 then
            v72 = v71.Unit;
        else
            v72 = lineOf(p68);
        end;

        p68.PassLine = v72;
    end;

    return p68.PassLine;
end;

local function passLane(p73, p74, p75, p76) -- Line: 275
    -- upvalues: lineOf (copy)
    local Settings = p73.Settings;
    local SpreadWidth = Settings.SpreadWidth;

    if SpreadWidth <= 0 then
        return Vector3.new(0, 0, 0);
    end;

    local v77 = lineOf(p73);
    local v78 = CFrame.lookAt(Vector3.new(0, 0, 0), v77, math.abs(v77.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)):VectorToObjectSpace(p74);
    local v79 = Vector2.new(v78.X, v78.Y).Magnitude / SpreadWidth;
    local v80 = math.clamp(v79, 0, 1) ^ 2;
    local math_atan2_ret = math.atan2(v78.Y, v78.X);
    local RightVector = p73.CamPart.CFrame.RightVector;
    local v81 = RightVector - p75 * RightVector:Dot(p75);
    local v82;

    if v81.Magnitude > 0.001 then
        v82 = v81.Unit;
    else
        v82 = p75:Cross(Vector3.new(0, 1, 0)).Unit;
    end;

    local v83 = v82:Cross(p75);

    if v83.Y < 0 then
        v83 = -v83;
    end;

    local PassOffset = Settings.PassOffset;
    local v84 = math.cos(math_atan2_ret) * (PassOffset + v80 * math.max(Settings.PassWidth - PassOffset, 0));
    local v85 = math.sin(math_atan2_ret) * (PassOffset + v80 * math.max(Settings.PassHeight - PassOffset, 0));
    local v86 = v82 * v84 + v83 * v85;

    if p76 then
        local v87 = Vector3.new(0, 0, 0);

        for _, v in p73.Muzzles do
            v87 = v87 + v.WorldPosition;
        end;

        local v88 = p76 - v87 / #p73.Muzzles;
        v86 = v86 - (v88 - p75 * v88:Dot(p75));
    end;

    return v86;
end;

local function streamPoint(p89, p90) -- Line: 309
    -- upvalues: lens (copy)
    local Settings = p89.Settings;
    local Random2 = p89.Random;
    local v91, v92, v93, v94 = lens(p89);

    if v91 then
        local v95 = Settings.StreamDepth.Min + (Settings.StreamDepth.Max - Settings.StreamDepth.Min) * Random2:NextNumber();
        local v96 = Random2:NextNumber(-1, 1) * Settings.StreamScreen * v93;
        local v97 = Random2:NextNumber(-1, 1) * Settings.StreamScreen * v94;

        return v91:PointToWorldSpace(Vector3.new(v96, v97, -1) * v92 * v95);
    end;

    if not p89.Target then
        return nil;
    end;

    local v98 = p89.Target.Position - p90;

    if v98.Magnitude < 0.001 then
        return p89.Target.Position;
    end;

    local Unit = v98.Unit;
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, math.abs(Unit.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));
    local v99 = Random2:NextNumber() * 2 * 3.141592653589793;
    local StreamRadius = Settings.StreamRadius;
    local v100 = Random2:NextNumber();
    local v101 = StreamRadius * math.sqrt(v100);
    local Position = p89.Target.Position;
    local math_cos_ret = math.cos(v99);
    local math_sin_ret = math.sin(v99);

    return Position + CFrame_lookAt_ret:VectorToWorldSpace(Vector3.new(math_cos_ret, math_sin_ret, 0) * v101);
end;

local function nearPoint(p102) -- Line: 333
    -- upvalues: lens (copy)
    local v103, v104, v105, v106 = lens(p102);

    if not v103 then
        return nil;
    end;

    local Settings = p102.Settings;
    local Random2 = p102.Random;
    local v107 = workspace:Raycast(v103.Position, Vector3.new(0, -50, 0), p102.ThroughParams);
    local v108 = v103:VectorToWorldSpace((Vector3.new(0, -v106, -1)));
    local Vector3_new_ret = Vector3.new(v103.LookVector.X, 0, v103.LookVector.Z);

    if not (v107 and (v108.Y < 0 and Vector3_new_ret.Magnitude >= 0.001)) then
        return nil;
    end;

    local Unit = Vector3_new_ret.Unit;
    local Vector3_new_ret2 = Vector3.new(-Unit.Z, 0, Unit.X);
    local v109 = (v103.Position.Y - v107.Position.Y) / -v108.Y * Vector3.new(v108.X, 0, v108.Z).Magnitude;
    local math_max_ret = math.max(v104 * Settings.StreamNearDepth.Min, v109 * 1.1);

    if v104 * 0.95 <= math_max_ret then
        return nil;
    end;

    local math_max_ret2 = math.max(v104 * Settings.StreamNearDepth.Max, math_max_ret);
    local Vector3_new_ret3 = Vector3.new(v103.Position.X, v107.Position.Y, v103.Position.Z);

    for i = 1, 6 do
        local v110 = math_max_ret + (math_max_ret2 - math_max_ret) * Random2:NextNumber();
        local v111 = Vector3_new_ret3 + Unit * v110 + Vector3_new_ret2 * (Random2:NextNumber(-1, 1) * Settings.StreamNearScreen * v105 * v110);
        local v112 = workspace:Raycast(v111 + Vector3.new(0, 8, 0), Vector3.new(0, -24, 0), p102.ThroughParams);
        local v113;

        if v112 then
            local v114 = v103:PointToObjectSpace(v112.Position);
            local v115 = -v114.Z;

            if v115 > 1 and (math.abs(v114.X) < v115 * v105 and v114.Y > -v115 * v106) then
                return v112.Position;
            end;

            v113 = i;
        else
            v113 = i;
        end;
    end;

    return nil;
end;

local function modelOf(p116) -- Line: 372
    local v117 = p116:FindFirstAncestorWhichIsA("Model");

    if v117 and not v117:IsA("WorldRoot") then
        return v117;
    end;

    return nil;
end;

local function isGround(p118, p119) -- Line: 377
    if p119:IsA("Terrain") then
        return true;
    end;

    local Target = p118.Target;

    if Target then
        Target = p118.Target:FindFirstAncestorWhichIsA("Model");

        if not Target or Target:IsA("WorldRoot") then
            Target = nil;
        end;
    end;

    if Target and p119:IsDescendantOf(Target) then
        return false;
    end;

    local v120 = p119:FindFirstAncestorWhichIsA("Model");

    if not v120 or v120:IsA("WorldRoot") then
        v120 = nil;
    end;

    while v120 do
        if v120:FindFirstChildWhichIsA("Humanoid") or v120:FindFirstChildWhichIsA("AnimationController") then
            return false;
        end;

        v120 = v120:FindFirstAncestorWhichIsA("Model");

        if not v120 or v120:IsA("WorldRoot") then
            v120 = nil;
        end;
    end;

    return true;
end;

local function isVictim(p121, p122) -- Line: 395
    local Target = p121.Target;

    if Target then
        Target = p121.Target:FindFirstAncestorWhichIsA("Model");

        if not Target or Target:IsA("WorldRoot") then
            Target = nil;
        end;
    end;

    local v123;

    if Target == nil then
        v123 = false;
    else
        v123 = p122:IsDescendantOf(Target);
    end;

    return v123;
end;

local u124 = { "X", "Y", "Z" };

local function victimEntry(p125, p126, p127) -- Line: 404
    -- upvalues: u124 (copy)
    local v128 = p126 - p127 * 4;
    local v129 = nil;
    local v130 = nil;
    local v131 = nil;

    for _, v in p125.VictimParts do
        if v.Parent then
            local CFrame2 = v.CFrame;
            local v132 = CFrame2:PointToObjectSpace(v128);
            local v133 = CFrame2:VectorToObjectSpace(p127);
            local v134 = v.Size / 2;
            local v135 = v;
            local v136 = (-1 / 0);
            local v137 = (1 / 0);
            local v138 = 0;
            local v139 = nil;
            local v140 = true;

            for _, v2 in u124 do
                local v141 = v132[v2];
                local v142 = v133[v2];
                local v143 = v134[v2];

                if math.abs(v142) < 1e-8 then
                    if v141 < -v143 or v143 < v141 then
                        v140 = false;
                        break;
                    end;
                else
                    local v144 = (-v143 - v141) / v142;
                    local v145 = (v143 - v141) / v142;
                    local v146;

                    if v145 < v144 then
                        v146 = 1;
                    else
                        local v147 = v144;
                        v144 = v145;
                        v145 = v147;
                        v146 = -1;
                    end;

                    if v136 < v145 then
                        v139 = v2;
                    else
                        v146 = v138;
                        v145 = v136;
                    end;

                    v137 = math.min(v137, v144);

                    if v137 < v145 then
                        v136 = v145;
                        v138 = v146;
                        v140 = false;
                        break;
                    end;

                    v138 = v146;
                    v136 = v145;
                end;
            end;

            if v140 and (v139 and (v136 >= 0 and (v136 <= 4.5 and (v129 == nil or v136 < v129)))) then
                v131 = Vector3.new(v139 ~= "X" and 0 or v138, v139 ~= "Y" and 0 or v138, v139 ~= "Z" and 0 or v138);
                v130 = v135;
                v129 = v136;
            end;
        end;
    end;

    if not v129 then
        return {
            Kind = "Hit",
            Position = p126,
            Normal = -p127,
            Direction = p127
        };
    end;

    local CFrame2 = v130.CFrame;

    return {
        Kind = "Hit",
        Body = v130,
        Position = CFrame2:PointToObjectSpace(v128 + p127 * v129),
        Normal = v131,
        Direction = CFrame2:VectorToObjectSpace(p127)
    };
end;

local function victimAim(p148) -- Line: 452
    local Target = p148.Target;

    if not (Target and Target.Parent) then
        return nil;
    end;

    local v149 = Target:FindFirstAncestorWhichIsA("Model");

    if not v149 or v149:IsA("WorldRoot") then
        v149 = nil;
    end;

    local v150 = {};

    if v149 then
        for _, child2 in v149:GetChildren() do
            if child2:IsA("BasePart") and (child2.Transparency < 1 and child2.Name ~= "HumanoidRootPart") then
                table.insert(v150, child2);
            end;
        end;
    end;

    if #v150 == 0 then
        return {
            Offset = Vector3.new(0, 0, 0),
            Part = Target
        };
    end;

    local Random2 = p148.Random;
    local v151 = 0;

    for _, v in v150 do
        v151 = v151 + v.Size.X * v.Size.Y * v.Size.Z;
    end;

    local v152 = Random2:NextNumber() * v151;
    local v153 = v150[#v150];

    for _, v in v150 do
        v152 = v152 - v.Size.X * v.Size.Y * v.Size.Z;

        if v152 <= 0 then
            v153 = v;
            break;
        end;
    end;

    local v154 = v153.Size * 0.35;
    local v155 = {
        Part = v153
    };
    local v156 = Random2:NextNumber(-1, 1) * v154.X;
    local v157 = Random2:NextNumber(-1, 1) * v154.Y;
    local v158 = Random2:NextNumber(-1, 1) * v154.Z;
    v155.Offset = Vector3.new(v156, v157, v158);

    return v155;
end;

local function plainEmit(p159, p160, p161) -- Line: 489
    for _, v in p160 do
        local Attribute = v:GetAttribute("EmitCount");
        local Attribute2 = v:GetAttribute("EmitDelay");
        local u162 = type(Attribute) ~= "number" and 1 or Attribute;

        if type(Attribute2) == "number" and Attribute2 > 0 then
            task.delay(Attribute2, function() -- Line: 495
                -- upvalues: v (copy), u162 (ref)
                if v.Parent then
                    v:Emit(u162);
                end;
            end);
        else
            v:Emit(u162);
        end;
    end;

    for _, v in p161 do
        local v163 = v;
        local v164 = 0.25;

        for _, child2 in v:GetChildren() do
            local Attribute = child2:GetAttribute("Duration");

            if typeof(Attribute) == "NumberRange" then
                v164 = math.max(Attribute.Max, 0.01);
            end;
        end;

        table.insert(p159.Flashes, {
            Light = v163,
            Brightness = v163.Brightness,
            Start = p159.Time,
            Duration = v164
        });
        v163.Enabled = true;
    end;
end;

local u165 = {};

local function easeSamples(p166) -- Line: 518
    -- upvalues: u165 (copy)
    local u167 = type(p166) ~= "string" and "" or p166;
    local v168 = u165[u167];

    if v168 ~= nil then
        return v168;
    end;

    local success, result = pcall(function() -- Line: 524
        -- upvalues: u167 (copy)
        local EmitModule = game:GetService("ReplicatedStorage").Resources.EmitModule;
        local utility = require(EmitModule.mod.utility);
        local new = require(EmitModule.obj.Bezier).new;
        local v169;

        if u167 == "" then
            v169 = utility.linear_bezier;
        else
            v169 = u167;
        end;

        local v170 = new(utility.deserializePath(v169), 0);
        local table_create_ret = table.create(33);

        for i = 0, 32 do
            table_create_ret[i + 1] = v170:getEase(i / 32).y;
            local _ = i;
        end;

        return table_create_ret;
    end);

    if not (success and (type(result) == "table" and #result == 33)) then
        result = false;
    end;

    u165[u167] = result;

    return u165[u167];
end;

local function easeAt(p171, p172) -- Line: 539
    local v173 = math.clamp(p172, 0, 1) * 32;
    local math_floor_ret = math.floor(v173);

    if math_floor_ret >= 32 then
        return p171[33];
    end;

    return p171[math_floor_ret + 1] + (p171[math_floor_ret + 2] - p171[math_floor_ret + 1]) * (v173 - math_floor_ret);
end;

local function blend(p174, p175, p176) -- Line: 548
    if type(p174) == "number" then
        return p174 + (p175 - p174) * p176;
    end;

    if p176 < 0.5 then
        p175 = p174 or p175;
    end;

    return p175;
end;

local function lightTweens(p177) -- Line: 555
    -- upvalues: easeSamples (copy)
    local v178 = {};

    for _, descendant in p177:GetDescendants() do
        if descendant:IsA("Light") then
            local u179 = descendant;

            for _, child2 in descendant:GetChildren() do
                if not child2:IsA("RayValue") or #child2:GetTags() > 0 then
                    return nil;
                end;

                local Name = child2.Name;
                local Attribute = child2:GetAttribute("_END_VALUE");
                local success, result = pcall(function() -- Line: 564
                    -- upvalues: u179 (copy), Name (copy)
                    return u179[Name];
                end);
                local v180 = child2:GetAttribute("Speed_Start") or 1;
                local v181 = child2:GetAttribute("Speed_End") or 1;
                local Attribute2 = child2:GetAttribute("Duration");

                if type(Attribute2) == "number" then
                    Attribute2 = NumberRange.new((math.max(Attribute2, 0)));
                elseif typeof(Attribute2) ~= "NumberRange" then
                    Attribute2 = NumberRange.new(1);
                end;

                local v182 = easeSamples(child2:GetAttribute("Easing_Curve"));

                if not (success and (typeof(result) == typeof(Attribute) and (type(result) == "number" or type(result) == "boolean")) and (child2:GetAttribute("_START_VALUE") == nil and ((child2:GetAttribute("EmitDelay") or 0) == 0 and (v180 == v181 and (type(v180) == "number" and (v180 > 0 and v182)))))) then
                    return nil;
                end;

                local v183 = {
                    Object = u179,
                    Property = Name,
                    From = result,
                    To = Attribute,
                    Range = Attribute2,
                    Rate = v180,
                    Samples = v182,
                    Reset = child2:GetAttribute("ResetOnFinish") ~= false
                };
                table.insert(v178, v183);
            end;
        end;
    end;

    return v178;
end;

local function lightSpark(p184, p185) -- Line: 586
    if not p184 then
        return nil;
    end;

    local v186 = p184:Clone();

    for _, descendant in v186:GetDescendants() do
        if descendant:IsA("Light") then
            descendant:Destroy();
        end;
    end;

    for i in v186:GetAttributes() do
        v186:SetAttribute(i, nil);
    end;

    for _, descendant in v186:GetDescendants() do
        local Attribute = descendant:GetAttribute("EmitCount");
        local Attribute2 = descendant:GetAttribute("EmitDelay");
        local v187 = descendant;

        for i in descendant:GetAttributes() do
            v187:SetAttribute(i, nil);
        end;

        if v187:IsA("ParticleEmitter") then
            local v188 = type(Attribute) ~= "number" and 1 or Attribute;
            local math_round_ret = math.round(v188 * p185.NearSparkCount);
            v187:SetAttribute("EmitCount", (math.max(1, math_round_ret)));

            if type(Attribute2) == "number" and Attribute2 > 0 then
                v187:SetAttribute("EmitDelay", Attribute2);
            end;

            local v189 = {};

            for _, v in v187.Size.Keypoints do
                table.insert(v189, NumberSequenceKeypoint.new(v.Time, v.Value * p185.NearSparkSize, v.Envelope * p185.NearSparkSize));
            end;

            v187.Size = NumberSequence.new(v189);
        end;
    end;

    return v186;
end;

local function newSpark(p190, p191) -- Line: 621
    -- upvalues: lightTweens (copy)
    local v192 = p190.Effects[p191]:Clone();
    v192.Anchored = true;
    v192.CanCollide = false;
    v192.CanQuery = false;
    v192.CanTouch = false;
    v192.CastShadow = false;
    v192.Transparency = 1;
    local v193 = {
        Life = 0.3,
        Ends = 0,
        Kind = p191,
        Part = v192,
        Attachment = v192:FindFirstChildWhichIsA("Attachment"),
        Emitters = {},
        Smoke = {},
        Lights = {}
    };

    for _, descendant in v192:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            table.insert(v193.Emitters, descendant);
            local v194 = descendant.LightEmission < 1;
            local v195 = descendant;

            for _, v in descendant.Color.Keypoints do
                if math.abs(v.Value.R - v.Value.G) > 0.02 or math.abs(v.Value.G - v.Value.B) > 0.02 then
                    v194 = false;
                end;
            end;

            if v194 then
                table.insert(v193.Smoke, v195);

                if v195.ZOffset == 0 then
                    v195.ZOffset = #v193.Smoke * 0.05 + 1.5;
                end;
            end;

            local Attribute = v195:GetAttribute("EmitDelay");
            local Attribute2 = v195:GetAttribute("EmitDuration");
            local Life = v193.Life;
            local v196 = (type(Attribute) ~= "number" and 0 or Attribute) + (type(Attribute2) ~= "number" and 0 or Attribute2) + v195.Lifetime.Max / math.max(v195.TimeScale, 0.05);
            v193.Life = math.max(Life, v196);
        elseif descendant:IsA("Light") then
            table.insert(v193.Lights, descendant);
        end;
    end;

    local v197 = p190.Plain[p191];

    if v197 == nil then
        v197 = true;

        for _, v in { v192, table.unpack(v192:GetDescendants()) } do
            local v198 = v:IsA("ParticleEmitter");
            local v199 = v:IsA("RayValue");

            if v199 then
                if v.Parent == nil then
                    v199 = false;
                else
                    v199 = v.Parent:IsA("Light");
                end;
            end;

            local v200 = v;

            for i, v2 in v:GetAttributes() do
                if i == "EmitCount" or i == "EmitDelay" then
                    if v197 then
                        v197 = type(v2) == "number";
                    end;
                elseif v198 and i == "EmitDuration" then
                    if v197 then
                        v197 = v2 == 0;
                    end;
                elseif v198 and (i == "TimeScale_Start" or i == "TimeScale_End") then
                    if v197 then
                        v197 = v2 == v200.TimeScale;
                    end;
                elseif not (v199 or v198 and (i == "TimeScale_Duration" or i == "TimeScale_Curve")) then
                    v197 = false;
                end;
            end;

            if v200:IsA("ValueBase") and not v199 then
                v197 = false;
            end;
        end;

        p190.Plain[p191] = v197;
    end;

    if v197 and #v193.Lights > 0 then
        v193.Tweens = lightTweens(v192);
        v197 = v193.Tweens ~= nil;
    end;

    v193.Plain = v197;

    return v193;
end;

local function playSpark(u201, p202) -- Line: 685
    -- upvalues: newSpark (copy), plainEmit (copy)
    local v203 = p202.Kind or "Spark";
    local u204 = table.remove(u201.Pools[v203]) or newSpark(u201, v203);
    local Position = p202.Position;
    local Normal = p202.Normal;
    local Direction = p202.Direction;

    if p202.Body then
        local CFrame2 = p202.Body.CFrame;
        Position = CFrame2:PointToWorldSpace(Position);
        Normal = CFrame2:VectorToWorldSpace(Normal);
        Direction = CFrame2:VectorToWorldSpace(Direction);
    end;

    local v205 = Direction - Normal * Direction:Dot(Normal);

    if v205.Magnitude < 0.001 then
        v205 = Normal:Cross(math.abs(Normal.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));
    end;

    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Position, -v205.Unit, Normal);
    local Part = u204.Part;
    local v206;

    if u204.Attachment then
        v206 = u204.Attachment.CFrame:Inverse();
    else
        v206 = CFrame.identity;
    end;

    Part.CFrame = CFrame_fromMatrix_ret * v206;

    if u204.Part.Parent ~= u201.Folder then
        u204.Part.Parent = u201.Folder;
    end;

    if typeof(p202.Surface) == "Instance" and #u204.Smoke > 0 then
        local Surface = p202.Surface;
        local v207 = nil;

        if Surface:IsA("Terrain") then
            local v208;
            v208, v207 = pcall(Surface.GetMaterialColor, Surface, p202.SurfaceMaterial);

            if not v208 then
                v207 = nil;
            end;
        elseif Surface:IsA("BasePart") then
            v207 = Surface.Color;
        end;

        if v207 then
            local ColorSequence_new_ret = ColorSequence.new(v207);

            for _, v in u204.Smoke do
                v.Color = ColorSequence_new_ret;
            end;
        end;
    end;

    u204.Ends = u201.Time + u204.Life + 0.1;
    table.insert(u201.Sparks, u204);
    local shared_vfx = shared.vfx;

    if not (u204.Plain or (type(shared_vfx) ~= "table" or type(shared_vfx.emit) ~= "function")) then
        task.spawn(function() -- Line: 723
            -- upvalues: u204 (copy), shared_vfx (copy), plainEmit (ref), u201 (copy)
            if u204.Part.Parent and (not pcall(shared_vfx.emit, u204.Part) and u204.Part.Parent) then
                plainEmit(u201, u204.Emitters, u204.Lights);
            end;
        end);

        return;
    end;

    if not u204.Tweens then
        plainEmit(u201, u204.Emitters, u204.Lights);

        return;
    end;

    plainEmit(u201, u204.Emitters, {});

    for _, v in u204.Tweens do
        local v209 = v.Range.Min + (v.Range.Max - v.Range.Min) * u201.Random:NextNumber();
        local Object = v.Object;
        local Property = v.Property;
        local From = v.From;
        local To = v.To;
        local Samples = v.Samples;
        local v210 = 1 - (Samples[1] + (Samples[2] - Samples[1]) * 0);

        if type(From) == "number" then
            To = From + (To - From) * v210;
        elseif v210 < 0.5 then
            To = From or To;
        end;

        Object[Property] = To;
        local Tweens = u201.Tweens;
        local v211 = {
            Spec = v,
            Start = u201.Time,
            Duration = math.max(v209, 0)
        };
        table.insert(Tweens, v211);
    end;
end;

local function newBody(p212) -- Line: 741
    local v213 = p212.Template:Clone();

    for _, child2 in v213:GetChildren() do
        if child2:IsA("Model") then
            child2:Destroy();
        end;
    end;

    v213.Anchored = true;
    v213.CanCollide = false;
    v213.CanQuery = false;
    v213.CanTouch = false;
    v213.CastShadow = false;
    local v214 = {
        Linger = 0.3,
        Body = v213,
        Transparency = v213.Transparency,
        Trails = {},
        Emitters = {},
        Lights = {},
        LightsOn = {}
    };

    for _, descendant in v213:GetDescendants() do
        if descendant:IsA("Trail") then
            table.insert(v214.Trails, {
                Trail = descendant,
                Lifetime = descendant.Lifetime,
                On = descendant.Enabled
            });
        elseif descendant:IsA("ParticleEmitter") then
            table.insert(v214.Emitters, {
                Emitter = descendant,
                TimeScale = descendant.TimeScale,
                On = descendant.Enabled
            });
            local Linger = v214.Linger;
            local v215 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.05);
            v214.Linger = math.max(Linger, v215);
        elseif descendant:IsA("Light") then
            table.insert(v214.Lights, descendant);
            table.insert(v214.LightsOn, descendant.Enabled);

            if not p212.Settings.LightShadows and descendant:IsA("PointLight") then
                descendant.Shadows = false;
            end;
        end;
    end;

    return v214;
end;

local function stow(p216, p217) -- Line: 772
    p217.Body.Transparency = 1;

    for _, v in p217.Trails do
        v.Trail.Enabled = false;
        v.Trail:Clear();
    end;

    for _, v in p217.Emitters do
        v.Emitter.Enabled = false;
        v.Emitter:Clear();
    end;

    for _, v in p217.Lights do
        v.Enabled = false;
    end;

    p217.Body.Parent = nil;
    table.insert(p216.BodyPool, p217);
end;

local function recycle(p218, p219) -- Line: 789
    -- upvalues: stow (copy)
    for _, v in p219.Heats do
        local v220 = v;

        for _, v2 in v.Decals do
            v2.Transparency = 1;
        end;

        v220.Part.Transparency = 1;
        table.insert(v220.Spec.Pool, v220.Part);
    end;

    p219.Heats = {};
    stow(p218, p219.Record);
end;

local function readCurve(p221) -- Line: 802
    local v222 = {};

    if type(p221) == "string" then
        for i = 1, #p221 - 7, 8 do
            local string_unpack_ret, v223 = string.unpack("<ff", p221, i);
            local v224 = v222[#v222];

            if v224 and string_unpack_ret <= v224[1] then
                break;
            end;

            table.insert(v222, { string_unpack_ret, v223 });
            local _ = i;
        end;
    end;

    return #v222 < 2 and { { 0, 1 }, { 1, 0 } } or v222;
end;

local function sample(p225, p226) -- Line: 820
    if p226 <= p225[1][1] then
        return p225[1][2];
    end;

    for i = 2, #p225 do
        local v227 = p225[i];

        if p226 <= v227[1] then
            local v228 = p225[i - 1];
            local v229 = v227[1] - v228[1];

            return v228[2] + (v227[2] - v228[2]) * (v229 <= 0 and 1 or (p226 - v228[1]) / v229);
        end;

        local _ = i;
    end;

    return p225[#p225][2];
end;

local function optionalCurve(p230, p231) -- Line: 836
    -- upvalues: readCurve (copy)
    local Attribute = p230:GetAttribute(p231);

    if type(Attribute) == "string" then
        return readCurve(Attribute);
    end;

    return nil;
end;

local function withArea(p232) -- Line: 841
    if not p232 then
        return nil;
    end;

    local v233 = { 0 };

    for i = 2, #p232 do
        local v234 = p232[i - 1];
        local v235 = p232[i];
        v233[i] = v233[i - 1] + (v235[1] - v234[1]) * (v234[2] + v235[2]) / 2;
        local _ = i;
    end;

    return {
        Points = p232,
        Areas = v233,
        Total = v233[#v233]
    };
end;

local function travelled(p236, p237) -- Line: 853
    local Points = p236.Points;
    local Areas = p236.Areas;

    if p236.Total <= 0 then
        return p237;
    end;

    if p237 <= Points[1][1] then
        return 0;
    end;

    for i = 2, #Points do
        local v238 = Points[i];

        if p237 <= v238[1] then
            local v239 = Points[i - 1];
            local v240 = v238[1] - v239[1];

            return (Areas[i - 1] + (p237 - v239[1]) * (v239[2] + (v239[2] + (v238[2] - v239[2]) * (v240 <= 0 and 1 or (p237 - v239[1]) / v240))) / 2) / p236.Total;
        end;

        local _ = i;
    end;

    return 1;
end;

local function readHeats(p241) -- Line: 873
    -- upvalues: child (copy), readCurve (copy), withArea (copy)
    local v242 = {};

    for _, child2 in p241:GetChildren() do
        local v243 = child(child2, "Start", "BasePart");
        local v244 = child(child2, "End", "BasePart");

        if child2:IsA("Model") and (v243 and (v244 and child2:GetAttribute("Enabled") ~= false)) then
            local Attribute = child2:GetAttribute("EffectDuration");
            local v245 = v243:FindFirstChildWhichIsA("SpecialMesh");
            local v246 = v244:FindFirstChildWhichIsA("SpecialMesh");
            local Attribute2 = child2:GetAttribute("Part_Transparency_Start");
            local Attribute3 = child2:GetAttribute("Part_Transparency_End");
            local v247 = type(Attribute2) ~= "number" and 1 or Attribute2;
            local v248 = type(Attribute3) ~= "number" and 1 or Attribute3;
            local v249 = {
                Source = v243,
                Rate = child2:GetAttribute("Rate") or 15
            };

            if typeof(Attribute) ~= "NumberRange" then
                Attribute = NumberRange.new(tonumber(Attribute) or 0.3);
            end;

            v249.Duration = Attribute;
            v249.MinRotation = child2:GetAttribute("MinInitRot") or Vector3.new(0, 0, 0);
            v249.MaxRotation = child2:GetAttribute("MaxInitRot") or Vector3.new(0, 0, 0);
            v249.Curve = readCurve(child2:GetAttribute("Decal_Transparency_Curve"));
            local Attribute4 = child2:GetAttribute("Part_Size_Curve");
            local v250;

            if type(Attribute4) == "string" then
                v250 = readCurve(Attribute4);
            else
                v250 = nil;
            end;

            v249.SizeCurve = v250;
            local Attribute5 = child2:GetAttribute("Mesh_Scale_Curve");
            local v251;

            if type(Attribute5) == "string" then
                v251 = readCurve(Attribute5);
            else
                v251 = nil;
            end;

            v249.ScaleCurve = v251;
            local Attribute6 = child2:GetAttribute("Part_Color_Curve");
            local v252;

            if type(Attribute6) == "string" then
                v252 = readCurve(Attribute6);
            else
                v252 = nil;
            end;

            v249.ColorCurve = v252;
            local Attribute7 = child2:GetAttribute("Part_Transparency_Curve");
            local v253;

            if type(Attribute7) == "string" then
                v253 = readCurve(Attribute7);
            else
                v253 = nil;
            end;

            v249.FadeCurve = v253;
            local Attribute8 = child2:GetAttribute("Speed_Curve");
            local v254;

            if type(Attribute8) == "string" then
                v254 = readCurve(Attribute8);
            else
                v254 = nil;
            end;

            v249.SpeedCurve = withArea(v254);
            v249.PartFrom = v247;
            v249.PartTo = v248;
            local v255;

            if v247 >= 1 then
                v255 = v248 >= 1;
            else
                v255 = false;
            end;

            v249.Hidden = v255;
            v249.From = p241.CFrame:ToObjectSpace(v243.CFrame);
            v249.To = p241.CFrame:ToObjectSpace(v244.CFrame);
            v249.FromSize = v243.Size;
            v249.ToSize = v244.Size;
            v249.FromColor = v243.Color;
            v249.ToColor = v244.Color;

            if v245 then
                v245 = v245.Scale;
            end;

            v249.FromScale = v245;

            if v246 then
                v246 = v246.Scale;
            end;

            v249.ToScale = v246;
            v249.Pool = {};
            table.insert(v242, v249);
        end;
    end;

    return v242;
end;

local function roll(p256, u257) -- Line: 915
    local MinRotation = p256.MinRotation;
    local MaxRotation = p256.MaxRotation;

    local function pick(p258, p259) -- Line: 917
        -- upvalues: u257 (copy)
        local v260 = p258 + (p259 - p258) * u257:NextNumber();

        return math.rad(v260);
    end;

    local CFrame_Angles = CFrame.Angles;
    local X = MinRotation.X;
    local v261 = X + (MaxRotation.X - X) * u257:NextNumber();
    local math_rad_ret = math.rad(v261);
    local Y = MinRotation.Y;
    local v262 = Y + (MaxRotation.Y - Y) * u257:NextNumber();
    local math_rad_ret2 = math.rad(v262);
    local Z = MinRotation.Z;
    local v263 = Z + (MaxRotation.Z - Z) * u257:NextNumber();

    return CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v263)));
end;

local function emitHeat(p264, p265, p266) -- Line: 923
    -- upvalues: roll (copy)
    local table_remove_ret = table.remove(p266.Pool);

    if not table_remove_ret then
        table_remove_ret = p266.Source:Clone();

        for _, child2 in table_remove_ret:GetChildren() do
            if not (child2:IsA("DataModelMesh") or child2:IsA("Decal")) then
                child2:Destroy();
            end;
        end;

        table_remove_ret.Anchored = true;
        table_remove_ret.CanCollide = false;
        table_remove_ret.CanQuery = false;
        table_remove_ret.CanTouch = false;
        table_remove_ret.CastShadow = false;
        table_remove_ret.Parent = p264.Folder;
    end;

    table_remove_ret.Transparency = p266.PartFrom;
    local v267 = {};

    for _, child2 in table_remove_ret:GetChildren() do
        if child2:IsA("Decal") then
            table.insert(v267, child2);
        end;
    end;

    local Min = p266.Duration.Min;
    local Max = p266.Duration.Max;
    local Heats = p265.Heats;
    local v268 = {
        Age = 0,
        Part = table_remove_ret,
        Spec = p266,
        Decals = v267,
        Mesh = table_remove_ret:FindFirstChildWhichIsA("SpecialMesh")
    };
    local v269 = Min + (Max - Min) * p264.Random:NextNumber();
    v268.Duration = math.max(v269, 0.01);
    v268.Roll = roll(p266, p264.Random);
    table.insert(Heats, v268);
end;

local function launch(p270, p271, p272, p273) -- Line: 959
    -- upvalues: nearPoint (copy), victimAim (copy), streamPoint (copy), lineOf (copy), spread (copy), passLine (copy), passLane (copy), clearLens (copy), passPoint (copy), newBody (copy)
    local Settings = p270.Settings;
    local Random2 = p270.Random;
    local WorldPosition = p271.WorldPosition;
    local v274;

    if p270.Target then
        v274 = p270.Target.Position - WorldPosition;
    else
        v274 = p271.WorldCFrame.LookVector;
    end;

    local v275 = (1 / 0);
    local v276 = nil;
    local v277, v278;

    if p272 then
        WorldPosition = WorldPosition + Random2:NextUnitVector() * Settings.StreamScatter * Random2:NextNumber();

        if Random2:NextNumber() < Settings.StreamNearShare then
            v277 = nearPoint(p270) or nil;
        else
            v277 = nil;
        end;

        if Settings.StreamAtVictim and not v277 then
            v278 = victimAim(p270);
        else
            v278 = nil;
        end;

        if v277 then
            v274 = v277 - WorldPosition;
        elseif v278 then
            v274 = v278.Part.CFrame:PointToWorldSpace(v278.Offset) - WorldPosition;
        else
            local v279 = streamPoint(p270, WorldPosition);

            if v279 then
                v274 = v279 - WorldPosition;
                v275 = v274.Magnitude + Settings.StreamPast;
            end;
        end;
    else
        v278 = nil;
        v277 = nil;
    end;

    if v274.Magnitude < 0.001 then
        v274 = p271.WorldCFrame.LookVector;
    end;

    local Unit = v274.Unit;
    local v280;

    if p272 then
        v280 = Vector3.new(0, 0, 0);
    else
        local v281 = Vector3.new(0, 0, 0);

        for _, v in p270.Muzzles do
            v281 = v281 + v.WorldPosition;
        end;

        local v282 = v281 / #p270.Muzzles;
        local v283;

        if Settings.SameDirection then
            v283 = lineOf(p270);
        else
            v283 = p270.Common;

            if not v283 then
                if p270.Target then
                    v283 = p270.Target.Position - v282;
                else
                    v283 = v274;
                end;
            end;
        end;

        if v283.Magnitude >= 0.001 then
            v274 = v283;
        end;

        Unit = spread(v274.Unit, math.rad(Settings.Spread), Random2);
        local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, math.abs(Unit.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));
        local v284 = Random2:NextNumber() * 2 * 3.141592653589793;
        local SpreadWidth = Settings.SpreadWidth;
        local v285 = Random2:NextNumber();
        local v286 = SpreadWidth * math.sqrt(v285);
        local math_cos_ret = math.cos(v284);
        local math_sin_ret = math.sin(v284);
        v280 = CFrame_lookAt_ret:VectorToWorldSpace(Vector3.new(math_cos_ret, math_sin_ret, 0) * v286);
        WorldPosition = WorldPosition + v280;

        if p270.Focus and (not p270.Dash and Settings.SameDirection) then
            local v287 = WorldPosition - v280;
            Unit = passLine(p270);
            WorldPosition = clearLens(p270, v287 + passLane(p270, v280, Unit, v287), Unit);
            v280 = WorldPosition - v287;
            local v288 = (p270.Focus - WorldPosition):Dot(Unit);
            v276 = math.max(v288, 0);
        elseif p270.Focus and not p270.Released then
            WorldPosition = WorldPosition - v280;
            local v289 = passPoint(p270, WorldPosition) - WorldPosition;

            if v289.Magnitude > 0.001 then
                Unit = v289.Unit;
                v276 = v289.Magnitude;
                v280 = Vector3.new(0, 0, 0);
            end;
        end;
    end;

    local v290 = table.remove(p270.BodyPool) or newBody(p270);
    local Body = v290.Body;
    local v291 = WorldPosition - v280;
    local v292 = math.abs(Unit.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    Body.CFrame = CFrame.lookAt(v291, v291 + Unit, v292) * CFrame.Angles(0, 1.5707963267948966, 0);
    Body.Transparency = v290.Transparency;

    if Body.Parent ~= p270.Folder then
        Body.Parent = p270.Folder;
    end;

    for _, v in v290.Trails do
        v.Trail:Clear();
        v.Trail.Lifetime = v.Lifetime;
        v.Set = nil;
        v.Trail.Enabled = v.On;
    end;

    for _, v in v290.Emitters do
        v.Emitter.TimeScale = v.TimeScale;
        v.Set = nil;
        v.Emitter.Enabled = v.On;
    end;

    for i, v in v290.Lights do
        v.Enabled = v290.LightsOn[i];
    end;

    local v293 = Settings.ExitDistance.Min + (Settings.ExitDistance.Max - Settings.ExitDistance.Min) * p270.Random:NextNumber();
    local v294 = workspace:Raycast(WorldPosition, Unit * p270.Settings.Reach, p270.Params);
    local v295;

    if v294 then
        v295 = v294.Distance;
    else
        v295 = p270.Settings.Reach;
        v294 = nil;
    end;

    local Bullets = p270.Bullets;
    local v296 = {
        Distance = 0,
        Age = 0,
        Peak = 0,
        Scale = 1,
        Body = Body,
        Record = v290,
        Trails = v290.Trails,
        Emitters = v290.Emitters,
        Lights = v290.Lights,
        Linger = math.min(v290.Linger, 3),
        Origin = WorldPosition,
        Lateral = v280,
        Lane = v280
    };
    local v297;

    if v277 == nil then
        if p273 == true then
            v297 = Settings.LightExtras;
        else
            v297 = false;
        end;
    else
        v297 = true;
    end;

    v296.Light = v297;
    v296.PassAt = v276;
    v296.Seated = v276 ~= nil;
    v296.Muzzle = p271;
    v296.Born = p270.Time;
    v296.Pace = not Settings.SpeedSpread and 1 or Settings.SpeedSpread.Min + (Settings.SpeedSpread.Max - Settings.SpeedSpread.Min) * Random2:NextNumber() ^ 2;
    v296.Aim = v278;
    v296.Direction = Unit;
    v296.Fade = v293 / math.max(Settings.ExitSpeed - Settings.SlowSpeed, 1);
    v296.Wait = Settings.DashDelay.Min + (Settings.DashDelay.Max - Settings.DashDelay.Min) * p270.Random:NextNumber();
    v296.Hit = math.min(v295, v275);

    if not v294 or v294.Distance > v275 then
        v294 = nil;
    end;

    v296.Result = v294;
    v296.Stream = p272;
    v296.Heats = {};
    v296.Emit = {};
    table.insert(Bullets, v296);
end;

local function track(p298, p299) -- Line: 1084
    local Guide = p298.Guide;

    if not (Guide and (Guide.Parent and p299 > 0)) then
        return;
    end;

    local Position = Guide.Position;
    local GuideLast = p298.GuideLast;
    p298.GuideLast = Position;

    if not GuideLast then
        return;
    end;

    local v300 = Position - GuideLast;
    local Magnitude = v300.Magnitude;

    if p298.Settings.Teleport < Magnitude then
        return;
    end;

    p298.GuideSpeed = p298.GuideSpeed + (Magnitude / p299 - p298.GuideSpeed) * (1 - math.exp(-p299 / 0.08));

    if Magnitude > 0.0001 then
        p298.GuideDirection = v300.Unit;
    end;
end;

local function steer(p301, p302) -- Line: 1106
    if p302.Magnitude < 0.001 then
        return;
    end;

    local v303 = p301.Origin + p301.Direction * p301.Distance;
    p301.Direction = p302.Unit;
    p301.Origin = v303 - p301.Direction * p301.Distance;
end;

local function aimPast(p304, p305) -- Line: 1116
    -- upvalues: passLine (copy), clearLens (copy), passPoint (copy)
    local v306 = p305.Origin + p305.Direction * p305.Distance;

    if not p304.Settings.SameDirection then
        local v307 = passPoint(p304, v306) - v306;

        if v307.Magnitude < 0.001 then
            return;
        end;

        if v307.Magnitude >= 0.001 then
            local v308 = p305.Origin + p305.Direction * p305.Distance;
            p305.Direction = v307.Unit;
            p305.Origin = v308 - p305.Direction * p305.Distance;
        end;

        p305.PassAt = p305.Distance + v307.Magnitude;
        local v309 = workspace:Raycast(v306, p305.Direction * p304.Settings.Reach, p304.Params);
        local v310;

        if v309 then
            v310 = v309.Distance;
        else
            v310 = p304.Settings.Reach;
            v309 = nil;
        end;

        p305.Hit = p305.Distance + v310;
        p305.Result = v309;

        return;
    end;

    local v311 = passLine(p304);
    local v312 = clearLens(p304, v306, v311);
    p305.Direction = v311;
    p305.Origin = v312 - v311 * p305.Distance;
    local Distance = p305.Distance;
    local v313 = (p304.Focus - v312):Dot(v311);
    p305.PassAt = Distance + math.max(v313, 0);
    local v314 = workspace:Raycast(v312, v311 * p304.Settings.Reach, p304.Params);
    local v315;

    if v314 then
        v315 = v314.Distance;
    else
        v315 = p304.Settings.Reach;
        v314 = nil;
    end;

    p305.Hit = p305.Distance + v315;
    p305.Result = v314;
end;

local function seat(p316, p317) -- Line: 1142
    -- upvalues: passLine (copy), clearLens (copy), passLane (copy), passPoint (copy)
    local Settings = p316.Settings;
    local Muzzle = p317.Muzzle;

    if not (Muzzle and Muzzle.Parent) then
        return false;
    end;

    if Settings.SameDirection then
        local v318 = passLine(p316);
        local v319 = clearLens(p316, Muzzle.WorldPosition + passLane(p316, p317.Lane or Vector3.new(0, 0, 0), v318, Muzzle.WorldPosition), v318);
        local v320 = (p316.Focus - v319):Dot(v318);

        if v320 < 0.001 then
            return false;
        end;

        local Distance = p317.Distance;
        local math_max_ret = math.max(v320 - Settings.CameraGap, 0);
        local math_clamp_ret = math.clamp(Distance, 0, math_max_ret);
        p317.Origin = v319;
        p317.Direction = v318;
        p317.Distance = math_clamp_ret;
        p317.Lateral = Vector3.new(0, 0, 0);
        p317.PassAt = v320;
        local v321 = workspace:Raycast(v319 + v318 * math_clamp_ret, v318 * p316.Settings.Reach, p316.Params);
        local v322;

        if v321 then
            v322 = v321.Distance;
        else
            v322 = p316.Settings.Reach;
            v321 = nil;
        end;

        p317.Hit = math_clamp_ret + v322;
        p317.Result = v321;
        p317.Seated = true;

        return true;
    end;

    local v323 = p317.Origin + p317.Direction * p317.Distance;

    if Settings.SpreadTime > 0 and p317.Age < Settings.SpreadTime then
        v323 = v323 - p317.Lateral * (1 - p317.Age / Settings.SpreadTime) ^ 3;
    end;

    local WorldPosition = Muzzle.WorldPosition;
    local v324 = passPoint(p316, v323) - WorldPosition;
    local Magnitude = v324.Magnitude;

    if Magnitude < 0.001 then
        return false;
    end;

    local Unit = v324.Unit;
    local Distance = p317.Distance;
    local math_max_ret = math.max(Magnitude - Settings.CameraGap, 0);
    local math_clamp_ret = math.clamp(Distance, 0, math_max_ret);
    p317.Origin = WorldPosition;
    p317.Direction = Unit;
    p317.Distance = math_clamp_ret;
    p317.Lateral = Vector3.new(0, 0, 0);
    p317.PassAt = Magnitude;
    local v325 = workspace:Raycast(WorldPosition + Unit * math_clamp_ret, Unit * p316.Settings.Reach, p316.Params);
    local v326;

    if v325 then
        v326 = v325.Distance;
    else
        v326 = p316.Settings.Reach;
        v325 = nil;
    end;

    p317.Hit = math_clamp_ret + v326;
    p317.Result = v325;
    p317.Seated = true;

    return true;
end;

local function place(p327) -- Line: 1192
    local v328 = {};
    local v329 = {};

    for _, v in p327.Bullets do
        if not v.Done then
            local v330 = v.Origin + v.Direction * v.Distance;
            local Direction = v.Direction;
            local v331 = math.abs(Direction.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
            local v332 = CFrame.lookAt(v330, v330 + Direction, v331) * CFrame.Angles(0, 1.5707963267948966, 0);
            table.insert(v328, v.Body);
            table.insert(v329, v332);

            for _, v2 in v.Heats do
                if v2.Offset then
                    table.insert(v328, v2.Part);
                    table.insert(v329, v332 * v2.Offset);
                end;
            end;
        end;
    end;

    if #v328 > 0 then
        workspace:BulkMoveTo(v328, v329, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

local function cutDue(p333) -- Line: 1213
    local Settings = p333.Settings;
    local CFrame2 = p333.CamPart.CFrame;
    local CamLast = p333.CamLast;
    p333.CamLast = CFrame2;
    local v334 = Settings.EventFrame + p333.Time * Settings.Fps;

    if v334 < Settings.CutFrame - 4 then
        return false;
    end;

    local v335;

    if CamLast == nil then
        v335 = false;
    else
        v335 = (CFrame2.Position - CamLast.Position).Magnitude > 2 and true or CFrame2.LookVector:Dot(CamLast.LookVector) < 0.94;
    end;

    return v335 or Settings.CutFrame + 4 <= v334;
end;

local function spreadDepth(p336, p337) -- Line: 1226
    local Settings = p336.Settings;
    local v338 = Settings.DepthSpread or 0;

    if not (Settings.SameDirection and (v338 > 0 and #p337 >= 2)) then
        return;
    end;

    table.sort(p337, function(p339, p340) -- Line: 1232
        return p339.Flown > p340.Flown;
    end);

    for i, v in p337 do
        local v341 = v.PassAt - math.max(Settings.DepthNear or 0, Settings.CameraGap);
        local math_max_ret = math.max(v341, 0);
        local v342 = math_max_ret + (math.min(Settings.DepthFar or Settings.ExitDistance.Max, math_max_ret) - math_max_ret) * ((i - 1) / (#p337 - 1)) ^ (Settings.DepthBias or 1);
        v.Distance = v.Distance + (v342 - v.Distance) * v338;
        local v343 = workspace:Raycast(v.Origin + v.Direction * v.Distance, v.Direction * p336.Settings.Reach, p336.Params);
        local v344;

        if v343 then
            v344 = v343.Distance;
        else
            v344 = p336.Settings.Reach;
            v343 = nil;
        end;

        v.Hit = v.Distance + v344;
        v.Result = v343;
    end;
end;

local function cutToGuns(p345) -- Line: 1246
    -- upvalues: seat (copy), spreadDepth (copy), place (copy)
    p345.Cut = true;
    p345.Focus = p345.CamPart.Position;
    local v346 = {};

    for _, v in p345.Bullets do
        local Distance = v.Distance;

        if not (v.Stream or (v.Done or (v.Seated or not seat(p345, v)))) then
            v.Flown = Distance;
            table.insert(v346, v);
        end;
    end;

    spreadDepth(p345, v346);
    place(p345);

    for _, v in v346 do
        for _, v2 in v.Trails do
            v2.Trail:Clear();
        end;
    end;
end;

local function watchCut(p347) -- Line: 1267
    -- upvalues: cutDue (copy), cutToGuns (copy)
    local Settings = p347.Settings;

    if p347.Cut or not (Settings.AimAtCamera and (Settings.CutFrame and (p347.CamPart and p347.CamPart.Parent))) then
        return;
    end;

    if cutDue(p347) then
        cutToGuns(p347);
    end;
end;

local function align(p348) -- Line: 1278
    -- upvalues: aimPast (copy), lineOf (copy)
    local Guide = p348.Guide;

    if p348.Common or not (Guide and Guide.Parent) then
        return;
    end;

    local Position = Guide.Position;

    if not p348.AlignFrom or (Position - p348.AlignLast).Magnitude > p348.Settings.Teleport then
        p348.AlignFrom = Position;
    end;

    p348.AlignLast = Position;
    local v349 = Position - p348.AlignFrom;

    if v349.Magnitude < 0.1 then
        return;
    end;

    p348.Common = v349.Unit;

    if p348.Settings.AimAtCamera and (p348.CamPart and p348.CamPart.Parent) then
        p348.Focus = p348.Focus or p348.CamPart.Position;
        p348.AlignTime = p348.Time;
    end;

    local CameraGap = p348.Settings.CameraGap;
    local SpreadTime = p348.Settings.SpreadTime;

    for _, v in p348.Bullets do
        if not (v.Stream or (v.Done or v.Seated)) then
            if SpreadTime > 0 and v.Age < SpreadTime then
                v.Origin = v.Origin - v.Lateral * (1 - v.Age / SpreadTime) ^ 3;
            end;

            v.Lateral = Vector3.new(0, 0, 0);
            local v350 = v.Origin + v.Direction * v.Distance;

            if p348.Focus then
                local v351 = v350 - p348.Focus;

                if v351.Magnitude < CameraGap and v351.Magnitude > 0.001 then
                    v.Origin = p348.Focus + v351.Unit * CameraGap - v.Direction * v.Distance;
                end;

                aimPast(p348, v);

                for _, v2 in v.Trails do
                    v2.Trail:Clear();
                end;
            else
                local v352;

                if p348.Settings.SameDirection then
                    v352 = lineOf(p348);
                else
                    v352 = p348.Common;
                end;

                if v352.Magnitude >= 0.001 then
                    local v353 = v.Origin + v.Direction * v.Distance;
                    v.Direction = v352.Unit;
                    v.Origin = v353 - v.Direction * v.Distance;
                end;
            end;
        end;
    end;
end;

local function home(p354, p355) -- Line: 1327
    local Aim = p354.Aim;

    if not (Aim and Aim.Part.Parent) then
        return;
    end;

    local v356 = Aim.Part.CFrame:PointToWorldSpace(Aim.Offset);
    local v357 = v356 - (p354.Origin + p354.Direction * p354.Distance);

    if v357.Magnitude > 0.001 and (p355 or v357.Unit:Dot(p354.Direction) > 0.5) then
        if v357.Magnitude >= 0.001 then
            local v358 = p354.Origin + p354.Direction * p354.Distance;
            p354.Direction = v357.Unit;
            p354.Origin = v358 - p354.Direction * p354.Distance;
        end;

        p354.Hit = p354.Distance + v357.Magnitude;
    else
        p354.Hit = p354.Distance;
    end;

    p354.Result = {
        Instance = Aim.Part,
        Position = v356,
        Normal = -p354.Direction
    };
end;

local function dashIntoVictim(p359, p360) -- Line: 1346
    -- upvalues: victimAim (copy), home (copy)
    p360.Aim = victimAim(p359);
    home(p360, true);
end;

local function guideLeft(p361) -- Line: 1351
    local Position = p361.Guide.Position;
    local v362 = p361.GuideDirection and workspace:Raycast(Position, p361.GuideDirection * p361.Settings.Reach, p361.Params);

    if v362 then
        return math.max(v362.Distance, 1);
    end;

    return not p361.Target and 30 or math.max((p361.Target.Position - Position).Magnitude, 1);
end;

local function step(p363, p364) -- Line: 1364
    -- upvalues: cutDue (copy), cutToGuns (copy), launch (copy), track (copy), align (copy), stow (copy), victimAim (copy), home (copy), victimEntry (copy), isGround (copy), recycle (copy), emitHeat (copy), sample (copy), travelled (copy), playSpark (copy), newBody (copy), newSpark (copy)
    local Settings = p363.Settings;
    p363.Time = p363.Time + p364;
    local Time = p363.Time;
    local Shots = p363.Shots;
    local Settings2 = p363.Settings;

    if not p363.Cut and (Settings2.AimAtCamera and (Settings2.CutFrame and (p363.CamPart and (p363.CamPart.Parent and cutDue(p363))))) then
        cutToGuns(p363);
    end;

    while p363.Next <= #Shots and (Shots[p363.Next].Frame - Settings.EventFrame) / Settings.Fps <= Time do
        local v365 = Shots[p363.Next];

        for i = 1, v365.Count do
            local v366 = p363.Muzzles[p363.Turn % #p363.Muzzles + 1];
            p363.Turn = p363.Turn + 1;
            local v367;

            if v366.Parent then
                launch(p363, v366, v365.Stream, v365.Stream and i > 1);
                v367 = i;
            else
                v367 = i;
            end;
        end;

        p363.Next = p363.Next + 1;
    end;

    track(p363, p364);
    align(p363);

    if not p363.Released and p363.GuideSpeed > Settings.ReleaseSpeed then
        p363.Released = true;
        local Position = p363.Guide.Position;
        local v368 = p363.GuideDirection and workspace:Raycast(Position, p363.GuideDirection * p363.Settings.Reach, p363.Params);
        local v369;

        if v368 then
            v369 = math.max(v368.Distance, 1);
        else
            v369 = not p363.Target and 30 or math.max((p363.Target.Position - Position).Magnitude, 1);
        end;

        p363.GuideLeft = v369;

        for _, v in p363.Bullets do
            if not (v.Done or p363.Focus and not v.Stream) then
                local v370 = workspace:Raycast(v.Origin + v.Direction * v.Distance, v.Direction * p363.Settings.Reach, p363.Params);
                local v371;

                if v370 then
                    v371 = v370.Distance;
                else
                    v371 = p363.Settings.Reach;
                    v370 = nil;
                end;

                v.Hit = v.Distance + v371;
                v.Result = v370;
            end;
        end;
    end;

    if p363.Released and not p363.Dash then
        if p363.GuideSpeed > Settings.FastSpeed then
            p363.Dash = Time;
        elseif p363.GuideSpeed < 1 then
            p363.Still = (p363.Still or 0) + p364;

            if p363.Still > 0.1 then
                p363.Dash = Time;
            end;
        else
            p363.Still = 0;
        end;
    end;

    local v372;

    if p363.GuideSpeed > 0.5 then
        v372 = p363.GuideSpeed;
    else
        v372 = Settings.SlowSpeed;
    end;

    local v373 = 1 - math.exp(-p364 * 12);
    local v374 = {};
    local v375 = {};

    for i = #p363.Bullets, 1, -1 do
        local v376 = p363.Bullets[i];
        local v377;

        if v376.Done and (#v376.Heats == 0 and Time - v376.Ended > v376.Linger) then
            stow(p363, v376.Record);
            table.remove(p363.Bullets, i);
            v377 = i;
        else
            local v378, v379;
            local v378, v377, v379;
            local v380 = 0;

            while true do
                if v380 == 0 then
                    v380 = -1;

                    if v376.Done then
                        v380 = 4;
                        continue;
                    end;

                    v376.Age = v376.Age + p364;
                    local v381 = (Settings.ExitSpeed - Settings.SlowSpeed) * math.exp(-v376.Age / v376.Fade) + Settings.GlideSpeed * math.exp(-v376.Age / Settings.GlideTime);

                    if v376.Stream then
                        v378 = Settings.StreamSpeed;
                        v376.Scale = 1;
                    elseif p363.Dash and p363.Dash + v376.Wait <= Time then
                        if not v376.Dashed then
                            v376.Dashed = true;

                            if Settings.DashIntoVictim and (p363.Target and p363.Target.Parent) then
                                v376.Aim = victimAim(p363);
                                home(v376, true);
                            end;
                        end;

                        v378 = Settings.FinalSpeed;
                        v376.Scale = 1;
                    elseif p363.Focus then
                        if v376.Passed then
                            v378 = Settings.SlowSpeed + v381;
                        else
                            local v382 = Time - math.max(p363.AlignTime or Time, v376.Born or 0) - (Settings.SpeedUpDelay or 0);
                            local math_max_ret = math.max(v382, 0);
                            v378 = (Settings.SlowSpeed + Settings.SpeedUp * math_max_ret * math_max_ret) * v376.Pace + v381;
                        end;
                    elseif p363.Released then
                        v376.K = v376.K or math.clamp((v376.Hit - v376.Distance) / p363.GuideLeft, 0.25, 3);
                        v376.Peak = math.max(v376.Peak, p363.GuideSpeed * v376.K * Settings.DriftShare);
                        v378 = math.max(v376.Peak, Settings.SlowSpeed) + v381;
                    else
                        v378 = v372 + v381;
                    end;

                    home(v376);
                    v376.Distance = v376.Distance + v378 * p364;

                    if v376.PassAt and (v376.Distance >= v376.PassAt and not v376.Dashed) then
                        v376.PassAt = nil;
                        v376.Passed = true;

                        if Settings.DashIntoVictim and (p363.Target and p363.Target.Parent) then
                            v376.Aim = victimAim(p363);
                            home(v376, true);
                        end;
                    end;

                    if v376.Aim and (Settings.ThroughVictim and v376.Distance >= v376.Hit) then
                        v376.Aim = nil;
                        local v383 = v376.Origin + v376.Direction * v376.Hit;
                        local Direction = v376.Direction;

                        if Settings.VictimHit and p363.Effects.Hit then
                            local HitQueue = p363.HitQueue;
                            local v384 = victimEntry(p363, v383, Direction);
                            table.insert(HitQueue, v384);
                        end;

                        if Direction.Y > -0.3 then
                            local Vector3_new_ret = Vector3.new(Direction.X, 0, Direction.Z);
                            Direction = ((Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit) * 0.954 + Vector3.new(0, -0.3, 0)).Unit;
                            v376.Direction = Direction;
                            v376.Origin = v383 - Direction * v376.Hit;
                        end;

                        local v385 = workspace:Raycast(v383, Direction * p363.Settings.Reach, p363.ThroughParams or p363.Params);
                        local v386;

                        if v385 then
                            v386 = v385.Distance;
                        else
                            v386 = p363.Settings.Reach;
                            v385 = nil;
                        end;

                        v376.Hit = v376.Hit + v386;
                        v376.Result = v385;
                    end;

                    if v376.Distance < v376.Hit then
                        v380 = 1;
                        continue;
                    end;

                    v380 = 3;
                    continue;
                elseif v380 == 1 then
                    v380 = -1;
                    v377 = i;
                    v380 = 2;
                    continue;
                elseif v380 == 2 then
                    v380 = -1;
                    v379 = math.clamp(v378 / Settings.NormalSpeed, Settings.MinTimeScale, 1);
                    v380 = 5;
                    continue;
                elseif v380 == 3 then
                    v380 = -1;
                    v376.Distance = v376.Hit;
                    v376.Done = true;
                    v376.Ended = Time;
                    local Result = v376.Result;

                    if Result ~= nil and not (Settings.GroundSpark and isGround(p363, Result.Instance)) then
                        if Result and (Settings.VictimHit and p363.Effects.Hit) then
                            local Instance2 = Result.Instance;
                            local Target = p363.Target;

                            if Target then
                                Target = p363.Target:FindFirstAncestorWhichIsA("Model");

                                if not Target or Target:IsA("WorldRoot") then
                                    Target = nil;
                                end;
                            end;

                            local v387;

                            if Target == nil then
                                v387 = false;
                            else
                                v387 = Instance2:IsDescendantOf(Target);
                            end;

                            if v387 then
                                local HitQueue = p363.HitQueue;
                                local v388 = victimEntry(p363, Result.Position, v376.Direction);
                                table.insert(HitQueue, v388);
                            end;
                        end;

                        v376.Body.Transparency = 1;
                        v377 = i;

                        for _, v in v376.Emitters do
                            v.Emitter.Enabled = false;
                        end;

                        for _, v in v376.Lights do
                            v.Enabled = false;
                        end;

                        v380 = 2;
                        continue;
                    end;

                    if Result and p363.Spark then
                        table.insert(p363.SparkQueue, {
                            Position = Result.Position,
                            Normal = Result.Normal,
                            Direction = v376.Direction,
                            Surface = Result.Instance,
                            SurfaceMaterial = Result.Material,
                            Kind = v376.Light and p363.Effects.NearSpark and "NearSpark" or nil
                        });
                    end;

                    recycle(p363, v376);
                    table.remove(p363.Bullets, i);
                    v377 = i;
                    v380 = 6;
                    continue;
                elseif v380 == 4 then
                    v380 = -1;
                    v377 = i;
                    v379 = 1;
                    v380 = 5;
                    continue;
                elseif v380 == 5 then
                    v380 = -1;
                    v376.Scale = v376.Scale + (v379 - v376.Scale) * v373;
                    local v389 = v376.Origin + v376.Direction * v376.Distance;

                    if Settings.SpreadTime > 0 and v376.Age < Settings.SpreadTime then
                        v389 = v389 - v376.Lateral * (1 - v376.Age / Settings.SpreadTime) ^ 3;
                    end;

                    local Direction = v376.Direction;
                    local v390 = math.abs(Direction.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                    local v391 = CFrame.lookAt(v389, v389 + Direction, v390) * CFrame.Angles(0, 1.5707963267948966, 0);
                    table.insert(v374, v376.Body);
                    table.insert(v375, v391);

                    for _, v in v376.Trails do
                        local v392 = Settings.SlowTrail or v.Lifetime;
                        local math_min_ret = math.min(v392 / v376.Scale + ((Settings.FastTrail or v.Lifetime) - v392) * v376.Scale, 8);

                        if v.Set == nil or math.abs(math_min_ret - v.Set) > v.Set * Settings.TrailStep then
                            v.Set = math_min_ret;
                            v.Trail.Lifetime = math_min_ret;
                        end;
                    end;

                    local v393;

                    if Settings.SlowHeat then
                        v393 = p364 * v376.Scale;
                    else
                        v393 = p364;
                    end;

                    for _, v in v376.Emitters do
                        local v394 = v.TimeScale * (not Settings.SlowHeat and 1 or v376.Scale);

                        if v.Set == nil or math.abs(v394 - v.Set) > v.Set * Settings.TrailStep then
                            v.Set = v394;
                            v.Emitter.TimeScale = v394;
                        end;
                    end;

                    if not v376.Done then
                        for i2, v in p363.Specs do
                            local v395 = (v376.Emit[i2] or 1) + v.Rate * v393;
                            local v396 = v;

                            while v395 >= 1 do
                                emitHeat(p363, v376, v396);
                                v395 = v395 - 1;
                            end;

                            v376.Emit[i2] = v395;
                        end;
                    end;

                    for i2 = #v376.Heats, 1, -1 do
                        local v397 = v376.Heats[i2];
                        local Spec = v397.Spec;
                        v397.Age = v397.Age + v393;
                        local v398 = v397.Age / v397.Duration;
                        local v399;

                        if v398 >= 1 then
                            v399 = i2;

                            for _, v in v397.Decals do
                                v.Transparency = 1;
                            end;

                            v397.Part.Transparency = 1;
                            table.insert(Spec.Pool, v397.Part);
                            table.remove(v376.Heats, v399);
                        else
                            local v400 = 1 - sample(Spec.Curve, v398);
                            local Part = v397.Part;

                            if Spec.Hidden and v400 > 0.995 then
                                if v397.Faded == 1 then
                                    v399 = i2;
                                else
                                    v397.Faded = 1;
                                    v399 = i2;

                                    for _, v in v397.Decals do
                                        v.Transparency = 1;
                                    end;
                                end;
                            else
                                local HeatStep = Settings.HeatStep;
                                local v401 = 1 - (1 - v398) ^ 3;
                                local v402;

                                if Spec.SizeCurve then
                                    v402 = 1 - sample(Spec.SizeCurve, v398);
                                else
                                    v402 = v401;
                                end;

                                if Spec.SpeedCurve then
                                    v401 = travelled(Spec.SpeedCurve, v398);
                                end;

                                if v397.Grow == nil or HeatStep <= math.abs(v402 - v397.Grow) then
                                    v397.Grow = v402;
                                    Part.Size = Spec.FromSize:Lerp(Spec.ToSize, v402);
                                end;

                                if v397.Mesh and (Spec.FromScale and Spec.ToScale) then
                                    if Spec.ScaleCurve then
                                        v402 = 1 - sample(Spec.ScaleCurve, v398);
                                    end;

                                    if v397.Scale == nil or HeatStep <= math.abs(v402 - v397.Scale) then
                                        v397.Scale = v402;
                                        v397.Mesh.Scale = Spec.FromScale:Lerp(Spec.ToScale, v402);
                                    end;
                                end;

                                if Spec.ColorCurve then
                                    local v403 = 1 - sample(Spec.ColorCurve, v398);

                                    if v397.Tint == nil or HeatStep <= math.abs(v403 - v397.Tint) then
                                        v397.Tint = v403;
                                        Part.Color = Spec.FromColor:Lerp(Spec.ToColor, v403);
                                    end;
                                end;

                                if Spec.PartFrom ~= Spec.PartTo then
                                    if Spec.FadeCurve then
                                        v398 = 1 - sample(Spec.FadeCurve, v398);
                                    end;

                                    if v397.Fade == nil or HeatStep <= math.abs(v398 - v397.Fade) then
                                        v397.Fade = v398;
                                        Part.Transparency = Spec.PartFrom + (Spec.PartTo - Spec.PartFrom) * v398;
                                    end;
                                end;

                                if v397.Faded == nil or HeatStep <= math.abs(v400 - v397.Faded) then
                                    v397.Faded = v400;
                                    v399 = i2;

                                    for _, v in v397.Decals do
                                        v.Transparency = v400;
                                    end;
                                else
                                    v399 = i2;
                                end;

                                if v397.Move == nil or HeatStep <= math.abs(v401 - v397.Move) then
                                    v397.Move = v401;
                                    v397.Offset = Spec.From:Lerp(Spec.To, v401) * v397.Roll;
                                end;

                                table.insert(v374, Part);
                                table.insert(v375, v391 * v397.Offset);
                            end;
                        end;
                    end;

                    v380 = 6;
                    continue;
                elseif v380 == 6 then
                    v380 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    if #v374 > 0 then
        workspace:BulkMoveTo(v374, v375, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    for i = #p363.Flashes, 1, -1 do
        local v404 = p363.Flashes[i];
        local v405 = (Time - v404.Start) / v404.Duration;
        local v406;

        if v405 >= 1 or not v404.Light.Parent then
            v404.Light.Enabled = false;
            v404.Light.Brightness = v404.Brightness;
            table.remove(p363.Flashes, i);
            v406 = i;
        else
            v404.Light.Brightness = v404.Brightness * (1 - v405) ^ 3;
            v406 = i;
        end;
    end;

    for i = #p363.Tweens, 1, -1 do
        local v407 = p363.Tweens[i];
        local Spec = v407.Spec;
        local v408 = v407.Duration <= 0 and 1 or (Time - v407.Start) * Spec.Rate / v407.Duration;
        local v409;

        if v408 >= 1 then
            local Object = Spec.Object;
            local Property = Spec.Property;
            local v410;

            if Spec.Reset then
                v410 = Spec.From;
            else
                local From = Spec.From;
                v410 = Spec.To;
                local v411 = 1 - Spec.Samples[33];

                if type(From) == "number" then
                    v410 = From + (v410 - From) * v411;
                elseif v411 < 0.5 then
                    v410 = From or v410;
                end;
            end;

            Object[Property] = v410;
            table.remove(p363.Tweens, i);
            v409 = i;
        else
            local Object = Spec.Object;
            local Property = Spec.Property;
            local From = Spec.From;
            local To = Spec.To;
            local Samples = Spec.Samples;
            local v412 = math.clamp(v408, 0, 1) * 32;
            local math_floor_ret = math.floor(v412);
            local v413;

            if math_floor_ret >= 32 then
                v413 = Samples[33];
            else
                v413 = Samples[math_floor_ret + 1] + (Samples[math_floor_ret + 2] - Samples[math_floor_ret + 1]) * (v412 - math_floor_ret);
            end;

            local v414 = 1 - v413;

            if type(From) == "number" then
                To = From + (To - From) * v414;
            elseif v414 < 0.5 then
                To = From or To;
            end;

            Object[Property] = To;
            v409 = i;
        end;
    end;

    local v415 = #p363.HitQueue;
    local math_max_ret = math.max(Settings.HitPerFrame, 1);

    for i = 1, math.min(v415, math_max_ret) do
        playSpark(p363, table.remove(p363.HitQueue, 1));
        local _ = i;
    end;

    local v416 = #p363.SparkQueue;
    local math_max_ret2 = math.max(Settings.SparkPerFrame, 1);

    for i = 1, math.min(v416, math_max_ret2) do
        playSpark(p363, table.remove(p363.SparkQueue, 1));
        local _ = i;
    end;

    for i = #p363.Sparks, 1, -1 do
        local v417 = p363.Sparks[i];
        local v418;

        if v417.Ends <= Time then
            table.remove(p363.Sparks, i);
            v417.Part.Parent = nil;
            table.insert(p363.Pools[v417.Kind], v417);
            v418 = i;
        else
            v418 = i;
        end;
    end;

    local v419 = os.clock() + Settings.WarmBudget / 1000;

    for _, v in p363.Warm do
        local v420 = v[1];

        while p363.Warmed[v420] < v[2] and os.clock() < v419 do
            if v420 == "Body" then
                stow(p363, (newBody(p363)));
            else
                local v421 = p363.Pools[v420];
                local v422 = newSpark(p363, v420);
                table.insert(v421, v422);
            end;

            local Warmed = p363.Warmed;
            Warmed[v420] = Warmed[v420] + 1;
        end;
    end;

    if p363.Next > #Shots and (#p363.Bullets == 0 and (#p363.Sparks == 0 and (#p363.SparkQueue == 0 and #p363.HitQueue == 0))) or Settings.MaxTime < Time then
        p363.Stop();
    end;
end;

local u423 = {
    Settings = u1
};

function u423.Stop() -- Line: 1687
    -- upvalues: u423 (copy)
    local Current = u423.Current;
    u423.Current = nil;

    if Current then
        Current.Stop();
    end;
end;

function u423.Play(p424) -- Line: 1695
    -- upvalues: u423 (copy), defaults (copy), u1 (copy), child (copy), lightSpark (copy), readHeats (copy), schedule (copy), RunService (copy), cutDue (copy), cutToGuns (copy), step (copy)
    u423.Stop();
    local v425 = defaults();
    local table_clone_ret = table.clone(u1);

    for i, v in p424 or {} do
        if table_clone_ret[i] == nil then
            v425[i] = v;
        else
            table_clone_ret[i] = v;
        end;
    end;

    if not v425.Template then
        warn("BulletTime: workspace.Bullet is missing");

        return nil;
    end;

    if #v425.Muzzles == 0 then
        warn("BulletTime: no muzzle attachments found");

        return nil;
    end;

    local v426 = {};

    for _, v in { v425.Template, v425.Spark, v425.Hit } do
        if typeof(v) == "Instance" then
            table.insert(v426, v);
        end;
    end;

    task.spawn(pcall, game:GetService("ContentProvider").PreloadAsync, game:GetService("ContentProvider"), v426);
    local u427 = child(workspace.Thrown, "BulletTimeFX", "Folder");

    if not u427 then
        u427 = Instance.new("Folder");
        u427.Name = "BulletTimeFX";
        u427.Parent = workspace.Thrown;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "Run";
    Folder.Parent = u427;
    local v428 = { Folder, v425.Template };

    if v425.Spark then
        table.insert(v428, v425.Spark);
    end;

    if v425.Hit then
        table.insert(v428, v425.Hit);
    end;

    for _, v in v425.Ignore or {} do
        table.insert(v428, v);
    end;

    for _, v in { "VoidEmitter_NativePreview", "VoidEmitter_CopyPool" } do
        local v429 = workspace.Terrain:FindFirstChild(v);

        if v429 then
            table.insert(v428, v429);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.RespectCanCollide = true;
    RaycastParams_new_ret.FilterDescendantsInstances = v428;
    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret2.RespectCanCollide = true;
    local Target = v425.Target;

    if Target then
        Target = v425.Target:FindFirstAncestorWhichIsA("Model");

        if not Target or Target:IsA("WorldRoot") then
            Target = nil;
        end;
    end;

    local table_clone_ret2 = table.clone(v428);
    table.insert(table_clone_ret2, Target or v425.Target);
    RaycastParams_new_ret2.FilterDescendantsInstances = table_clone_ret2;
    local v430 = {};

    for _, v in not Target and {} or Target:GetChildren() do
        if v:IsA("BasePart") and (v.Transparency < 1 and v.Name ~= "HumanoidRootPart") then
            table.insert(v430, v);
        end;
    end;

    local v431 = {};

    if table_clone_ret.VictimHit and v425.Hit then
        table.insert(v431, { "Hit", table_clone_ret.HitWarm });
    end;

    if table_clone_ret.GroundSpark and v425.Spark then
        table.insert(v431, { "Spark", table_clone_ret.SparkWarm });
    end;

    if table_clone_ret.GroundSpark and (v425.Spark and table_clone_ret.StreamNearShare > 0) then
        table.insert(v431, { "NearSpark", table_clone_ret.NearSparkWarm });
    end;

    table.insert(v431, { "Body", table_clone_ret.BodyWarm });
    local u432 = {
        Next = 1,
        Turn = 0,
        Time = 0,
        Speed = 1,
        GuideSpeed = 0,
        Released = false,
        Settings = table_clone_ret,
        Template = v425.Template,
        Guide = v425.Guide,
        Muzzles = v425.Muzzles,
        Target = v425.Target,
        CamPart = v425.CamPart,
        Spark = v425.Spark
    };
    local v433 = {
        Spark = v425.Spark,
        Hit = v425.Hit
    };
    local v434;

    if table_clone_ret.GroundSpark then
        v434 = lightSpark(v425.Spark, table_clone_ret);
    else
        v434 = nil;
    end;

    v433.NearSpark = v434;
    u432.Effects = v433;
    u432.Sparks = {};
    u432.SparkQueue = {};
    u432.HitQueue = {};
    u432.Pools = {
        Spark = {},
        Hit = {},
        NearSpark = {}
    };
    u432.Warmed = {
        Spark = 0,
        Hit = 0,
        Body = 0,
        NearSpark = 0
    };
    u432.Warm = v431;
    u432.BodyPool = {};
    u432.Plain = {};
    u432.Flashes = {};
    u432.Tweens = {};
    u432.Folder = Folder;
    u432.Params = RaycastParams_new_ret;
    u432.ThroughParams = RaycastParams_new_ret2;
    u432.VictimParts = v430;
    u432.Specs = readHeats(v425.Template);
    u432.Shots = schedule(table_clone_ret);
    u432.Random = Random.new();
    u432.Bullets = {};
    local u435 = {};
    local u436 = nil;

    function u432.Stop() -- Line: 1817
        -- upvalues: u432 (copy), u436 (ref), Folder (copy), u427 (ref), u423 (ref), u435 (copy)
        if u432.Stopped then
            return;
        end;

        u432.Stopped = true;

        if u436 then
            u436:Disconnect();
        end;

        if u432.CutWatch then
            u432.CutWatch:Disconnect();
        end;

        Folder:Destroy();

        for _, v in u432.Pools do
            table.clear(v);
        end;

        table.clear(u432.BodyPool);

        if u427.Parent and #u427:GetChildren() == 0 then
            u427:Destroy();
        end;

        if u423.Current == u435 then
            u423.Current = nil;
        end;
    end;

    u435.Stop = u432.Stop;
    local success, result = pcall(function() -- Line: 1843
        -- upvalues: RunService (ref)
        return RunService.PreRender;
    end);

    if success and (result and (table_clone_ret.AimAtCamera and table_clone_ret.CutFrame)) then
        u432.CutWatch = result:Connect(function() -- Line: 1847
            -- upvalues: u432 (copy), cutDue (ref), cutToGuns (ref)
            if u432.Cut or u432.Stopped then
                u432.CutWatch:Disconnect();

                return;
            end;

            local v437 = u432;
            local Settings = v437.Settings;

            if not v437.Cut and (Settings.AimAtCamera and (Settings.CutFrame and v437.CamPart)) then
                if not v437.CamPart.Parent then
                    return;
                end;

                if cutDue(v437) then
                    cutToGuns(v437);
                end;
            end;
        end);
    end;

    function u435.SetSpeed(p438) -- Line: 1855
        -- upvalues: u432 (copy)
        u432.Speed = math.max(p438, 0);
    end;

    u423.Current = u435;
    u436 = RunService.Heartbeat:Connect(function(p439) -- Line: 1859
        -- upvalues: u432 (copy), step (ref)
        if u432.Speed <= 0 then
            return;
        end;

        local success2, result2 = pcall(step, u432, p439 * u432.Speed);

        if not success2 then
            warn("BulletTime: " .. tostring(result2));
            u432.Stop();
        end;
    end);

    return u435;
end;

return u423;