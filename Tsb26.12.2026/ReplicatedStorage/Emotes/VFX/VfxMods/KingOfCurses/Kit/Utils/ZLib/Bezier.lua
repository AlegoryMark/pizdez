-- ModuleScript: Bezier
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/ZLib/Bezier

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");

local function cubicBezier(p1: vector, p2: vector, p3: vector, p4: vector, p5: number) -- Line: 7
    local v6 = 1 - p5;

    return v6 * v6 * v6 * p1 + v6 * v6 * 3 * p5 * p2 + v6 * 3 * (p5 * p5) * p3 + p5 * p5 * p5 * p4;
end;

local function randomUnitVector() -- Line: 12
    local v7 = math.random() * 2 - 1;
    local v8 = math.random() * 2 - 1;
    local v9 = math.random() * 2 - 1;
    local Vector3_new_ret = Vector3.new(v7, v8, v9);

    return Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit;
end;

local function expDamp(p10: vector, p11: number, p12: number) -- Line: 23
    if p11 <= 0 then
        return p10;
    end;

    return p10 * math.exp(-p11 * p12);
end;

local function parseDirection(p13, p14: any) -- Line: 31
    local v15 = typeof(p14);

    if v15 == "Vector3" then
        if p14.Magnitude < 1e-6 then
            return p13.LookVector;
        end;

        return p14.Unit;
    end;

    if v15 == "string" then
        local string_lower_ret = string.lower(p14);

        if string_lower_ret == "front" or string_lower_ret == "forward" then
            return p13.LookVector;
        end;

        if string_lower_ret == "back" or string_lower_ret == "backward" then
            return -p13.LookVector;
        end;

        if string_lower_ret == "right" then
            return p13.RightVector;
        end;

        if string_lower_ret == "left" then
            return -p13.RightVector;
        end;

        if string_lower_ret == "up" then
            return p13.UpVector;
        end;

        if string_lower_ret == "down" then
            return -p13.UpVector;
        end;

        if string_lower_ret == "random" then
            local v16 = math.random() - 0.5;
            local v17 = math.random() - 0.5;
            local v18 = math.random() - 0.5;
            local Vector3_new_ret = Vector3.new(v16, v17, v18);

            return (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit;
        end;
    end;

    error("BezierLightning: \'direction\' must be Vector3 or one of: front, back, left, right, up, down, random");
end;

local function resolveRangeDegrees(p19) -- Line: 65
    if typeof(p19) ~= "table" or #p19 < 2 then
        return typeof(p19) ~= "number" and 0 or p19;
    end;

    local v20 = p19[1];
    local v21 = p19[2];

    if v21 >= v20 then
        local v22 = v21;
        v21 = v20;
        v20 = v22;
    end;

    return v21 + (v20 - v21) * math.random();
end;

local function randomSpread(p23: vector, p24: any) -- Line: 82
    local v25;

    if typeof(p24) == "table" and #p24 >= 2 then
        local v26 = p24[1];
        local v27 = p24[2];

        if v27 >= v26 then
            local v28 = v27;
            v27 = v26;
            v26 = v28;
        end;

        v25 = v27 + (v26 - v27) * math.random();
    else
        v25 = typeof(p24) ~= "number" and 0 or p24;
    end;

    if v25 <= 0 then
        return p23.Magnitude < 1e-6 and Vector3.new(0, 0, -1) or p23.Unit;
    end;

    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local Vector3_new_ret = Vector3.new(math_random_ret, math_random_ret2, math.random());
    local Unit = (Vector3_new_ret.Magnitude < 1e-6 and Vector3.new(0, 1, 0) or Vector3_new_ret).Unit;
    local v29 = (math.random() - 0.5) * 2 * v25;
    local math_rad_ret = math.rad(v29);

    return CFrame.fromAxisAngle(Unit, math_rad_ret):VectorToWorldSpace(p23.Magnitude < 1e-6 and Vector3.new(0, 0, -1) or p23.Unit).Unit;
end;

local function perpendicular(p30: vector) -- Line: 101
    local v31 = p30.Magnitude < 1e-6 and Vector3.new(0, 0, -1) or p30.Unit;
    local v32 = v31:Cross(math.abs(v31.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));

    if v32.Magnitude < 1e-6 then
        v32 = v31:Cross(Vector3.new(0, 0, -1));
    end;

    local Unit = v32.Unit;
    local v33 = Unit:Cross(v31);

    return Unit, v33.Magnitude < 1e-6 and Vector3.new(0, 1, 0) or v33.Unit;
end;

local function makeBoltInstance(p34: userdata, p35: userdata, p36: boolean) -- Line: 118
    local v37 = p34:Clone();
    v37.Parent = p35;
    local v38;

    if typeof(v37) == "Instance" and v37:IsA("BasePart") then
        v38 = v37;
    else
        v38 = v37:FindFirstChildWhichIsA("BasePart", true);
    end;

    if not v38 then
        v37:Destroy();
        error("BezierLightning: template must be a Part or contain a Part");
    end;

    v38.Anchored = true;
    v38.CanCollide = p36;
    v38.CanQuery = false;
    v38.CanTouch = false;

    return v37, v38;
end;

local function warpTime(p39: number) -- Line: 143
    return p39 * p39 * (3 - p39 * 2);
end;

local function lookAt(p40: vector, p41: vector) -- Line: 147
    if (p41 - p40).Magnitude < 1e-6 then
        return CFrame.new(p40);
    end;

    return CFrame.lookAt(p40, p41);
end;

local function getBezierFrameAndBasis(p42: number, p43: vector, p44: vector, p45: vector, p46: vector) -- Line: 155
    local v47 = 1 - p42;
    local v48 = v47 * v47;
    local v49 = p42 * p42;
    local v50 = p43 * (v48 * v47) + p44 * (v48 * 3 * p42) + p45 * (v47 * 3 * v49) + p46 * (v49 * p42);
    local v51 = (p44 - p43) * (v48 * 3) + (p45 - p44) * (v47 * 6 * p42) + (p46 - p45) * (v49 * 3);

    if v51.Magnitude < 0.001 then
        if p42 < 0.5 then
            v51 = p44 - p43;
        else
            v51 = p46 - p45;
        end;

        if v51.Magnitude < 0.001 then
            local v52 = p46 - p43;
            v51 = v52.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v52;
        end;
    end;

    local Unit = v51.Unit;
    local v53 = Unit:Cross(Vector3.new(0, 1, 0));

    if v53.Magnitude < 0.0001 then
        v53 = Unit:Cross(Vector3.new(0, 0, -1));
    end;

    local Unit2 = v53.Unit;
    local v54 = Unit2:Cross(Unit);
    local v55 = v54.Magnitude < 1e-6 and Vector3.new(0, 1, 0) or v54.Unit;

    return CFrame.lookAt(v50, v50 + Unit), Unit2, v55, Unit;
end;

return {
    Charge = function(u56, p57: table) -- Line: 231, Name: Charge
        -- upvalues: RunService (copy), TweenService (copy), getBezierFrameAndBasis (copy), Debris (copy)
        local v58 = typeof(u56) == "CFrame";
        assert(v58, "TargetCFrame is not a CFrame");
        local v59;

        if p57 then
            v59 = typeof(p57) == "table";
        else
            v59 = p57;
        end;

        assert(v59, "Properties table required");
        local v60 = p57.ParticleTemplate and p57.ParticleTemplate:IsA("BasePart");
        assert(v60, "ParticleTemplate must be a BasePart");
        local v61 = {
            Count = 30,
            SpawnRadius = 20,
            MinDuration = 0.8,
            MaxDuration = 1.5,
            Lifetime = 1,
            ControlPointHeight = 15,
            RandomControlOffset = 8,
            SpawnDelay = 0.05,
            SwirlStrength = 0,
            Speed = 1,
            WorldAcceleration = Vector3.new(0, 0, 0),
            InitialVelocity = Vector3.new(0, 0, 0),
            Drag = 0,
            Noise = 0,
            NoiseFrequency = 0,
            RandomRotation = false,
            AlignToTangent = true,
            Loop = false,
            EmitOnCreate = true,
            SpiralBeforeTravel = false,
            SpiralTime = 1,
            SpiralRadius = 15,
            SpiralSpeed = 6.283185307179586,
            SpiralHeight = 0,
            SpiralInward = true,
            Parent = workspace:WaitForChild("Thrown"),
            EasingStyle = Enum.EasingStyle.Quart,
            EasingDirection = Enum.EasingDirection.Out,
            RotationSpeedRange = NumberRange.new(-45, 45)
        };
        local table_clone_ret = table.clone(v61);

        for i, v in pairs(p57) do
            if v ~= nil then
                table_clone_ret[i] = v;
            end;
        end;

        local v62 = table_clone_ret.Parent and typeof(table_clone_ret.Parent) == "Instance";
        assert(v62, "Parent required");
        local SpawnDelay = table_clone_ret.SpawnDelay;
        local Parent = table_clone_ret.Parent;
        local ParticleTemplate = p57.ParticleTemplate;

        for i = 1, table_clone_ret.Count do
            task.spawn(function() -- Line: 283
                -- upvalues: SpawnDelay (copy), i (copy), ParticleTemplate (copy), Parent (copy), table_clone_ret (copy), u56 (copy), RunService (ref), TweenService (ref), getBezierFrameAndBasis (ref), Debris (ref)
                if SpawnDelay > 0 then
                    task.wait((i - 1) * SpawnDelay);
                end;

                local u63 = ParticleTemplate:Clone();
                u63.Anchored = true;
                u63.CanCollide = false;
                u63.CanTouch = false;
                u63.CanQuery = false;
                u63.Massless = true;
                u63.Parent = Parent;
                local v64 = math.random() * 2 - 1;
                local v65 = math.random() * 2 - 1;
                local v66 = math.random() * 2 - 1;
                local Vector3_new_ret = Vector3.new(v64, v65, v66);
                local v67 = (Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit) * (math.random() * table_clone_ret.SpawnRadius);
                u63.CFrame = CFrame.new(u56.Position + v67);

                if table_clone_ret.SpiralBeforeTravel then
                    local os_clock_ret = os.clock();

                    while true do
                        local v68 = os.clock() - os_clock_ret;
                        local math_clamp_ret = math.clamp(v68 / table_clone_ret.SpiralTime, 0, 1);

                        if math_clamp_ret >= 1 then
                            break;
                        end;

                        local v69;

                        if table_clone_ret.SpiralInward then
                            v69 = table_clone_ret.SpiralRadius * (1 - math_clamp_ret);
                        else
                            v69 = table_clone_ret.SpiralRadius;
                        end;

                        local v70 = v68 * table_clone_ret.SpiralSpeed;
                        local v71 = math.cos(v70) * v69;
                        local v72 = math.sin(v70) * v69;
                        local v73 = u56.Position + Vector3.new(v71, table_clone_ret.SpiralHeight * math_clamp_ret, v72);

                        if table_clone_ret.AlignToTangent then
                            local v74 = -math.sin(v70);
                            local math_cos_ret = math.cos(v70);
                            local Vector3_new_ret2 = Vector3.new(v74, 0, math_cos_ret);
                            u63.CFrame = CFrame.lookAt(v73, v73 + (Vector3_new_ret2.Magnitude < 1e-6 and Vector3.new(0, 0, 1) or Vector3_new_ret2));
                        else
                            u63.CFrame = CFrame.new(v73);
                        end;

                        RunService.Heartbeat:Wait();
                    end;
                end;

                local v75 = math.random(math.floor(table_clone_ret.MinDuration * 100), (math.floor(table_clone_ret.MaxDuration * 100))) / 100 / math.max(0.001, table_clone_ret.Speed);
                local math_max_ret = math.max(0.05, v75);
                local Position = u63.Position;
                local Position2 = u56.Position;
                local v76 = (Position + Position2) * 0.5;
                local v77 = math.random() * 2 - 1;
                local v78 = math.random() * 2 - 1;
                local v79 = math.random() * 2 - 1;
                local Vector3_new_ret2 = Vector3.new(v77, v78, v79);
                local v80 = (Vector3_new_ret2.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret2.Unit) * (math.random() * table_clone_ret.RandomControlOffset);
                local v81 = math.random() * 2 - 1;
                local v82 = math.random() * 2 - 1;
                local v83 = math.random() * 2 - 1;
                local Vector3_new_ret3 = Vector3.new(v81, v82, v83);
                local v84 = (Vector3_new_ret3.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret3.Unit) * (math.random() * table_clone_ret.RandomControlOffset);
                local v85 = Position2 - Position;
                local v86 = v85.Magnitude <= 1e-6 and Vector3.new(0, 0, -1) or v85.Unit;
                local v87 = v86:Cross(Vector3.new(0, 1, 0));

                if v87.Magnitude < 1e-6 then
                    v87 = v86:Cross(Vector3.new(0, 0, -1));
                end;

                local Unit = v87.Unit;
                local v88 = Unit * ((math.random() * 2 - 1) * table_clone_ret.SwirlStrength);
                local v89 = Unit * ((math.random() * 2 - 1) * table_clone_ret.SwirlStrength);
                local u90 = Position:Lerp(v76, 0.3) + Vector3.new(0, table_clone_ret.ControlPointHeight, 0) + v80 + v88;
                local u91 = v76:Lerp(Position2, 0.7) + Vector3.new(0, table_clone_ret.ControlPointHeight, 0) + v84 + v89;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                local u92 = TweenService:Create(NumberValue, TweenInfo.new(math_max_ret, table_clone_ret.EasingStyle, table_clone_ret.EasingDirection, 0, false, 0), {
                    Value = 1
                });
                local os_clock_ret = os.clock();
                local InitialVelocity = table_clone_ret.InitialVelocity;
                local u93 = Vector3.new(0, 0, 0);
                local u94 = 0;
                local math_random_ret = math.random(table_clone_ret.RotationSpeedRange.Min, table_clone_ret.RotationSpeedRange.Max);
                local u95 = nil;
                u95 = RunService.Heartbeat:Connect(function(p96) -- Line: 369
                    -- upvalues: u63 (copy), u95 (ref), InitialVelocity (ref), table_clone_ret (ref), u93 (ref), getBezierFrameAndBasis (ref), NumberValue (copy), Position (copy), u90 (copy), u91 (copy), Position2 (copy), os_clock_ret (copy), i (ref), u94 (ref), math_random_ret (copy)
                    if not u63.Parent then
                        if u95 then
                            u95:Disconnect();
                        end;

                        return;
                    end;

                    local v97 = InitialVelocity;
                    local Drag = table_clone_ret.Drag;

                    if Drag > 0 then
                        v97 = v97 * math.exp(-Drag * p96);
                    end;

                    InitialVelocity = v97 + table_clone_ret.WorldAcceleration * p96;
                    u93 = u93 + InitialVelocity * p96;
                    local v98, v99, v100, v101 = getBezierFrameAndBasis(NumberValue.Value, Position, u90, u91, Position2);
                    local v102 = os.clock() - os_clock_ret;
                    local math_noise_ret = math.noise(v102 * table_clone_ret.NoiseFrequency, i, 0);
                    local math_noise_ret2 = math.noise(v102 * table_clone_ret.NoiseFrequency, 0, i);
                    local v103 = (v99 * math_noise_ret + v100 * math_noise_ret2) * table_clone_ret.Noise;

                    if table_clone_ret.RandomRotation then
                        u94 = u94 + math.rad(math_random_ret) * p96;
                        v98 = v98 * CFrame.fromAxisAngle(v101, u94);
                    end;

                    local v104 = v98.Position + v103 + u93;

                    if table_clone_ret.AlignToTangent then
                        u63.CFrame = CFrame.lookAt(v104, v104 + v101);

                        return;
                    end;

                    u63.CFrame = CFrame.new(v104);
                end);

                local function cleanup() -- Line: 400
                    -- upvalues: u95 (ref), NumberValue (copy)
                    if u95 then
                        u95:Disconnect();
                    end;

                    NumberValue:Destroy();
                end;

                local function playOnce() -- Line: 407
                    -- upvalues: NumberValue (copy), u92 (copy)
                    NumberValue.Value = 0;
                    u92:Play();
                end;

                if table_clone_ret.EmitOnCreate then
                    NumberValue.Value = 0;
                    u92:Play();
                end;

                u92.Completed:Connect(function() -- Line: 416
                    -- upvalues: table_clone_ret (ref), os_clock_ret (copy), u63 (copy), NumberValue (copy), u92 (copy), u95 (ref)
                    if table_clone_ret.Loop and (os.clock() - os_clock_ret < table_clone_ret.Lifetime and u63.Parent) then
                        NumberValue.Value = 0;
                        u92:Play();

                        return;
                    end;

                    if u95 then
                        u95:Disconnect();
                    end;

                    NumberValue:Destroy();
                end);
                Debris:AddItem(u63, table_clone_ret.Lifetime);
            end);
            local _ = i;
        end;
    end,

    Projectile = function(p105: table) -- Line: 445, Name: Projectile
        -- upvalues: RunService (copy), Debris (copy)
        local v106;

        if p105 then
            v106 = typeof(p105) == "table";
        else
            v106 = p105;
        end;

        assert(v106, "Properties table required");
        local v107 = typeof(p105.RootCF) == "CFrame";
        assert(v107, "RootCF required");
        local v108 = p105.ProjectileTemplate and p105.ProjectileTemplate:IsA("BasePart");
        assert(v108, "ProjectileTemplate must be a BasePart");
        local RootCF = p105.RootCF;
        local ProjectileTemplate = p105.ProjectileTemplate;
        local u111 = p105.OnHit or function(p109: vector, p110: userdata) -- Line: 452
        end;
        local v112 = p105.Count or 1;
        local v113 = p105.SpreadRadius or 5;
        local v114 = p105.StartHeight or 5;
        local math_max_ret = math.max(0.05, p105.Duration or 1);
        local u115 = p105.ArcHeight or 10;
        local v116 = p105.EvenlySpaced or false;
        local u117 = p105.Rotate or false;
        local v118 = p105.MaxSpawnDelay or 0;
        local u119 = p105.Lifetime or 1;
        local u120 = p105.Parent or workspace:WaitForChild("Thrown");
        local u121 = RootCF.Position + Vector3.new(0, v114, 0);

        for i = 1, v112 do
            local v122;

            if v116 then
                local v123 = i / v112 * 3.141592653589793 * 2;
                local v124 = math.cos(v123) * v113;
                local v125 = math.sin(v123) * v113;
                v122 = Vector3.new(v124, 0, v125);
            else
                local math_random_ret = math.random(-v113, v113);
                v122 = Vector3.new(math_random_ret, 0, math.random(-v113, v113));
            end;

            local u126 = RootCF.Position + v122;
            local v127 = math.random() * v118;
            task.delay(v127, function() -- Line: 479
                -- upvalues: ProjectileTemplate (copy), u120 (copy), u121 (copy), u126 (copy), u115 (copy), RunService (ref), math_max_ret (copy), u117 (copy), u111 (copy), Debris (ref), u119 (copy)
                local u128 = ProjectileTemplate:Clone();
                u128.Anchored = true;
                u128.CanCollide = false;
                u128.CanTouch = false;
                u128.CanQuery = false;
                u128.Parent = u120;
                u128.CFrame = CFrame.new(u121);
                local u129 = (u121 + u126) * 0.5 + Vector3.new(0, u115, 0);
                local u130 = 0;
                local u131 = nil;
                u131 = RunService.Heartbeat:Connect(function(p132) -- Line: 492
                    -- upvalues: u128 (copy), u131 (ref), u130 (ref), math_max_ret (ref), u121 (ref), u129 (copy), u126 (ref), u117 (ref), u111 (ref), Debris (ref), u119 (ref)
                    if not u128.Parent then
                        if u131 then
                            u131:Disconnect();
                        end;

                        return;
                    end;

                    u130 = u130 + p132 / math_max_ret;
                    local math_clamp_ret = math.clamp(u130, 0, 1);
                    local v133 = (1 - math_clamp_ret) * (1 - math_clamp_ret) * u121 + (1 - math_clamp_ret) * 2 * math_clamp_ret * u129 + math_clamp_ret * math_clamp_ret * u126;

                    if u117 then
                        local v134 = u126 - v133;

                        if v134.Magnitude > 1e-6 then
                            u128.CFrame = CFrame.lookAt(v133, v133 + v134.Unit);
                        else
                            u128.CFrame = CFrame.new(v133);
                        end;
                    else
                        u128.CFrame = CFrame.new(v133);
                    end;

                    if math_clamp_ret >= 1 then
                        if u131 then
                            u131:Disconnect();
                        end;

                        u111(u128.Position, u128);
                        Debris:AddItem(u128, u119);
                    end;
                end);
            end);
            local _ = i;
        end;
    end,

    Lightning = function(p135: table) -- Line: 550, Name: Lightning
        -- upvalues: parseDirection (copy), Debris (copy), randomSpread (copy), perpendicular (copy), makeBoltInstance (copy), RunService (copy)
        local v136;

        if p135 then
            v136 = typeof(p135) == "table";
        else
            v136 = p135;
        end;

        assert(v136, "params table required");
        local v137 = typeof(p135.originCFrame) == "CFrame";
        assert(v137, "originCFrame (CFrame) is required");
        assert(p135.direction ~= nil, "direction is required (Vector3 or keyword)");
        assert(p135.template ~= nil, "template is required");
        local originCFrame = p135.originCFrame;
        local v138 = parseDirection(originCFrame, p135.direction);
        local v139 = p135.range or 60;
        local v140 = p135.count or 6;
        local v141 = p135.spreadAngle or 6;
        local v142 = p135.speedMin or 100;
        local v143 = p135.speedMax or 140;
        local v144 = p135.amplitude or 2.5;
        local v145 = p135.frequency or 24;
        local u146 = p135.lifetime or 0.25;
        local template = p135.template;
        local v147 = p135.parent or workspace:WaitForChild("Thrown");
        local v148 = p135.collide or false;
        local u150 = {
            _alive = true,
            _connections = {},
            _bolts = {},

            Destroy = function(p149) -- Line: 577, Name: Destroy
                -- upvalues: Debris (ref)
                if not p149._alive then
                    return;
                end;

                p149._alive = false;

                for _, v in ipairs(p149._connections) do
                    v:Disconnect();
                end;

                for _, v in ipairs(p149._bolts) do
                    Debris:AddItem(v, 0);
                end;

                table.clear(p149._connections);
                table.clear(p149._bolts);
            end
        };

        for i = 1, v140 do
            local v151 = randomSpread(v138, v141);
            local Position = originCFrame.Position;
            local u152 = Position + v151 * v139;
            local u153, u154 = perpendicular(v151);
            local v155 = v139 * (0.1 + math.random() * 0.2);
            local v156 = v139 * (0.15 + math.random() * 0.25);
            local v157 = v139 * (0.5 + math.random() * 0.35);
            local v158 = u153 * (v155 * (math.random() - 0.5) * 2) + u154 * (v155 * (math.random() - 0.5) * 1.2);
            local v159 = u153 * (v155 * (math.random() - 0.5) * 1.2) + u154 * (v155 * (math.random() - 0.5) * 2);
            local u160 = Position + v151 * v156 + v158;
            local u161 = Position + v151 * v157 + v159;
            local u162, u163 = makeBoltInstance(template, v147, v148);
            u163.CFrame = CFrame.new(Position);
            local v164 = v142 + math.random() * (v143 - v142);
            local v165 = v139 / math.max(0.001, v164) * (0.85 + math.random() * 0.3);
            local math_max_ret = math.max(0.05, v165);
            local u166 = 0;
            local u167 = math.random() * 3.141592653589793 * 2;
            local u168 = Position;
            local u169 = v145 * (0.85 + math.random() * 0.3);
            local u170 = v144 * (0.85 + math.random() * 0.3);
            local u171 = nil;
            u171 = RunService.Heartbeat:Connect(function(p172) -- Line: 623
                -- upvalues: u150 (copy), u171 (ref), u166 (ref), math_max_ret (copy), Position (copy), u160 (copy), u161 (copy), u152 (copy), u167 (copy), u169 (copy), u170 (copy), u153 (copy), u154 (copy), u163 (copy), u168 (ref), Debris (ref), u162 (copy), u146 (copy)
                if not u150._alive then
                    if u171 then
                        u171:Disconnect();
                    end;

                    return;
                end;

                u166 = u166 + p172 / math_max_ret;
                local math_clamp_ret = math.clamp(u166, 0, 1);
                local v173 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                local v174 = 1 - v173;
                local v175 = math.sin(u167 + v173 * u169 * 3.141592653589793 * 2) * u170;
                local v176 = math.cos(u167 * 0.77 + v173 * u169 * 1.618 * 3.141592653589793 * 2) * (u170 * 0.6);
                local v177 = v174 * v174 * v174 * Position + v174 * v174 * 3 * v173 * u160 + v174 * 3 * (v173 * v173) * u161 + v173 * v173 * v173 * u152 + u153 * v175 + u154 * v176;
                local v178 = u168;
                local v179;

                if (v177 - v178).Magnitude < 1e-6 then
                    v179 = CFrame.new(v178);
                else
                    v179 = CFrame.lookAt(v178, v177);
                end;

                u163.CFrame = v179;
                u163.Position = v177;
                u168 = v177;

                if u166 >= 1 then
                    if u171 then
                        u171:Disconnect();
                    end;

                    Debris:AddItem(u162, u146);
                end;
            end);
            table.insert(u150._connections, u171);
            table.insert(u150._bolts, u162);
            local _ = i;
        end;

        return u150;
    end
};