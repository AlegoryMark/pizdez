-- ModuleScript: LootArc
-- Path: ReplicatedStorage/Resources/LootArc

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local v1 = {};

local function bezier2(p2, p3, p4, p5) -- Line: 5
    local math_clamp_ret = math.clamp(p5, 0, 1);
    local v6 = 1 - math_clamp_ret;

    return v6 * v6 * p2 + 2 * v6 * math_clamp_ret * p3 + math_clamp_ret * math_clamp_ret * p4;
end;

local function bezier2Tangent(p7, p8, p9, p10) -- Line: 11
    local math_clamp_ret = math.clamp(p10, 0, 1);

    return 2 * (1 - math_clamp_ret) * (p8 - p7) + 2 * math_clamp_ret * (p9 - p8);
end;

local function buildArcLengthLUT(p11, p12, p13, p14) -- Line: 16
    local math_max_ret = math.max(8, p14 or 60);
    local table_create_ret = table.create(math_max_ret + 1);
    local table_create_ret2 = table.create(math_max_ret + 1);
    table_create_ret[1] = 0;
    table_create_ret2[1] = 0;
    local v15 = p11;
    local v16 = 0;

    for i = 1, math_max_ret do
        local v17 = i / math_max_ret;
        local math_clamp_ret = math.clamp(v17, 0, 1);
        local v18 = 1 - math_clamp_ret;
        local v19 = v18 * v18 * p11 + 2 * v18 * math_clamp_ret * p12 + math_clamp_ret * math_clamp_ret * p13;
        v16 = v16 + (v19 - v15).Magnitude;
        table_create_ret[i + 1] = v17;
        table_create_ret2[i + 1] = v16;
        v15 = v19;
        local _ = i;
    end;

    return table_create_ret, table_create_ret2, v16;
end;

local function invArc(p20, p21, p22, p23) -- Line: 38
    if p23 <= 0 then
        return 0;
    end;

    if p23 >= 1 then
        return 1;
    end;

    local v24 = p23 * p22;
    local v25 = #p21;
    local v26 = 1;

    while v26 < v25 do
        local math_floor_ret = math.floor((v26 + v25) / 2);

        if p21[math_floor_ret] < v24 then
            v26 = math_floor_ret + 1;
        else
            v25 = math_floor_ret;
        end;
    end;

    local math_max_ret = math.max(2, v26);
    local v27 = p21[math_max_ret - 1];
    local v28 = p20[math_max_ret - 1];
    local v29 = p21[math_max_ret] - v27;

    if v29 <= 1e-6 then
        return v28;
    end;

    return v28 + (p20[math_max_ret] - v28) * ((v24 - v27) / v29);
end;

local function scaleModelTo(p30, p31) -- Line: 62
    if p30.ScaleTo then
        p30:ScaleTo(p31);

        return;
    end;

    local Pivot = p30:GetPivot();

    for _, descendant in ipairs(p30:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Size = descendant.Size * p31;
            local v32 = Pivot:PointToObjectSpace(descendant.Position) * p31;
            descendant.CFrame = Pivot * CFrame.new(v32);
        elseif descendant:IsA("Attachment") then
            descendant.Position = descendant.Position * p31;
        end;
    end;
end;

local function getPivotWithOffset(p33, p34) -- Line: 79
    local Pivot = p33:GetPivot();

    if typeof(p34) == "Instance" and p34:IsA("Attachment") then
        local WorldCFrame = p34.WorldCFrame;

        return WorldCFrame * WorldCFrame:ToObjectSpace(Pivot);
    end;

    if typeof(p34) == "Vector3" then
        return Pivot * CFrame.new(p34);
    end;

    return Pivot;
end;

local function lookAlong(p35, p36, p37) -- Line: 92
    local v38 = p36.Magnitude > 1e-6 and p36.Unit or Vector3.new(0, 0, 1);
    local Unit = (p37 or Vector3.new(0, 1, 0)):Cross(v38).Unit;
    local Unit2 = v38:Cross(Unit).Unit;

    return CFrame.fromMatrix(p35, Unit, Unit2, v38);
end;

local function clampAssemblyVelocities(p39, p40, p41) -- Line: 100
    local v42 = {};
    local v43 = p40 or 10;

    for _, descendant in ipairs(p39:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v44 = descendant.AssemblyRootPart or descendant;

            if not v42[v44] then
                v42[v44] = true;
                local AssemblyLinearVelocity = v44.AssemblyLinearVelocity;

                if v43 < AssemblyLinearVelocity.Magnitude then
                    if p41 == false then
                        v44.AssemblyLinearVelocity = AssemblyLinearVelocity.Unit * v43;
                    else
                        v44.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        v44.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    end;
                end;
            end;
        end;
    end;
end;

local function animateOne(u45, u46) -- Line: 123
    -- upvalues: buildArcLengthLUT (copy), scaleModelTo (copy), RunService (copy), invArc (copy), clampAssemblyVelocities (copy)
    local Random_new_ret = Random.new();
    local startCF = u46.startCF;
    local Position = startCF.Position;
    local Position2 = u46.endCF.Position;
    local math_max_ret = math.max(0, u46.apexHeight or 12);
    local u47 = (Position + Position2) * 0.5 + Vector3.new(0, math_max_ret, 0);
    local u48, u49, u50 = buildArcLengthLUT(Position, u47, Position2, u46.sampleCount or 60);
    local u51 = u46.duration or 0.9;

    if typeof(u46.durationRange) == "table" and (u46.durationRange.min and u46.durationRange.max) then
        local min = u46.durationRange.min;
        local max = u46.durationRange.max;

        if max >= min then
            local v52 = min;
            min = max;
            max = v52;
        end;

        u51 = Random_new_ret:NextNumber(max, min);
    end;

    local u53 = time() + (u46.delay or 0);
    local u54 = u53 + math.max(0.05, u51);
    local math_clamp_ret = math.clamp(u46.stopEarly == nil and 0.04 or (u46.stopEarly or 0.04), 0, 0.2);
    local u55 = u46.stopLift or 0.2;
    local u56 = u46.scaleFrom or 0.2;
    local u57 = u46.scaleTo or 1;
    local u58 = u56;
    scaleModelTo(u45, u56);
    u45:PivotTo(startCF);
    local u59 = u46.spin or Vector3.new(0, 0, 0);
    local CFrame_new_ret = CFrame.new();
    local u60 = time();
    local pivotOffset = u46.pivotOffset;
    local u61 = typeof(pivotOffset) == "Instance" and pivotOffset:IsA("Attachment") and "attachment" or (typeof(pivotOffset) == "Vector3" and "vector3" or "none");
    local u62 = nil;
    u62 = RunService.RenderStepped:Connect(function() -- Line: 164
        -- upvalues: u53 (copy), u60 (ref), u54 (copy), math_clamp_ret (copy), invArc (ref), u48 (copy), u49 (copy), u50 (copy), Position (copy), u47 (copy), Position2 (copy), u55 (copy), u56 (copy), u57 (copy), u58 (ref), scaleModelTo (ref), u45 (copy), u46 (copy), u59 (copy), CFrame_new_ret (ref), u61 (ref), pivotOffset (copy), u62 (ref), clampAssemblyVelocities (ref), u51 (ref)
        local v63 = time();

        if v63 < u53 then
            u60 = v63;

            return;
        end;

        local v64 = (v63 - u53) / (u54 - u53);
        local math_min_ret = math.min(v64, 1 - math_clamp_ret);
        local v65 = invArc(u48, u49, u50, (math.clamp(math_min_ret, 0, 1)));
        local math_clamp_ret2 = math.clamp(v65, 0, 1);
        local v66 = 1 - math_clamp_ret2;
        local v67 = v66 * v66 * Position + 2 * v66 * math_clamp_ret2 * u47 + math_clamp_ret2 * math_clamp_ret2 * Position2 + Vector3.new(0, u55, 0);
        local v68 = u56 + (u57 - u56) * math.clamp(v64, 0, 1);

        if math.abs(v68 - u58) > 0.0001 then
            scaleModelTo(u45, v68 / u58);
            u58 = v68;
        end;

        local v69;

        if u46.faceDirection or u59.Magnitude > 1e-6 then
            local v70 = u47;
            local math_clamp_ret3 = math.clamp(v65, 0, 1);
            local v71 = 2 * (1 - math_clamp_ret3) * (v70 - Position) + 2 * math_clamp_ret3 * (Position2 - v70);
            local v72;

            if u46.faceDirection then
                local v73 = v71.Magnitude > 1e-6 and v71.Unit or Vector3.new(0, 0, 1);
                local Unit = (nil or Vector3.new(0, 1, 0)):Cross(v73).Unit;
                local Unit2 = v73:Cross(Unit).Unit;
                v72 = CFrame.fromMatrix(v67, Unit, Unit2, v73) or CFrame.new(v67);
            else
                v72 = CFrame.new(v67);
            end;

            local math_max_ret2 = math.max(0.004166666666666667, v63 - u60);
            CFrame_new_ret = CFrame_new_ret * CFrame.fromOrientation(u59.X * math_max_ret2, u59.Y * math_max_ret2, u59.Z * math_max_ret2);
            v69 = v72 * CFrame_new_ret;
        else
            v69 = CFrame.new(v67);
        end;

        if u61 == "attachment" then
            v69 = v69 * u45:GetPivot():ToObjectSpace(pivotOffset.WorldCFrame);
        elseif u61 == "vector3" then
            v69 = v69 * CFrame.new(pivotOffset);
        end;

        u45:PivotTo(v69);
        u60 = v63;

        if 1 - math_clamp_ret <= v64 then
            u62:Disconnect();
            clampAssemblyVelocities(u45, u46.maxEndVelocity or 10, u46.zeroOnExceed ~= false);

            if typeof(u46.onComplete) == "function" then
                local u74 = {
                    itemIndex = u46.itemIndex,
                    finalCFrame = u45:GetPivot(),
                    duration = u51,
                    stopEarly = math_clamp_ret,
                    meta = u46.meta
                };
                task.defer(function() -- Line: 219
                    -- upvalues: u46 (ref), u45 (ref), u74 (copy)
                    local success, result = pcall(u46.onComplete, u45, u74);

                    if not success then
                        warn("LootArc onComplete error:", result);
                    end;
                end);
            end;
        end;
    end);
end;

function v1.Play(p75, p76, p77) -- Line: 230
    -- upvalues: animateOne (copy)
    local u78 = p77 or {};
    local Random_new_ret = Random.new();
    local u79 = #p75;

    if u79 == 0 then
        if typeof(u78.onAllComplete) == "function" then
            task.defer(function() -- Line: 237
                -- upvalues: u78 (ref)
                local success, result = pcall(u78.onAllComplete);

                if not success then
                    warn("LootArc onAllComplete error:", result);
                end;
            end);
        end;

        return;
    end;

    local u80 = 0;

    local function markDone() -- Line: 246
        -- upvalues: u80 (ref), u79 (copy), u78 (ref)
        u80 = u80 + 1;

        if u80 == u79 and typeof(u78.onAllComplete) == "function" then
            task.defer(function() -- Line: 249
                -- upvalues: u78 (ref)
                local success, result = pcall(u78.onAllComplete);

                if not success then
                    warn("LootArc onAllComplete error:", result);
                end;
            end);
        end;
    end;

    local onItemComplete = u78.onItemComplete;

    local function wrappedOnItemComplete(p81, p82) -- Line: 257
        -- upvalues: onItemComplete (copy), u80 (ref), u79 (copy), u78 (ref)
        if typeof(onItemComplete) == "function" then
            onItemComplete(p81, p82);
        end;

        u80 = u80 + 1;

        if u80 == u79 and typeof(u78.onAllComplete) == "function" then
            task.defer(function() -- Line: 249
                -- upvalues: u78 (ref)
                local success, result = pcall(u78.onAllComplete);

                if not success then
                    warn("LootArc onAllComplete error:", result);
                end;
            end);
        end;
    end;

    for i, v in ipairs(p75) do
        local v83;

        if u78.clone == false then
            v83 = v;
        else
            v83 = v:Clone();
            v83.Parent = workspace;
        end;

        local v84;

        if v83.PrimaryPart then
            v84 = i;
        else
            v84 = i;

            for _, descendant in ipairs(v83:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    v83.PrimaryPart = descendant;
                    break;
                end;
            end;
        end;

        local Position = p76.Position;
        local LookVector = p76.LookVector;
        local v85 = u78.radius or 10;
        local v86 = u78.forwardBias or 0;
        local math_rad_ret = math.rad(u78.itemsSpreadAngle or 60);

        if math_rad_ret > 0 then
            local v87 = Random_new_ret:NextNumber(-math_rad_ret / 2, math_rad_ret / 2);
            LookVector = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v87) * LookVector;
        end;

        local v88 = Random_new_ret:NextNumber(v85 * 0.5, v85);
        local v89 = Position + LookVector.Unit * (v86 + v88);

        if math_rad_ret > 0 then
            v89 = v89 + p76.RightVector * Random_new_ret:NextNumber(-v88 * 0.35, v88 * 0.35);
        end;

        local v90 = v89 + Vector3.new(0, u78.landYOffset or 0, 0);
        local pivotOffset = u78.pivotOffset;
        local v91;

        if u78.pivotAttachmentName then
            v91 = v83:FindFirstChild(u78.pivotAttachmentName, true);

            if v91 then
                if not v91:IsA("Attachment") then
                    v91 = pivotOffset;
                end;
            else
                v91 = pivotOffset;
            end;
        else
            v91 = pivotOffset;
        end;

        animateOne(v83, {
            startCF = p76,
            endCF = CFrame.new(v90),
            apexHeight = u78.apexHeight or 12,
            duration = u78.duration,
            durationRange = u78.durationRange,
            delay = (v84 - 1) * (u78.stagger or 0.07),
            stopEarly = u78.stopEarly,
            stopLift = u78.stopLift,
            scaleFrom = u78.scaleFrom or 0.2,
            scaleTo = u78.scaleTo or 1,
            faceDirection = u78.faceDirection ~= false,
            spin = u78.spin or Vector3.new(0, 2.0943952, 0),
            pivotOffset = v91,
            sampleCount = u78.sampleCount or 60,
            maxEndVelocity = u78.maxEndVelocity or 10,
            zeroOnExceed = u78.zeroOnExceed ~= false,
            onComplete = wrappedOnItemComplete,
            itemIndex = v84,
            meta = u78.meta
        });
    end;
end;

return v1;