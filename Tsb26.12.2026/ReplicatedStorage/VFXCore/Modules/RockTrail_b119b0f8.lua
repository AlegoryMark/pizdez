-- ModuleScript: RockTrail_b119b0f8
-- Path: ReplicatedStorage/VFXCore/Modules/RockTrail_b119b0f8

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local v1 = {
    CastScale = true
};

local function rnum(p2, p3) -- Line: 15
    return p2 + math.random() * (p3 - p2);
end;

local function buildRaycastParams(p4, p5, p6) -- Line: 17
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if p4 and #p4 > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = p4;

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v7 = {};

    if p5 and p5 ~= workspace then
        v7[#v7 + 1] = p5;
    end;

    if type(p6) == "table" then
        for _, v in ipairs(p6) do
            if typeof(v) == "Instance" and v ~= workspace then
                v7[#v7 + 1] = v;
            end;
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v7;

    return RaycastParams_new_ret;
end;

local function getSmokeTemplate() -- Line: 47
    local RockTrail = game:GetService("ReplicatedStorage"):FindFirstChild("RockTrail");

    if RockTrail then
        RockTrail = RockTrail:FindFirstChild("UpSmoke");
    end;

    if RockTrail and RockTrail:IsA("ParticleEmitter") then
        return RockTrail:Clone();
    end;

    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "UpSmoke";
    ParticleEmitter.Texture = "rbxassetid://7216851605";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(91, 93, 105));
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.196, 3.005, 1.202),
        NumberSequenceKeypoint.new(0.87, 4.153, 0.601),
        NumberSequenceKeypoint.new(1, 4.208)
    });
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.606),
        NumberSequenceKeypoint.new(0.214, 0.756),
        NumberSequenceKeypoint.new(0.721, 0.75),
        NumberSequenceKeypoint.new(0.86, 0.85),
        NumberSequenceKeypoint.new(1, 1)
    });
    ParticleEmitter.Lifetime = NumberRange.new(1.6, 2.25);
    ParticleEmitter.Speed = NumberRange.new(0, 95);
    ParticleEmitter.Rate = 20;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-25, 25);
    ParticleEmitter.SpreadAngle = Vector2.new(-20, 20);
    ParticleEmitter.Acceleration = Vector3.new(0, -15, 0);
    ParticleEmitter.Drag = 8;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCamera;
    ParticleEmitter.ZOffset = 1;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
    ParticleEmitter.Enabled = false;

    return ParticleEmitter;
end;

local function resizeParticle(p8, p9) -- Line: 86
    local v10 = {};

    for _, v in ipairs(p8.Size.Keypoints) do
        table.insert(v10, NumberSequenceKeypoint.new(v.Time, v.Value * p9, v.Envelope * p9));
    end;

    p8.Size = NumberSequence.new(v10);
end;

local function makeRock(p11, p12) -- Line: 94
    local Part = Instance.new("Part");
    Part.Size = p11;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = p12 == true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part:SetAttribute("CanGoThroughCamera", true);

    return Part;
end;

local function resolveInst(p13) -- Line: 108
    if type(p13) ~= "string" or p13 == "" then
        return nil;
    end;

    local l_game = game;

    for i in p13:gmatch("[^%.]+") do
        if l_game ~= game or i ~= "game" then
            l_game = l_game:FindFirstChild(i);

            if not l_game then
                return nil;
            end;
        end;
    end;

    return l_game;
end;

local function sidesSmoke(p14) -- Line: 120
    -- upvalues: resolveInst (copy), getSmokeTemplate (copy)
    local v15 = resolveInst(p14);

    if not (v15 and v15:IsA("ParticleEmitter")) then
        return getSmokeTemplate();
    end;

    local v16 = v15:Clone();
    v16.Enabled = false;

    return v16;
end;

local function groundLook(u17) -- Line: 130
    local Instance2 = u17.Instance;

    if Instance2 ~= workspace.Terrain then
        if Instance2:IsA("BasePart") then
            return Instance2.Color, Instance2.Material;
        end;

        return Color3.fromRGB(120, 120, 120), Enum.Material.Slate;
    end;

    local Color3_fromRGB_ret = Color3.fromRGB(227, 206, 157);
    local Sand = Enum.Material.Sand;
    local v18;

    if u17.Material and u17.Material ~= Enum.Material.Water then
        Sand = u17.Material;
        local v19;
        v19, v18 = pcall(function() -- Line: 136
            -- upvalues: u17 (copy)
            return workspace.Terrain:GetMaterialColor(u17.Material);
        end);

        if v19 then
            if not v18 then
                v18 = Color3_fromRGB_ret;
            end;
        else
            v18 = Color3_fromRGB_ret;
        end;
    else
        v18 = Color3_fromRGB_ret;
    end;

    return v18, Sand;
end;

local function sidesSettings(p20) -- Line: 145
    local v21 = tonumber(p20.castScale) or 1;
    local v22 = (v21 <= 0 or v21 == (1 / 0)) and 1 or v21;

    local function n(p23, p24) -- Line: 148
        local v25 = tonumber(p23);

        if v25 ~= nil and v25 then
            p24 = v25;
        end;

        return p24;
    end;

    local function pair(p26, p27, p28, p29) -- Line: 152
        local v30 = tonumber(p26);

        if v30 ~= nil and v30 then
            p28 = v30;
        end;

        local v31 = tonumber(p27);

        if v31 ~= nil and v31 then
            p29 = v31;
        end;

        if p29 >= p28 then
            local v32 = p28;
            p28 = p29;
            p29 = v32;
        end;

        return p29, p28;
    end;

    local v33 = {
        cs = v22
    };
    local v34 = tonumber(p20.Spacing);
    v33.spacing = math.max(((v34 == nil or not v34) and 7 or v34) * v22, 0.25);
    local v35 = tonumber(p20.SpacingRnd);
    v33.spacingRnd = math.clamp((v35 == nil or not v35) and 0.4 or v35, 0, 0.95);
    v33.rayUp = 10 * v22;
    local v36 = tonumber(p20.RayDepth);
    v33.rayDepth = math.max((v36 == nil or not v36) and 50 or v36, 0) + v33.rayUp;
    local SizeMax = p20.SizeMax;
    local v37 = tonumber(p20.SizeMin);
    local v38 = (v37 == nil or not v37) and 4.2 or v37;
    local v39 = tonumber(SizeMax);
    local v40 = (v39 == nil or not v39) and 10.5 or v39;

    if v40 < v38 then
        local v41 = v40;
        v40 = v38;
        v38 = v41;
    end;

    v33.sizeMin = v38;
    v33.sizeMax = v40;
    local v42 = tonumber(p20.AxisRnd);
    v33.axisRnd = math.clamp((v42 == nil or not v42) and 0.3 or v42, 0, 0.95);
    local v43 = tonumber(p20.SideAngle);
    local math_clamp_ret = math.clamp((v43 == nil or not v43) and 68 or v43, 0, 89);
    v33.angle = math.rad(math_clamp_ret);
    local v44 = tonumber(p20.SideOffset);
    v33.offset = ((v44 == nil or not v44) and 0 or v44) * v22;
    local v45 = tonumber(p20.SideJitter);
    v33.sideJitter = ((v45 == nil or not v45) and 3.15 or v45) * v22;
    local v46 = tonumber(p20.AlongJitter);
    v33.alongJitter = (v46 == nil or not v46) and 0.45 or v46;
    local v47 = tonumber(p20.Widen);
    v33.widen = ((v47 == nil or not v47) and 40 or v47) * v22;
    local v48 = tonumber(p20.WidenDist);
    v33.widenDist = math.max(((v48 == nil or not v48) and 600 or v48) * v22, 0.01);
    local v49 = tonumber(p20.MidChance);
    v33.midChance = math.clamp((v49 == nil or not v49) and 0.6 or v49, 0, 1);
    local v50 = tonumber(p20.MidEvery);
    v33.midEvery = math.max(((v50 == nil or not v50) and 12 or v50) * v22, 0.5);
    local MidSizeMax = p20.MidSizeMax;
    local v51 = tonumber(p20.MidSizeMin);
    local v52 = (v51 == nil or not v51) and 2.45 or v51;
    local v53 = tonumber(MidSizeMax);
    local v54 = (v53 == nil or not v53) and 5.95 or v53;

    if v54 < v52 then
        local v55 = v54;
        v54 = v52;
        v52 = v55;
    end;

    v33.midSizeMin = v52;
    v33.midSizeMax = v54;
    local v56 = v33.midSizeMax * v22;
    v33.midSizeMin = v33.midSizeMin * v22;
    v33.midSizeMax = v56;
    local EmbedMax = p20.EmbedMax;
    local v57 = tonumber(p20.EmbedMin);
    local v58 = (v57 == nil or not v57) and -0.3 or v57;
    local v59 = tonumber(EmbedMax);
    local v60 = (v59 == nil or not v59) and 0.15 or v59;

    if v60 < v58 then
        local v61 = v60;
        v60 = v58;
        v58 = v61;
    end;

    v33.embedMin = v58;
    v33.embedMax = v60;
    local v62 = tonumber(p20.PopTime);
    v33.popTime = math.max((v62 == nil or not v62) and 0.25 or v62, 0.01);
    v33.fall = p20.EndMode == "Fall";
    local LingerMax = p20.LingerMax;
    local v63 = tonumber(p20.LingerMin);
    local v64 = (v63 == nil or not v63) and 5 or v63;
    local v65 = tonumber(LingerMax);
    local v66 = (v65 == nil or not v65) and 8 or v65;

    if v66 >= v64 then
        local v67 = v64;
        v64 = v66;
        v66 = v67;
    end;

    v33.lingerMin = v66;
    v33.lingerMax = v64;
    local v68 = tonumber(p20.PopChance);
    v33.popChance = math.clamp((v68 == nil or not v68) and 0.5 or v68, 0, 1);
    local ChunkSizeMax = p20.ChunkSizeMax;
    local v69 = tonumber(p20.ChunkSizeMin);
    local v70 = (v69 == nil or not v69) and 0.35 or v69;
    local v71 = tonumber(ChunkSizeMax);
    local v72 = (v71 == nil or not v71) and 0.6 or v71;

    if v72 >= v70 then
        local v73 = v70;
        v70 = v72;
        v72 = v73;
    end;

    v33.chunkSizeMin = v72;
    v33.chunkSizeMax = v70;
    local ChunkSideMax = p20.ChunkSideMax;
    local v74 = tonumber(p20.ChunkSideMin);
    local v75 = (v74 == nil or not v74) and 8 or v74;
    local v76 = tonumber(ChunkSideMax);
    local v77 = (v76 == nil or not v76) and 18 or v76;

    if v77 < v75 then
        local v78 = v77;
        v77 = v75;
        v75 = v78;
    end;

    v33.chunkSideMin = v75;
    v33.chunkSideMax = v77;
    local v79 = v33.chunkSideMax * v22;
    v33.chunkSideMin = v33.chunkSideMin * v22;
    v33.chunkSideMax = v79;
    local ChunkUpMax = p20.ChunkUpMax;
    local v80 = tonumber(p20.ChunkUpMin);
    local v81 = (v80 == nil or not v80) and 45 or v80;
    local v82 = tonumber(ChunkUpMax);
    local v83 = (v82 == nil or not v82) and 75 or v82;

    if v83 < v81 then
        local v84 = v83;
        v83 = v81;
        v81 = v84;
    end;

    v33.chunkUpMin = v81;
    v33.chunkUpMax = v83;
    local v85 = v33.chunkUpMax * v22;
    v33.chunkUpMin = v33.chunkUpMin * v22;
    v33.chunkUpMax = v85;
    local v86 = tonumber(p20.ChunkLife);
    v33.chunkLife = math.max((v86 == nil or not v86) and 4 or v86, 0.05);
    local v87 = tonumber(p20.SmokeChance);
    v33.smokeChance = math.clamp((v87 == nil or not v87) and 0.15 or v87, 0, 1);
    local v88 = tonumber(p20.SmokeScale);
    v33.smokeScale = (v88 == nil or not v88) and 1 or v88;
    local SmokeLifeMax = p20.SmokeLifeMax;
    local v89 = tonumber(p20.SmokeLifeMin);
    local v90 = (v89 == nil or not v89) and 2.25 or v89;
    local v91 = tonumber(SmokeLifeMax);
    local v92 = (v91 == nil or not v91) and 7 or v91;

    if v92 >= v90 then
        local v93 = v90;
        v90 = v92;
        v92 = v93;
    end;

    v33.smokeLifeMin = v92;
    v33.smokeLifeMax = v90;
    local v94 = tonumber(p20.SmokeSpeed);
    v33.smokeSpeed = math.max((v94 == nil or not v94) and 650 or v94, 0) * v22;
    local SmokeSizeMax = p20.SmokeSizeMax;
    local v95 = tonumber(p20.SmokeSizeMin);
    local v96 = (v95 == nil or not v95) and 6 or v95;
    local v97 = tonumber(SmokeSizeMax);
    local v98 = (v97 == nil or not v97) and 14 or v97;

    if v98 >= v96 then
        local v99 = v96;
        v96 = v98;
        v98 = v99;
    end;

    v33.smokeSizeMin = v98;
    v33.smokeSizeMax = v96;
    local v100 = tonumber(p20.SmokeEmit);
    local math_floor_ret = math.floor((v100 == nil or not v100) and 8 or v100);
    v33.smokeEmit = math.max(math_floor_ret, 0);
    v33.smokeTemplate = p20.SmokeTemplate;
    local v101 = tonumber(p20.PuffEvery);
    local math_floor_ret2 = math.floor((v101 == nil or not v101) and 2 or v101);
    v33.puffEvery = math.max(math_floor_ret2, 0);
    local v102 = tonumber(p20.PuffEmit);
    local math_floor_ret3 = math.floor((v102 == nil or not v102) and 3 or v102);
    v33.puffEmit = math.max(math_floor_ret3, 0);
    local v103 = tonumber(p20.SmokeOut);
    local math_clamp_ret2 = math.clamp((v103 == nil or not v103) and 50 or v103, 0, 89);
    v33.smokeOut = math.rad(math_clamp_ret2);
    local v104 = tonumber(p20.SmokePush);
    v33.smokePush = ((v104 == nil or not v104) and 12 or v104) * v22;
    local v105 = tonumber(p20.SmokeDrift);
    v33.smokeDrift = ((v105 == nil or not v105) and 40 or v105) * v22;
    local v106 = tonumber(p20.CullDist);
    v33.cull = (v106 == nil or not v106) and 600 or v106;
    local v107 = tonumber(p20.MaxRows);
    local math_floor_ret4 = math.floor((v107 == nil or not v107) and 400 or v107);
    v33.maxRows = math.max(math_floor_ret4, 1);

    return v33;
end;

local function sidesSmokeOut(p108, p109) -- Line: 202
    if typeof(p109) ~= "Vector3" then
        return nil;
    end;

    local v110 = p109 - p108 * p109:Dot(p108);

    if v110.Magnitude < 0.0001 then
        return nil;
    end;

    return v110.Unit;
end;

local function sidesSmokeCF(p111, p112, p113, p114) -- Line: 209
    local v115;

    if typeof(p114) == "Vector3" then
        local v116 = p114 - p113 * p114:Dot(p113);

        if v116.Magnitude < 0.0001 then
            v115 = nil;
        else
            v115 = v116.Unit;
        end;
    else
        v115 = nil;
    end;

    if not v115 then
        return CFrame.new(p112);
    end;

    local v117 = p113 * math.cos(p111.smokeOut) + v115 * math.sin(p111.smokeOut);

    return CFrame.fromMatrix(p112 + v115 * p111.smokePush, v115:Cross(p113).Unit, v117.Unit);
end;

local function sidesSmokeDrift(p118, p119, p120) -- Line: 216
    local v121;

    if typeof(p120) == "Vector3" then
        local v122 = p120 - p119 * p120:Dot(p119);

        if v122.Magnitude < 0.0001 then
            v121 = nil;
        else
            v121 = v122.Unit;
        end;
    else
        v121 = nil;
    end;

    return v121 and v121 * p118.smokeDrift or Vector3.new(0, 0, 0);
end;

local function sidesRow(u123, p124, u125, p126, p127, u128, p129, p130, p131, p132) -- Line: 221
    local function groundAt(p133) -- Line: 222
        -- upvalues: u128 (copy), u123 (copy), u125 (copy)
        return workspace:Raycast(p133 + u128 * u123.rayUp, -u128 * u123.rayDepth, u125);
    end;

    local v134 = workspace:Raycast(p126 + u128 * u123.rayUp, -u128 * u123.rayDepth, u125);

    if not v134 then
        return;
    end;

    local math_max_ret = math.max(0, (p126 - v134.Position):Dot(u128));
    local v135 = p127 - u128 * p127:Dot(u128);

    if v135.Magnitude < 0.0001 then
        v135 = u128:Cross(Vector3.new(1, 0, 0));
    end;

    if v135.Magnitude < 0.0001 then
        v135 = u128:Cross(Vector3.new(0, 0, 1));
    end;

    local Unit = v135.Unit:Cross(u128).Unit;
    local v136 = u123.widen * math.clamp(p129 / u123.widenDist, 0, 1);
    local math_tan_ret = math.tan(u123.angle);

    for _, v in ipairs({ -1, 1 }) do
        local v137 = p124(u123.sizeMin, u123.sizeMax);
        local v138 = p126 + p127 * (p124(-1, 1) * u123.spacing * u123.alongJitter);
        local v139 = workspace:Raycast(v138 + u128 * u123.rayUp, -u128 * u123.rayDepth, u125);
        local v140;

        if v139 then
            v140 = math.max(0, (v138 - v139.Position):Dot(u128)) or math_max_ret;
        else
            v140 = math_max_ret;
        end;

        local v141 = v140 * math_tan_ret + u123.offset + v136 + v137 * 0.5 + p124(-1, 1) * u123.sideJitter;
        local v142 = v138 + Unit * (v * math.max(v141, v137 * 0.5));
        local v143 = workspace:Raycast(v142 + u128 * u123.rayUp, -u128 * u123.rayDepth, u125);

        if v143 then
            p131(v143, v137, Unit * v);
        end;
    end;

    for i = 1, math.floor(v136 / u123.midEvery) + 1 do
        local v144;

        if p124(0, 1) < u123.midChance then
            local v145 = p124(u123.midSizeMin, u123.midSizeMax);
            local v146 = p124(-1, 1) * math.max((math_max_ret * math_tan_ret + u123.offset + v136) * 0.8, 1);
            local v147 = p126 + p127 * (p124(-1, 1) * u123.spacing * u123.alongJitter) + Unit * v146;
            local v148 = workspace:Raycast(v147 + u128 * u123.rayUp, -u128 * u123.rayDepth, u125);

            if v148 then
                p131(v148, v145, Unit * (v146 < 0 and -1 or 1));
                v144 = i;
            else
                v144 = i;
            end;
        else
            v144 = i;
        end;
    end;

    if u123.puffEvery > 0 and p130 % u123.puffEvery == 0 then
        p132(v134, Unit * (p130 // u123.puffEvery % 2 == 0 and 1 or -1), u128);
    end;
end;

local function propsAt(p149, p150, p151) -- Line: 273
    if type(p149) ~= "table" or #p149 == 0 then
        return p151;
    end;

    local v152 = p149[1];

    if p150 <= v152.t then
        return v152;
    end;

    for i = 2, #p149 do
        local v153 = p149[i];

        if p150 <= v153.t then
            local v154 = v153.t - v152.t;
            local v155 = v154 > 0 and ((p150 - v152.t) / v154 or 0) or 0;
            local v156 = {};

            for i2, v in pairs(v152) do
                local v157 = v153[i2];

                if i2 == "t" or (type(v) ~= "number" or type(v157) ~= "number") then
                    v156[i2] = v;
                else
                    v156[i2] = v + (v157 - v) * v155;
                end;
            end;

            return v156;
        end;

        v152 = v153;
        local _ = i;
    end;

    return p149[#p149];
end;

local function timedPuffKill(u158, u159) -- Line: 304
    task.spawn(function() -- Line: 305
        -- upvalues: u159 (copy), u158 (copy)
        local v160 = u159;

        while v160 > 0 do
            local task_wait_ret = task.wait(0.25);

            if not (u158 and u158.Parent) then
                return;
            end;

            v160 = v160 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
        end;

        if u158 and u158.Parent then
            u158:Destroy();
        end;
    end);
end;

function v1.Play(p161) -- Line: 320
    -- upvalues: sidesSettings (copy), buildRaycastParams (copy), TweenService (copy), groundLook (copy), resolveInst (copy), getSmokeTemplate (copy), resizeParticle (copy), sidesSmokeCF (copy), sidesRow (copy), rnum (copy), propsAt (copy), RunService (copy)
    local u162 = p161 or {};
    local GetOrigin = u162.GetOrigin;

    if not GetOrigin then
        local Origin = u162.Origin;

        if typeof(Origin) == "Instance" then
            GetOrigin = function() -- Line: 326
                -- upvalues: Origin (copy)
                if Origin:IsA("Attachment") then
                    return Origin.WorldCFrame;
                end;

                if Origin:IsA("BasePart") then
                    return Origin.CFrame;
                end;

                return nil;
            end;
        elseif typeof(Origin) == "CFrame" then
            GetOrigin = function() -- Line: 332
                -- upvalues: Origin (copy)
                return Origin;
            end;
        else
            if typeof(Origin) ~= "Vector3" then
                return;
            end;

            GetOrigin = function() -- Line: 334
                -- upvalues: Origin (copy)
                return CFrame.new(Origin);
            end;
        end;
    end;

    local u163 = u162.Duration or 3;
    local v164 = u162.Rate or 60;
    local u165 = v164 <= 0 and 1 or v164;
    local u166 = u162.LingerMin or 5;
    local u167 = u162.LingerMax or 8;
    local u168 = {
        rate = u165,
        rayDepth = u162.RayDepth or 7,
        scatter = u162.Scatter or 3,
        sizeMin = u162.SizeMin or 0.6,
        sizeMax = u162.SizeMax or 2,
        popChance = u162.PopChance or 0.5,
        smokeChance = u162.SmokeChance or 0.33,
        smokeScale = u162.SmokeScale or 1,
        lingerMin = u166,
        lingerMax = u167
    };
    local PropsPath = u162.PropsPath;
    local u169 = u162.SurfaceMode == true;
    local v170 = u162.Pattern == "Sides";
    local u171;

    if v170 then
        u171 = sidesSettings(u162) or nil;
    else
        u171 = nil;
    end;

    local u172 = {};
    local u173 = {
        rows = 0,
        along = 0,
        nextRow = 0
    };
    local u174 = {};
    local u175 = {};

    local function castScaleNow() -- Line: 363
        -- upvalues: u162 (ref)
        local v176 = tonumber(u162.castScale);

        return not (v176 and (v176 > 0 and v176 < (1 / 0))) and 1 or v176;
    end;

    local Parent = u162.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local u177 = buildRaycastParams(u162.Whitelist, Parent, u162.Ignore);
    local u178 = {};
    local u179 = {};
    local u180 = true;
    local u181 = false;
    local u182 = 0;
    local u183 = 0;
    local u184 = nil;
    shared.__VFXCoreRockTrailActive = shared.__VFXCoreRockTrailActive or {};
    local u185 = tostring(math.random(1, 2147483647)) .. "_" .. tostring(os.clock());

    local function cleanup(u186) -- Line: 393
        -- upvalues: u181 (ref), u172 (copy), u178 (copy), u175 (copy), u166 (copy), u167 (copy), u174 (copy), TweenService (ref)
        if u181 then
            return;
        end;

        u181 = true;

        if u186 then
            for _, v in ipairs(u172) do
                if v and v.Parent then
                    task.delay(0.05 + math.random() * 0.3, function() -- Line: 399
                        -- upvalues: v (copy)
                        if v and v.Parent then
                            v:Destroy();
                        end;
                    end);
                end;
            end;
        end;

        for _, v in ipairs(u178) do
            if v and v.Parent then
                local v187 = u186 and 0.05 + math.random() * 0.3 or u175[v];

                if not v187 then
                    local v188 = u166;
                    v187 = v188 + math.random() * (u167 - v188);
                end;

                task.delay(v187, function() -- Line: 408
                    -- upvalues: v (copy), u186 (copy), u174 (ref), TweenService (ref)
                    if v and v.Parent then
                        local v189 = u186 and 0.15 + math.random() * 0.15 or 0.45 + math.random() * 0.35000000000000003;
                        local v190 = u174[v] and u174[v] * v.Size.Magnitude or Vector3.new(0, v.Size.Magnitude, 0);
                        TweenService:Create(v, TweenInfo.new(v189, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v.CFrame - v190
                        }):Play();
                        task.delay(v189 + 0.05, function() -- Line: 418
                            -- upvalues: v (ref)
                            if v then
                                v:Destroy();
                            end;
                        end);
                    end;
                end);
            end;
        end;
    end;

    local function stop(p191) -- Line: 425
        -- upvalues: u180 (ref), u184 (ref), u185 (copy), cleanup (copy)
        u180 = false;

        if u184 then
            u184:Disconnect();
            u184 = nil;
        end;

        shared.__VFXCoreRockTrailActive[u185] = nil;
        cleanup(p191);
    end;

    local u192 = nil;
    shared.__VFXCoreRockTrailActive[u185] = {
        stop = stop,

        finish = function() -- Line: 436, Name: finishSoft
            -- upvalues: u180 (ref), u192 (ref), GetOrigin (ref), cleanup (copy)
            if not u180 then
                return;
            end;

            if u192 then
                u192(GetOrigin());
            end;

            u180 = false;
            cleanup(false);
        end
    };

    if v170 then
        local function sidesKill(u193, p194) -- Line: 445
            task.delay(p194, function() -- Line: 446
                -- upvalues: u193 (copy)
                if u193 and u193.Parent then
                    u193:Destroy();
                end;
            end);
        end;

        local function sidesEnd(u195, p196) -- Line: 450
            -- upvalues: u171 (copy), TweenService (ref)
            if not (u195 and u195.Parent) then
                return;
            end;

            if u171.fall then
                TweenService:Create(u195, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = u195.CFrame - Vector3.new(0, 0.5 * workspace.Gravity, 0)
                }):Play();
                task.delay(1.05, function() -- Line: 446
                    -- upvalues: u195 (copy)
                    if u195 and u195.Parent then
                        u195:Destroy();
                    end;
                end);

                return;
            end;

            local v197 = 0.45 + math.random() * 0.35000000000000003;
            TweenService:Create(u195, TweenInfo.new(v197, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                CFrame = u195.CFrame - p196 * u195.Size.Magnitude
            }):Play();
            task.delay(v197 + 0.05, function() -- Line: 446
                -- upvalues: u195 (copy)
                if u195 and u195.Parent then
                    u195:Destroy();
                end;
            end);
        end;

        local function emitPuff(p198, p199, p200, p201, u202) -- Line: 465
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;

            if typeof(p198) == "CFrame" then
                Attachment.WorldCFrame = p198;
            else
                Attachment.WorldPosition = p198;
            end;

            p200.Color = ColorSequence.new(p199);
            p200.Parent = Attachment;
            shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreEmitters[p200] = p200.TimeScale;
            p200:Emit(p201);
            task.spawn(function() -- Line: 305
                -- upvalues: u202 (copy), Attachment (copy)
                local v203 = u202;

                while v203 > 0 do
                    local task_wait_ret = task.wait(0.25);

                    if not (Attachment and Attachment.Parent) then
                        return;
                    end;

                    v203 = v203 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
                end;

                if Attachment and Attachment.Parent then
                    Attachment:Destroy();
                end;
            end);
        end;

        local function sidesRock(p204, p205, p206, u207) -- Line: 476
            -- upvalues: groundLook (ref), u171 (copy), u162 (ref), Parent (ref), u172 (copy), TweenService (ref), sidesEnd (copy), resolveInst (ref), getSmokeTemplate (ref), resizeParticle (ref), emitPuff (copy), sidesSmokeCF (ref), u179 (copy)
            local v208, v209 = groundLook(p204);
            local axisRnd = u171.axisRnd;
            local v210 = 1 - axisRnd;
            local v211 = p205 * (v210 + math.random() * (1 + axisRnd - v210));
            local v212 = 1 - axisRnd;
            local v213 = p205 * (v212 + math.random() * (1 + axisRnd - v212));
            local v214 = 1 - axisRnd;
            local v215 = p205 * (v214 + math.random() * (1 + axisRnd - v214));
            local Vector3_new_ret = Vector3.new(v211, v213, v215);
            local CastShadow = u162.CastShadow;
            local Part = Instance.new("Part");
            Part.Size = Vector3_new_ret;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = CastShadow == true;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part:SetAttribute("CanGoThroughCamera", true);
            Part.Color = v208;
            Part.Material = v209;
            local embedMin = u171.embedMin;
            local embedMax = u171.embedMax;
            local CFrame_new_ret = CFrame.new(p204.Position + u207 * (p205 * (embedMin + math.random() * (embedMax - embedMin))));
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-360, 360);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-360, 360);
            local v216 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
            Part.CFrame = v216 - u207 * p205;
            Part.Parent = Parent;
            u172[#u172 + 1] = Part;
            TweenService:Create(Part, TweenInfo.new(u171.popTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                CFrame = v216
            }):Play();
            local lingerMin = u171.lingerMin;
            local lingerMax = u171.lingerMax;
            task.delay(lingerMin + math.random() * (lingerMax - lingerMin), function() -- Line: 487
                -- upvalues: sidesEnd (ref), Part (copy), u207 (copy)
                sidesEnd(Part, u207);
            end);

            if math.random() < u171.smokeChance then
                local v217 = resolveInst(u171.smokeTemplate);
                local v218;

                if v217 and v217:IsA("ParticleEmitter") then
                    v218 = v217:Clone();
                    v218.Enabled = false;
                else
                    v218 = getSmokeTemplate();
                end;

                v218.Lifetime = NumberRange.new(u171.smokeLifeMin, u171.smokeLifeMax);
                local Vector3_new_ret2 = Vector3.new(0, -2 * u171.cs, 0);
                local v219;

                if typeof(p206) == "Vector3" then
                    local v220 = p206 - u207 * p206:Dot(u207);

                    if v220.Magnitude < 0.0001 then
                        v219 = nil;
                    else
                        v219 = v220.Unit;
                    end;
                else
                    v219 = nil;
                end;

                v218.Acceleration = Vector3_new_ret2 + (v219 and v219 * u171.smokeDrift or Vector3.new(0, 0, 0));
                v218.Speed = NumberRange.new(0, math.random() * u171.smokeSpeed);
                local smokeSizeMin = u171.smokeSizeMin;
                local smokeSizeMax = u171.smokeSizeMax;
                resizeParticle(v218, (smokeSizeMin + math.random() * (smokeSizeMax - smokeSizeMin)) * u171.smokeScale);
                emitPuff(sidesSmokeCF(u171, p204.Position, u207, p206), v208, v218, u171.smokeEmit, 10);
            end;

            if math.random() < u171.popChance then
                local chunkSizeMin = u171.chunkSizeMin;
                local chunkSizeMax = u171.chunkSizeMax;
                local v221 = Vector3.new(1, 1, 1) * (p205 * (chunkSizeMin + math.random() * (chunkSizeMax - chunkSizeMin)));
                local CastShadow2 = u162.CastShadow;
                local Part2 = Instance.new("Part");
                Part2.Size = v221;
                Part2.Anchored = true;
                Part2.CanCollide = false;
                Part2.CanQuery = false;
                Part2.CanTouch = false;
                Part2.CastShadow = CastShadow2 == true;
                Part2.TopSurface = Enum.SurfaceType.Smooth;
                Part2.BottomSurface = Enum.SurfaceType.Smooth;
                Part2:SetAttribute("CanGoThroughCamera", true);
                Part2.Color = v208;
                Part2.Material = v209;
                Part2.CFrame = CFrame.new(p204.Position + u207 * (p205 * 0.6));
                Part2.Parent = Parent;
                u172[#u172 + 1] = Part2;
                local v222 = {
                    boost = 0,
                    part = Part2
                };
                local chunkSideMin = u171.chunkSideMin;
                local chunkSideMax = u171.chunkSideMax;
                local v223 = p206 * (chunkSideMin + math.random() * (chunkSideMax - chunkSideMin));
                local chunkUpMin = u171.chunkUpMin;
                local chunkUpMax = u171.chunkUpMax;
                v222.vel = v223 + u207 * (chunkUpMin + math.random() * (chunkUpMax - chunkUpMin));
                local v224 = -10 + math.random() * 20;
                local v225 = -10 + math.random() * 20;
                local v226 = -10 + math.random() * 20;
                v222.spin = Vector3.new(v224, v225, v226);
                v222.floor = p204.Position.Y;
                local v227;

                if u171.cs == 1 then
                    v227 = nil;
                else
                    v227 = u171.cs or nil;
                end;

                v222.gravScale = v227;
                table.insert(u179, v222);
                task.delay(u171.chunkLife, function() -- Line: 446
                    -- upvalues: Part2 (copy)
                    if Part2 and Part2.Parent then
                        Part2:Destroy();
                    end;
                end);
            end;
        end;

        local function sidesPuff(p228, p229, p230) -- Line: 513
            -- upvalues: groundLook (ref), u171 (copy), resolveInst (ref), getSmokeTemplate (ref), emitPuff (copy), sidesSmokeCF (ref)
            local v231 = groundLook(p228);
            local v232 = resolveInst(u171.smokeTemplate);
            local v233;

            if v232 and v232:IsA("ParticleEmitter") then
                v233 = v232:Clone();
                v233.Enabled = false;
            else
                v233 = getSmokeTemplate();
            end;

            local v234 = p230 or Vector3.new(0, 1, 0);
            local Acceleration = v233.Acceleration;
            local v235;

            if typeof(p229) == "Vector3" then
                local v236 = p229 - v234 * p229:Dot(v234);

                if v236.Magnitude < 0.0001 then
                    v235 = nil;
                else
                    v235 = v236.Unit;
                end;
            else
                v235 = nil;
            end;

            v233.Acceleration = Acceleration + (v235 and v235 * u171.smokeDrift or Vector3.new(0, 0, 0));
            emitPuff(sidesSmokeCF(u171, p228.Position, v234, p229), v231, v233, u171.puffEmit, 6);
        end;

        u192 = function(p237) -- Line: 520
            -- upvalues: u169 (copy), u173 (copy), u171 (copy), sidesRow (ref), rnum (ref), u177 (copy), sidesRock (copy), sidesPuff (copy)
            if not p237 then
                return;
            end;

            local u238 = u169 and (p237.UpVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
            local Position = p237.Position;
            local v239 = u173;
            local v240 = v239.prev or Position;
            local v241 = Position - v240;
            local Magnitude = v241.Magnitude;
            local v242 = Magnitude > 0.0001 and v241 / Magnitude or (v239.dir or p237.LookVector);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            while v239.nextRow <= v239.along + Magnitude and v239.rows < u171.maxRows do
                local v243 = v240 + v241 * (Magnitude > 0.0001 and (math.clamp((v239.nextRow - v239.along) / Magnitude, 0, 1) or 1) or 1);
                local nextRow = v239.nextRow;
                local v244 = 1 - u171.spacingRnd;
                local v245 = 1 + u171.spacingRnd;
                v239.nextRow = v239.nextRow + u171.spacing * (v244 + math.random() * (v245 - v244));

                if u171.cull <= 0 or (not workspace_CurrentCamera or (workspace_CurrentCamera.CFrame.Position - v243).Magnitude < u171.cull) then
                    v239.rows = v239.rows + 1;
                    sidesRow(u171, rnum, u177, v243, v242, u238, nextRow, v239.rows, function(p246, p247, p248) -- Line: 538
                        -- upvalues: sidesRock (ref), u238 (copy)
                        sidesRock(p246, p247, p248, u238);
                    end, sidesPuff);
                end;
            end;

            v239.along = v239.along + Magnitude;
            v239.prev = Position;
            v239.dir = v242;
        end;
    end;

    local function spawnOne() -- Line: 547
        -- upvalues: propsAt (ref), PropsPath (copy), u182 (ref), u168 (copy), GetOrigin (ref), u162 (ref), u169 (copy), u177 (copy), u174 (copy), Parent (ref), u178 (copy), u175 (copy), TweenService (ref), u179 (copy), getSmokeTemplate (ref), resizeParticle (ref)
        local v249 = propsAt(PropsPath, u182, u168);
        local v250 = GetOrigin();

        if not v250 then
            return;
        end;

        local v251 = tonumber(u162.castScale);
        local v252 = not (v251 and (v251 > 0 and v251 < (1 / 0))) and 1 or v251;
        local u253;

        if u169 then
            u253 = workspace:Raycast(v250.Position, -v250.UpVector * v249.rayDepth, u177);
        else
            u253 = workspace:Raycast(v250.Position, Vector3.new(0, -v249.rayDepth, 0), u177);
        end;

        if not u253 then
            return;
        end;

        local Instance2 = u253.Instance;
        local Position = u253.Position;
        local v254, v255, v256;

        if u169 then
            v254 = u253.Normal;
            local v257 = v250.RightVector - v254 * v250.RightVector:Dot(v254);

            if v257.Magnitude < 0.0001 then
                v257 = v250.LookVector - v254 * v250.LookVector:Dot(v254);
            end;

            v255 = v257.Magnitude > 0.0001 and v257.Unit or Vector3.new(1, 0, 0);
            v256 = v254:Cross(v255);
        else
            v254 = nil;
            v255 = nil;
            v256 = nil;
        end;

        local sizeMin = v249.sizeMin;
        local sizeMax = v249.sizeMax;
        local v258 = sizeMin + math.random() * (sizeMax - sizeMin);
        local Vector3_new_ret = Vector3.new(v258, v258, v258);
        local CastShadow = u162.CastShadow;
        local Part = Instance.new("Part");
        Part.Size = Vector3_new_ret;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = CastShadow == true;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part:SetAttribute("CanGoThroughCamera", true);

        if Instance2 == workspace.Terrain then
            Part.Material = Enum.Material.Sand;
            Part.Color = Color3.fromRGB(227, 206, 157);

            if u253.Material and u253.Material ~= Enum.Material.Water then
                Part.Material = u253.Material;
                local success, result = pcall(function() -- Line: 576
                    -- upvalues: u253 (ref)
                    return workspace.Terrain:GetMaterialColor(u253.Material);
                end);

                if success and result then
                    Part.Color = result;
                end;
            end;
        else
            Part.Color = Instance2.Color;
            Part.Material = Instance2.Material;
        end;

        if u169 then
            local CFrame_new = CFrame.new;
            local v259 = -v249.scatter;
            local scatter = v249.scatter;
            local v260 = Position + v255 * (v259 + math.random() * (scatter - v259));
            local v261 = -v249.scatter;
            local scatter2 = v249.scatter;
            local v262 = CFrame_new(v260 + v256 * (v261 + math.random() * (scatter2 - v261)));
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-360, 360);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-360, 360);
            Part.CFrame = v262 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
        else
            local CFrame_new = CFrame.new;
            local v263 = -v249.scatter;
            local scatter = v249.scatter;
            local v264 = Position.X + (v263 + math.random() * (scatter - v263));
            local v265 = -v249.scatter;
            local scatter2 = v249.scatter;
            local v266 = CFrame_new(v264, Position.Y, Position.Z + (v265 + math.random() * (scatter2 - v265)));
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-360, 360);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-360, 360);
            Part.CFrame = v266 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
        end;

        local CFrame2 = Part.CFrame;

        if u169 then
            Part.CFrame = Part.CFrame - v254 * (Part.Size.Y / 2);
            u174[Part] = v254;
        else
            Part.CFrame = Part.CFrame - Vector3.new(0, Part.Size.Y / 2, 0);
        end;

        Part.Parent = Parent;
        table.insert(u178, Part);
        local lingerMin = v249.lingerMin;
        local lingerMax = v249.lingerMax;
        u175[Part] = lingerMin + math.random() * (lingerMax - lingerMin);
        TweenService:Create(Part, TweenInfo.new(0.2 + math.random() * 0.09999999999999998, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            CFrame = CFrame2
        }):Play();

        if math.random() < v249.popChance then
            local v267 = Part:Clone();
            v267.Size = v267.Size * (0.3 + math.random() * 0.3);
            v267.CFrame = CFrame2;
            v267.Parent = Parent;
            table.insert(u178, v267);
            local lingerMin2 = v249.lingerMin;
            local lingerMax2 = v249.lingerMax;
            u175[v267] = lingerMin2 + math.random() * (lingerMax2 - lingerMin2);
            local v268 = {
                boost = 0.15,
                part = v267
            };
            local math_random_ret = math.random(-2, 2);
            local math_random_ret2 = math.random(6, 10);
            v268.vel = Vector3.new(math_random_ret, math_random_ret2, math.random(-2, 2)) * (3 + math.random() * 1);
            local v269 = -6 + math.random() * 12;
            local v270 = -6 + math.random() * 12;
            local v271 = -6 + math.random() * 12;
            v268.spin = Vector3.new(v269, v270, v271);
            v268.floor = Position.Y;
            table.insert(u179, v268);

            if u169 then
                local v272 = u179[#u179];
                local vel = v272.vel;
                v272.vel = v255 * vel.X + v254 * vel.Y + v256 * vel.Z;
                v272.surf = true;
            end;

            if v252 ~= 1 then
                local v273 = u179[#u179];
                v273.vel = v273.vel * v252;
                v273.gravScale = v252;
            end;
        end;

        if math.random() < v249.smokeChance then
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            Attachment.WorldPosition = Position;
            local v274 = getSmokeTemplate();
            v274.Parent = Attachment;
            v274.Color = ColorSequence.new(Instance2 == workspace.Terrain and Part.Color or Instance2.Color);
            v274.Lifetime = NumberRange.new(1.5, 3.5);

            if v252 == 1 then
                v274.Acceleration = Vector3.new(0, -2, 0);
                v274.Speed = NumberRange.new(0, 0 + math.random() * 35);
            else
                v274.Acceleration = Vector3.new(0, -2 * v252, 0);
                v274.Speed = NumberRange.new(0, (0 + math.random() * 35) * v252);
            end;

            resizeParticle(v274, (0.4 + math.random() * 0.19999999999999996) * v249.smokeScale);
            shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreEmitters[v274] = v274.TimeScale;
            v274:Emit(3);
            local u275 = 10;
            task.spawn(function() -- Line: 305
                -- upvalues: u275 (copy), Attachment (copy)
                local v276 = u275;

                while v276 > 0 do
                    local task_wait_ret = task.wait(0.25);

                    if not (Attachment and Attachment.Parent) then
                        return;
                    end;

                    v276 = v276 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
                end;

                if Attachment and Attachment.Parent then
                    Attachment:Destroy();
                end;
            end);
        end;
    end;

    local GetTime = u162.GetTime;
    u184 = RunService.Heartbeat:Connect(function(p277) -- Line: 664
        -- upvalues: GetTime (copy), u182 (ref), u179 (copy), u177 (copy), u174 (copy), u180 (ref), u163 (copy), u192 (ref), GetOrigin (ref), cleanup (copy), u183 (ref), propsAt (ref), PropsPath (copy), u168 (copy), u165 (ref), spawnOne (copy), u184 (ref), u185 (copy)
        if GetTime then
            local success, result = pcall(GetTime);

            if success and type(result) == "number" then
                p277 = math.max(result - u182, 0);
                u182 = math.max(result, u182);
            else
                u182 = u182 + p277;
            end;
        else
            u182 = u182 + p277;
        end;

        local workspace_Gravity = workspace.Gravity;

        for i = #u179, 1, -1 do
            local v278 = u179[i];
            local part = v278.part;
            local v279;

            if part and part.Parent then
                if v278.boost > 0 then
                    v278.boost = v278.boost - p277;
                elseif v278.gravScale then
                    v278.vel = v278.vel - Vector3.new(0, workspace_Gravity * v278.gravScale * p277, 0);
                else
                    v278.vel = v278.vel - Vector3.new(0, workspace_Gravity * p277, 0);
                end;

                if v278.surf then
                    local v280 = v278.vel * p277;
                    local v281;

                    if v278.boost <= 0 and v280.Magnitude > 0 then
                        v281 = workspace:Raycast(part.Position, v280, u177) or nil;
                    else
                        v281 = nil;
                    end;

                    v278.age = (v278.age or 0) + p277;

                    if v281 then
                        part.CFrame = CFrame.new(v281.Position + v281.Normal * (part.Size.Y / 2)) * (part.CFrame - part.Position);
                        u174[part] = v281.Normal;
                        table.remove(u179, i);
                        v279 = i;
                    elseif v278.age > 6 then
                        table.remove(u179, i);
                        v279 = i;
                    else
                        part.CFrame = CFrame.new(part.Position + v280) * (part.CFrame - part.Position) * CFrame.Angles(v278.spin.X * p277, v278.spin.Y * p277, v278.spin.Z * p277);
                        v279 = i;
                    end;
                else
                    part.CFrame = CFrame.new(part.Position + v278.vel * p277) * (part.CFrame - part.Position) * CFrame.Angles(v278.spin.X * p277, v278.spin.Y * p277, v278.spin.Z * p277);

                    if v278.vel.Y < 0 and part.Position.Y <= v278.floor + part.Size.Y / 2 then
                        part.CFrame = CFrame.new(part.Position.X, v278.floor + part.Size.Y / 2, part.Position.Z) * (part.CFrame - part.Position);
                        table.remove(u179, i);
                        v279 = i;
                    else
                        v279 = i;
                    end;
                end;
            else
                table.remove(u179, i);
                v279 = i;
            end;
        end;

        if u180 and u163 <= u182 then
            if u192 then
                u192(GetOrigin());
            end;

            u180 = false;
            cleanup(false);
        end;

        if u180 and u192 then
            u192(GetOrigin());

            return;
        end;

        if u180 then
            u183 = u183 + p277;
            local v282 = propsAt(PropsPath, u182, u168).rate or u165;
            local v283 = 1 / math.max(v282, 0.05);

            while v283 <= u183 do
                u183 = u183 - v283;
                spawnOne();
            end;
        elseif #u179 == 0 then
            if u184 then
                u184:Disconnect();
                u184 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u185] = nil;
        end;
    end);
end;

function v1.CreateSim(p284) -- Line: 751
    -- upvalues: buildRaycastParams (copy), getSmokeTemplate (copy), sidesSettings (copy), sidesRow (copy), groundLook (copy), sidesSmokeCF (copy), propsAt (copy), resolveInst (copy), resizeParticle (copy)
    local u285 = p284 or {};
    local Random_new_ret = Random.new(u285.Seed or 1);

    local function rr(p286, p287) -- Line: 755
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextNumber(p286, p287);
    end;

    local function ri(p288, p289) -- Line: 756
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextInteger(p288, p289);
    end;

    local v290 = u285.Duration or 1;
    local v291 = u285.Rate or 10;
    local v292 = v291 <= 0 and 1 or v291;

    if v290 / (1 / v292) > 240 then
        local _ = v290 / 240;
    end;

    local v293 = u285.RayDepth or 7;
    local v294 = {
        rate = v292,
        rayDepth = v293,
        scatter = u285.Scatter or 3,
        sizeMin = u285.SizeMin or 0.6,
        sizeMax = u285.SizeMax or 2,
        popChance = u285.PopChance or 0.5,
        smokeChance = u285.SmokeChance or 0.33,
        smokeScale = u285.SmokeScale or 1,
        lingerMin = u285.LingerMin or 5,
        lingerMax = u285.LingerMax or 8
    };
    local PropsPath = u285.PropsPath;
    local Parent = u285.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local u295 = buildRaycastParams(u285.Whitelist, Parent, u285.Ignore);
    local u296 = u285.OriginPath or {};

    local function originAt(p297) -- Line: 792
        -- upvalues: u296 (copy)
        if #u296 == 0 then
            return nil;
        end;

        if #u296 == 1 then
            return u296[1].pos;
        end;

        local v298 = u296[1];

        for i = 2, #u296 do
            local v299 = u296[i];

            if p297 <= v299.t then
                local v300 = v299.t - v298.t;

                return v298.pos:Lerp(v299.pos, (math.clamp(v300 > 0 and ((p297 - v298.t) / v300 or 0) or 0, 0, 1)));
            end;

            v298 = v299;
            local _ = i;
        end;

        return u296[#u296].pos;
    end;

    local u301 = u285.SurfaceMode == true;

    local function surfAt(p302) -- Line: 808
        -- upvalues: u296 (copy)
        local function pick(p303) -- Line: 809
            return p303.up or Vector3.new(0, 1, 0), p303.look or Vector3.new(0, 0, 1);
        end;

        if #u296 == 0 then
            return Vector3.new(0, 1, 0), Vector3.new(0, 0, 1);
        end;

        if #u296 == 1 then
            return pick(u296[1]);
        end;

        local v304 = u296[1];

        for i = 2, #u296 do
            local v305 = u296[i];

            if p302 <= v305.t then
                local v306 = v305.t - v304.t;
                local math_clamp_ret = math.clamp(v306 > 0 and ((p302 - v304.t) / v306 or 0) or 0, 0, 1);
                local v307 = v304.look or Vector3.new(0, 0, 1);
                local v308 = v305.look or Vector3.new(0, 0, 1);
                local v309 = (v304.up or Vector3.new(0, 1, 0)):Lerp(v305.up or Vector3.new(0, 1, 0), math_clamp_ret);
                local v310 = v307:Lerp(v308, math_clamp_ret);

                return v309.Magnitude > 0.0001 and v309.Unit or Vector3.new(0, 1, 0), v310.Magnitude > 0.0001 and v310.Unit or Vector3.new(0, 0, 1);
            end;

            v304 = v305;
            local _ = i;
        end;

        return pick(u296[#u296]);
    end;

    local u311 = {};
    local u312 = {};

    local function bakeChunk(p313) -- Line: 830
        -- upvalues: u301 (copy), u295 (copy)
        local fly = p313.fly;
        local vel = fly.vel;
        local pos = fly.pos;
        local rotCF = fly.rotCF;
        local spin = fly.spin;
        local size = p313.size;
        local v314 = { CFrame.new(pos) * rotCF };
        local v315 = fly.boost or 0.15;
        local v316 = false;
        local v317 = 0;
        local v318 = nil;

        while not v316 and v317 < 6 do
            if v315 > 0 then
                v315 = v315 - 0.016666666666666666;
            else
                vel = vel - Vector3.new(0, workspace.Gravity * 0.016666666666666666, 0);
            end;

            if u301 then
                local v319 = vel * 0.016666666666666666;
                local v320;

                if v315 <= 0 and v319.Magnitude > 0 then
                    v320 = workspace:Raycast(pos, v319, u295) or nil;
                else
                    v320 = nil;
                end;

                if v320 then
                    pos = v320.Position + v320.Normal * (size.Y / 2);
                    v318 = v320.Normal;
                    v316 = true;
                else
                    pos = pos + v319;
                end;
            else
                pos = pos + vel * 0.016666666666666666;
            end;

            rotCF = rotCF * CFrame.Angles(spin.X * 0.016666666666666666, spin.Y * 0.016666666666666666, spin.Z * 0.016666666666666666);

            if not (u301 or (vel.Y >= 0 or pos.Y > fly.gy + size.Y / 2)) then
                pos = Vector3.new(pos.X, fly.gy + size.Y / 2, pos.Z);
                v316 = true;
            end;

            v317 = v317 + 0.016666666666666666;
            local v321 = CFrame.new(pos) * rotCF;
            table.insert(v314, v321);
        end;

        p313.snaps = v314;
        p313.flightDur = v317;
        p313.sinkDir = v318;
        p313.fly = nil;
    end;

    local u322 = getSmokeTemplate();
    local u323 = {};
    local u324 = 0;
    local v325 = u285.Pattern == "Sides";
    local SmokeTemplate = u285.SmokeTemplate;

    if v325 then
        local u326 = sidesSettings(u285);
        local v327 = nil;
        local v328 = 0;
        local v329 = 0;
        local v330 = 0;

        for i = 1, #u296 do
            local v331 = u296[i];
            local v332 = u296[i - 1] or v331;
            local v333 = v331.pos - v332.pos;
            local Magnitude = v333.Magnitude;
            local v334 = Magnitude > 0.0001 and v333 / Magnitude;
            local v335;

            if v334 then
                v335 = i;
                v327 = v334;
            elseif v327 then
                v335 = i;
            else
                v327 = v331.look;

                if v327 then
                    v335 = i;
                else
                    v335 = i;
                    v327 = Vector3.new(0, 0, 1);
                end;
            end;

            while v329 <= v328 + Magnitude and v330 < u326.maxRows do
                local v336 = Magnitude > 0.0001 and (math.clamp((v329 - v328) / Magnitude, 0, 1) or 1) or 1;
                local v337 = v332.pos + v333 * v336;
                local u338 = v332.t + (v331.t - v332.t) * v336;
                local u339 = not u301 and Vector3.new(0, 1, 0) or surfAt(u338);
                local v340 = v329 + u326.spacing * Random_new_ret:NextNumber(1 - u326.spacingRnd, 1 + u326.spacingRnd);
                v330 = v330 + 1;
                sidesRow(u326, rr, u295, v337, v327, u339, v329, v330, function(p341, p342, p343) -- Line: 901
                    -- upvalues: groundLook (ref), u326 (copy), Random_new_ret (copy), u339 (ref), u338 (copy), u301 (copy), u324 (ref), u311 (ref), u323 (copy), sidesSmokeCF (ref), rr (copy), u312 (ref)
                    local v344, v345 = groundLook(p341);
                    local axisRnd = u326.axisRnd;
                    local v346 = p342 * Random_new_ret:NextNumber(1 - axisRnd, 1 + axisRnd);
                    local v347 = p342 * Random_new_ret:NextNumber(1 - axisRnd, 1 + axisRnd);
                    local v348 = p342 * Random_new_ret:NextNumber(1 - axisRnd, 1 + axisRnd);
                    local Vector3_new_ret = Vector3.new(v346, v347, v348);
                    local CFrame_new_ret = CFrame.new(p341.Position + u339 * (p342 * Random_new_ret:NextNumber(u326.embedMin, u326.embedMax)));
                    local CFrame_Angles = CFrame.Angles;
                    local v349 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret = math.rad(v349);
                    local v350 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret2 = math.rad(v350);
                    local v351 = Random_new_ret:NextInteger(-360, 360);
                    local v352 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v351)));
                    local v353 = {
                        part = nil,
                        mat = v345,
                        col = v344,
                        ogcfr = v352,
                        sunkCF = v352 - u339 * p342,
                        size = Vector3_new_ret,
                        t0 = u338,
                        popDur = u326.popTime,
                        sinkStart = u338 + Random_new_ret:NextNumber(u326.lingerMin, u326.lingerMax),
                        sinkDepth = Vector3_new_ret.Magnitude,
                        sinkDir = u301 and u339 or nil
                    };

                    if u326.fall then
                        v353.fall = true;
                        v353.sinkDur = 1;
                    else
                        v353.sinkDur = Random_new_ret:NextNumber(0.45, 0.8);
                    end;

                    v353.endT = v353.sinkStart + v353.sinkDur;

                    if u324 < v353.endT then
                        u324 = v353.endT;
                    end;

                    table.insert(u311, v353);

                    if Random_new_ret:NextNumber(0, 1) < u326.smokeChance then
                        local v354 = {
                            sides = true,
                            t = u338,
                            pos = p341.Position,
                            cf = sidesSmokeCF(u326, p341.Position, u339, p343)
                        };
                        local v355 = u339;
                        local v356;

                        if typeof(p343) == "Vector3" then
                            local v357 = p343 - v355 * p343:Dot(v355);

                            if v357.Magnitude < 0.0001 then
                                v356 = nil;
                            else
                                v356 = v357.Unit;
                            end;
                        else
                            v356 = nil;
                        end;

                        v354.drift = v356 and v356 * u326.smokeDrift or Vector3.new(0, 0, 0);
                        v354.color = v344;
                        v354.scale = Random_new_ret:NextNumber(u326.smokeSizeMin, u326.smokeSizeMax) * u326.smokeScale;
                        v354.speedMax = Random_new_ret:NextNumber(0, 1) * u326.smokeSpeed;
                        v354.lifeMin = u326.smokeLifeMin;
                        v354.lifeMax = u326.smokeLifeMax;
                        v354.accel = -2 * u326.cs;
                        v354.emit = u326.smokeEmit;
                        table.insert(u323, v354);
                    end;

                    if Random_new_ret:NextNumber(0, 1) < u326.popChance then
                        local v358 = {
                            part = nil,
                            snaps = nil,
                            flightDur = nil,
                            sinkDur = 0,
                            sinkDepth = 0,
                            mat = v345,
                            col = v344,
                            size = Vector3.new(1, 1, 1) * (p342 * Random_new_ret:NextNumber(u326.chunkSizeMin, u326.chunkSizeMax)),
                            t0 = u338
                        };
                        local v359 = {
                            boost = 0,
                            pos = p341.Position + u339 * (p342 * 0.6),
                            vel = p343 * Random_new_ret:NextNumber(u326.chunkSideMin, u326.chunkSideMax) + u339 * Random_new_ret:NextNumber(u326.chunkUpMin, u326.chunkUpMax)
                        };
                        local v360 = Random_new_ret:NextNumber(-10, 10);
                        local v361 = Random_new_ret:NextNumber(-10, 10);
                        v359.spin = Vector3.new(v360, v361, rr(-10, 10));
                        v359.rotCF = CFrame.identity;
                        v359.gy = p341.Position.Y;
                        v358.fly = v359;
                        v358.sinkStart = u338 + u326.chunkLife;
                        v358.endT = v358.sinkStart;

                        if u324 < v358.endT then
                            u324 = v358.endT;
                        end;

                        table.insert(u312, v358);
                    end;
                end, function(p362, p363, p364) -- Line: 949
                    -- upvalues: groundLook (ref), u323 (copy), u338 (copy), sidesSmokeCF (ref), u326 (copy), u339 (ref)
                    local v365 = groundLook(p362);
                    local v366 = {
                        sides = true,
                        asIs = true,
                        lifeMax = 6,
                        t = u338,
                        pos = p362.Position,
                        cf = sidesSmokeCF(u326, p362.Position, p364 or u339, p363)
                    };
                    local v367 = p364 or u339;
                    local v368;

                    if typeof(p363) == "Vector3" then
                        local v369 = p363 - v367 * p363:Dot(v367);

                        if v369.Magnitude < 0.0001 then
                            v368 = nil;
                        else
                            v368 = v369.Unit;
                        end;
                    else
                        v368 = nil;
                    end;

                    v366.drift = v368 and v368 * u326.smokeDrift or Vector3.new(0, 0, 0);
                    v366.color = v365;
                    v366.emit = u326.puffEmit;
                    table.insert(u323, v366);
                end);
                v329 = v340;
            end;

            v328 = v328 + Magnitude;
        end;
    end;

    local v370;

    if v325 and v290 then
        v370 = v290;
    else
        v370 = 0;
    end;

    while v370 < v290 do
        local v371 = propsAt(PropsPath, v370, v294);
        local v372 = originAt(v370);

        if v372 then
            local v373 = nil;
            local v374 = nil;
            local v375 = nil;
            local u376;

            if u301 then
                local v377, v378 = surfAt(v370);
                u376 = workspace:Raycast(v372, -v377 * v371.rayDepth, u295);

                if u376 then
                    v373 = u376.Normal;
                    local v379 = v378:Cross(v377);
                    local v380 = v379 - v373 * v379:Dot(v373);

                    if v380.Magnitude < 0.0001 then
                        v380 = v378 - v373 * v378:Dot(v373);
                    end;

                    v374 = v380.Magnitude > 0.0001 and v380.Unit or Vector3.new(1, 0, 0);
                    v375 = v373:Cross(v374);
                end;
            else
                u376 = workspace:Raycast(v372, Vector3.new(0, -v371.rayDepth, 0), u295);
            end;

            if u376 then
                local Instance2 = u376.Instance;
                local Position = u376.Position;
                local v381 = Random_new_ret:NextNumber(v371.sizeMin, v371.sizeMax);
                local Vector3_new_ret = Vector3.new(v381, v381, v381);
                local v382, v383;

                if Instance2 == workspace.Terrain then
                    v382 = Enum.Material.Sand;
                    local Color3_fromRGB_ret = Color3.fromRGB(227, 206, 157);

                    if u376.Material and u376.Material ~= Enum.Material.Water then
                        v382 = u376.Material;
                        local v384;
                        v384, v383 = pcall(function() -- Line: 989
                            -- upvalues: u376 (ref)
                            return workspace.Terrain:GetMaterialColor(u376.Material);
                        end);

                        if v384 then
                            if not v383 then
                                v383 = Color3_fromRGB_ret;
                            end;
                        else
                            v383 = Color3_fromRGB_ret;
                        end;
                    else
                        v383 = Color3_fromRGB_ret;
                    end;
                else
                    v383 = Instance2.Color;
                    v382 = Instance2.Material;
                end;

                local v385, v386;

                if u301 then
                    local CFrame_new_ret = CFrame.new(Position + v374 * Random_new_ret:NextNumber(-v371.scatter, v371.scatter) + v375 * Random_new_ret:NextNumber(-v371.scatter, v371.scatter));
                    local CFrame_Angles = CFrame.Angles;
                    local v387 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret = math.rad(v387);
                    local v388 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret2 = math.rad(v388);
                    local v389 = Random_new_ret:NextInteger(-360, 360);
                    v385 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v389)));
                    v386 = v385 - v373 * (v381 / 2);
                else
                    local CFrame_new_ret = CFrame.new(Position.X + Random_new_ret:NextNumber(-v371.scatter, v371.scatter), Position.Y, Position.Z + Random_new_ret:NextNumber(-v371.scatter, v371.scatter));
                    local CFrame_Angles = CFrame.Angles;
                    local v390 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret = math.rad(v390);
                    local v391 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret2 = math.rad(v391);
                    local v392 = Random_new_ret:NextInteger(-360, 360);
                    v385 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v392)));
                    v386 = v385 - Vector3.new(0, v381 / 2, 0);
                end;

                local v393 = {
                    part = nil,
                    mat = v382,
                    col = v383,
                    ogcfr = v385,
                    sunkCF = v386,
                    size = Vector3_new_ret,
                    t0 = v370,
                    popDur = Random_new_ret:NextNumber(0.2, 0.3),
                    sinkStart = v290 + Random_new_ret:NextNumber(v371.lingerMin, v371.lingerMax),
                    sinkDur = Random_new_ret:NextNumber(0.45, 0.8),
                    sinkDepth = Vector3_new_ret.Magnitude,
                    sinkDir = v373
                };
                v393.endT = v393.sinkStart + v393.sinkDur;

                if u324 < v393.endT then
                    u324 = v393.endT;
                end;

                table.insert(u311, v393);

                if Random_new_ret:NextNumber(0, 1) < v371.popChance then
                    local v394 = Vector3_new_ret * Random_new_ret:NextNumber(0.3, 0.6);
                    local v395 = Random_new_ret:NextInteger(-2, 2);
                    local v396 = Random_new_ret:NextInteger(6, 10);
                    local v397 = Vector3.new(v395, v396, ri(-2, 2)) * Random_new_ret:NextNumber(3, 4);

                    if u301 then
                        v397 = v374 * v397.X + v373 * v397.Y + v375 * v397.Z;
                    end;

                    local v398 = Random_new_ret:NextNumber(-6, 6);
                    local v399 = Random_new_ret:NextNumber(-6, 6);
                    local Vector3_new_ret2 = Vector3.new(v398, v399, rr(-6, 6));
                    local v400 = {
                        part = nil,
                        snaps = nil,
                        flightDur = nil,
                        sinkDir = nil,
                        mat = v382,
                        col = v383,
                        size = v394,
                        t0 = v370,
                        fly = {
                            pos = v385.Position,
                            vel = v397,
                            spin = Vector3_new_ret2,
                            rotCF = v385 - v385.Position,
                            gy = Position.Y
                        },
                        sinkStart = v290 + Random_new_ret:NextNumber(v371.lingerMin, v371.lingerMax),
                        sinkDur = Random_new_ret:NextNumber(0.45, 0.8),
                        sinkDepth = v394.Magnitude
                    };
                    v400.endT = v400.sinkStart + v400.sinkDur;

                    if u324 < v400.endT then
                        u324 = v400.endT;
                    end;

                    table.insert(u312, v400);
                end;

                if Random_new_ret:NextNumber(0, 1) < v371.smokeChance then
                    local v401 = {
                        t = v370,
                        pos = Position,
                        color = Instance2 == workspace.Terrain and v383 and v383 or Instance2.Color,
                        scale = Random_new_ret:NextNumber(0.4, 0.6) * v371.smokeScale,
                        speedMax = Random_new_ret:NextNumber(0, 35)
                    };
                    table.insert(u323, v401);
                end;
            end;
        end;

        local v402 = 1 / math.max(v371.rate or v292, 0.05);

        if v402 < v290 / 240 then
            v402 = v290 / 240;
        end;

        v370 = v370 + v402;
    end;

    if u324 <= 0 then
        u324 = v290 + 0.5;
    end;

    if #u311 == 0 and #u312 == 0 then
        warn(string.format("[RockTrail.Sim] baked 0 rocks (path samples=%d, rate=%.1f, rayDepth=%.1f)", #u296, v292, v293));
    end;

    local v403 = {
        Frontier = u324,
        Length = u324
    };
    local u404 = nil;
    local u405 = {};
    local u406 = false;
    local u407 = 0;
    local u408 = false;
    local u409 = nil;

    local function clearPuffs() -- Line: 1085
        -- upvalues: u405 (copy)
        for i, v in pairs(u405) do
            if v.att then
                v.att:Destroy();
            end;

            u405[i] = nil;
        end;
    end;

    local function spawnPuff(p410, p411, p412) -- Line: 1091
        -- upvalues: SmokeTemplate (copy), resolveInst (ref), getSmokeTemplate (ref), resizeParticle (ref), u405 (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = workspace.Terrain;

        if p410.cf then
            Attachment.WorldCFrame = p410.cf;
        else
            Attachment.WorldPosition = p410.pos;
        end;

        local v413;

        if p410.sides then
            local v414 = resolveInst(SmokeTemplate);

            if v414 and v414:IsA("ParticleEmitter") then
                v413 = v414:Clone();
                v413.Enabled = false;
            else
                v413 = getSmokeTemplate();
            end;

            if not v413 then
                v413 = getSmokeTemplate();
            end;
        else
            v413 = getSmokeTemplate();
        end;

        v413.Parent = Attachment;
        v413.Color = ColorSequence.new(p410.color);
        local v415 = p410.lifeMin or 1.5;
        local v416 = p410.lifeMax or 3.5;
        local v417 = p410.accel or -2;

        if p410.asIs then
            if p410.drift then
                v413.Acceleration = v413.Acceleration + p410.drift;
            end;

            if p411 and p411 > 1 then
                v413.Lifetime = NumberRange.new(v413.Lifetime.Min / p411, v413.Lifetime.Max / p411);
                v413.Speed = NumberRange.new(v413.Speed.Min * p411, v413.Speed.Max * p411);
                v413.Acceleration = v413.Acceleration * p411 * p411;
                v413.Drag = v413.Drag * p411;
                v413.RotSpeed = NumberRange.new(v413.RotSpeed.Min * p411, v413.RotSpeed.Max * p411);
            end;
        elseif p411 and p411 > 1 then
            v413.Lifetime = NumberRange.new(v415 / p411, v416 / p411);
            v413.Speed = NumberRange.new(0, p410.speedMax * p411);
            v413.Acceleration = (Vector3.new(0, v417, 0) + (p410.drift or Vector3.new(0, 0, 0))) * p411 * p411;
            v413.Drag = v413.Drag * p411;
            v413.RotSpeed = NumberRange.new(v413.RotSpeed.Min * p411, v413.RotSpeed.Max * p411);
        else
            v413.Lifetime = NumberRange.new(v415, v416);
            v413.Speed = NumberRange.new(0, p410.speedMax);
            v413.Acceleration = Vector3.new(0, v417, 0) + (p410.drift or Vector3.new(0, 0, 0));
        end;

        if not p410.asIs then
            resizeParticle(v413, p410.scale);
        end;

        shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
            __mode = "k"
        });
        shared.__VFXCoreEmitters[v413] = 1;

        if p411 then
            shared.__VFXCoreGovOverride = shared.__VFXCoreGovOverride or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreFFDirty = shared.__VFXCoreFFDirty or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreGovOverride[v413] = {
                ts = 1,
                untilT = os.clock() + (p412 or 0.15)
            };

            if p411 > 1 then
                shared.__VFXCoreFFDirty[v413] = p411;
            end;
        end;

        v413:Emit(p410.emit or 3);
        u405[p410] = {
            att = Attachment,
            em = v413
        };
        local u418 = 15;
        task.spawn(function() -- Line: 305
            -- upvalues: u418 (copy), Attachment (copy)
            local v419 = u418;

            while v419 > 0 do
                local task_wait_ret = task.wait(0.25);

                if not (Attachment and Attachment.Parent) then
                    return;
                end;

                v419 = v419 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
            end;

            if Attachment and Attachment.Parent then
                Attachment:Destroy();
            end;
        end);
    end;

    local function reconstructSmoke(p420) -- Line: 1134
        -- upvalues: clearPuffs (copy), u323 (copy), spawnPuff (copy)
        clearPuffs();

        for _, v in ipairs(u323) do
            if v.t < p420 then
                local v421 = p420 - v.t;

                if v421 < math.max(v.lifeMax or 4, 4) then
                    local v422 = 0.15;
                    local v423 = v421 / v422;

                    if v423 < 1 then
                        v422 = math.max(v421, 0.03);
                        v423 = 1;
                    end;

                    if v423 > 80 then
                        v423 = 80;
                        v422 = v421 / v423;
                    end;

                    spawnPuff(v, v423, v422);
                end;
            end;
        end;
    end;

    local function backOut(p424) -- Line: 1150
        return 1 + 2.70158 * (p424 - 1) ^ 3 + 1.70158 * (p424 - 1) ^ 2;
    end;

    local function sineIn(p425) -- Line: 1155
        return 1 - math.cos(p425 * 3.141592653589793 / 2);
    end;

    local function applySink(p426, p427, p428) -- Line: 1157
        if p426.endT <= p427 then
            return nil;
        end;

        if p426.sinkStart >= p427 then
            return p428;
        end;

        if p426.fall then
            local v429 = p427 - p426.sinkStart;

            return p428 - Vector3.new(0, 0.5 * workspace.Gravity * v429 * v429, 0);
        end;

        local v430 = (p427 - p426.sinkStart) / math.max(p426.sinkDur, 0.001);
        local v431 = math.clamp(v430, 0, 1) * 3.141592653589793 / 2;
        local v432 = 1 - math.cos(v431);

        if p426.sinkDir then
            return p428 - p426.sinkDir * (p426.sinkDepth * v432);
        end;

        return p428 - Vector3.new(0, p426.sinkDepth * v432, 0);
    end;

    function v403.Advance() -- Line: 1172
    end;

    function v403.Seek(p433, p434) -- Line: 1174
        -- upvalues: u311 (ref), applySink (copy), u285 (ref), Parent (ref), u312 (ref), bakeChunk (copy), u404 (ref), u405 (copy), u406 (ref), u408 (ref), u409 (ref), u323 (copy), spawnPuff (copy), u407 (ref), reconstructSmoke (copy)
        for _, v in ipairs(u311) do
            local part = v.part;

            if not part or part.Parent then
                if p434 < v.t0 or v.endT <= p434 then
                    if part and v.tr ~= 1 then
                        part.Transparency = 1;
                        v.tr = 1;
                    end;
                else
                    local v435 = p434 - v.t0;
                    local v436;

                    if v435 <= v.popDur then
                        local sunkCF = v.sunkCF;
                        local ogcfr = v.ogcfr;
                        local v437 = v435 / math.max(v.popDur, 0.001);
                        local math_clamp_ret = math.clamp(v437, 0, 1);
                        v436 = sunkCF:Lerp(ogcfr, 1 + 2.70158 * (math_clamp_ret - 1) ^ 3 + 1.70158 * (math_clamp_ret - 1) ^ 2);
                    else
                        v436 = v.ogcfr;
                    end;

                    local v438 = applySink(v, p434, v436) or v436;

                    if part then
                        if v.tr ~= 0 then
                            part.Transparency = 0;
                            v.tr = 0;
                        end;

                        if v438 ~= v.cf then
                            part.CFrame = v438;
                            v.cf = v438;
                        end;
                    else
                        local size = v.size;
                        local CastShadow = u285.CastShadow;
                        local Part = Instance.new("Part");
                        Part.Size = size;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = CastShadow == true;
                        Part.TopSurface = Enum.SurfaceType.Smooth;
                        Part.BottomSurface = Enum.SurfaceType.Smooth;
                        Part:SetAttribute("CanGoThroughCamera", true);
                        Part.Material = v.mat;
                        Part.Color = v.col;
                        Part.CFrame = v438;
                        Part.Transparency = 0;
                        Part.Parent = Parent;
                        v.part = Part;
                        v.cf = v438;
                        v.tr = 0;
                    end;
                end;
            end;
        end;

        for _, v in ipairs(u312) do
            local part = v.part;

            if not part or part.Parent then
                if p434 < v.t0 or v.endT <= p434 then
                    if part and v.tr ~= 1 then
                        part.Transparency = 1;
                        v.tr = 1;
                    end;
                else
                    if not v.snaps then
                        bakeChunk(v);
                    end;

                    local v439 = p434 - v.t0;
                    local v440;

                    if v439 <= v.flightDur then
                        local v441 = v439 / 0.016666666666666666;
                        local v442 = math.floor(v441) + 1;

                        if #v.snaps <= v442 then
                            v440 = v.snaps[#v.snaps];
                        else
                            v440 = v.snaps[v442]:Lerp(v.snaps[v442 + 1], v441 - math.floor(v441));
                        end;
                    else
                        v440 = v.snaps[#v.snaps];
                    end;

                    local v443 = applySink(v, p434, v440) or v440;

                    if part then
                        if v.tr ~= 0 then
                            part.Transparency = 0;
                            v.tr = 0;
                        end;

                        if v443 ~= v.cf then
                            part.CFrame = v443;
                            v.cf = v443;
                        end;
                    else
                        local size = v.size;
                        local CastShadow = u285.CastShadow;
                        local Part = Instance.new("Part");
                        Part.Size = size;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = CastShadow == true;
                        Part.TopSurface = Enum.SurfaceType.Smooth;
                        Part.BottomSurface = Enum.SurfaceType.Smooth;
                        Part:SetAttribute("CanGoThroughCamera", true);
                        Part.Material = v.mat;
                        Part.Color = v.col;
                        Part.CFrame = v443;
                        Part.Transparency = 0;
                        Part.Parent = Parent;
                        v.part = Part;
                        v.cf = v443;
                        v.tr = 0;
                    end;
                end;
            end;
        end;

        if u404 ~= nil and p434 < u404 - 0.0001 then
            for i, v in pairs(u405) do
                if p434 < i.t then
                    if v.att then
                        v.att:Destroy();
                    end;

                    u405[i] = nil;
                end;
            end;
        end;

        if (tonumber(shared.__VFXCorePartScale) or 0) > 0 then
            u406 = true;
            u408 = false;
            u409 = nil;

            if u404 ~= nil and (u404 < p434 and p434 - u404 < 0.25) then
                for _, v in ipairs(u323) do
                    if u404 < v.t and (v.t <= p434 and not u405[v]) then
                        spawnPuff(v, nil, nil);
                    end;
                end;
            end;
        else
            if u406 then
                u406 = false;
                u408 = false;
                u409 = p434;
            elseif u404 == nil or math.abs(p434 - u404) > 0.0001 then
                u407 = os.clock();
                u408 = true;
            end;

            if u408 and os.clock() - u407 > 0.25 then
                u408 = false;

                if u409 == nil or math.abs(p434 - u409) > 0.02 then
                    u409 = p434;
                    reconstructSmoke(p434);
                end;
            end;
        end;

        u404 = p434;
    end;

    function v403.Destroy(p444) -- Line: 1305
        -- upvalues: clearPuffs (copy), u322 (copy), u311 (ref), u312 (ref)
        clearPuffs();

        if u322 then
            u322:Destroy();
        end;

        for _, v in ipairs(u311) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        for _, v in ipairs(u312) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        u311 = {};
        u312 = {};
    end;

    return v403;
end;

return v1;