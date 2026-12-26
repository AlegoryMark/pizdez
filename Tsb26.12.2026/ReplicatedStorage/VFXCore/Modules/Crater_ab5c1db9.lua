-- ModuleScript: Crater_ab5c1db9
-- Path: ReplicatedStorage/VFXCore/Modules/Crater_ab5c1db9

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

local function makeGlowOverlay(u1, p2, p3, p4) -- Line: 11
    local Archivable = u1.Archivable;
    u1.Archivable = true;
    local u5 = u1:Clone();
    u1.Archivable = Archivable;

    if not u5 then
        return nil;
    end;

    local Size = u1.Size;

    for _, child in ipairs(u5:GetChildren()) do
        if child:IsA("SpecialMesh") and child.MeshType == Enum.MeshType.FileMesh then
            local Scale = child.Scale;
            local v6 = (Size.X + 0.01) / math.max(Size.X, 0.001);
            local v7 = (Size.Y + 0.01) / math.max(Size.Y, 0.001);
            local v8 = (Size.Z + 0.01) / math.max(Size.Z, 0.001);
            child.Scale = Scale * Vector3.new(v6, v7, v8);
            child.TextureId = "";
        elseif not child:IsA("DataModelMesh") then
            child:Destroy();
        end;
    end;

    for i in pairs(u5:GetAttributes()) do
        u5:SetAttribute(i, nil);
    end;

    if u5:IsA("MeshPart") then
        pcall(function() -- Line: 27
            -- upvalues: u5 (copy)
            u5.TextureID = "";
        end);
    end;

    u5.Name = "GlowOverlay";
    u5.Archivable = false;
    u5.Material = Enum.Material.Neon;
    u5.Color = p2 or Color3.new(1, 0, 0);
    u5.Transparency = 0;
    u5.Reflectance = 0;
    u5.CastShadow = false;
    u5.CanCollide = false;
    u5.CanQuery = false;
    u5.CanTouch = false;
    u5.Massless = true;
    u5.Anchored = p3 == true;
    u5.Size = Size + Vector3.new(0.01, 0.01, 0.01);
    u5.CFrame = u1.CFrame;
    u5.Parent = u1;

    if p3 == true then
        return u5;
    end;

    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = u1;
    WeldConstraint.Part1 = u5;
    WeldConstraint.Parent = u5;

    if p4 then
        return u5;
    end;

    local u9 = u1:GetPropertyChangedSignal("Size"):Connect(function() -- Line: 49
        -- upvalues: u5 (copy), u1 (copy)
        if u5.Parent then
            u5.Size = u1.Size + Vector3.new(0.01, 0.01, 0.01);
        end;
    end);
    u5.Destroying:Connect(function() -- Line: 52
        -- upvalues: u9 (copy)
        u9:Disconnect();
    end);

    return u5;
end;

local function glowOverlayFade(p10) -- Line: 56
    local v11 = 3.141592653589793 * math.clamp(p10, 0, 1);

    return 0.5 - math.cos(v11) * 0.5;
end;

local function playGlowOverlay(p12, p13, p14) -- Line: 60
    -- upvalues: makeGlowOverlay (copy)
    if not (p12 and (p12.Parent and (p12:IsA("BasePart") and p12.Transparency < 1))) then
        return nil;
    end;

    local u15 = makeGlowOverlay(p12, p13);

    if not u15 then
        return nil;
    end;

    local TweenService2 = game:GetService("TweenService");
    local TweenInfo_new = TweenInfo.new;
    local v16 = tonumber(p14) or 1;
    local v17 = TweenService2:Create(u15, TweenInfo_new(math.max(v16, 0.05), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Transparency = 1
    });
    v17.Completed:Connect(function() -- Line: 65
        -- upvalues: u15 (copy)
        if u15.Parent then
            u15:Destroy();
        end;
    end);
    v17:Play();

    return u15;
end;

local u21 = {
    AddItem = function(p18, u19, p20) -- Line: 72, Name: AddItem
        task.delay(tonumber(p20) or 10, function() -- Line: 72
            -- upvalues: u19 (copy)
            pcall(function() -- Line: 72
                -- upvalues: u19 (ref)
                u19:Destroy();
            end);
        end);
    end
};
local Random_new_ret = Random.new();
local u22 = {
    DebrisLifetimeMin = 2.5,
    DebrisLifetimeMax = 3.5,
    DispersalTweenSeconds = 2,
    PostDispersalWait = 2,
    SweepMaxAgeSeconds = 60,
    SweepIntervalSeconds = 300,
    PartCacheLimit = 100,
    SmokeAttachmentLifetime = 9
};
local u23 = {};

local function u29(p24, p25, p26, p27) -- Line: 108
    -- upvalues: Random_new_ret (copy)
    local v28 = p27 or Random_new_ret;

    if not p25 and p24 then
        p25 = p24;
        p24 = 1;
    end;

    if not (p25 or p24) then
        p24 = 0;
        p25 = 1;
    end;

    if p26 then
        return v28:NextInteger(p24, p25);
    end;

    return v28:NextNumber(p24, p25);
end;

local function sfx(p30) -- Line: 135
    local shared_sfx = shared.sfx;

    return type(shared_sfx) ~= "function" and {
        Play = function() -- Line: 138, Name: Play
        end
    } or shared_sfx(p30);
end;

local function sandDebris(p31) -- Line: 141
    -- upvalues: TweenService (copy), Random_new_ret (copy), u21 (copy), u29 (copy)
    local v32 = 0.7;
    local v33 = 1;
    local v34;

    if v33 or not v32 then
        v34 = v32;
        v32 = v33;
    else
        v34 = 1;
    end;

    if not (v32 or v34) then
        v34 = 0;
        v32 = 1;
    end;

    TweenService:Create(p31, TweenInfo.new(Random_new_ret:NextNumber(v34, v32), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new()
    }):Play();
    p31.Anchored = false;
    p31.CanCollide = false;
    p31.CanTouch = false;
    local v35 = p31:FindFirstChildOfClass("BodyVelocity");

    if v35 then
        u21:AddItem(v35, 0);
    end;

    local BodyVelocity = Instance.new("BodyVelocity");
    BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
    local v36 = -10;
    local v37 = 10;
    local v38;

    if v37 or not v36 then
        v38 = v36;
        v36 = v37;
    else
        v38 = 1;
    end;

    if not (v36 or v38) then
        v38 = 0;
        v36 = 1;
    end;

    local v39 = Random_new_ret:NextNumber(v38, v36);
    local v40 = 10;
    local v41 = 17.5;
    local v42;

    if v41 or not v40 then
        v42 = v40;
        v40 = v41;
    else
        v42 = 1;
    end;

    if not (v40 or v42) then
        v42 = 0;
        v40 = 1;
    end;

    local v43 = Random_new_ret:NextNumber(v42, v40) * 2;
    BodyVelocity.Velocity = Vector3.new(v39, v43, u29(-10, 10)) * 1.5;
    BodyVelocity.Parent = p31;
    u21:AddItem(BodyVelocity, 0.15);
end;

local function u47(p44) -- Line: 158
    if not p44 then
        return;
    end;

    if p44.ClassName ~= "Model" then
        local v45 = p44.Touched:Connect(function() -- Line: 161
        end);
        local TouchingParts = p44:GetTouchingParts();
        v45:Disconnect();
        local v46 = {};

        for _, v in pairs(TouchingParts) do
            if v.Name ~= "InvisibleBorder" and v.Name ~= "InfBall" then
                table.insert(v46, v);
            end;
        end;

        return v46;
    end;
end;

local function u51(p48, p49) -- Line: 175
    if type(p49) == "table" and #p49 > 0 then
        for _, v in ipairs(p49) do
            if typeof(v) == "Instance" and (p48 == v or p48:IsDescendantOf(v)) then
                return true;
            end;
        end;

        return false;
    end;

    local v50 = p48:FindFirstAncestorOfClass("Model");

    while v50 do
        if v50:FindFirstChildOfClass("Humanoid") then
            return false;
        end;

        v50 = v50:FindFirstAncestorOfClass("Model");
    end;

    return true;
end;

local os_clock_ret = os.clock();

local function u55() -- Line: 195
    -- upvalues: os_clock_ret (ref), u22 (copy), u23 (copy)
    if os.clock() - os_clock_ret > u22.SweepIntervalSeconds then
        os_clock_ret = os.clock();
        local Thrown = workspace:FindFirstChild("Thrown");

        if Thrown then
            local SweepMaxAgeSeconds = u22.SweepMaxAgeSeconds;

            for _, child in ipairs(Thrown:GetChildren()) do
                if child:IsA("Part") and (child:GetAttribute("Spawn") and not (table.find(u23, child) or (child:GetAttribute("DeletionImmunity") or SweepMaxAgeSeconds >= os.clock() - child:GetAttribute("Spawn")))) then
                    child:Destroy();
                end;
            end;
        end;

        return;
    end;

    if #u23 > u22.PartCacheLimit then
        for i = #u23, u22.PartCacheLimit + 1, -1 do
            local v52 = u23[i];
            u23[i] = nil;
            local v53;

            if v52 then
                v52:Destroy();
                v53 = i;
            else
                v53 = i;
            end;
        end;
    end;

    local v54 = rawget(u23, 1);

    if v54 and not v54.Parent then
        table.remove(u23, 1);

        return;
    end;

    if v54 and v54.Parent then
        table.remove(u23, 1);

        if v54.Name == "starterdeb" then
            v54.Name = "aa";
        end;

        v54.CollisionGroup = "Default";
        v54:SetAttribute("Spawn", os.clock());

        return v54;
    end;
end;

local function _(p56) -- Line: 242
    p56:Destroy();
end;

local function u60(p57) -- Line: 247
    local orig = p57.orig;
    local dir = p57.dir;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = p57.Whitelist or (p57.Ignore or { workspace:FindFirstChild("World") });

    if p57.Whitelist then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    if p57.Blockcast then
        local v58 = workspace:Blockcast(orig, p57.Blockcast, dir, RaycastParams_new_ret);

        if v58 then
            return v58.Instance, v58.Position, v58.Material, v58.Normal;
        end;

        return;
    end;

    local v59 = workspace:Raycast(orig, dir, RaycastParams_new_ret);

    if v59 then
        return v59.Instance, v59.Position, v59.Material, v59.Normal;
    end;
end;

local function _(p61) -- Line: 278
    p61.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p61.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    p61.Velocity = Vector3.new(0, 0, 0);
end;

local function u67(p62, p63, p64) -- Line: 284
    local v65 = p62:Dot(p63);
    local v66 = p62:Cross(p63);

    if v65 < -0.99999 then
        return CFrame.fromAxisAngle(p64, 3.141592653589793);
    end;

    return CFrame.new(0, 0, 0, v66.x, v66.y, v66.z, 1 + v65);
end;

local function arcSetup(p68, p69, p70, p71, p72) -- Line: 290
    local v73 = tonumber(p68);

    if not v73 or v73 >= 360 then
        return nil;
    end;

    local u74 = typeof(p72) == "Vector3" and p72.Magnitude > 0.001 and (p72.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);

    local function flat(p75) -- Line: 294
        -- upvalues: u74 (copy)
        if typeof(p75) ~= "Vector3" then
            return nil;
        end;

        local v76 = p75 - u74 * p75:Dot(u74);

        return v76.Magnitude > 0.001 and v76.Unit or nil;
    end;

    local v77;

    if typeof(p70) == "Vector3" then
        local v78 = p70 - u74 * p70:Dot(u74);
        v77 = v78.Magnitude > 0.001 and v78.Unit or nil;
    else
        v77 = nil;
    end;

    if not v77 then
        if typeof(p71) == "Vector3" then
            local v79 = p71 - u74 * p71:Dot(u74);
            v77 = v79.Magnitude > 0.001 and v79.Unit or nil;
        else
            v77 = nil;
        end;

        if not v77 then
            local v80 = Vector3.new(0, 0, -1);

            if typeof(v80) == "Vector3" then
                local v81 = v80 - u74 * v80:Dot(u74);
                v77 = v81.Magnitude > 0.001 and v81.Unit or nil;
            else
                v77 = nil;
            end;

            if not v77 then
                local v82 = Vector3.new(1, 0, 0);

                if typeof(v82) == "Vector3" then
                    local v83 = v82 - u74 * v82:Dot(u74);
                    v77 = v83.Magnitude > 0.001 and v83.Unit or nil;
                else
                    v77 = nil;
                end;
            end;
        end;
    end;

    local v84 = tonumber(p69) or 0;

    if v84 ~= 0 then
        v77 = CFrame.fromAxisAngle(u74, (math.rad(v84))):VectorToWorldSpace(v77);
    end;

    local v85 = math.max(v73, 0) / 2;
    local math_rad_ret = math.rad(v85);

    return v77, math.cos(math_rad_ret), u74;
end;

local function inArc(p86, p87, p88, p89, p90) -- Line: 305
    local v91 = p90 - p89;
    local v92 = v91 - p88 * v91:Dot(p88);

    return v92.Magnitude < 0.001 and true or v92.Unit:Dot(p86) >= p87 - 1e-6;
end;

local function castScaleOf(p93) -- Line: 312
    local v94 = tonumber(p93);

    return not (v94 and (v94 > 0 and v94 < (1 / 0))) and 1 or v94;
end;

local function u200(p95) -- Line: 318
    -- upvalues: u29 (copy), u67 (copy), Random_new_ret (copy), arcSetup (copy), u55 (copy), u47 (copy), u51 (copy), playGlowOverlay (copy), TweenService (copy), sandDebris (copy), sfx (copy), u21 (copy), u22 (copy)
    if not p95.add then
        p95.add = {};
    end;

    local v96 = p95.sizemult or 1;
    local add = p95.add;
    local v97 = tonumber(p95.castScale);
    local u98 = not (v97 and (v97 > 0 and v97 < (1 / 0))) and 1 or v97;
    local Random_new_ret2 = Random.new(p95.Seed or os.clock());
    local u99 = u29;

    local function v102(p100, p101) -- Line: 326
        -- upvalues: u99 (copy), Random_new_ret2 (copy)
        return u99(p100, p101, nil, Random_new_ret2);
    end;

    if p95.amount then
        p95.amount = math.floor(p95.amount);
    end;

    local _ = add.less;
    local v103 = {};
    local u104, u105;

    if p95.new then
        u104 = p95.new[1];
        u105 = p95.new[2];
    else
        u104 = 5;
        u105 = 7;
    end;

    local CFrame_new_ret = CFrame.new(p95.cframe.p);
    local v106 = (u104 + u105) / 2;
    local v107 = p95.amount or 16;
    local v108 = CFrame_new_ret * u67(CFrame_new_ret.UpVector, p95.normal, Vector3.new(0, 1, 0));
    local CFrame_Angles = CFrame.Angles;
    local v109 = -360;
    local v110 = 360;

    if not v110 and v109 then
        v110 = v109;
        v109 = 1;
    end;

    if not (v110 or v109) then
        v110 = 1;
        v109 = 0;
    end;

    local v111 = (Random_new_ret2 or Random_new_ret):NextNumber(v109, v110);
    local v112 = v108 * CFrame_Angles(0, math.rad(v111), 0);
    local CFrame_Angles2 = CFrame.Angles;
    local v113 = -16;
    local v114 = 16;

    if not v114 and v113 then
        v114 = v113;
        v113 = 1;
    end;

    if not (v114 or v113) then
        v113 = 0;
        v114 = 1;
    end;

    local v115 = (Random_new_ret2 or Random_new_ret):NextNumber(v113, v114);
    local _ = v112 * CFrame_Angles2(0, math.rad(v115), 0);
    local v116, v117, v118 = arcSetup(p95.arc, p95.arcRotation, p95.arcLook, p95.arcFallback, p95.normal);
    p95.arcDir = v116;
    p95.arcCos = v117;
    p95.arcUp = v118;
    local v119 = tonumber(p95.tiltMin) or 6;
    local v120 = tonumber(p95.tiltMax) or 42;

    if v120 >= v119 then
        local v121 = v119;
        v119 = v120;
        v120 = v121;
    end;

    local v122 = true;

    if u104 ~= 5 and u105 ~= 7 then
        p95.Double = 2;
    end;

    if u98 ~= 1 then
        u104 = u104 * u98;
        u105 = u105 * u98;
        v106 = v106 * u98;
    end;

    for i = 1, v107 do
        local v123 = i;

        for i2 = 1, p95.Double or 1 do
            local u124, v125, v126;
            local v127 = 0;

            while true do
                if v127 == 0 then
                    v127 = -1;

                    if i2 > 1 then
                        if u98 == 1 then
                            v106 = v106 + 1;
                        else
                            v106 = v106 + u98;
                        end;
                    else
                        u124 = v112;
                    end;

                    local math_sin_ret = math.sin((360 / v107 + 360 / v107 * v123) / 57.29577951308232);
                    local math_cos_ret = math.cos((360 / v107 + 360 / v107 * v123) / 57.29577951308232);
                    local v128 = u124 * CFrame.new(v106 * math_sin_ret, 0, v106 * math_cos_ret);
                    local v129 = p95.Double and 0.35 or 0.2;

                    if u98 ~= 1 then
                        v129 = v129 * u98;
                    end;

                    local v130 = -v129;

                    if not v129 and v130 then
                        v129 = v130;
                        v130 = 1;
                    end;

                    if not (v129 or v130) then
                        v129 = 1;
                        v130 = 0;
                    end;

                    v125 = v128 + v128.lookVector * (Random_new_ret2 or Random_new_ret):NextNumber(v130, v129);

                    if p95.arcDir then
                        v127 = 2;
                        continue;
                    end;

                    v127 = 1;
                    continue;
                elseif v127 == 1 then
                    v127 = -1;
                    local u131 = u55() or Instance.new("Part");
                    u131.CastShadow = p95.castShadow == true;
                    u131.Anchored = true;
                    u131.CanCollide = false;
                    u131.CanTouch = true;
                    u131.Material = p95.ground.Material;
                    u131.Color = p95.ground.Color;
                    u131.CFrame = v125 * CFrame.fromEulerAnglesXYZ(0, (360 / v107 + 360 / v107 * v123) / 57.29577951308232, 0);
                    local CFrame2 = u131.CFrame;
                    local CFrame_Angles3 = CFrame.Angles;
                    local v132, v133;

                    if v119 or not v120 then
                        v132 = v119;
                    else
                        v133 = 1;
                    end;

                    if not (v132 or v133) then
                        v132 = 1;
                        v133 = 0;
                    end;

                    local v134 = -(Random_new_ret2 or Random_new_ret):NextNumber(v133, v132);
                    u131.CFrame = CFrame2 * CFrame_Angles3(math.rad(v134), 0, 0);
                    local v135 = 2;
                    local v136 = 5;

                    if not v136 and v135 then
                        v136 = v135;
                        v135 = 1;
                    end;

                    if not (v136 or v135) then
                        v136 = 1;
                        v135 = 0;
                    end;

                    local v137 = (Random_new_ret2 or Random_new_ret):NextNumber(v135, v136) * (i2 > 1 and 1.8 or (p95.Double and 1.35 or 1));
                    local v138 = 1.9;
                    local v139 = 2.4;

                    if not v139 and v138 then
                        v139 = v138;
                        v138 = 1;
                    end;

                    if not (v139 or v138) then
                        v139 = 1;
                        v138 = 0;
                    end;

                    local v140 = (Random_new_ret2 or Random_new_ret):NextNumber(v138, v139);
                    u131.Size = Vector3.new(v137, v140, v102(2, 6)) * v96;
                    u131.CFrame = u131.CFrame * CFrame.new(0, -(u131.Size.Y / 3 + u131.Size.Z / 3) / 3, 0);
                    u131.Transparency = 1;
                    u131.Parent = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);
                    local CFrame3 = u131.CFrame;
                    local v141 = u47(u131);
                    v126 = i2;
                    local v142 = {};
                    local v143 = nil;
                    local v144 = nil;

                    for _, v in pairs(v141) do
                        if v.Name ~= "invis" and (v.Parent ~= (workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace)) and u51(v, p95.Whitelist)) then
                            if v.Material ~= p95.ground.Material then
                                v144 = v;
                            end;

                            table.insert(v142, v);
                        end;

                        if v == p95.ground then
                            v143 = p95.ground;
                        end;

                        local _ = v.Name == "Stadium";
                    end;

                    local CFrame_new_ret2 = CFrame.new(0, -3, -1.5);

                    if u98 ~= 1 then
                        CFrame_new_ret2 = CFrame.new(0, -3 * u98, -1.5 * u98);
                    end;

                    local CFrame4 = u131.CFrame;
                    local CFrame_Angles4 = CFrame.Angles;
                    local v145 = -11;
                    local v146 = 11;

                    if not v146 and v145 then
                        v146 = v145;
                        v145 = 1;
                    end;

                    if not (v146 or v145) then
                        v145 = 0;
                        v146 = 1;
                    end;

                    local v147 = (Random_new_ret2 or Random_new_ret):NextNumber(v145, v146);
                    local math_rad_ret = math.rad(v147);
                    local v148 = -11;
                    local v149 = 11;

                    if not v149 and v148 then
                        v149 = v148;
                        v148 = 1;
                    end;

                    if not (v149 or v148) then
                        v149 = 1;
                        v148 = 0;
                    end;

                    local v150 = (Random_new_ret2 or Random_new_ret):NextNumber(v148, v149);
                    local math_rad_ret2 = math.rad(v150);
                    local v151 = -11;
                    local v152 = 11;

                    if not v152 and v151 then
                        v152 = v151;
                        v151 = 1;
                    end;

                    if not (v152 or v151) then
                        v151 = 0;
                        v152 = 1;
                    end;

                    local v153 = (Random_new_ret2 or Random_new_ret):NextNumber(v151, v152);
                    u131.CFrame = CFrame4 * (CFrame_new_ret2 * CFrame_Angles4(math_rad_ret, math_rad_ret2, (math.rad(v153))));
                    u131.Transparency = 0;
                    table.insert(v103, u131);
                    local v154 = #v142 == 0 and true or (p95.ground:GetAttribute("Breakable") or not p95.ground.Anchored);
                    local v155 = p95.angle and getangle(p95.anglecfr, CFrame3.Position) <= p95.angle;

                    if v154 or v155 then
                        if not haswater then
                            u131.Transparency = 1;
                        end;
                    else
                        if p95.ground.Material == Enum.Material.Grass and v143 then
                            local Preload = workspace:FindFirstChild("Preload");
                            local v156 = Preload and Preload:FindFirstChild("Dirt");
                            v144 = v156 or v144;
                        end;

                        if v144 then
                            u131.Color = v144.Color;
                            u131.Material = v144.Material;
                        end;
                    end;

                    if p95.glowStart and p95.glowOverlay == true then
                        if p95.ash == true then
                            u131.Material = Enum.Material.Slate;
                            u131.Color = Color3.new(0, 0, 0);
                        end;

                        local v157 = p95.glowTweenMin or 1.2;
                        task.defer(playGlowOverlay, u131, p95.glowColor or Color3.new(1, 0, 0), v102(v157, (math.max(p95.glowTweenMax or 1.5, v157))));
                    elseif p95.glowStart then
                        local Material = u131.Material;
                        local Color = u131.Color;

                        if p95.ash == true then
                            Material = Enum.Material.Slate;
                            Color = Color3.new(0, 0, 0);
                        end;

                        u131.Material = Enum.Material.Neon;
                        u131.Color = p95.glowColor or Color3.new(1, 0, 0);
                        local v158 = p95.glowTweenMin or 1.2;
                        local v159 = p95.glowTweenMax or 1.5;

                        if v159 < v158 then
                            v159 = v158;
                        end;

                        local v160 = v158;

                        if not v159 and v160 then
                            v159 = v160;
                            v160 = 1;
                        end;

                        if not (v159 or v160) then
                            v160 = 0;
                            v159 = 1;
                        end;

                        local v161 = (Random_new_ret2 or Random_new_ret):NextNumber(v160, v159);
                        TweenService:Create(u131, TweenInfo.new(v161), {
                            Color = Color
                        }):Play();
                        task.delay(v161 * 0.4, function() -- Line: 490
                            -- upvalues: u131 (copy), Material (ref)
                            if u131 and u131.Parent then
                                u131.Material = Material;
                            end;
                        end);
                    end;

                    u131.Transparency = p95.ground.Transparency;

                    if u131.Transparency >= 1 then
                        u131.CanCollide = false;
                        u131.CanTouch = false;
                        u131.CanQuery = false;
                    else
                        u131.CanCollide = true;
                    end;

                    if u131.Velocity.magnitude > 0 then
                        u131.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        u131.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        u131.Velocity = Vector3.new(0, 0, 0);
                    end;

                    if issand or haswater then
                        u131.CFrame = CFrame3;
                        sandDebris(u131);
                    end;

                    if v122 then
                        v122 = false;
                        local v162 = { "rbxassetid://3848076724", "rbxassetid://3848078820" };
                        local v163 = { "rbxassetid://4307208601", "rbxassetid://4307207425", "rbxassetid://4307207693", "rbxassetid://4307205188", "rbxassetid://3778609188", "rbxassetid://3778608737", "rbxassetid://3744401196", "rbxassetid://4307204962" };
                        local v164 = { "rbxassetid://4307204696", "rbxassetid://4307204452" };

                        if issand then
                            local u165 = 1;

                            if not shared.recentdebris then
                                shared.recentdebris = {};
                            end;

                            local function adaptiveWait(p166) -- Line: 543
                                return p166 >= 0.8 and 0.015 or 0.015 + (0.8 - p166) * 0.02;
                            end;

                            local u167 = (u104 + u105) / 12;
                            task.delay(u167 >= 0.8 and 0.015 or 0.015 + (0.8 - u167) * 0.02, function() -- Line: 555
                                -- upvalues: u167 (copy), u124 (ref), sfx (ref), u165 (ref), u104 (ref), u105 (ref), Random_new_ret2 (copy), Random_new_ret (ref), u21 (ref)
                                local v168 = true;

                                for i3, v in pairs(shared.recentdebris) do
                                    local v169 = v[1];
                                    local _ = v[2];

                                    if os.clock() - v[2] > 0.5 then
                                        shared.recentdebris[i3] = nil;
                                    elseif (v169.Position - v169.Position).magnitude <= 5 then
                                        v168 = false;
                                        break;
                                    end;
                                end;

                                if v168 then
                                    local v170 = u167 >= 0.8;

                                    if v170 then
                                        local shared_recentdebris = shared.recentdebris;
                                        local v171 = { u124, os.clock() };
                                        table.insert(shared_recentdebris, v171);
                                        sfx({
                                            SoundId = ({ "rbxassetid://18922680029", "rbxassetid://18922679331", "rbxassetid://18922678743", "rbxassetid://18922678349" })[math.random(1, 4)],
                                            Volume = 1.35 / u165,
                                            CFrame = u124
                                        }):Play();
                                    end;

                                    if haswater then
                                        local u172 = (u104 + u105) / 12;
                                        local v173 = v170 and { "rbxassetid://18922743710", "rbxassetid://18922743936", "rbxassetid://18922744361" } or { "rbxassetid://97900036122485", "rbxassetid://73075062841158", "rbxassetid://122164610127113", "rbxassetid://78182682399983", "rbxassetid://89999290123856", "rbxassetid://70534139031144" };
                                        local v174 = 0;

                                        if not v170 then
                                            v174 = v174 + 1;
                                        end;

                                        local v175 = {
                                            SoundId = v173[math.random(#v173)],
                                            Volume = 1.75 / u165 + math.max(u172 - 1, 0) + v174
                                        };
                                        local v176 = 0.9;
                                        local v177 = 1.1;

                                        if not v177 and v176 then
                                            v177 = v176;
                                            v176 = 1;
                                        end;

                                        if not (v177 or v176) then
                                            v176 = 0;
                                            v177 = 1;
                                        end;

                                        v175.PlaybackSpeed = (Random_new_ret2 or Random_new_ret):NextNumber(v176, v177);
                                        v175.CFrame = u124;
                                        sfx(v175):Play();
                                        local Resources = game:GetService("ReplicatedStorage"):FindFirstChild("Resources");

                                        if Resources then
                                            Resources = Resources:FindFirstChild("Splash");
                                        end;

                                        if Resources then
                                            local u178 = Resources:Clone();
                                            u21:AddItem(u178, 5);
                                            pcall(function() -- Line: 620
                                                -- upvalues: u178 (copy), u172 (copy)
                                                u178:ScaleTo(u172 + 0.3);
                                            end);

                                            if u178:IsA("Model") and u178.PrimaryPart then
                                                u178.PrimaryPart.CFrame = u124;
                                            end;

                                            u178.Parent = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);

                                            for _, descendant in pairs(u178:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end);
                        elseif add.sounds and not p95.nosound then
                            local v179 = 1;
                            local v180 = {};
                            local v181 = #v164;
                            local v182 = nil;
                            local v183;

                            if v182 or not v181 then
                                v183 = v181;
                                v181 = v182;
                            else
                                v183 = 1;
                            end;

                            if not (v181 or v183) then
                                v183 = 0;
                                v181 = 1;
                            end;

                            v180.SoundId = v164[Random_new_ret:NextInteger(v183, v181)];
                            v180.Volume = 3.85 / v179;
                            v180.Parent = u131;
                            sfx(v180):Play();
                            local v184 = {};
                            local v185 = #v163;
                            local v186 = nil;
                            local v187;

                            if v186 or not v185 then
                                v187 = v185;
                                v185 = v186;
                            else
                                v187 = 1;
                            end;

                            if not (v185 or v187) then
                                v187 = 0;
                                v185 = 1;
                            end;

                            v184.SoundId = v163[Random_new_ret:NextInteger(v187, v185)];
                            v184.Volume = 4.3 / v179;
                            v184.Parent = u131;
                            sfx(v184):Play();
                            local v188 = {};
                            local v189 = #v162;
                            local v190 = nil;
                            local v191;

                            if v190 or not v189 then
                                v191 = v189;
                                v189 = v190;
                            else
                                v191 = 1;
                            end;

                            if not (v189 or v191) then
                                v191 = 0;
                                v189 = 1;
                            end;

                            v188.SoundId = v162[Random_new_ret:NextInteger(v191, v189)];
                            v188.Volume = 4.12 / v179;
                            v188.Parent = u131;
                            sfx(v188):Play();
                        end;
                    end;

                    u131:SetAttribute("OGCframe", CFrame3);

                    if not issand then
                        local v192 = p95.RiseSpeed or 1;
                        local v193 = 0.2;
                        local v194 = 0.3;

                        if not v194 and v193 then
                            v194 = v193;
                            v193 = 1;
                        end;

                        if not (v194 or v193) then
                            v193 = 0;
                            v194 = 1;
                        end;

                        TweenService:Create(u131, TweenInfo.new((Random_new_ret2 or Random_new_ret):NextNumber(v193, v194) / (v192 <= 0 and 1 or v192), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = CFrame3
                        }):Play();
                    end;

                    if issand or haswater then
                        task.delay(1, function() -- Line: 669
                            -- upvalues: u131 (copy)
                            u131:SetAttribute("OGCframe", nil);
                            u131.Anchored = true;
                            local v195 = u131;
                            v195.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            v195.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            v195.Velocity = Vector3.new(0, 0, 0);
                            u131.CFrame = CFrame.new(100000000, 100000000, 100000000);
                            u131:Destroy();
                        end);
                    else
                        local v196 = p95.DebrisLifetime or add.keep;

                        if not v196 then
                            local DebrisLifetimeMax = u22.DebrisLifetimeMax;
                            local DebrisLifetimeMin = u22.DebrisLifetimeMin;

                            if not DebrisLifetimeMax and DebrisLifetimeMin then
                                DebrisLifetimeMax = DebrisLifetimeMin;
                                DebrisLifetimeMin = 1;
                            end;

                            if not (DebrisLifetimeMax or DebrisLifetimeMin) then
                                DebrisLifetimeMin = 0;
                                DebrisLifetimeMax = 1;
                            end;

                            v196 = (Random_new_ret2 or Random_new_ret):NextNumber(DebrisLifetimeMin, DebrisLifetimeMax);
                        end;

                        local TweenInfo_new_ret = TweenInfo.new(u22.DispersalTweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

                        if p95.dispersefast then
                            v196 = p95.dispersefast;
                        end;

                        if p95.customtween then
                            TweenInfo_new_ret = p95.customtween;
                        end;

                        task.delay(v196, function() -- Line: 692
                            -- upvalues: add (copy), TweenService (ref), u131 (copy), u22 (ref), CFrame3 (copy), u98 (copy), TweenInfo_new_ret (ref)
                            if add.keep then
                                TweenService:Create(u131, TweenInfo.new(u22.DispersalTweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    CFrame = CFrame3,
                                    Size = u131.Size
                                }):Play();
                                task.wait(u22.DispersalTweenSeconds);
                            end;

                            local CFrame_new_ret3 = CFrame.new(0, -7, 0);

                            if u98 ~= 1 then
                                CFrame_new_ret3 = CFrame.new(0, -7 * u98, 0);
                            end;

                            TweenService:Create(u131, TweenInfo_new_ret, {
                                CFrame = u131.CFrame * CFrame_new_ret3,
                                Size = u131.Size / 1.5
                            }):Play();
                            task.wait(u22.PostDispersalWait);
                            u131:SetAttribute("OGCframe", nil);
                            u131.Anchored = true;
                            local v197 = u131;
                            v197.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            v197.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            v197.Velocity = Vector3.new(0, 0, 0);
                            u131.CFrame = CFrame.new(100000000, 100000000, 100000000);
                            u131:Destroy();
                        end);
                    end;

                    v127 = 3;
                    continue;
                elseif v127 == 2 then
                    v127 = -1;
                    local arcDir = p95.arcDir;
                    local arcCos = p95.arcCos;
                    local arcUp = p95.arcUp;
                    local v198 = v125.Position - p95.cframe.Position;
                    local v199 = v198 - arcUp * v198:Dot(arcUp);

                    if v199.Magnitude < 0.001 and true or v199.Unit:Dot(arcDir) >= arcCos - 1e-6 then
                        v127 = 1;
                        continue;
                    end;

                    v126 = i2;
                    v127 = 3;
                    continue;
                elseif v127 == 3 then
                    v127 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    return v103;
end;

local function GroundCrater(p201) -- Line: 726
    -- upvalues: u29 (copy), u60 (copy), u67 (copy), u21 (copy), u22 (copy), u200 (copy)
    if typeof(p201.start) == "Instance" then
        if p201.start:IsA("Attachment") then
            p201.start = p201.start.WorldPosition;
        else
            p201.start = p201.start.Position;
        end;
    end;

    local Random_new_ret2 = Random.new(p201.Seed);
    local u202 = u29;

    local function _(p203, p204) -- Line: 737
        -- upvalues: u202 (copy), Random_new_ret2 (copy)
        return u202(p203, p204, nil, Random_new_ret2);
    end;

    local v205, v206, _, v207 = u60({
        orig = p201.start,
        dir = p201["end"],
        Whitelist = p201.Whitelist,
        Ignore = p201.Ignore
    });

    if p201.Sound then
        p201.Sound.CFrame = CFrame.new(v206);
        shared.sfx(p201.Sound):Play();
    end;

    if not v205 then
        return;
    end;

    local v208 = u67(CFrame.new(v206).UpVector, v207, Vector3.new(0, 1, 0));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = v205;

    if not v205.Anchored or p201.smoked then
        Attachment.Parent = workspace.Terrain;
    end;

    Attachment.WorldCFrame = CFrame.new(v206) * v208;
    u21:AddItem(Attachment, u22.SmokeAttachmentLifetime);
    local v209 = v205.Material == Enum.Material.Sand or v205.Material == Enum.Material.Snow;
    local v210 = tonumber(p201.arc);
    local arcLook = p201.arcLook;

    if typeof(arcLook) ~= "Vector3" and typeof(p201.refCF) == "CFrame" then
        arcLook = p201.refCF.LookVector;
    end;

    if v210 == nil and (tonumber(p201.angle) and typeof(p201.anglecfr) == "CFrame") then
        v210 = 360 - tonumber(p201.angle) * 2;
        arcLook = -p201.anglecfr.LookVector;
    end;

    if not p201.NoCrater2 then
        local v211 = {
            ground = v205,
            Whitelist = p201.Whitelist,
            cframe = CFrame.new(v206),
            amount = (p201.amount or (v209 and 7 or 10)) / 1.25,
            normal = v207,
            sand = v209 and true or nil,
            add = {
                sounds = true
            },
            sizemult = p201.sizemult,
            new = { 5 * (p201.size or 1), 5.5 * (p201.size or 1) },
            nosound = p201.nosound,
            arc = v210,
            arcRotation = p201.arcRotation,
            arcLook = arcLook
        };
        local v212;

        if typeof(p201.refCF) == "CFrame" then
            v212 = p201.refCF.UpVector or nil;
        else
            v212 = nil;
        end;

        v211.arcFallback = v212;
        v211.tiltMin = p201.tiltMin;
        v211.tiltMax = p201.tiltMax;
        v211.dontcollide = p201.dontcollide;
        v211.nodebris = p201.nodebris;
        v211.notiles = p201.notiles;
        v211.Seed = p201.Seed;
        v211.DebrisLifetime = p201.debrisLifetime or p201.DebrisLifetime;
        v211.RiseSpeed = p201.RiseSpeed;
        v211.glowStart = p201.glowStart;
        v211.glowColor = p201.glowColor;
        v211.glowTweenMin = p201.glowTweenMin;
        v211.glowTweenMax = p201.glowTweenMax;
        v211.ash = p201.ash;
        v211.glowOverlay = p201.glowOverlay;
        v211.dispersefast = p201.dispersefast;
        v211.castScale = p201.castScale;
        v211.castShadow = p201.castShadow;
        u200(v211);
    end;
end;

return {
    Config = u22,
    GroundCrater = GroundCrater,
    CastScale = true,

    Play = function(p213) -- Line: 844, Name: Play
        -- upvalues: GroundCrater (copy)
        local v214 = p213 or {};
        local v215 = v214.refPos or Vector3.new(0, 0, 0);
        local v216 = v214.rayDistance or 14;
        local v217 = type(shared.sfx) == "function";
        local v218 = {
            Whitelist = v214.Whitelist,
            Ignore = v214.Ignore,
            Parent = v214.Parent,
            start = v215 + Vector3.new(0, 5, 0),
            ["end"] = Vector3.new(0, -v216, 0),
            Seed = v214.Seed or math.random(1, 2000000000),
            amount = v214.amount or 8,
            sizemult = v214.sizemult or 2.75,
            size = v214.size or 1,
            RiseSpeed = v214.riseSpeed or (v214.RiseSpeed or 1),
            arc = v214.arc,
            arcRotation = v214.arcRotation,
            arcLook = v214.arcLook,
            refCF = v214.refCF,
            angle = v214.angle,
            anglecfr = v214.anglecfr,
            tiltMin = v214.tiltMin,
            tiltMax = v214.tiltMax
        };
        local v219;

        if v214.nosound == nil then
            v219 = not v217;
        else
            v219 = v214.nosound or not v217;
        end;

        v218.nosound = v219;
        v218.NoCrater2 = v214.NoCrater2;
        v218.DebrisLifetime = v214.debrisLifetime or v214.DebrisLifetime;
        v218.glowStart = v214.glowStart;
        v218.glowColor = v214.glowColor;
        v218.glowTweenMin = v214.glowTweenMin;
        v218.glowTweenMax = v214.glowTweenMax;
        v218.ash = v214.ash;
        v218.glowOverlay = v214.glowOverlay;
        v218.castScale = v214.castScale;
        v218.castShadow = v214.castShadow;
        GroundCrater(v218);
    end,

    CreateSim = function(p220) -- Line: 889, Name: CreateSim
        -- upvalues: u60 (copy), arcSetup (copy), u22 (copy), u67 (copy), makeGlowOverlay (copy)
        local v221 = p220 or {};
        local Random_new_ret2 = Random.new(v221.Seed or 1);

        local function rr(p222, p223) -- Line: 892
            -- upvalues: Random_new_ret2 (copy)
            return Random_new_ret2:NextNumber(p222, p223);
        end;

        local v224 = {
            Frontier = 0.05,
            Length = 0.05,

            Advance = function() -- Line: 895, Name: Advance
            end,

            Seek = function() -- Line: 896, Name: Seek
            end,

            Destroy = function() -- Line: 897, Name: Destroy
            end
        };
        local v225, v226, _, v227 = u60({
            orig = (v221.refPos or Vector3.new(0, 0, 0)) + Vector3.new(0, 5, 0),
            dir = Vector3.new(0, -(v221.rayDistance or 14), 0),
            Whitelist = v221.Whitelist,
            Ignore = v221.Ignore
        });

        if not (v225 and (v226 and v227)) then
            return v224;
        end;

        local v228;

        if typeof(v221.refCF) == "CFrame" then
            v228 = v221.refCF or nil;
        else
            v228 = nil;
        end;

        local arcLook = v221.arcLook;

        if not arcLook then
            if v228 then
                arcLook = v228.LookVector;
            else
                arcLook = v228;
            end;
        end;

        if v228 then
            v228 = v228.UpVector;
        end;

        local v229, v230, v231 = arcSetup(v221.arc, v221.arcRotation, arcLook, v228, v227);
        local v232 = tonumber(v221.tiltMin) or 6;
        local v233 = tonumber(v221.tiltMax) or 42;

        if v233 >= v232 then
            local v234 = v233;
            v233 = v232;
            v232 = v234;
        end;

        local v235 = v221.size or 1;
        local v236 = 5 * v235;
        local v237 = 5.5 * v235;
        local v238 = (v236 + v237) / 2;
        local math_floor_ret = math.floor((v221.amount or 8) / 1.25);
        local v239 = math_floor_ret < 1 and 1 or math_floor_ret;
        local v240 = v221.sizemult or 2.75;
        local v241 = v221.riseSpeed or 1;
        local v242 = v241 <= 0 and 1 or v241;
        local u243 = u22.DispersalTweenSeconds or 2;
        local v244 = (v236 == 5 or v237 == 7) and 1 or 2;
        local v245 = u67(CFrame.new(v226).UpVector, v227, Vector3.new(0, 1, 0));
        local v246 = CFrame.new(v226) * v245;
        local CFrame_Angles = CFrame.Angles;
        local v247 = Random_new_ret2:NextNumber(-360, 360);
        local v248 = v246 * CFrame_Angles(0, math.rad(v247), 0);
        local CFrame_Angles2 = CFrame.Angles;
        local v249 = Random_new_ret2:NextNumber(-16, 16);
        local v250 = v248 * CFrame_Angles2(0, math.rad(v249), 0);
        local v251 = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);
        local u252 = {};
        local v253 = 0;

        for i = 1, v239 do
            local v254 = i;

            for i2 = 1, v244 do
                local v255;

                if i2 > 1 then
                    v238 = v238 + 1;
                    v255 = v250;
                else
                    v255 = v248;
                end;

                local v256 = (360 / v239 + 360 / v239 * v254) / 57.29577951308232;
                local v257 = v255 * CFrame.new(v238 * math.sin(v256), 0, v238 * math.cos(v256));
                local v258 = v244 > 1 and 0.35 or 0.2;
                local v259 = v257 + v257.LookVector * Random_new_ret2:NextNumber(-v258, v258);
                local v260 = not v229;

                if not v260 then
                    local v261 = v259.Position - v226;
                    local v262 = v261 - v231 * v261:Dot(v231);
                    v260 = v262.Magnitude < 0.001 and true or v262.Unit:Dot(v229) >= v230 - 1e-6;
                end;

                local v263 = Random_new_ret2:NextNumber(2, 5) * (i2 > 1 and 1.8 or (v244 > 1 and 1.35 or 1));
                local v264 = Random_new_ret2:NextNumber(1.9, 2.4);
                local v265 = Vector3.new(v263, v264, rr(2, 6)) * v240;
                local v266 = v259 * CFrame.fromEulerAnglesXYZ(0, v256, 0);
                local CFrame_Angles3 = CFrame.Angles;
                local v267 = -Random_new_ret2:NextNumber(v233, v232);
                local v268 = v266 * CFrame_Angles3(math.rad(v267), 0, 0) * CFrame.new(0, -(v265.Y / 3 + v265.Z / 3) / 3, 0);
                local v269 = v268 * CFrame.new(0, -3, -1.5);
                local CFrame_Angles4 = CFrame.Angles;
                local v270 = Random_new_ret2:NextNumber(-11, 11);
                local math_rad_ret = math.rad(v270);
                local v271 = Random_new_ret2:NextNumber(-11, 11);
                local math_rad_ret2 = math.rad(v271);
                local v272 = Random_new_ret2:NextNumber(-11, 11);
                local v273 = v269 * CFrame_Angles4(math_rad_ret, math_rad_ret2, (math.rad(v272)));
                local v274 = Random_new_ret2:NextNumber(0.2, 0.3) / v242;
                local v275 = v221.debrisLifetime or Random_new_ret2:NextNumber(u22.DebrisLifetimeMin or 2.5, u22.DebrisLifetimeMax or 3.5);
                local v276;

                if v221.glowStart == true then
                    local v277 = v221.glowTweenMin or 1.2;
                    v276 = Random_new_ret2:NextNumber(v277, (math.max(v221.glowTweenMax or 1.5, v277)));
                else
                    v276 = nil;
                end;

                local v278;

                if v260 then
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = v221.castShadow == true;
                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.BottomSurface = Enum.SurfaceType.Smooth;
                    Part.Material = v225.Material;
                    Part.Color = v225.Color;
                    Part.Size = v265;
                    Part.Archivable = false;
                    local v279 = {
                        part = Part,
                        og = v268,
                        startCF = v273,
                        baseSize = v265,
                        riseDur = v274,
                        lifeEnd = v275,
                        baseMat = Part.Material,
                        baseColor = Part.Color
                    };
                    v279.endT = v279.lifeEnd + u243;

                    if v276 then
                        v279.glowDur = v276;
                        v279.glowColor = v221.glowColor or Color3.new(1, 0, 0);
                        v279.overlay = v221.glowOverlay == true;

                        if v221.ash == true then
                            v279.baseMat = Enum.Material.Slate;
                            v279.baseColor = Color3.new(0, 0, 0);
                        end;
                    end;

                    if v253 < v279.endT then
                        v253 = v279.endT;
                    end;

                    Part.CFrame = v273;
                    Part.Parent = v251;

                    if v279.overlay and v279.glowDur then
                        v279.ovl = makeGlowOverlay(Part, v279.glowColor, true);

                        if v279.ovl then
                            v279.ovl.Transparency = 1;
                        end;
                    end;

                    table.insert(u252, v279);
                    v278 = i2;
                else
                    v278 = i2;
                end;
            end;
        end;

        local v280 = v253 <= 0 and 0.05 or v253;
        local v281 = {
            Frontier = v280,
            Length = v280
        };

        local function quadOut(p282) -- Line: 1007
            return 1 - (1 - p282) * (1 - p282);
        end;

        local function quadIn(p283) -- Line: 1008
            return p283 * p283;
        end;

        function v281.Advance() -- Line: 1010
        end;

        local u284 = {};
        local u285 = {};

        function v281.Seek(p286, p287) -- Line: 1013
            -- upvalues: u252 (ref), u243 (copy), u284 (copy), u285 (copy)
            local v288 = 0;

            for _, v in ipairs(u252) do
                local part = v.part;

                if part and part.Parent then
                    if v.endT <= p287 or p287 < 0 then
                        part.Transparency = 1;

                        if v.ovl then
                            v.ovl.Transparency = 1;
                        end;
                    else
                        part.Transparency = 0;
                        local v289, v290;

                        if p287 <= v.riseDur then
                            local startCF = v.startCF;
                            local og = v.og;
                            local v291 = p287 / math.max(v.riseDur, 0.001);
                            local math_clamp_ret = math.clamp(v291, 0, 1);
                            v289 = startCF:Lerp(og, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            v290 = v.baseSize;
                        elseif p287 <= v.lifeEnd then
                            v289 = v.og;
                            v290 = v.baseSize;
                        else
                            local v292 = (p287 - v.lifeEnd) / math.max(u243, 0.001);
                            local math_clamp_ret = math.clamp(v292, 0, 1);
                            local v293 = math_clamp_ret * math_clamp_ret;
                            v289 = v.og:Lerp(v.og * CFrame.new(0, -7, 0), v293);
                            v290 = v.baseSize:Lerp(v.baseSize / 1.5, v293);
                        end;

                        v288 = v288 + 1;
                        u284[v288] = part;
                        u285[v288] = v289;
                        part.Size = v290;

                        if v.ovl then
                            local v294;

                            if p287 >= 0 and p287 < v.glowDur then
                                local v295 = 3.141592653589793 * math.clamp(p287 / v.glowDur, 0, 1);
                                local v296 = 0.5 - math.cos(v295) * 0.5;
                                v294 = math.max(v296, part.Transparency) or 1;
                            else
                                v294 = 1;
                            end;

                            v.ovl.Transparency = v294;

                            if v294 < 1 then
                                v.ovl.Size = part.Size + Vector3.new(0.01, 0.01, 0.01);
                                v288 = v288 + 1;
                                u284[v288] = v.ovl;
                                u285[v288] = v289;
                            end;
                        end;

                        if v.glowDur then
                            if v.glowDur <= p287 or v.ovl then
                                part.Material = v.baseMat;
                                part.Color = v.baseColor;
                            else
                                part.Material = p287 < v.glowDur * 0.4 and Enum.Material.Neon or v.baseMat;
                                local glowColor = v.glowColor;
                                local baseColor = v.baseColor;
                                local math_clamp_ret = math.clamp(p287 / v.glowDur, 0, 1);
                                part.Color = glowColor:Lerp(baseColor, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            end;
                        end;
                    end;
                end;
            end;

            for i = #u284, v288 + 1, -1 do
                u284[i] = nil;
                u285[i] = nil;
                local _ = i;
            end;

            if v288 > 0 then
                workspace:BulkMoveTo(u284, u285, Enum.BulkMoveMode.FireCFrameChanged);
            end;
        end;

        function v281.Destroy(p297) -- Line: 1068
            -- upvalues: u252 (ref)
            for _, v in ipairs(u252) do
                if v.part then
                    v.part:Destroy();
                end;
            end;

            u252 = {};
        end;

        return v281;
    end
};