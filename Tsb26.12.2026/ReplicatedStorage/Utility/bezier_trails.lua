-- ModuleScript: bezier_trails
-- Path: ReplicatedStorage/Utility/bezier_trails

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local v1 = {};

local function clamp01(p2) -- Line: 7
    return p2 < 0 and 0 or (p2 > 1 and 1 or p2);
end;

local u11 = {
    linear = function(p3) -- Line: 12, Name: linear
        return p3;
    end,

    smooth = function(p4) -- Line: 13, Name: smooth
        return p4 * p4 * (3 - 2 * p4);
    end,

    easeIn = function(p5) -- Line: 14, Name: easeIn
        return p5 * p5;
    end,

    easeOut = function(p6) -- Line: 15, Name: easeOut
        return 1 - (1 - p6) * (1 - p6);
    end,

    easeInOut = function(p7) -- Line: 16, Name: easeInOut
        local v8 = p7 * 2;

        if v8 < 1 then
            return 0.5 * v8 * v8;
        end;

        local v9 = v8 - 1;

        return 0.5 * (1 + (1 - v9) * (1 - v9) * -1 + 1);
    end,

    elastic = function(p10) -- Line: 17, Name: elastic
        if p10 == 0 or p10 == 1 then
            return p10;
        end;

        return math.pow(2, -10 * p10) * math.sin((p10 - 0.075) * 6.283185307179586 / 0.3) + 1;
    end
};

local function cubicBezier(p12, p13, p14, p15, p16) -- Line: 20
    local v17 = 1 - p16;
    local v18 = v17 * v17;
    local v19 = p16 * p16;

    return v18 * v17 * p12 + 3 * v18 * p16 * p13 + 3 * v17 * v19 * p14 + v19 * p16 * p15;
end;

local function basisFromDir(p20) -- Line: 31
    local v21 = p20.Magnitude > 0.001 and p20.Unit or Vector3.new(0, 0, -1);
    local Unit = v21:Cross(math.abs(v21.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;

    return Unit, Unit:Cross(v21).Unit;
end;

local function lookAt(p22, p23) -- Line: 39
    if (p23 - p22).Magnitude < 0.001 then
        return CFrame.new(p22);
    end;

    return CFrame.lookAt(p22, p23);
end;

local function getPartFromTemplate(p24) -- Line: 45
    local v25 = p24:Clone();
    local v26 = v25:IsA("BasePart") and v25 and v25 or v25:FindFirstChildWhichIsA("BasePart", true);

    if not v26 then
        v25:Destroy();
        error("Bezier: template must be or contain a BasePart with Trail");
    end;

    v26.Anchored = true;
    v26.CanCollide = false;
    v26.CanQuery = false;
    v26.CanTouch = false;

    return v25, v26;
end;

local u27 = {
    front = "LookVector",
    forward = "LookVector",
    back = "LookVectorNeg",
    backward = "LookVectorNeg",
    right = "RightVector",
    left = "RightVectorNeg",
    up = "UpVector",
    down = "UpVectorNeg"
};

local function parseDirection(p28, p29) -- Line: 68
    -- upvalues: u27 (copy)
    if typeof(p29) == "Vector3" then
        return p29.Unit;
    end;

    if typeof(p29) == "string" then
        local string_lower_ret = string.lower(p29);
        local v30 = u27[string_lower_ret];

        if v30 == "LookVector" then
            return p28.LookVector;
        end;

        if v30 == "LookVectorNeg" then
            return -p28.LookVector;
        end;

        if v30 == "RightVector" then
            return p28.RightVector;
        end;

        if v30 == "RightVectorNeg" then
            return -p28.RightVector;
        end;

        if v30 == "UpVector" then
            return p28.UpVector;
        end;

        if v30 == "UpVectorNeg" then
            return -p28.UpVector;
        end;

        if string_lower_ret == "random" then
            local v31 = math.random() - 0.5;
            local v32 = math.random() - 0.5;
            local v33 = math.random() - 0.5;
            local Vector3_new_ret = Vector3.new(v31, v32, v33);

            return (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit;
        end;
    end;

    error("Bezier: \'direction\' must be Vector3 or one of: front/back/left/right/up/down/random");
end;

local function numberOrRange(p34, p35) -- Line: 88
    if typeof(p34) == "number" then
        return p34;
    end;

    if typeof(p34) ~= "table" or #p34 < 2 then
        return p35;
    end;

    local v36 = p34[1];
    local v37 = p34[2];

    if v37 >= v36 then
        local v38 = v37;
        v37 = v36;
        v36 = v38;
    end;

    return v37 + (v36 - v37) * math.random();
end;

local function toNumberSequence(p39) -- Line: 98
    if typeof(p39) == "NumberSequence" then
        return p39;
    end;

    if typeof(p39) == "number" then
        return NumberSequence.new(p39);
    end;

    if typeof(p39) ~= "table" then
        return nil;
    end;

    local v40 = {};
    local v41 = #p39;

    if v41 > 0 and (typeof(p39[1]) == "table" and p39[1].t ~= nil) then
        for i = 1, v41 do
            local v42 = p39[i];
            v40[i] = NumberSequenceKeypoint.new(v42.t or 0, v42.v or 1);
            local _ = i;
        end;
    else
        for i = 1, v41 do
            v40[i] = NumberSequenceKeypoint.new((i - 1) / (v41 - 1), p39[i]);
            local _ = i;
        end;
    end;

    return NumberSequence.new(v40);
end;

local function toColorSequence(p43) -- Line: 119
    if typeof(p43) == "ColorSequence" then
        return p43;
    end;

    if typeof(p43) == "Color3" then
        return ColorSequence.new(p43);
    end;

    if typeof(p43) ~= "table" then
        return nil;
    end;

    local v44 = #p43;

    if v44 == 0 then
        return nil;
    end;

    local math_max_ret = math.max(1, v44 - 1);
    local v45 = {};

    for i = 1, v44 do
        v45[i] = ColorSequenceKeypoint.new((i - 1) / math_max_ret, p43[i]);
        local _ = i;
    end;

    return ColorSequence.new(v45);
end;

local function computeControls(p46, p47, p48, p49, p50, p51) -- Line: 136
    local v52 = p51 or {};
    local v53 = p49.Magnitude > 0.001 and p49.Unit or Vector3.new(0, 0, -1);
    local Unit = v53:Cross(math.abs(v53.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;
    local Unit2 = Unit:Cross(v53).Unit;
    local v54 = v52.side or 1;
    local v55 = p47 + p49 * (p50 * (v52.along1 or 0.3));
    local v56 = p47 + p49 * (p50 * (v52.along2 or 0.7));

    if p46 == "straight" then
        return v55, v56;
    end;

    if p46 == "arc" then
        local v57 = v52.height or 0.25 * p50;

        return v55 + Unit2 * v57, v56 + Unit2 * (v57 * 0.6);
    end;

    if p46 == "s" then
        local v58 = v52.sway or 0.3 * p50;

        return v55 + Unit * v58 * v54, v56 - Unit * v58 * v54;
    end;

    if p46 == "loop" then
        local v59 = v52.radius or math.max(6, p50 * 0.25);

        return v55 + Unit * v59 * v54, v56 - Unit * v59 * v54;
    end;

    if p46 == "helix" then
        local v60 = v52.radius or math.max(4, p50 * 0.15);

        return v55 + Unit * v60, v56 - Unit * v60;
    end;

    if p46 ~= "scatter" then
        return v55, v56;
    end;

    local v61 = v52.spread or p50 * 0.35;
    local v62 = v61 * 0.6;

    return v55 + Unit * (math.random() - 0.5) * 2 * v61 + Unit2 * (math.random() - 0.5) * 2 * v62, v56 + Unit * (math.random() - 0.5) * 2 * v62 + Unit2 * (math.random() - 0.5) * 2 * v61;
end;

function v1.Spawn(p63) -- Line: 169
    -- upvalues: u11 (copy), toColorSequence (copy), toNumberSequence (copy), parseDirection (copy), computeControls (copy), getPartFromTemplate (copy), Debris (copy), RunService (copy)
    local v64;

    if p63 then
        v64 = typeof(p63) == "table";
    else
        v64 = p63;
    end;

    assert(v64, "params table required");
    local v65 = typeof(p63.originCFrame) == "CFrame";
    assert(v65, "originCFrame is required");
    assert(p63.template, "Bezier: pass params.template (Part/Model with Trail)");

    if p63.seed then
        math.randomseed(typeof(p63.seed) == "number" and p63.seed or tostring(p63.seed):len());
    end;

    local originCFrame = p63.originCFrame;
    local v66 = p63.parent or workspace.Thrown;
    local template = p63.template;
    local v67 = p63.count or 4;
    local v68 = p63.speed or 120;
    local u69 = p63.lifetime or 0.2;
    local string_lower_ret = string.lower(p63.preset or "straight");
    local spreadAngle = p63.spreadAngle;
    local u70 = u11[p63.ease or "smooth"] or u11.smooth;
    local v71 = p63.timeScale or 1;
    local u72 = p63.delay or 0;
    local u73 = p63.loops or 1;
    local u74 = p63.pingpong or false;
    local v75 = p63.reverse or false;
    local v76 = p63.alphaRange or {
        start = 0,
        finish = 1
    };
    local u77 = v76.start or 0;
    local u78 = v76.finish or 1;
    local u79 = u78 - u77;
    local math_max_ret = math.max(1e-6, u79);
    local u80 = p63.gravity or Vector3.new(0, 0, 0);
    local u81 = u80 ~= Vector3.new(0, 0, 0);
    local string_lower_ret2 = string.lower(p63.noiseType or "sine");
    local v82 = p63.noiseAmplitude or 1.5;
    local u83 = p63.noiseFrequency or 20;
    local offsetFunction = p63.offsetFunction;
    local u84 = typeof(offsetFunction) == "function";
    local u85, u86;

    if typeof(v82) == "Vector2" then
        u85 = v82.X;
        u86 = v82.Y;
    else
        u86 = v82;
        u85 = u86;
        local v87 = u86;
        u86 = u85;
        v87 = u85;
    end;

    local v88 = (p63.trailColor or (p63.trailWidth or p63.trailLifetime)) ~= nil;
    local v89;

    if v88 then
        v89 = toColorSequence(p63.trailColor) or nil;
    else
        v89 = nil;
    end;

    local v90;

    if v88 then
        v90 = toNumberSequence(p63.trailWidth) or nil;
    else
        v90 = nil;
    end;

    local trailLifetime = p63.trailLifetime;
    local v91 = nil;

    if typeof(trailLifetime) == "number" then
        trailLifetime = NumberRange.new(trailLifetime);
    elseif typeof(trailLifetime) ~= "NumberRange" then
        trailLifetime = v91;
    end;

    local u92 = p63.endInstance or typeof(p63.endPositionProvider) == "function";
    local endInstance = p63.endInstance;
    local endPositionProvider = p63.endPositionProvider;
    local onStep = p63.onStep;
    local u93 = typeof(onStep) == "function";

    for i = 1, v67 do
        local Position = originCFrame.Position;
        local u94, u95;

        if p63.endPosition then
            u94 = p63.endPosition;
            local v96 = u94 - Position;
            u95 = v96.Magnitude > 0.001 and v96.Unit or originCFrame.LookVector;
        else
            assert(p63.direction ~= nil and true or (p63.endInstance or p63.endPositionProvider), "Provide direction or end* to resolve end position");

            if p63.direction then
                u95 = parseDirection(originCFrame, p63.direction);
                local v97;

                if typeof(spreadAngle) == "number" then
                    v97 = spreadAngle;
                elseif typeof(spreadAngle) == "table" and #spreadAngle >= 2 then
                    local v98 = spreadAngle[1];
                    local v99 = spreadAngle[2];

                    if v99 >= v98 then
                        local v100 = v99;
                        v99 = v98;
                        v98 = v100;
                    end;

                    v97 = v99 + (v98 - v99) * math.random();
                else
                    v97 = 0;
                end;

                if v97 ~= 0 then
                    local math_random_ret = math.random();
                    local math_random_ret2 = math.random();
                    local Unit = Vector3.new(math_random_ret, math_random_ret2, math.random()).Unit;
                    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                    local v101 = (math.random() - 0.5) * 2 * v97;
                    u95 = CFrame_fromAxisAngle(Unit, (math.rad(v101))):VectorToWorldSpace(u95);
                end;

                u94 = Position + u95.Unit * (p63.range or 60);
            else
                local v102 = endInstance and endInstance.Position;

                if not v102 then
                    if endPositionProvider then
                        v102 = endPositionProvider();
                    else
                        v102 = endPositionProvider;
                    end;
                end;

                u94 = v102 or Position + originCFrame.LookVector;
                local v103 = u94 - Position;
                u95 = v103.Magnitude > 0.001 and v103.Unit or originCFrame.LookVector;
            end;
        end;

        local Magnitude = (u94 - Position).Magnitude;
        local control1 = p63.control1;
        local control2 = p63.control2;

        if not (control1 and control2) then
            control1, control2 = computeControls(string_lower_ret, Position, u94, u95, Magnitude, p63);
        end;

        local v104 = Magnitude / math.max(0.001, v68);
        local u105 = 1 / (math.max(0.05, v104) / math.max(0.001, v71));
        local u106, u107 = getPartFromTemplate(template);
        Debris:AddItem(u107, 14);
        u106.Parent = v66;
        u107.CFrame = CFrame.new(Position);
        local v108 = u106:FindFirstChildOfClass("Trail");

        if v88 and v108 then
            if v89 then
                v108.Color = v89;
            end;

            if v90 then
                v108.WidthScale = v90;
            end;

            if trailLifetime then
                v108.Lifetime = trailLifetime;
            end;
        end;

        local v109 = u95;
        local v110 = v109.Magnitude > 0.001 and v109.Unit or Vector3.new(0, 0, -1);
        local Unit = v110:Cross(math.abs(v110.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;
        local Unit2 = Unit:Cross(v110).Unit;
        local u111 = math.random() * 3.141592653589793 * 2;
        local v112 = u83 * (0.85 + math.random() * 0.3);
        local u113 = u85 * (0.85 + math.random() * 0.3);
        local u114 = typeof(v82) == "Vector2" and u86 or u113 * 0.6;
        local u115 = u111 * 0.77;
        local u116 = v112 * 3.141592653589793 * 2;
        local u117 = v112 * 1.618 * 3.141592653589793 * 2;
        local u118 = string_lower_ret2 == "perlin";
        local u119 = 0;
        local u120 = false;
        local u121 = not v75;
        local u122 = 0;
        local u123 = nil;
        task.delay(15, function() -- Line: 306
            -- upvalues: u123 (ref), u106 (copy)
            if u123 then
                u123:Disconnect();
            end;

            if u106 and u106.Parent then
                u106:Destroy();
            end;
        end);
        u123 = RunService.Heartbeat:Connect(function(p124) -- Line: 313
            -- upvalues: u120 (ref), u119 (ref), u72 (copy), u92 (copy), endInstance (copy), endPositionProvider (copy), u94 (ref), Position (copy), u95 (ref), u105 (copy), u121 (ref), u77 (copy), u79 (copy), u78 (copy), math_max_ret (copy), u70 (copy), control1 (ref), control2 (ref), u118 (copy), u83 (copy), u111 (copy), Unit (copy), u85 (ref), Unit2 (copy), u86 (ref), u116 (copy), u113 (copy), u115 (copy), u117 (copy), u114 (copy), u81 (copy), u80 (copy), u84 (copy), offsetFunction (copy), u107 (copy), u93 (copy), onStep (copy), u106 (copy), u74 (copy), u122 (ref), u73 (copy), u123 (ref), Debris (ref), u69 (copy)
            if not u120 then
                u119 = u119 + p124;

                if u72 <= u119 then
                    u120 = true;
                    u119 = 0;
                end;

                return;
            end;

            if u92 then
                local v125 = endInstance and endInstance.Position or endPositionProvider and endPositionProvider();

                if v125 then
                    u94 = v125;
                    local v126 = u94 - Position;

                    if v126.Magnitude > 0.001 then
                        u95 = v126.Unit;
                    end;
                end;
            end;

            u119 = u119 + p124;
            local v127 = u119 * u105;
            local v128 = v127 < 0 and 0 or (v127 > 1 and 1 or v127);
            local v129 = ((u121 and u77 + u79 * v128 or u78 - u79 * v128) - u77) / math_max_ret;
            local v130 = u70(v129 < 0 and 0 or (v129 > 1 and 1 or v129));
            local v131 = v130 < 0 and 0 or (v130 > 1 and 1 or v130);
            local v132 = 1 - v131;
            local v133 = v132 * v132;
            local v134 = v131 * v131;
            local v135;

            if u118 then
                local v136 = u83;
                local math_noise_ret = math.noise(v131 * v136, u111, 0);
                local math_noise_ret2 = math.noise(u111, v131 * v136, 1);
                v135 = Unit * math_noise_ret * u85 + Unit2 * math_noise_ret2 * u86;
            else
                local v137 = math.sin(u111 + v131 * u116) * u113;
                local v138 = math.cos(u115 + v131 * u117) * u114;
                v135 = Unit * v137 + Unit2 * v138;
            end;

            local v139 = v133 * v132 * Position + 3 * v133 * v131 * control1 + 3 * v132 * v134 * control2 + v134 * v131 * u94 + v135;

            if u81 then
                v139 = v139 + u80 * (u119 * u119 * 0.5);
            end;

            if u84 then
                v139 = v139 + offsetFunction(v131);
            end;

            local Position2 = u107.Position;
            local v140;

            if (v139 - Position2).Magnitude < 0.001 then
                v140 = CFrame.new(Position2);
            else
                v140 = CFrame.lookAt(Position2, v139);
            end;

            u107.CFrame = v140;
            u107.Position = v139;

            if u93 then
                local success, result = pcall(onStep, u106, v131, v139, p124);

                if not success then
                    warn("Bezier onStep error:", result);
                end;
            end;

            if v128 >= 1 then
                if u74 then
                    u121 = not u121;
                    u119 = 0;

                    return;
                end;

                u122 = u122 + 1;

                if u73 == "inf" or (u73 == 0 or u122 < u73) then
                    u119 = 0;

                    return;
                end;

                u123:Disconnect();
                Debris:AddItem(u106, u69);
            end;
        end);
        local _ = i;
    end;
end;

return v1;