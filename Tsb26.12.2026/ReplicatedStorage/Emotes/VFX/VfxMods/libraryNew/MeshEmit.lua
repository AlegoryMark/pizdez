-- ModuleScript: MeshEmit
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/libraryNew/MeshEmit

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local u1 = {
    SPEED_SCALE = 1.35,
    DRAG_SCALE = 0.65
};

local function parseRange(p2) -- Line: 14
    local v3 = typeof(p2);

    if v3 == "NumberRange" then
        return p2;
    end;

    if v3 == "number" then
        return NumberRange.new(p2, p2);
    end;

    if v3 ~= "string" then
        return NumberRange.new(0, 0);
    end;

    local v4 = {};

    for i in p2:gmatch("[%-%d%.]+") do
        v4[#v4 + 1] = tonumber(i);
    end;

    return NumberRange.new(v4[1] or 0, v4[2] or (v4[1] or 0));
end;

local function parseNumSeq(p5) -- Line: 26
    local v6 = typeof(p5);

    if v6 == "NumberSequence" then
        return p5;
    end;

    if v6 == "number" then
        return NumberSequence.new(p5);
    end;

    if v6 ~= "string" or p5 == "" then
        return nil;
    end;

    local v7 = {};

    for i in p5:gmatch("[%-%d%.]+") do
        v7[#v7 + 1] = tonumber(i);
    end;

    if #v7 < 2 then
        return nil;
    end;

    local v8 = {};

    for i = 1, #v7, 3 do
        local v9 = v7[i];
        local v10 = v7[i + 1];
        local v11;

        if v9 and v10 then
            v8[#v8 + 1] = NumberSequenceKeypoint.new(v9, v10, v7[i + 2] or 0);
            v11 = i;
        else
            v11 = i;
        end;
    end;

    if #v8 == 0 then
        return nil;
    end;

    if #v8 == 1 then
        v8[#v8 + 1] = NumberSequenceKeypoint.new(1, v8[1].Value, 0);
    end;

    return NumberSequence.new(v8);
end;

local function parseColorSeq(p12) -- Line: 49
    local v13 = typeof(p12);

    if v13 == "ColorSequence" then
        return p12;
    end;

    if v13 == "Color3" then
        return ColorSequence.new(p12);
    end;

    if v13 ~= "string" or p12 == "" then
        return nil;
    end;

    local v14 = {};

    for i in p12:gmatch("[%-%d%.]+") do
        v14[#v14 + 1] = tonumber(i);
    end;

    if #v14 < 4 then
        return nil;
    end;

    local v15 = {};

    for i = 1, #v14, 5 do
        local v16 = v14[i];
        local v17 = v14[i + 1];
        local v18 = v14[i + 2];
        local v19 = v14[i + 3];
        local v20;

        if v16 and (v17 and (v18 and v19)) then
            v15[#v15 + 1] = ColorSequenceKeypoint.new(v16, Color3.new(v17, v18, v19));
            v20 = i;
        else
            v20 = i;
        end;
    end;

    if #v15 == 0 then
        return nil;
    end;

    if #v15 == 1 then
        v15[#v15 + 1] = ColorSequenceKeypoint.new(1, v15[1].Value);
    end;

    return ColorSequence.new(v15);
end;

local function parseVec3(p21: any, p22: vector?) -- Line: 72
    local v23 = p22 or Vector3.new(0, 0, 0);
    local v24 = typeof(p21);

    if v24 == "Vector3" then
        return p21;
    end;

    if v24 == "Vector2" then
        return Vector3.new(p21.X, p21.Y, 0);
    end;

    if v24 ~= "string" then
        return v23;
    end;

    local v25 = {};

    for i in p21:gmatch("[%-%d%.]+") do
        v25[#v25 + 1] = tonumber(i);
    end;

    return Vector3.new(v25[1] or v23.X, v25[2] or v23.Y, v25[3] or v23.Z);
end;

local function asBool(p26) -- Line: 85
    if p26 == true then
        return true;
    end;

    if typeof(p26) == "string" then
        return p26 == "true";
    end;

    return false;
end;

local u27 = {
    Top = Vector3.new(0, 1, 0),
    Bottom = Vector3.new(0, -1, 0),
    Right = Vector3.new(1, 0, 0),
    Left = Vector3.new(-1, 0, 0),
    Front = Vector3.new(0, 0, -1),
    Back = Vector3.new(0, 0, 1)
};

local function parseEmissionDir(p28) -- Line: 99
    -- upvalues: u27 (copy)
    if typeof(p28) == "Vector3" then
        return p28;
    end;

    return (typeof(p28) ~= "string" or not u27[p28]) and Vector3.new(0, 1, 0) or u27[p28];
end;

local function alignVecToVec(p29: vector, p30: vector) -- Line: 105
    local v31 = p29:Dot(p30);
    local math_clamp_ret = math.clamp(v31, -1, 1);

    if math_clamp_ret > 0.9999 then
        return CFrame.new();
    end;

    if math_clamp_ret >= -0.9999 then
        return CFrame.fromAxisAngle(p29:Cross(p30).Unit, (math.acos(math_clamp_ret)));
    end;

    local v32 = p29:Cross(Vector3.new(1, 0, 0));

    if v32.Magnitude < 0.01 then
        v32 = p29:Cross(Vector3.new(0, 1, 0));
    end;

    return CFrame.fromAxisAngle(v32.Unit, 3.141592653589793);
end;

local function sampleNum(p33: userdata?, p34: number, p35: number) -- Line: 122
    if not p33 then
        return 0, p35;
    end;

    local Keypoints = p33.Keypoints;
    local v36 = #Keypoints;

    if p34 <= Keypoints[1].Time then
        return Keypoints[1].Value, 1;
    end;

    if Keypoints[v36].Time <= p34 then
        return Keypoints[v36].Value, v36 - 1;
    end;

    if p35 >= 1 and p35 < v36 then
        local v37 = Keypoints[p35];
        local v38 = Keypoints[p35 + 1];

        if v37.Time <= p34 and p34 <= v38.Time then
            local v39 = v38.Time - v37.Time;

            if v39 < 1e-6 then
                return v37.Value, p35;
            end;

            return v37.Value + (v38.Value - v37.Value) * ((p34 - v37.Time) / v39), p35;
        end;

        if p35 + 1 < v36 then
            local v40 = Keypoints[p35 + 1];
            local v41 = Keypoints[p35 + 2];

            if v40.Time <= p34 and p34 <= v41.Time then
                local v42 = v41.Time - v40.Time;

                if v42 < 1e-6 then
                    return v40.Value, p35 + 1;
                end;

                return v40.Value + (v41.Value - v40.Value) * ((p34 - v40.Time) / v42), p35 + 1;
            end;
        end;
    end;

    for i = 1, v36 - 1 do
        local v43 = Keypoints[i];
        local v44 = Keypoints[i + 1];

        if v43.Time <= p34 and p34 <= v44.Time then
            local v45 = v44.Time - v43.Time;

            if v45 < 1e-6 then
                return v43.Value, i;
            end;

            return v43.Value + (v44.Value - v43.Value) * ((p34 - v43.Time) / v45), i;
        end;

        local _ = i;
    end;

    return Keypoints[v36].Value, v36 - 1;
end;

local function sampleColor(p46: userdata?, p47: number, p48: number) -- Line: 162
    if not p46 then
        return Color3.new(1, 1, 1), p48;
    end;

    local Keypoints = p46.Keypoints;
    local v49 = #Keypoints;

    if p47 <= Keypoints[1].Time then
        return Keypoints[1].Value, 1;
    end;

    if Keypoints[v49].Time <= p47 then
        return Keypoints[v49].Value, v49 - 1;
    end;

    if p48 >= 1 and p48 < v49 then
        local v50 = Keypoints[p48];
        local v51 = Keypoints[p48 + 1];

        if v50.Time <= p47 and p47 <= v51.Time then
            local v52 = v51.Time - v50.Time;

            if v52 < 1e-6 then
                return v50.Value, p48;
            end;

            return v50.Value:Lerp(v51.Value, (p47 - v50.Time) / v52), p48;
        end;

        if p48 + 1 < v49 then
            local v53 = Keypoints[p48 + 1];
            local v54 = Keypoints[p48 + 2];

            if v53.Time <= p47 and p47 <= v54.Time then
                local v55 = v54.Time - v53.Time;

                if v55 < 1e-6 then
                    return v53.Value, p48 + 1;
                end;

                return v53.Value:Lerp(v54.Value, (p47 - v53.Time) / v55), p48 + 1;
            end;
        end;
    end;

    for i = 1, v49 - 1 do
        local v56 = Keypoints[i];
        local v57 = Keypoints[i + 1];

        if v56.Time <= p47 and p47 <= v57.Time then
            local v58 = v57.Time - v56.Time;

            if v58 < 1e-6 then
                return v56.Value, i;
            end;

            return v56.Value:Lerp(v57.Value, (p47 - v56.Time) / v58), i;
        end;

        local _ = i;
    end;

    return Keypoints[v49].Value, v49 - 1;
end;

local u59 = setmetatable({}, {
    __mode = "k"
});
local u60 = setmetatable({}, {
    __mode = "k"
});

local function populateSpec(p61: any, p62: userdata) -- Line: 210
    -- upvalues: parseRange (copy), parseNumSeq (copy), parseColorSeq (copy), parseVec3 (copy), u27 (copy)
    local Attributes = p62:GetAttributes();
    local v63 = nil;

    if p62:IsA("ObjectValue") then
        p62 = p62.Value;
    elseif not p62:IsA("BasePart") then
        p62 = v63;
    end;

    p61.template = p62;
    p61.lifetime = parseRange(Attributes.Lifetime or "1 1");
    p61.speed = parseRange(Attributes.Speed or "0 0");
    p61.drag = parseRange(Attributes.Drag or "0 0");
    p61.maxSize = parseRange(Attributes.MaxSize or "1 1");
    p61.maxSpin = parseRange(Attributes.MaxSpin or "0 0");
    p61.colorFactor = parseRange(Attributes.ColorFactor or "1 1");
    p61.rotX = parseRange(Attributes.RotX or "0 0");
    p61.rotY = parseRange(Attributes.RotY or "0 0");
    p61.rotZ = parseRange(Attributes.RotZ or "0 0");
    p61.sizeX = parseNumSeq(Attributes.SizeX);
    p61.sizeY = parseNumSeq(Attributes.SizeY);
    p61.sizeZ = parseNumSeq(Attributes.SizeZ);
    p61.transparency = parseNumSeq(Attributes.Transparency);
    p61.color = parseColorSeq(Attributes.Color);
    p61.spinX = parseNumSeq(Attributes.SpinX);
    p61.spinY = parseNumSeq(Attributes.SpinY);
    p61.spinZ = parseNumSeq(Attributes.SpinZ);
    p61.spreadAngle = parseVec3(Attributes.SpreadAngle, Vector3.new(0, 0, 0));
    p61.frontVector = parseVec3(Attributes.FRONT_VECTOR, Vector3.new(0, 0, -1));
    local EmissionDirection = Attributes.EmissionDirection;

    if typeof(EmissionDirection) ~= "Vector3" then
        EmissionDirection = (typeof(EmissionDirection) ~= "string" or not u27[EmissionDirection]) and Vector3.new(0, 1, 0) or u27[EmissionDirection];
    end;

    p61.emissionDirection = EmissionDirection;
    local FaceVelocity = Attributes.FaceVelocity;
    local v64;

    if FaceVelocity == true then
        v64 = true;
    elseif typeof(FaceVelocity) == "string" then
        v64 = FaceVelocity == "true";
    else
        v64 = false;
    end;

    p61.faceVelocity = v64;
    local LockedToPart = Attributes.LockedToPart;
    local v65;

    if LockedToPart == true then
        v65 = true;
    elseif typeof(LockedToPart) == "string" then
        v65 = LockedToPart == "true";
    else
        v65 = false;
    end;

    p61.lockedToPart = v65;
    local TransferTransparency = Attributes.TransferTransparency;
    local v66;

    if TransferTransparency == true then
        v66 = true;
    elseif typeof(TransferTransparency) == "string" then
        v66 = TransferTransparency == "true";
    else
        v66 = false;
    end;

    p61.transferTransparency = v66;
    local TransferColor = Attributes.TransferColor;
    local v67;

    if TransferColor == true then
        v67 = true;
    elseif typeof(TransferColor) == "string" then
        v67 = TransferColor == "true";
    else
        v67 = false;
    end;

    p61.transferColor = v67;
    p61.material = Attributes.Material;
    p61.emitCount = tonumber(Attributes.EmitCount) or 1;
    p61.flipbookFrames = nil;
    local Flipbook = Attributes.Flipbook;
    local v68;

    if Flipbook == true then
        v68 = true;
    elseif typeof(Flipbook) == "string" then
        v68 = Flipbook == "true";
    else
        v68 = false;
    end;

    if v68 and p62 then
        local Flipbook2 = p62:FindFirstChild("Flipbook");

        if Flipbook2 and Flipbook2:IsA("ModuleScript") then
            local success, result = pcall(require, Flipbook2);

            if success and (type(result) == "table" and #result > 0) then
                p61.flipbookFrames = result;
            end;
        end;
    end;
end;

local function getSpec(u69: userdata) -- Line: 263
    -- upvalues: u59 (copy), populateSpec (copy), u60 (copy)
    local v70 = u59[u69];

    if v70 then
        return v70;
    end;

    local u71 = {};
    populateSpec(u71, u69);
    local v72 = u60[u69];

    if v72 then
        v72:Disconnect();
    end;

    u60[u69] = u69.AttributeChanged:Connect(function() -- Line: 276
        -- upvalues: populateSpec (ref), u71 (copy), u69 (copy)
        populateSpec(u71, u69);
    end);
    u59[u69] = u71;

    return u71;
end;

local u73 = {};
local u74 = nil;
local u75 = nil;
local u76 = nil;
local u77 = {};
local u78 = {};

local function getContainer() -- Line: 308
    -- upvalues: u75 (ref)
    if u75 and u75.Parent then
        return u75;
    end;

    local Thrown = workspace:FindFirstChild("Thrown");

    if not Thrown then
        Thrown = Instance.new("Folder");
        Thrown.Name = "Thrown";
        Thrown.Parent = workspace;
    end;

    local MeshEmitParticles = Thrown:FindFirstChild("MeshEmitParticles");

    if MeshEmitParticles and MeshEmitParticles:IsA("Folder") then
        u75 = MeshEmitParticles;

        return MeshEmitParticles;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "MeshEmitParticles";
    Folder.Parent = Thrown;
    u75 = Folder;

    return Folder;
end;

local function randInRange(p79) -- Line: 325
    if p79.Min == p79.Max then
        return p79.Min;
    end;

    return p79.Min + (p79.Max - p79.Min) * math.random();
end;

local function tickEmissions(p80: number) -- Line: 330
    -- upvalues: u77 (copy), u76 (ref)
    local os_clock_ret = os.clock();

    for i, v in pairs(u77) do
        local v81;

        if v.duration > 0 then
            v81 = os_clock_ret - v.startT >= v.duration;
        else
            v81 = false;
        end;

        if v81 or not i.Parent then
            u77[i] = nil;
        else
            v.accum = v.accum + v.rate * p80;
            local v82 = i;
            local v83 = v;

            while v83.accum >= 1 do
                v83.accum = v83.accum - 1;
                local anchorOverride = v83.anchorOverride;

                if not anchorOverride then
                    local Parent = v82.Parent;

                    if Parent and Parent:IsA("Attachment") then
                        anchorOverride = Parent.WorldCFrame;
                    elseif Parent and Parent:IsA("BasePart") then
                        anchorOverride = Parent.CFrame;
                    end;
                end;

                if anchorOverride then
                    u76(v83.spec, anchorOverride, v82);
                end;
            end;
        end;
    end;
end;

local function tick(p84: number) -- Line: 353
    -- upvalues: tickEmissions (copy), u73 (copy), sampleNum (copy), sampleColor (copy), u77 (copy), u74 (ref)
    tickEmissions(p84);
    local os_clock_ret = os.clock();
    local v85 = 1;

    while v85 <= #u73 do
        local u86 = u73[v85];
        local v87 = (os_clock_ret - u86.t0) / u86.lifetime;

        if v87 >= 1 or not (u86.part.Parent and (u86.lifetime > 0 and v87 == v87)) then
            pcall(function() -- Line: 366
                -- upvalues: u86 (copy)
                u86.part:Destroy();
            end);
            u86.part = nil;
            u86.mesh = nil;
            u86.cachedDecals = nil;
            u86.spec = nil;
            u86.sourceParent = nil;
            u73[v85] = u73[#u73];
            u73[#u73] = nil;
        else
            local spec = u86.spec;
            local part = u86.part;
            local math_exp_ret = math.exp(-u86.drag * p84);
            u86.velocity = u86.velocity * math_exp_ret;
            local v88 = part.Position + u86.velocity * p84;

            if spec.lockedToPart and (u86.sourceParent and u86.sourceParent.Parent) then
                local sourceParent = u86.sourceParent;
                local v89 = nil;

                if sourceParent:IsA("Attachment") then
                    v89 = sourceParent.WorldPosition;
                elseif sourceParent:IsA("BasePart") then
                    v89 = sourceParent.Position;
                end;

                if v89 then
                    if u86.lastSourcePos then
                        v88 = v88 + (v89 - u86.lastSourcePos);
                    end;

                    u86.lastSourcePos = v89;
                end;
            end;

            local v90, v91 = sampleNum(spec.sizeX, v87, u86.hintSx);
            u86.hintSx = v91;
            local v92, v93 = sampleNum(spec.sizeY, v87, u86.hintSy);
            u86.hintSy = v93;
            local v94, v95 = sampleNum(spec.sizeZ, v87, u86.hintSz);
            u86.hintSz = v95;
            local v96 = v90 * u86.maxSize;
            local v97 = v92 * u86.maxSize;
            local v98 = v94 * u86.maxSize;

            if v96 > 0.001 and (v97 > 0.001 and v98 > 0.001) then
                local Vector3_new_ret = Vector3.new(v96, v97, v98);

                if u86.mesh then
                    u86.mesh.Scale = Vector3_new_ret;
                end;

                if u86.canSetSize then
                    part.Size = Vector3_new_ret;
                end;
            end;

            if spec.transparency then
                local v99, v100 = sampleNum(spec.transparency, v87, u86.hintTr);
                u86.hintTr = v100;

                if spec.transferTransparency then
                    if u86.cachedDecals then
                        for _, v in ipairs(u86.cachedDecals) do
                            v.Transparency = v99;
                        end;
                    end;
                else
                    part.Transparency = v99;
                end;
            end;

            if spec.color then
                local v101, v102 = sampleColor(spec.color, v87, u86.hintC);
                u86.hintC = v102;
                local colorFactor = u86.colorFactor;
                local Color3_new_ret = Color3.new(v101.R * colorFactor, v101.G * colorFactor, v101.B * colorFactor);

                if spec.transferColor then
                    if u86.cachedDecals then
                        for _, v in ipairs(u86.cachedDecals) do
                            v.Color3 = Color3_new_ret;
                        end;
                    end;
                else
                    part.Color = Color3_new_ret;
                end;
            end;

            if spec.flipbookFrames and u86.cachedDecals then
                local flipbookFrames = spec.flipbookFrames;
                local v103 = math.floor(v87 * #flipbookFrames) + 1;
                local v104 = flipbookFrames[math.clamp(v103, 1, #flipbookFrames)];

                for _, v in ipairs(u86.cachedDecals) do
                    v.Texture = v104;
                end;
            end;

            local v105, v106 = sampleNum(spec.spinX, v87, u86.hintSpX);
            u86.hintSpX = v106;
            local v107, v108 = sampleNum(spec.spinY, v87, u86.hintSpY);
            u86.hintSpY = v108;
            local v109, v110 = sampleNum(spec.spinZ, v87, u86.hintSpZ);
            u86.hintSpZ = v110;
            local v111 = v105 * (u86.maxSpin * p84);
            local v112 = v107 * (u86.maxSpin * p84);
            local v113 = v109 * (u86.maxSpin * p84);

            if v111 ~= 0 or (v112 ~= 0 or v113 ~= 0) then
                u86.rotAccum = u86.rotAccum * CFrame.Angles(math.rad(v111), math.rad(v112), (math.rad(v113)));
            end;

            part.CFrame = CFrame.new(v88) * u86.baseRot * u86.rotAccum;
            v85 = v85 + 1;
        end;
    end;

    if #u73 == 0 and (next(u77) == nil and u74) then
        u74:Disconnect();
        u74 = nil;
    end;
end;

local function ensureHeartbeat() -- Line: 493
    -- upvalues: u74 (ref), RunService (copy), tick (copy)
    if u74 then
        return;
    end;

    u74 = RunService.Heartbeat:Connect(tick);
end;

u76 = function(u114: any, p115, p116: userdata) -- Line: 498
    -- upvalues: alignVecToVec (copy), u1 (copy), getContainer (copy), u73 (copy), u74 (ref), RunService (copy), tick (copy)
    local template = u114.template;

    if not (template and template:IsA("BasePart")) then
        return;
    end;

    local u117 = template:Clone();
    u117.Anchored = true;
    u117.CanCollide = false;
    u117.CanQuery = false;
    u117.CanTouch = false;
    u117.CastShadow = false;
    u117.Massless = true;

    if u114.material then
        pcall(function() -- Line: 510
            -- upvalues: u117 (copy), u114 (copy)
            u117.Material = Enum.Material[u114.material];
        end);
    end;

    local v118 = u117:FindFirstChildWhichIsA("DataModelMesh");
    local v119;

    if u114.flipbookFrames or (u114.transferColor or u114.transferTransparency) then
        v119 = {};

        for _, child in ipairs(u117:GetChildren()) do
            if child:IsA("Decal") then
                table.insert(v119, child);
            end;
        end;

        if #v119 == 0 then
            v119 = nil;
        end;
    else
        v119 = nil;
    end;

    local success = pcall(function() -- Line: 531
        -- upvalues: u117 (copy)
        u117.Size = u117.Size;
    end);
    local CFrame_fromOrientation = CFrame.fromOrientation;
    local rotX = u114.rotX;
    local v120;

    if rotX.Min == rotX.Max then
        v120 = rotX.Min;
    else
        v120 = rotX.Min + (rotX.Max - rotX.Min) * math.random();
    end;

    local v121 = -math.rad(v120);
    local rotY = u114.rotY;
    local v122;

    if rotY.Min == rotY.Max then
        v122 = rotY.Min;
    else
        v122 = rotY.Min + (rotY.Max - rotY.Min) * math.random();
    end;

    local v123 = -math.rad(v122);
    local rotZ = u114.rotZ;
    local v124;

    if rotZ.Min == rotZ.Max then
        v124 = rotZ.Min;
    else
        v124 = rotZ.Min + (rotZ.Max - rotZ.Min) * math.random();
    end;

    local v125 = CFrame_fromOrientation(v121, v123, -math.rad(v124));
    local CFrame_Angles_ret = CFrame.Angles((math.random() - 0.5) * 2 * math.rad(u114.spreadAngle.X), (math.random() - 0.5) * 2 * math.rad(u114.spreadAngle.Y), 0);
    local emissionDirection = u114.emissionDirection;
    local v126 = p115:VectorToWorldSpace((CFrame_Angles_ret:VectorToWorldSpace(emissionDirection.Magnitude < 0.001 and Vector3.new(0, 1, 0) or emissionDirection)));

    if v126.Magnitude < 0.001 then
        v126 = p115.LookVector;
    end;

    local Unit = v126.Unit;
    local v127;

    if u114.faceVelocity then
        local frontVector = u114.frontVector;
        v127 = alignVecToVec((frontVector.Magnitude < 0.001 and Vector3.new(0, 0, -1) or frontVector).Unit, Unit);
    else
        v127 = p115 * CFrame_Angles_ret - p115.Position;
    end;

    u117.CFrame = CFrame.new(p115.Position) * v127 * v125;
    local v128 = {
        hintSx = 1,
        hintSy = 1,
        hintSz = 1,
        hintTr = 1,
        hintC = 1,
        hintSpX = 1,
        hintSpY = 1,
        hintSpZ = 1,
        part = u117,
        mesh = v118,
        cachedDecals = v119,
        canSetSize = success,
        spec = u114,
        sourceParent = p116.Parent,
        t0 = os.clock()
    };
    local lifetime = u114.lifetime;
    local v129;

    if lifetime.Min == lifetime.Max then
        v129 = lifetime.Min;
    else
        v129 = lifetime.Min + (lifetime.Max - lifetime.Min) * math.random();
    end;

    v128.lifetime = math.max(v129, 0.001);
    local speed = u114.speed;
    local v130;

    if speed.Min == speed.Max then
        v130 = speed.Min;
    else
        v130 = speed.Min + (speed.Max - speed.Min) * math.random();
    end;

    v128.velocity = Unit * v130 * u1.SPEED_SCALE;
    local drag = u114.drag;
    local v131;

    if drag.Min == drag.Max then
        v131 = drag.Min;
    else
        v131 = drag.Min + (drag.Max - drag.Min) * math.random();
    end;

    v128.drag = v131 * u1.DRAG_SCALE;
    local maxSize = u114.maxSize;
    local v132;

    if maxSize.Min == maxSize.Max then
        v132 = maxSize.Min;
    else
        v132 = maxSize.Min + (maxSize.Max - maxSize.Min) * math.random();
    end;

    v128.maxSize = v132;
    local colorFactor = u114.colorFactor;
    local v133;

    if colorFactor.Min == colorFactor.Max then
        v133 = colorFactor.Min;
    else
        v133 = colorFactor.Min + (colorFactor.Max - colorFactor.Min) * math.random();
    end;

    v128.colorFactor = v133;
    local maxSpin = u114.maxSpin;
    local v134;

    if maxSpin.Min == maxSpin.Max then
        v134 = maxSpin.Min;
    else
        v134 = maxSpin.Min + (maxSpin.Max - maxSpin.Min) * math.random();
    end;

    v128.maxSpin = v134;
    v128.baseRot = v127;
    v128.rotAccum = v125;
    u117.Parent = getContainer();
    u73[#u73 + 1] = v128;

    if u74 then
        return;
    end;

    u74 = RunService.Heartbeat:Connect(tick);
end;

local function isEmitter(p135: userdata) -- Line: 601
    -- upvalues: CollectionService (copy)
    return p135:GetAttribute("Lifetime") ~= nil and true or CollectionService:HasTag(p135, "MeshEmitter");
end;

local function resolveAnchor(p136: userdata, p137) -- Line: 606
    if p137 then
        return p137;
    end;

    local Parent = p136.Parent;

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldCFrame;
    end;

    if Parent and Parent:IsA("BasePart") then
        return Parent.CFrame;
    end;

    return nil;
end;

local function beginEmission(p138: userdata, p139: any, p140: number, p141: number, p142) -- Line: 614
    -- upvalues: u77 (copy), u74 (ref), RunService (copy), tick (copy)
    if p140 <= 0 then
        return;
    end;

    u77[p138] = {
        accum = 0,
        spec = p139,
        emitter = p138,
        anchorOverride = p142,
        rate = p140,
        duration = p141,
        startT = os.clock()
    };

    if u74 then
        return;
    end;

    u74 = RunService.Heartbeat:Connect(tick);
end;

local function emitOne(u143: userdata, p144: number?, u145) -- Line: 628
    -- upvalues: getSpec (copy), u76 (ref), beginEmission (copy), u78 (copy)
    local u146 = getSpec(u143);

    if not u146.template then
        return;
    end;

    local v147 = tonumber(u143:GetAttribute("EmitDelay")) or 0;
    local u148 = p144 or (tonumber(u143:GetAttribute("EmitCount")) or 0);
    local u149 = p144 == nil and (tonumber(u143:GetAttribute("Rate")) or 0) or 0;
    local u150 = p144 == nil and (tonumber(u143:GetAttribute("EmitDuration")) or 0) or 0;

    local function doFire() -- Line: 637
        -- upvalues: u143 (copy), u145 (copy), u148 (copy), u76 (ref), u146 (copy), u149 (copy), u150 (copy), beginEmission (ref)
        if not u143.Parent then
            return;
        end;

        local v151 = u143;
        local v152 = u145;

        if not v152 then
            local Parent = v151.Parent;

            if Parent and Parent:IsA("Attachment") then
                v152 = Parent.WorldCFrame;
            elseif Parent and Parent:IsA("BasePart") then
                v152 = Parent.CFrame;
            else
                v152 = nil;
            end;
        end;

        if not v152 then
            return;
        end;

        for i = 1, u148 do
            u76(u146, v152, u143);
            local _ = i;
        end;

        if u149 > 0 and u150 > 0 then
            beginEmission(u143, u146, u149, u150, u145);
        end;
    end;

    if v147 <= 0 then
        doFire();

        return;
    end;

    local v153 = u78[u143];

    if not v153 then
        v153 = {};
        u78[u143] = v153;
    end;

    local u154 = {};
    v153[u154] = true;
    task.delay(v147, function() -- Line: 656
        -- upvalues: u78 (ref), u143 (copy), u154 (copy), doFire (copy)
        local v155 = u78[u143];

        if not (v155 and v155[u154]) then
            return;
        end;

        v155[u154] = nil;

        if not next(v155) then
            u78[u143] = nil;
        end;

        doFire();
    end);
end;

function u1.Emit(p156: userdata, p157: number?, p158) -- Line: 668
    -- upvalues: CollectionService (copy), emitOne (copy)
    if p156:GetAttribute("Lifetime") ~= nil and true or CollectionService:HasTag(p156, "MeshEmitter") then
        emitOne(p156, p157, p158);

        return;
    end;

    for _, descendant in ipairs(p156:GetDescendants()) do
        if descendant:GetAttribute("Lifetime") ~= nil and true or CollectionService:HasTag(descendant, "MeshEmitter") then
            emitOne(descendant, p157, p158);
        end;
    end;
end;

function u1.Enable(p159: userdata, p160: number?, p161) -- Line: 680
    -- upvalues: getSpec (copy), beginEmission (copy)
    local v162 = getSpec(p159);

    if not v162.template then
        return;
    end;

    beginEmission(p159, v162, tonumber(p159:GetAttribute("Rate")) or 0, p160 or (tonumber(p159:GetAttribute("EmitDuration")) or 0), p161);
end;

function u1.Disable(p163: userdata) -- Line: 688
    -- upvalues: u77 (copy), u78 (copy)
    u77[p163] = nil;
    u78[p163] = nil;
end;

function u1.Invalidate(p164: userdata) -- Line: 695
    -- upvalues: u59 (copy), u60 (copy)
    u59[p164] = nil;
    local v165 = u60[p164];

    if v165 then
        v165:Disconnect();
    end;

    u60[p164] = nil;
end;

function u1.ClearCache() -- Line: 702
    -- upvalues: u59 (copy), u60 (copy)
    for i in pairs(u59) do
        u59[i] = nil;
    end;

    for i, v in pairs(u60) do
        if v then
            v:Disconnect();
        end;

        u60[i] = nil;
    end;
end;

function u1.StopAll() -- Line: 713
    -- upvalues: u77 (copy), u78 (copy), u73 (copy), u74 (ref)
    for i in pairs(u77) do
        u77[i] = nil;
    end;

    for i in pairs(u78) do
        u78[i] = nil;
    end;

    for i = #u73, 1, -1 do
        local u166 = u73[i];

        if u166 and u166.part then
            pcall(function() -- Line: 719
                -- upvalues: u166 (copy)
                u166.part:Destroy();
            end);
        end;

        u73[i] = nil;
        local _ = i;
    end;

    if u74 then
        u74:Disconnect();
        u74 = nil;
    end;
end;

return u1;