-- ModuleScript: Sparks_713e0809
-- Path: ReplicatedStorage/VFXCore/Modules/Sparks_713e0809

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local v1 = {};

local function getModuleRoot() -- Line: 12
    return game:GetService("ReplicatedStorage"):FindFirstChild("Sparks");
end;

local function isModel(p2) -- Line: 16
    if p2 then
        p2 = p2:IsA("Model");
    end;

    return p2;
end;

local function setCFrameFlexible(p3, p4) -- Line: 20
    local v5;

    if p3 then
        v5 = p3:IsA("Model");
    else
        v5 = p3;
    end;

    if v5 then
        p3:PivotTo(p4);

        return;
    end;

    p3.CFrame = p4;
end;

local function resolveTemplate(p6) -- Line: 35
    if typeof(p6.Template) == "Instance" and p6.Template:IsA("BasePart") then
        return p6.Template;
    end;

    local Sparks = game:GetService("ReplicatedStorage"):FindFirstChild("Sparks");

    if Sparks then
        if typeof(p6.TemplateName) == "string" then
            local v7 = Sparks:FindFirstChild(p6.TemplateName);

            if v7 and v7:IsA("BasePart") then
                return v7;
            end;
        end;

        for _, child in ipairs(Sparks:GetChildren()) do
            if child:IsA("BasePart") and child:FindFirstChildWhichIsA("Trail", true) then
                return child;
            end;
        end;
    end;

    return nil;
end;

local function sparkScale(p8, p9) -- Line: 58
    local v10 = tonumber(p8.ScaleMin);
    local v11 = tonumber(p8.ScaleMax);
    local v12;

    if v10 and v11 then
        if v11 >= v10 then
            local v13 = v11;
            v11 = v10;
            v10 = v13;
        end;

        v12 = v11 + p9() * (v10 - v11);
    else
        v12 = tonumber(p8.Scale) or 1;
    end;

    return math.max(v12, 0.01);
end;

local function scaleSpark(u14, u15) -- Line: 70
    if not u15 or math.abs(u15 - 1) < 0.0001 then
        return;
    end;

    if u14:IsA("Model") then
        pcall(function() -- Line: 73
            -- upvalues: u14 (copy), u15 (copy)
            u14:ScaleTo(u14:GetScale() * u15);
        end);

        return;
    end;

    local function one(p16) -- Line: 76
        -- upvalues: u15 (copy)
        if p16:IsA("BasePart") then
            p16.Size = p16.Size * u15;

            return;
        end;

        if p16:IsA("Attachment") then
            p16.Position = p16.Position * u15;

            return;
        end;

        if p16:IsA("SpecialMesh") then
            p16.Scale = p16.Scale * u15;
            p16.Offset = p16.Offset * u15;

            return;
        end;

        if not p16:IsA("Beam") then
            if p16:IsA("ParticleEmitter") then
                local v17 = {};

                for _, v in ipairs(p16.Size.Keypoints) do
                    v17[#v17 + 1] = NumberSequenceKeypoint.new(v.Time, v.Value * u15, v.Envelope * u15);
                end;

                p16.Size = NumberSequence.new(v17);
            end;

            return;
        end;

        p16.Width0 = p16.Width0 * u15;
        p16.Width1 = p16.Width1 * u15;
    end;

    pcall(one, u14);

    for _, descendant in ipairs(u14:GetDescendants()) do
        pcall(one, descendant);
    end;
end;

local function createSparkPart(p18, p19) -- Line: 99
    -- upvalues: resolveTemplate (copy), scaleSpark (copy)
    local v20 = resolveTemplate(p18);
    local v21;

    if v20 then
        v21 = v20:Clone();
    else
        v21 = Instance.new("Part");
        v21.Shape = Enum.PartType.Ball;
        v21.Size = Vector3.new(0.25, 0.25, 0.25);
        v21.Material = Enum.Material.Neon;
        v21.Color = Color3.fromRGB(255, 220, 130);
    end;

    local function cleanProps(p22) -- Line: 112
        if p22:IsA("BasePart") then
            p22.Anchored = true;
            p22.CanCollide = false;
            p22.CanQuery = false;
            p22.CanTouch = false;
            p22.Massless = true;
            p22.CastShadow = false;
        end;
    end;

    if v21:IsA("BasePart") then
        v21.Anchored = true;
        v21.CanCollide = false;
        v21.CanQuery = false;
        v21.CanTouch = false;
        v21.Massless = true;
        v21.CastShadow = false;
    end;

    for _, descendant in ipairs(v21:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Massless = true;
            descendant.CastShadow = false;
        end;
    end;

    if p18.Color then
        if v21:IsA("BasePart") then
            v21.Color = p18.Color;
        end;

        for _, descendant in ipairs(v21:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Color = p18.Color;
            end;

            if descendant:IsA("Trail") then
                descendant.Color = ColorSequence.new(p18.Color);
            end;
        end;
    end;

    scaleSpark(v21, p19);

    return v21;
end;

local function parseOrigin(p23) -- Line: 137
    if typeof(p23) == "CFrame" then
        return p23;
    end;

    if typeof(p23) == "Vector3" then
        return CFrame.new(p23);
    end;

    if typeof(p23) == "Instance" and p23:IsA("BasePart") then
        return p23.CFrame;
    end;

    return CFrame.new(0, 0, 0);
end;

local function parseDirection(p24, p25) -- Line: 144
    if typeof(p24) == "Vector3" then
        return p24.Magnitude == 0 and Vector3.new(0, 1, 0) or p24.Unit;
    end;

    if typeof(p24) == "CFrame" then
        return p24.LookVector;
    end;

    if typeof(p24) == "string" then
        local v26 = p24:lower();

        if v26 == "up" then
            return p25.UpVector;
        end;

        if v26 == "down" then
            return -p25.UpVector;
        end;

        if v26 == "left" then
            return -p25.RightVector;
        end;

        if v26 == "right" then
            return p25.RightVector;
        end;

        if v26 == "front" then
            return p25.LookVector;
        end;

        if v26 == "back" then
            return -p25.LookVector;
        end;

        if v26 == "all" then
            local v27 = math.random() - 0.5;
            local v28 = math.random() - 0.5;
            local v29 = math.random() - 0.5;
            local Vector3_new_ret = Vector3.new(v27, v28, v29);

            return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
        end;
    end;

    return p25 and p25.LookVector or Vector3.new(0, 1, 0);
end;

local function reflect(p30, p31, p32) -- Line: 166
    local v33 = p30:Dot(p31);

    return p30 - (1 + p32) * v33 * p31;
end;

local function stepSpark(p34, p35) -- Line: 171
    -- upvalues: Debris (copy)
    p34.age = p34.age + p35;

    if not (p34.p and p34.p.Parent) then
        return false;
    end;

    if p34.age >= p34.life then
        Debris:AddItem(p34.p, p34.fade or 0.1);

        return false;
    end;

    p34.vel = p34.vel + Vector3.new(0, -p34.gravity, 0) * p35;
    p34.vel = p34.vel * math.max(0, 1 - p34.drag * p35);
    local v36 = p34.pos + p34.vel * p35;
    local v37 = v36 - p34.pos;
    local v38;

    if v37.Magnitude > 0 then
        v38 = workspace:Raycast(p34.pos, v37, p34.rayParams);
    else
        v38 = nil;
    end;

    if v38 then
        local Normal = v38.Normal;
        p34.pos = v38.Position + Normal * 0.02;
        local vel = p34.vel;
        local bounciness = p34.bounciness;
        local v39 = vel:Dot(Normal);
        p34.vel = vel - (1 + bounciness) * v39 * Normal;
        local v40 = p34.vel:Dot(Normal);
        p34.vel = Normal * v40 + (p34.vel - Normal * v40) * (1 - p34.friction);
        p34.bounces = p34.bounces + 1;

        if p34.bounces >= p34.maxBounces then
            Debris:AddItem(p34.p, p34.fade or 0.1);

            return false;
        end;
    else
        p34.pos = v36;
    end;

    if p34.vel.Magnitude < p34.minSpeed then
        Debris:AddItem(p34.p, p34.fade or 0.1);

        return false;
    end;

    local p = p34.p;
    local CFrame_new_ret = CFrame.new(p34.pos, p34.pos + (p34.vel.Magnitude > 0 and (p34.vel.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)));
    local v41;

    if p then
        v41 = p:IsA("Model");
    else
        v41 = p;
    end;

    if v41 then
        p:PivotTo(CFrame_new_ret);
    else
        p.CFrame = CFrame_new_ret;
    end;

    return true;
end;

local u42 = {};
local u43 = nil;

local function simulateSpark(p44) -- Line: 214
    -- upvalues: u42 (copy), u43 (ref), RunService (copy), stepSpark (copy)
    table.insert(u42, p44);

    if u43 then
        return;
    end;

    u43 = RunService.Heartbeat:Connect(function(p45) -- Line: 217
        -- upvalues: u42 (ref), stepSpark (ref), u43 (ref)
        local v46 = #u42;
        local v47 = 0;

        for i = 1, v46 do
            local v48 = u42[i];
            local success, result = pcall(stepSpark, v48, p45);
            local v49;

            if success and result then
                v47 = v47 + 1;
                u42[v47] = v48;
                v49 = i;
            else
                v49 = i;
            end;
        end;

        for i = v46, v47 + 1, -1 do
            table.remove(u42, i);
            local _ = i;
        end;

        if #u42 == 0 then
            u43:Disconnect();
            u43 = nil;
        end;
    end);
end;

local function emitOne(p50, p51, p52, p53, p54) -- Line: 238
    -- upvalues: createSparkPart (copy), u42 (copy), u43 (ref), RunService (copy), stepSpark (copy)
    local v55 = math.random() * ((p50.SpeedMax or 55) - (p50.SpeedMin or 35)) + (p50.SpeedMin or 35);
    local math_rad_ret = math.rad(p50.SpreadAngle or 25);
    local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ((math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret);
    local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), p52) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
    local math_random = math.random;
    local v56 = tonumber(p50.ScaleMin);
    local v57 = tonumber(p50.ScaleMax);
    local v58;

    if v56 and v57 then
        if v57 >= v56 then
            local v59 = v57;
            v57 = v56;
            v56 = v59;
        end;

        v58 = v57 + math_random() * (v56 - v57);
    else
        v58 = tonumber(p50.Scale) or 1;
    end;

    local v60 = createSparkPart(p50, (math.max(v58, 0.01)));
    local v61;

    if v60 then
        v61 = v60:IsA("Model");
    else
        v61 = v60;
    end;

    if v61 then
        v60:PivotTo(p51);
    else
        v60.CFrame = p51;
    end;

    v60.Parent = p53;
    table.insert(u42, {
        age = 0,
        bounces = 0,
        p = v60,
        pos = p51.Position,
        vel = LookVector * v55,
        life = p50.Lifetime or 0.6,
        gravity = p50.Gravity or workspace.Gravity,
        drag = p50.Drag or 1.5,
        bounciness = p50.Bounciness or 0.45,
        friction = p50.Friction or 0.2,
        minSpeed = p50.MinSpeed or 1.5,
        maxBounces = p50.MaxBounces or 5,
        fade = p50.FadeTime or 0.1,
        rayParams = p54
    });

    if u43 then
        return;
    end;

    u43 = RunService.Heartbeat:Connect(function(p62) -- Line: 217
        -- upvalues: u42 (ref), stepSpark (ref), u43 (ref)
        local v63 = #u42;
        local v64 = 0;

        for i = 1, v63 do
            local v65 = u42[i];
            local success, result = pcall(stepSpark, v65, p62);
            local v66;

            if success and result then
                v64 = v64 + 1;
                u42[v64] = v65;
                v66 = i;
            else
                v66 = i;
            end;
        end;

        for i = v63, v64 + 1, -1 do
            table.remove(u42, i);
            local _ = i;
        end;

        if #u42 == 0 then
            u43:Disconnect();
            u43 = nil;
        end;
    end);
end;

function v1.Play(p67) -- Line: 272
    -- upvalues: parseOrigin (copy), parseDirection (copy), emitOne (copy)
    local v68 = p67 or {};
    local v69 = parseOrigin(v68.Origin);
    local v70 = v68.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local RaycastParams_new_ret = RaycastParams.new();

    if type(v68.Whitelist) == "table" and #v68.Whitelist > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = v68.Whitelist;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v68.RaycastIgnore or {};
    end;

    RaycastParams_new_ret.IgnoreWater = true;
    local v71;

    if v68.AmountMax and v68.AmountMin then
        v71 = math.random(math.floor(v68.AmountMin), (math.floor(v68.AmountMax)));
    else
        v71 = v68.Amount or 30;
    end;

    for i = 1, v71 do
        emitOne(v68, v69, parseDirection(v68.Direction or "Up", v69), v70, RaycastParams_new_ret);
        local _ = i;
    end;
end;

function v1.CreateSim(p72) -- Line: 310
    -- upvalues: parseOrigin (copy), parseDirection (copy), createSparkPart (copy)
    local u73 = p72 or {};
    local u74 = ((u73.Seed or 1) - 1) % 2147483646 + 1;

    local function rand() -- Line: 314
        -- upvalues: u74 (ref)
        u74 = u74 * 48271 % 2147483647;

        return (u74 - 1) / 2147483646;
    end;

    local u75 = parseOrigin(u73.Origin);
    local v76 = u73.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local RaycastParams_new_ret = RaycastParams.new();

    if type(u73.Whitelist) == "table" and #u73.Whitelist > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = u73.Whitelist;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = u73.RaycastIgnore or {};
    end;

    RaycastParams_new_ret.IgnoreWater = true;
    local v77;

    if u73.AmountMax and u73.AmountMin then
        local math_floor_ret = math.floor(u73.AmountMin);
        local math_floor_ret2 = math.floor(u73.AmountMax);
        u74 = u74 * 48271 % 2147483647;
        v77 = math.floor(math_floor_ret + (u74 - 1) / 2147483646 * (math_floor_ret2 - math_floor_ret + 0.999));
    else
        v77 = u73.Amount or 30;
    end;

    local v78 = u73.Gravity or workspace.Gravity;
    local v79 = u73.Drag or 1.5;
    local v80 = u73.Bounciness or 0.45;
    local v81 = u73.Friction or 0.2;
    local v82 = u73.MinSpeed or 1.5;
    local v83 = u73.MaxBounces or 5;
    local v84 = u73.Lifetime or 0.6;
    local v85 = u73.FadeTime or 0.1;
    local math_rad_ret = math.rad(u73.SpreadAngle or 25);
    local v86 = Vector3.new(0, -v78, 0) * 0.016666666666666666;
    local math_max_ret = math.max(0, 1 - v79 * 0.016666666666666666);

    local function dirFor() -- Line: 351
        -- upvalues: u73 (ref), u74 (ref), parseDirection (ref), u75 (copy)
        local v87 = u73.Direction or "Up";

        if type(v87) ~= "string" or v87:lower() ~= "all" then
            return parseDirection(v87, u75);
        end;

        u74 = u74 * 48271 % 2147483647;
        local v88 = (u74 - 1) / 2147483646 - 0.5;
        u74 = u74 * 48271 % 2147483647;
        local v89 = (u74 - 1) / 2147483646 - 0.5;
        u74 = u74 * 48271 % 2147483647;
        local Vector3_new_ret = Vector3.new(v88, v89, (u74 - 1) / 2147483646 - 0.5);

        return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
    end;

    local Random_new_ret = Random.new((u73.Seed or 1) * 7919 % 2147483646 + 1);

    local function scaleRoll() -- Line: 365
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextNumber();
    end;

    local u90 = {};
    local v91 = 0;

    for i = 1, v77 do
        u74 = u74 * 48271 % 2147483647;
        local v92 = (u74 - 1) / 2147483646 * ((u73.SpeedMax or 55) - (u73.SpeedMin or 35)) + (u73.SpeedMin or 35);
        u74 = u74 * 48271 % 2147483647;
        local v93 = ((u74 - 1) / 2147483646 - 0.5) * math_rad_ret;
        u74 = u74 * 48271 % 2147483647;
        local v94 = ((u74 - 1) / 2147483646 - 0.5) * math_rad_ret;
        u74 = u74 * 48271 % 2147483647;
        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(v93, v94, ((u74 - 1) / 2147483646 - 0.5) * math_rad_ret);
        local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), (dirFor())) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
        local v95 = u73;
        local v96 = tonumber(v95.ScaleMin);
        local v97 = tonumber(v95.ScaleMax);
        local v98;

        if v96 and v97 then
            if v97 >= v96 then
                local v99 = v97;
                v97 = v96;
                v96 = v99;
            end;

            v98 = v97 + Random_new_ret:NextNumber() * (v96 - v97);
        else
            v98 = tonumber(v95.Scale) or 1;
        end;

        local v100 = createSparkPart(u73, (math.max(v98, 0.01)));
        v100.Archivable = false;
        local v101;

        if v100 then
            v101 = v100:IsA("Model");
        else
            v101 = v100;
        end;

        if v101 then
            v100:PivotTo(u75);
        else
            v100.CFrame = u75;
        end;

        v100.Parent = v76;
        local u102 = {};

        local function collect(p103) -- Line: 378
            -- upvalues: u102 (copy)
            if p103:IsA("BasePart") then
                table.insert(u102, {
                    kind = "part",
                    inst = p103,
                    base = p103.Transparency
                });

                return;
            end;

            if p103:IsA("Trail") or p103:IsA("ParticleEmitter") then
                local v104 = {
                    kind = "fx",
                    inst = p103,
                    base = p103.Enabled,
                    baseLife = p103:IsA("Trail") and p103.Lifetime or nil
                };
                table.insert(u102, v104);
            end;
        end;

        collect(v100);
        local _ = i;

        for _, descendant in ipairs(v100:GetDescendants()) do
            collect(descendant);
        end;

        local Position = u75.Position;
        local v105 = LookVector * v92;
        local v106 = { CFrame.new(Position, Position + (v105.Magnitude > 0 and (v105.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0))) };
        local v107 = 0;
        local v108 = 0;

        while v108 < v84 do
            v105 = (v105 + v86) * math_max_ret;
            local v109 = v105 * 0.016666666666666666;
            local v110;

            if v109.Magnitude > 0 then
                v110 = workspace:Raycast(Position, v109, RaycastParams_new_ret);
            else
                v110 = nil;
            end;

            if v110 then
                local Normal = v110.Normal;
                Position = v110.Position + Normal * 0.02;
                local v111 = v105:Dot(Normal);
                local v112 = v105 - (1 + v80) * v111 * Normal;
                local v113 = v112:Dot(Normal);
                v105 = Normal * v113 + (v112 - Normal * v113) * (1 - v81);
                v107 = v107 + 1;
            else
                Position = Position + v109;
            end;

            v108 = v108 + 0.016666666666666666;
            table.insert(v106, CFrame.new(Position, Position + (v105.Magnitude > 0 and (v105.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0))));

            if v83 <= v107 or v105.Magnitude < v82 then
                break;
            end;
        end;

        local v114 = {
            hidden = false,
            part = v100,
            visuals = u102,
            snaps = v106,
            moveEnd = v108,
            endT = v108 + v85,
            bulk = v100:IsA("BasePart")
        };

        if v91 < v114.endT then
            v91 = v114.endT;
        end;

        table.insert(u90, v114);
    end;

    local v115 = {
        Frontier = v91,
        Length = v91
    };

    local function setHidden(p116, p117) -- Line: 421
        if p116.hidden == p117 then
            return;
        end;

        p116.hidden = p117;

        for _, v in ipairs(p116.visuals) do
            if v.kind == "part" then
                v.inst.Transparency = p117 and 1 or v.base;
            else
                v.inst.Enabled = v.base;
            end;
        end;
    end;

    function v115.Advance() -- Line: 433
    end;

    local u118 = nil;

    local function applyTrailSpeed() -- Line: 439
        -- upvalues: u118 (ref), u90 (ref)
        local math_clamp_ret = math.clamp(shared and shared.__VFXCorePlaySpeed or 1, 0.05, 10);

        if math_clamp_ret == u118 then
            return;
        end;

        u118 = math_clamp_ret;

        for _, v in ipairs(u90) do
            for _, v2 in ipairs(v.visuals) do
                if v2.baseLife then
                    v2.inst.Lifetime = v2.baseLife / math_clamp_ret;
                end;
            end;
        end;
    end;

    local u119 = {};
    local u120 = {};

    function v115.Seek(p121, p122) -- Line: 454
        -- upvalues: applyTrailSpeed (copy), u90 (ref), setHidden (copy), u119 (copy), u120 (copy)
        applyTrailSpeed();
        local v123 = 0;

        for _, v in ipairs(u90) do
            if v.part and v.part.Parent then
                if v.endT <= p122 then
                    setHidden(v, true);
                else
                    setHidden(v, false);
                    local math_max_ret2 = math.max(p122, 0);
                    local v124 = math.min(math_max_ret2, v.moveEnd) / 0.016666666666666666;
                    local v125 = math.floor(v124) + 1;
                    local v126;

                    if #v.snaps <= v125 then
                        v126 = v.snaps[#v.snaps];
                    else
                        v126 = v.snaps[v125]:Lerp(v.snaps[v125 + 1], v124 - math.floor(v124));
                    end;

                    if v.bulk then
                        v123 = v123 + 1;
                        u119[v123] = v.part;
                        u120[v123] = v126;
                    else
                        local part = v.part;
                        local v127;

                        if part then
                            v127 = part:IsA("Model");
                        else
                            v127 = part;
                        end;

                        if v127 then
                            part:PivotTo(v126);
                        else
                            part.CFrame = v126;
                        end;
                    end;
                end;
            end;
        end;

        for i = #u119, v123 + 1, -1 do
            u119[i] = nil;
            u120[i] = nil;
            local _ = i;
        end;

        if v123 > 0 then
            workspace:BulkMoveTo(u119, u120, Enum.BulkMoveMode.FireCFrameChanged);
        end;
    end;

    function v115.Destroy(p128) -- Line: 489
        -- upvalues: u90 (ref)
        for _, v in ipairs(u90) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        u90 = {};
    end;

    return v115;
end;

v1.Emit = v1.Play;

return v1;