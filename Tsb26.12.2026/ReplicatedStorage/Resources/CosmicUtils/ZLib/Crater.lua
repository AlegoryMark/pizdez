-- ModuleScript: Crater
-- Path: ReplicatedStorage/Resources/CosmicUtils/ZLib/Crater

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local v1 = {};
local Map = workspace:WaitForChild("Map");
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { Map };
RaycastParams_new_ret.IgnoreWater = true;

local function setCollisionGroupSafe(u2: userdata, p3: string?) -- Line: 24
    local u4 = p3 or "Default";

    if not pcall(function() -- Line: 26
        -- upvalues: u2 (copy), u4 (copy)
        u2.CollisionGroup = u4;
    end) then
        u2.CollisionGroup = "Default";
    end;
end;

local function createRockPart(p5, p6, p7, p8) -- Line: 34
    local Children = script:GetChildren();
    local v9 = nil;

    if #Children > 0 then
        local v10 = Children[math.random(1, #Children)];

        if v10 and v10:IsA("BasePart") then
            v9 = v10:Clone();
        end;
    end;

    local u11 = v9 or Instance.new("Part");
    u11.Size = p5;
    u11.Material = p6 or Enum.Material.Slate;
    u11.Color = p7 or Color3.fromRGB(100, 100, 100);
    u11.Anchored = false;
    u11.CollisionGroup = "nocol";
    u11.CanCollide = true;
    u11.CanQuery = false;
    u11.CanTouch = true;
    u11.CastShadow = true;
    u11.Massless = false;
    u11.TopSurface = Enum.SurfaceType.Smooth;
    u11.BottomSurface = Enum.SurfaceType.Smooth;
    local u12 = p8 or "Default";

    if not pcall(function() -- Line: 26
        -- upvalues: u11 (copy), u12 (copy)
        u11.CollisionGroup = u12;
    end) then
        u11.CollisionGroup = "Default";
    end;

    return u11;
end;

local function parseOrigin(p13) -- Line: 67
    if typeof(p13) == "CFrame" then
        return p13;
    end;

    if typeof(p13) == "Vector3" then
        return CFrame.new(p13);
    end;

    if typeof(p13) == "Instance" and p13:IsA("BasePart") then
        return p13.CFrame;
    end;

    return CFrame.new(0, 0, 0);
end;

local function parseDirection(p14, p15) -- Line: 79
    if typeof(p14) == "Vector3" then
        return p14.Magnitude == 0 and Vector3.new(0, 1, 0) or p14.Unit;
    end;

    if typeof(p14) == "CFrame" then
        return p14.LookVector;
    end;

    if typeof(p14) == "string" then
        local v16 = p14:lower();

        if v16 == "front" then
            return p15.LookVector;
        end;

        if v16 == "back" then
            return -p15.LookVector;
        end;

        if v16 == "left" then
            return -p15.RightVector;
        end;

        if v16 == "right" then
            return p15.RightVector;
        end;

        if v16 == "up" then
            return p15.UpVector;
        end;

        if v16 == "down" then
            return -p15.UpVector;
        end;

        if v16 == "all" then
            local v17 = math.random() - 0.5;
            local v18 = math.random() - 0.5;
            local v19 = math.random() - 0.5;
            local Vector3_new_ret = Vector3.new(v17, v18, v19);

            return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
        end;
    end;

    return p15 and p15.LookVector or Vector3.new(0, 1, 0);
end;

local function reflect(p20, p21, p22) -- Line: 101
    local v23 = p20:Dot(p21);

    return p20 - (1 + p22) * v23 * p21;
end;

local function applySurfaceFromHit(p24: userdata, p25, p26: any, p27) -- Line: 106
    if not (p25 and p25.Instance) then
        p24.Material = p26;
        p24.Color = p27;

        return;
    end;

    local Instance2 = p25.Instance;

    if Instance2:IsA("BasePart") then
        p24.Material = Instance2.Material;
        p24.Color = Instance2.Color;

        return;
    end;

    p24.Material = p25.Material;
    p24.Color = p27;
end;

local function fadeAndDestroy(p28: userdata, p29: number) -- Line: 122
    -- upvalues: TweenService (copy)
    if not (p28 and p28.Parent) then
        return;
    end;

    local v30 = TweenService:Create(p28, TweenInfo.new(p29, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = Vector3.new(0, 0, 0),
        Transparency = 1
    });
    v30:Play();
    v30.Completed:Wait();

    if p28 then
        p28:Destroy();
    end;
end;

local function rayDown(p31: vector, p32: number) -- Line: 134
    -- upvalues: RaycastParams_new_ret (copy)
    return workspace:Raycast(p31, Vector3.new(0, -p32, 0), RaycastParams_new_ret);
end;

local function snapToGround(p33: vector, p34: number) -- Line: 138
    -- upvalues: RaycastParams_new_ret (copy)
    local v35 = p33 + Vector3.new(0, p34 + 0.5, 0);
    local v36 = workspace:Raycast(v35, Vector3.new(0, -(p34 + 120), 0), RaycastParams_new_ret);

    if v36 and v36.Position then
        return v36.Position + Vector3.new(0, p34, 0), v36.Normal;
    end;

    return nil, nil;
end;

local function getRestCFrame(p37: vector, p38: vector, p39: vector, p40: string?) -- Line: 146
    local Vector3_new_ret = Vector3.new(p39.X, 0, p39.Z);
    local CFrame_lookAt_ret = CFrame.lookAt(p37, p37 + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit), p38);
    local v41 = (p40 or "right"):lower();

    return CFrame_lookAt_ret * CFrame.Angles(0, 0, v41 == "flat" and 0 or (v41 == "right" and -1.5707963267948966 or (v41 == "left" and 1.5707963267948966 or 0)));
end;

local function simulateFlyingRockEditMode(p42: userdata, p43: vector, p44: vector, p45, p46: vector, p47: vector, p48: any) -- Line: 164
    -- upvalues: RaycastParams_new_ret (copy), getRestCFrame (copy), TweenService (copy), fadeAndDestroy (copy)
    local v49 = p48.Gravity or workspace.Gravity;
    local v50 = p48.Drag or 0.15;
    local v51 = p48.Bounciness or 0.25;
    local v52 = p48.Friction or 0.2;
    local v53 = p48.MinSpeed or 1.2;
    local v54 = p48.MaxBounces or 5;
    local v55 = p48.Lifetime or 1;
    local v56 = p48.FadeTime or 0.35;
    local v57 = p48.HardLifetime or 12;
    local v58 = p48.Substeps or 3;
    local v59 = p48.LandSide or "right";
    local v60 = p48.RestTweenTime or 0.12;
    local done = p48.done;
    local v61 = p42.Size.Y * 0.5;
    local os_clock_ret = os.clock();
    local os_clock_ret2 = os.clock();
    local v62 = 0;
    local v63 = false;

    while p42 and p42.Parent do
        local os_clock_ret3 = os.clock();
        local v64 = os_clock_ret3 - os_clock_ret2;

        if v64 <= 0 then
            task.wait();
        else
            v63 = v57 <= os_clock_ret3 - os_clock_ret and true or v63;
            local v65 = (v64 > 0.05 and 0.05 or v64) / v58;

            for i = 1, v58 do
                if v63 then
                    break;
                end;

                p44 = (p44 + Vector3.new(0, -v49, 0) * v65) * math.max(0, 1 - v50 * v65);
                local v66 = p44 * v65;
                local v67;

                if v66.Magnitude > 0 then
                    v67 = workspace:Raycast(p43, v66, RaycastParams_new_ret);
                else
                    v67 = nil;
                end;

                if v67 then
                    local Normal = v67.Normal;
                    p43 = v67.Position + Normal * 0.03;
                    local v68 = p44:Dot(Normal);
                    local v69 = p44 - (1 + v51) * v68 * Normal;
                    local v70 = v69:Dot(Normal);
                    p44 = Normal * v70 + (v69 - Normal * v70) * (1 - v52);
                    v62 = v62 + 1;

                    if v54 <= v62 then
                        v63 = true;
                        break;
                    end;
                else
                    p43 = p43 + v66;
                end;

                local v71 = p46 * v65;

                if v71.Magnitude > 0 then
                    p45 = p45 * CFrame.fromAxisAngle(v71.Unit, v71.Magnitude);
                end;

                p42.CFrame = CFrame.new(p43) * p45;
                local _ = i;
            end;

            if v63 then
                break;
            end;

            if p44.Magnitude < v53 then
                local v72 = p43 + Vector3.new(0, v61 + 0.5, 0);
                local v73 = workspace:Raycast(v72, Vector3.new(0, -(v61 + 120), 0), RaycastParams_new_ret);
                local v74;

                if v73 and v73.Position then
                    v74 = v73.Position + Vector3.new(0, v61, 0);
                    local _ = v73.Normal;
                else
                    v74 = nil;
                end;

                if v74 then
                    break;
                end;
            end;

            task.wait();
        end;

        os_clock_ret2 = os_clock_ret3;
    end;

    if p42 and p42.Parent then
        local v75 = p42.Position + Vector3.new(0, v61 + 0.5, 0);
        local v76 = workspace:Raycast(v75, Vector3.new(0, -(v61 + 120), 0), RaycastParams_new_ret);
        local v77, v78;

        if v76 and v76.Position then
            v77 = v76.Position + Vector3.new(0, v61, 0);
            v78 = v76.Normal;
        else
            v77 = nil;
            v78 = nil;
        end;

        if v77 and v78 then
            local v79 = getRestCFrame(v77, v78, p47, v59);
            p42.Anchored = true;
            p42.CanCollide = false;
            p42.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            p42.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

            if done then
                done(v79);
            end;

            local v80 = TweenService:Create(p42, TweenInfo.new(v60, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = v79
            });
            v80:Play();
            v80.Completed:Wait();
        end;

        if v55 and v55 > 0 then
            task.wait(v55);
        end;

        fadeAndDestroy(p42, v56);
    end;
end;

local function spawnOneRock(u81, p82, p83, p84) -- Line: 278
    -- upvalues: createRockPart (copy), RaycastParams_new_ret (copy), RunService (copy), Map (copy), getRestCFrame (copy), TweenService (copy), fadeAndDestroy (copy), simulateFlyingRockEditMode (copy)
    local v85 = u81.MinSize or Vector3.new(0.15, 0.15, 0.15);
    local v86 = u81.MaxSize or Vector3.new(0.5, 0.5, 0.5);
    local math_random_ret = math.random(u81.SpeedMin or (u81.Speed or 35), u81.SpeedMax or (u81.Speed or 35));
    local v87 = u81.Material or Enum.Material.Slate;
    local v88 = u81.Color or Color3.fromRGB(100, 100, 100);
    local math_rad_ret = math.rad(u81.SpreadAngle or 45);
    local v89 = u81.SpinAmount or 10;
    local v90 = u81.CollisionGroup or "nocol";
    local u91 = u81.FadeTime or 0.35;
    local v92 = u81.HardLifetime or 12;
    local u93 = u81.Lifetime or 1;
    local u94 = u81.MaxBounces or 5;
    local u95 = u81.LandSide or "right";
    local u96 = u81.RestTweenTime or 0.12;
    local v97 = math.random() * (v86.X - v85.X) + v85.X;
    local v98 = math.random() * (v86.Y - v85.Y) + v85.Y;
    local v99 = math.random() * (v86.Z - v85.Z) + v85.Z;
    local Vector3_new_ret = Vector3.new(v97, v98, v99);
    local u100 = createRockPart(Vector3_new_ret, v87, v88, v90);

    if u100 then
        local v101 = (math.random() - 0.5) * 0.2;
        local v102 = (math.random() - 0.5) * 0.2;
        local v103 = (math.random() - 0.5) * 0.2;
        local Vector3_new_ret2 = Vector3.new(v101, v102, v103);
        local u104 = p82.Position + Vector3_new_ret2;
        local v105 = workspace:Raycast(u104 + Vector3.new(0, 6, 0), Vector3.new(0, -100, 0), RaycastParams_new_ret);

        if v105 and v105.Position then
            if v105 and v105.Instance then
                local Instance2 = v105.Instance;

                if Instance2:IsA("BasePart") then
                    u100.Material = Instance2.Material;
                    u100.Color = Instance2.Color;
                else
                    u100.Material = v105.Material;
                    u100.Color = v88;
                end;
            else
                u100.Material = v87;
                u100.Color = v88;
            end;

            u104 = v105.Position + Vector3.new(0, Vector3_new_ret.Y / 2, 0);
        end;

        local CFrame_Angles = CFrame.Angles;
        local math_random_ret2 = math.random(0, 360);
        local math_rad_ret2 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(0, 360);
        local math_rad_ret3 = math.rad(math_random_ret3);
        local math_random_ret4 = math.random(0, 360);
        local u106 = CFrame_Angles(math_rad_ret2, math_rad_ret3, (math.rad(math_random_ret4)));
        u100.CFrame = CFrame.new(u104) * u106;
        u100.Parent = p84;
        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ((math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret);
        local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), p83) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
        local u107 = LookVector * math_random_ret;
        local v108 = (math.random() - 0.5) * v89;
        local v109 = (math.random() - 0.5) * v89;
        local v110 = (math.random() - 0.5) * v89;
        local Vector3_new_ret3 = Vector3.new(v108, v109, v110);

        if RunService:IsRunning() then
            u100.Anchored = false;
            u100.CanCollide = true;
            u100.AssemblyLinearVelocity = u107;
            u100.AssemblyAngularVelocity = Vector3_new_ret3;
            local u111 = 0;
            local u112 = false;
            local u113 = nil;
            u113 = u100.Touched:Connect(function(p114) -- Line: 350
                -- upvalues: u112 (ref), Map (ref), u111 (ref), u94 (copy), u113 (ref), u100 (copy), RaycastParams_new_ret (ref), getRestCFrame (ref), LookVector (copy), u95 (copy), TweenService (ref), u96 (copy), u93 (copy), fadeAndDestroy (ref), u91 (copy)
                if u112 then
                    return;
                end;

                if not (p114 and p114:IsA("BasePart")) then
                    return;
                end;

                if not p114:IsDescendantOf(Map) then
                    return;
                end;

                u111 = u111 + 1;

                if u94 <= u111 then
                    u112 = true;

                    if u113 then
                        u113:Disconnect();
                    end;

                    local v115 = u100.Size.Y * 0.5;
                    local v116 = u100.Position + Vector3.new(0, v115 + 0.5, 0);
                    local v117 = workspace:Raycast(v116, Vector3.new(0, -(v115 + 120), 0), RaycastParams_new_ret);
                    local v118, v119;

                    if v117 and v117.Position then
                        v118 = v117.Position + Vector3.new(0, v115, 0);
                        v119 = v117.Normal;
                    else
                        v118 = nil;
                        v119 = nil;
                    end;

                    if v118 and v119 then
                        local v120 = getRestCFrame(v118, v119, LookVector, u95);
                        u100.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        u100.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        u100.Anchored = true;
                        u100.CanCollide = false;
                        TweenService:Create(u100, TweenInfo.new(u96, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = v120
                        }):Play();
                    end;

                    task.delay(u93, function() -- Line: 371
                        -- upvalues: u100 (ref), fadeAndDestroy (ref), u91 (ref)
                        if u100 and u100.Parent then
                            fadeAndDestroy(u100, u91);
                        end;
                    end);
                end;
            end);
            task.delay(v92, function() -- Line: 379
                -- upvalues: u100 (copy), u113 (ref), fadeAndDestroy (ref), u91 (copy)
                if u100 and u100.Parent then
                    if u113 then
                        u113:Disconnect();
                    end;

                    fadeAndDestroy(u100, u91);
                end;
            end);
        else
            u100.Anchored = true;
            u100.CanCollide = false;
            task.spawn(function() -- Line: 388
                -- upvalues: simulateFlyingRockEditMode (ref), u100 (copy), u104 (ref), u107 (copy), u106 (copy), Vector3_new_ret3 (copy), LookVector (copy), u81 (copy)
                simulateFlyingRockEditMode(u100, u104, u107, u106, Vector3_new_ret3, LookVector, u81);
            end);
        end;

        return u100;
    end;
end;

function v1.FlyingRocks(p121) -- Line: 396
    -- upvalues: parseOrigin (copy), parseDirection (copy), spawnOneRock (copy)
    local v122 = p121 or {};
    local v123 = v122.Direction or "Up";
    local v124 = v122.Parent or (workspace:FindFirstChild("Thrown") or workspace);
    local v125 = v122.Offset or Vector3.new(0, 0, 0);
    local v126 = v122.Duration or 0;
    local v127 = v122.Rate or 10;
    local v128 = {};

    if v126 > 0 then
        local v129 = os.clock() + v126;

        while os.clock() < v129 do
            local v130 = parseOrigin(v122.Origin) * CFrame.new(v125);
            spawnOneRock(v122, v130, parseDirection(v123, v130), v124);
            task.wait(1 / v127);
        end;
    else
        for i = 1, v122.Amount or 6 do
            local v131 = parseOrigin(v122.Origin) * CFrame.new(v125);
            local v132 = spawnOneRock(v122, v131, parseDirection(v123, v131), v124);
            table.insert(v128, v132);
            local _ = i;
        end;
    end;

    return v128;
end;

local Random_new_ret = Random.new();

local function applySurfaceProps(p133: userdata, p134, p135: table, p136: boolean) -- Line: 429
    if not (p136 and (p134 and p134.Instance)) then
        if p135.materialOverride then
            p133.Material = p135.materialOverride;
        end;

        if p135.colorOverride then
            p133.Color = p135.colorOverride;
        end;

        if p135.transparencyOverride then
            p133.Transparency = p135.transparencyOverride;
        end;

        if p135.reflectanceOverride then
            p133.Reflectance = p135.reflectanceOverride;
        end;

        return;
    end;

    local Instance2 = p134.Instance;

    if not Instance2:IsA("BasePart") then
        p133.Material = p134.Material;
        p133.Color = p135.colorOverride or Color3.fromRGB(127, 127, 127);

        return;
    end;

    p133.Material = Instance2.Material;
    p133.Color = Instance2.Color;
    p133.Transparency = Instance2.Transparency;
    p133.Reflectance = Instance2.Reflectance;
end;

function v1.GroundRocks(p137: table) -- Line: 487
    -- upvalues: RaycastParams_new_ret (copy), Random_new_ret (copy), applySurfaceProps (copy), TweenService (copy), Debris (copy)
    local v138 = {
        showTime = 0.25,
        hideTime = 3,
        easingStyle = Enum.EasingStyle.Quad,
        easingDirection = Enum.EasingDirection.Out,
        trailGrowTime = 0.1,
        trailShrinkTime = 0.3,
        startAngleDeg = 11,
        placementRayLength = 10,
        baseOffsetHeight = 5,
        baseOffsetCFrame = CFrame.Angles(-1.5707963267948966, 0, 0),
        maxRockRotation = 0.7,
        sizeJitter = {
            x = NumberRange.new(0.6, 1.1),
            y = NumberRange.new(0.9, 1),
            z = NumberRange.new(0.9, 1.4)
        },
        rotationJitter = {
            x = NumberRange.new(-0.7, -0.4),
            y = NumberRange.new(-0.1, 0.1),
            z = NumberRange.new(-0.1, 0.2)
        },
        lingerTime = NumberRange.new(7, 9),
        shrinkFactor = 0.5,
        hideDepthMultiplier = 1,
        anchored = true,
        canCollide = true,
        canQuery = true,
        canTouch = true,
        castShadow = true,
        collisionGroup = "Default",
        useSurfaceAppearance = true,
        colorOverride = nil,
        materialOverride = nil,
        transparencyOverride = nil,
        reflectanceOverride = nil,
        finalSizeScalar = NumberRange.new(0.5, 1),
        growTime = 0.1,
        shrinkDelay = NumberRange.new(3, 4),
        shrinkTime = 0.3,
        TrailuseSurfaceAppearance = true,
        TrailcolorOverride = nil,
        TrailmaterialOverride = nil,
        TrailtransparencyOverride = nil,
        TrailreflectanceOverride = nil
    };

    if p137.config then
        for i, v in pairs(p137.config) do
            if v138[i] ~= nil then
                v138[i] = v;
            end;
        end;
    end;

    local v139 = workspace:Raycast(p137.origin, p137.direction, RaycastParams_new_ret);

    if not v139 then
        return {};
    end;

    local startAngleDeg = v138.startAngleDeg;
    local v140 = 360 / p137.amount;
    local v141 = {};

    for i = 1, p137.amount do
        local v142 = CFrame.lookAt(v139.Position, v139.Position + v139.Normal) * v138.baseOffsetCFrame * CFrame.fromEulerAnglesXYZ(0, math.rad(startAngleDeg), 0) * CFrame.new(p137.radius / 2 + p137.radius / 15, p137.offsetHeight or v138.baseOffsetHeight, 0);
        startAngleDeg = startAngleDeg + v140;
        local v143 = workspace:Raycast(v142.Position, -v139.Normal * v138.placementRayLength, RaycastParams_new_ret);
        local v144;

        if v143 then
            local v145 = p137.size.X * Random_new_ret:NextNumber(v138.sizeJitter.x.Min, v138.sizeJitter.x.Max);
            local v146 = p137.size.Y * Random_new_ret:NextNumber(v138.sizeJitter.y.Min, v138.sizeJitter.y.Max);
            local v147 = p137.size.Z * Random_new_ret:NextNumber(v138.sizeJitter.z.Min, v138.sizeJitter.z.Max);
            local Vector3_new_ret = Vector3.new(v145, v146, v147);
            local v148 = v143.Normal * (p137.size.Y * Random_new_ret:NextNumber(0.325, 0.45));
            local CFrame_lookAt_ret = CFrame.lookAt(v143.Position - v148, v139.Position, v139.Normal);
            local v149 = p137.maxRotation or v138.maxRockRotation;
            local v150 = Random_new_ret:NextNumber(v138.rotationJitter.x.Min, v138.rotationJitter.x.Max);
            local math_clamp_ret = math.clamp(v150, -v149, v149);
            local v151 = CFrame_lookAt_ret * CFrame.Angles(math_clamp_ret, Random_new_ret:NextNumber(v138.rotationJitter.y.Min, v138.rotationJitter.y.Max), Random_new_ret:NextNumber(v138.rotationJitter.z.Min, v138.rotationJitter.z.Max));
            local v152 = v151 + v143.Normal * -Vector3_new_ret.Y / 2;
            local Part = Instance.new("Part");
            Part.Size = Vector3_new_ret;
            Part.CFrame = v152;
            Part.Anchored = v138.anchored;
            Part.CanCollide = v138.canCollide;
            Part.CanQuery = v138.canQuery;
            Part.CanTouch = v138.canTouch;
            Part.CastShadow = v138.castShadow;
            applySurfaceProps(Part, v143, v138, v138.useSurfaceAppearance);
            Part.Parent = workspace:FindFirstChild("Ignore") or (workspace:FindFirstChild("Thrown") or workspace);
            local u153 = v138.collisionGroup or "Default";

            if not pcall(function() -- Line: 26
                -- upvalues: Part (copy), u153 (copy)
                Part.CollisionGroup = u153;
            end) then
                Part.CollisionGroup = "Default";
            end;

            table.insert(v141, Part);
            TweenService:Create(Part, TweenInfo.new(v138.showTime), {
                Position = v151.Position
            }):Play();
            local v154 = Random_new_ret:NextNumber(v138.lingerTime.Min, v138.lingerTime.Max);
            local v155 = v151 + v143.Normal * -(Vector3_new_ret.Y * v138.hideDepthMultiplier);
            local TweenInfo_new_ret = TweenInfo.new(v138.hideTime, v138.easingStyle, v138.easingDirection);
            local TweenInfo_new_ret2 = TweenInfo.new(v138.hideTime, v138.easingStyle, v138.easingDirection);
            local u156 = TweenService:Create(Part, TweenInfo_new_ret, {
                Position = v155.Position
            });
            local u157 = TweenService:Create(Part, TweenInfo_new_ret2, {
                Size = Part.Size * v138.shrinkFactor
            });
            task.delay(v154, function() -- Line: 607
                -- upvalues: u156 (copy), u157 (copy), Debris (ref), Part (copy), TweenInfo_new_ret (copy)
                u156:Play();
                u157:Play();
                Debris:AddItem(Part, TweenInfo_new_ret.Time);
            end);
            v144 = i;
        else
            v144 = i;
        end;
    end;

    return v141;
end;

return v1;