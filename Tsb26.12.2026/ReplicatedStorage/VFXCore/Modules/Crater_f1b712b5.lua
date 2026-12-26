-- ModuleScript: Crater_f1b712b5
-- Path: ReplicatedStorage/VFXCore/Modules/Crater_f1b712b5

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

local Debris = game:GetService("Debris");
local Random_new_ret = Random.new();
local u18 = {
    DebrisLifetimeMin = 2.5,
    DebrisLifetimeMax = 3.5,
    DispersalTweenSeconds = 2,
    PostDispersalWait = 2,
    SweepMaxAgeSeconds = 60,
    SweepIntervalSeconds = 300,
    PartCacheLimit = 100,
    SmokeAttachmentLifetime = 9
};
local u19 = {};

local function u25(p20, p21, p22, p23) -- Line: 108
    -- upvalues: Random_new_ret (copy)
    local v24 = p23 or Random_new_ret;

    if not p21 and p20 then
        p21 = p20;
        p20 = 1;
    end;

    if not (p21 or p20) then
        p20 = 0;
        p21 = 1;
    end;

    if p22 then
        return v24:NextInteger(p20, p21);
    end;

    return v24:NextNumber(p20, p21);
end;

local function sfx(p26) -- Line: 135
    local shared_sfx = shared.sfx;

    return type(shared_sfx) ~= "function" and {
        Play = function() -- Line: 138, Name: Play
        end
    } or shared_sfx(p26);
end;

local function sandDebris(p27) -- Line: 141
    -- upvalues: TweenService (copy), Random_new_ret (copy), u25 (copy)
    local v28 = 0.7;
    local v29 = 1;
    local v30;

    if v29 or not v28 then
        v30 = v28;
        v28 = v29;
    else
        v30 = 1;
    end;

    if not (v28 or v30) then
        v30 = 0;
        v28 = 1;
    end;

    TweenService:Create(p27, TweenInfo.new(Random_new_ret:NextNumber(v30, v28), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new()
    }):Play();
    p27.Anchored = false;
    p27.CanCollide = false;
    p27.CanTouch = false;
    local v31 = p27:FindFirstChildOfClass("BodyVelocity");

    if v31 then
        game:GetService("Debris"):AddItem(v31, 0);
    end;

    local BodyVelocity = Instance.new("BodyVelocity");
    BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
    local v32 = -10;
    local v33 = 10;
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

    local v35 = Random_new_ret:NextNumber(v34, v32);
    local v36 = 10;
    local v37 = 17.5;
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

    local v39 = Random_new_ret:NextNumber(v38, v36) * 2;
    BodyVelocity.Velocity = Vector3.new(v35, v39, u25(-10, 10)) * 1.5;
    BodyVelocity.Parent = p27;
    game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
end;

local function u43(p40) -- Line: 158
    if not p40 then
        return;
    end;

    if p40.ClassName ~= "Model" then
        local v41 = p40.Touched:Connect(function() -- Line: 161
        end);
        local TouchingParts = p40:GetTouchingParts();
        v41:Disconnect();
        local v42 = {};

        for _, v in pairs(TouchingParts) do
            if v.Name ~= "InvisibleBorder" and v.Name ~= "InfBall" then
                table.insert(v42, v);
            end;
        end;

        return v42;
    end;
end;

local function u47(p44, p45) -- Line: 175
    if type(p45) == "table" and #p45 > 0 then
        for _, v in ipairs(p45) do
            if typeof(v) == "Instance" and (p44 == v or p44:IsDescendantOf(v)) then
                return true;
            end;
        end;

        return false;
    end;

    local v46 = p44:FindFirstAncestorOfClass("Model");

    while v46 do
        if v46:FindFirstChildOfClass("Humanoid") then
            return false;
        end;

        v46 = v46:FindFirstAncestorOfClass("Model");
    end;

    return true;
end;

local os_clock_ret = os.clock();

local function u51() -- Line: 195
    -- upvalues: os_clock_ret (ref), u18 (copy), u19 (copy)
    if os.clock() - os_clock_ret > u18.SweepIntervalSeconds then
        os_clock_ret = os.clock();
        local Thrown = workspace:FindFirstChild("Thrown");

        if Thrown then
            local SweepMaxAgeSeconds = u18.SweepMaxAgeSeconds;

            for _, child in ipairs(Thrown:GetChildren()) do
                if child:IsA("Part") and (child:GetAttribute("Spawn") and not (table.find(u19, child) or (child:GetAttribute("DeletionImmunity") or SweepMaxAgeSeconds >= os.clock() - child:GetAttribute("Spawn")))) then
                    child:Destroy();
                end;
            end;
        end;

        return;
    end;

    if #u19 > u18.PartCacheLimit then
        for i = #u19, u18.PartCacheLimit + 1, -1 do
            local v48 = u19[i];
            u19[i] = nil;
            local v49;

            if v48 then
                v48:Destroy();
                v49 = i;
            else
                v49 = i;
            end;
        end;
    end;

    local v50 = rawget(u19, 1);

    if v50 and not v50.Parent then
        table.remove(u19, 1);

        return;
    end;

    if v50 and v50.Parent then
        table.remove(u19, 1);

        if v50.Name == "starterdeb" then
            v50.Name = "aa";
        end;

        v50.CollisionGroup = "Default";
        v50:SetAttribute("Spawn", os.clock());

        return v50;
    end;
end;

local function _(p52) -- Line: 242
    p52:Destroy();
end;

local function u56(p53) -- Line: 247
    local orig = p53.orig;
    local dir = p53.dir;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = p53.Whitelist or (p53.Ignore or { workspace:FindFirstChild("World") });

    if p53.Whitelist then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    if p53.Blockcast then
        local v54 = workspace:Blockcast(orig, p53.Blockcast, dir, RaycastParams_new_ret);

        if v54 then
            return v54.Instance, v54.Position, v54.Material, v54.Normal;
        end;

        return;
    end;

    local v55 = workspace:Raycast(orig, dir, RaycastParams_new_ret);

    if v55 then
        return v55.Instance, v55.Position, v55.Material, v55.Normal;
    end;
end;

local function _(p57) -- Line: 278
    p57.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p57.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    p57.Velocity = Vector3.new(0, 0, 0);
end;

local function u63(p58, p59, p60) -- Line: 284
    local v61 = p58:Dot(p59);
    local v62 = p58:Cross(p59);

    if v61 < -0.99999 then
        return CFrame.fromAxisAngle(p60, 3.141592653589793);
    end;

    return CFrame.new(0, 0, 0, v62.x, v62.y, v62.z, 1 + v61);
end;

local function arcSetup(p64, p65, p66, p67, p68) -- Line: 290
    local v69 = tonumber(p64);

    if not v69 or v69 >= 360 then
        return nil;
    end;

    local u70 = typeof(p68) == "Vector3" and p68.Magnitude > 0.001 and (p68.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);

    local function flat(p71) -- Line: 294
        -- upvalues: u70 (copy)
        if typeof(p71) ~= "Vector3" then
            return nil;
        end;

        local v72 = p71 - u70 * p71:Dot(u70);

        return v72.Magnitude > 0.001 and v72.Unit or nil;
    end;

    local v73;

    if typeof(p66) == "Vector3" then
        local v74 = p66 - u70 * p66:Dot(u70);
        v73 = v74.Magnitude > 0.001 and v74.Unit or nil;
    else
        v73 = nil;
    end;

    if not v73 then
        if typeof(p67) == "Vector3" then
            local v75 = p67 - u70 * p67:Dot(u70);
            v73 = v75.Magnitude > 0.001 and v75.Unit or nil;
        else
            v73 = nil;
        end;

        if not v73 then
            local v76 = Vector3.new(0, 0, -1);

            if typeof(v76) == "Vector3" then
                local v77 = v76 - u70 * v76:Dot(u70);
                v73 = v77.Magnitude > 0.001 and v77.Unit or nil;
            else
                v73 = nil;
            end;

            if not v73 then
                local v78 = Vector3.new(1, 0, 0);

                if typeof(v78) == "Vector3" then
                    local v79 = v78 - u70 * v78:Dot(u70);
                    v73 = v79.Magnitude > 0.001 and v79.Unit or nil;
                else
                    v73 = nil;
                end;
            end;
        end;
    end;

    local v80 = tonumber(p65) or 0;

    if v80 ~= 0 then
        v73 = CFrame.fromAxisAngle(u70, (math.rad(v80))):VectorToWorldSpace(v73);
    end;

    local v81 = math.max(v69, 0) / 2;
    local math_rad_ret = math.rad(v81);

    return v73, math.cos(math_rad_ret), u70;
end;

local function inArc(p82, p83, p84, p85, p86) -- Line: 305
    local v87 = p86 - p85;
    local v88 = v87 - p84 * v87:Dot(p84);

    return v88.Magnitude < 0.001 and true or v88.Unit:Dot(p82) >= p83 - 1e-6;
end;

local function castScaleOf(p89) -- Line: 312
    local v90 = tonumber(p89);

    return not (v90 and (v90 > 0 and v90 < (1 / 0))) and 1 or v90;
end;

local function u196(p91) -- Line: 318
    -- upvalues: u25 (copy), u63 (copy), Random_new_ret (copy), arcSetup (copy), u51 (copy), u43 (copy), u47 (copy), playGlowOverlay (copy), TweenService (copy), sandDebris (copy), sfx (copy), Debris (copy), u18 (copy)
    if not p91.add then
        p91.add = {};
    end;

    local v92 = p91.sizemult or 1;
    local add = p91.add;
    local v93 = tonumber(p91.castScale);
    local u94 = not (v93 and (v93 > 0 and v93 < (1 / 0))) and 1 or v93;
    local Random_new_ret2 = Random.new(p91.Seed or os.clock());
    local u95 = u25;

    local function v98(p96, p97) -- Line: 326
        -- upvalues: u95 (copy), Random_new_ret2 (copy)
        return u95(p96, p97, nil, Random_new_ret2);
    end;

    if p91.amount then
        p91.amount = math.floor(p91.amount);
    end;

    local _ = add.less;
    local v99 = {};
    local u100, u101;

    if p91.new then
        u100 = p91.new[1];
        u101 = p91.new[2];
    else
        u100 = 5;
        u101 = 7;
    end;

    local CFrame_new_ret = CFrame.new(p91.cframe.p);
    local v102 = (u100 + u101) / 2;
    local v103 = p91.amount or 16;
    local v104 = CFrame_new_ret * u63(CFrame_new_ret.UpVector, p91.normal, Vector3.new(0, 1, 0));
    local CFrame_Angles = CFrame.Angles;
    local v105 = -360;
    local v106 = 360;

    if not v106 and v105 then
        v106 = v105;
        v105 = 1;
    end;

    if not (v106 or v105) then
        v105 = 0;
        v106 = 1;
    end;

    local v107 = (Random_new_ret2 or Random_new_ret):NextNumber(v105, v106);
    local v108 = v104 * CFrame_Angles(0, math.rad(v107), 0);
    local CFrame_Angles2 = CFrame.Angles;
    local v109 = -16;
    local v110 = 16;

    if not v110 and v109 then
        v110 = v109;
        v109 = 1;
    end;

    if not (v110 or v109) then
        v109 = 0;
        v110 = 1;
    end;

    local v111 = (Random_new_ret2 or Random_new_ret):NextNumber(v109, v110);
    local _ = v108 * CFrame_Angles2(0, math.rad(v111), 0);
    local v112, v113, v114 = arcSetup(p91.arc, p91.arcRotation, p91.arcLook, p91.arcFallback, p91.normal);
    p91.arcDir = v112;
    p91.arcCos = v113;
    p91.arcUp = v114;
    local v115 = tonumber(p91.tiltMin) or 6;
    local v116 = tonumber(p91.tiltMax) or 42;

    if v116 >= v115 then
        local v117 = v116;
        v116 = v115;
        v115 = v117;
    end;

    local v118 = true;

    if u100 ~= 5 and u101 ~= 7 then
        p91.Double = 2;
    end;

    if u94 ~= 1 then
        u100 = u100 * u94;
        u101 = u101 * u94;
        v102 = v102 * u94;
    end;

    for i = 1, v103 do
        local v119 = i;

        for i2 = 1, p91.Double or 1 do
            local u120, v121, v122;
            local v123 = 0;

            while true do
                if v123 == 0 then
                    v123 = -1;

                    if i2 > 1 then
                        if u94 == 1 then
                            v102 = v102 + 1;
                        else
                            v102 = v102 + u94;
                        end;
                    else
                        u120 = v108;
                    end;

                    local math_sin_ret = math.sin((360 / v103 + 360 / v103 * v119) / 57.29577951308232);
                    local math_cos_ret = math.cos((360 / v103 + 360 / v103 * v119) / 57.29577951308232);
                    local v124 = u120 * CFrame.new(v102 * math_sin_ret, 0, v102 * math_cos_ret);
                    local v125 = p91.Double and 0.35 or 0.2;

                    if u94 ~= 1 then
                        v125 = v125 * u94;
                    end;

                    local v126 = -v125;

                    if not v125 and v126 then
                        v125 = v126;
                        v126 = 1;
                    end;

                    if not (v125 or v126) then
                        v126 = 0;
                        v125 = 1;
                    end;

                    v121 = v124 + v124.lookVector * (Random_new_ret2 or Random_new_ret):NextNumber(v126, v125);

                    if p91.arcDir then
                        v123 = 2;
                        continue;
                    end;

                    v123 = 1;
                    continue;
                elseif v123 == 1 then
                    v123 = -1;
                    local u127 = u51() or Instance.new("Part");
                    u127.CastShadow = p91.castShadow == true;
                    u127.Anchored = true;
                    u127.CanCollide = false;
                    u127.CanTouch = true;
                    u127.Material = p91.ground.Material;
                    u127.Color = p91.ground.Color;
                    u127.CFrame = v121 * CFrame.fromEulerAnglesXYZ(0, (360 / v103 + 360 / v103 * v119) / 57.29577951308232, 0);
                    local CFrame2 = u127.CFrame;
                    local CFrame_Angles3 = CFrame.Angles;
                    local v128, v129;

                    if v115 or not v116 then
                        v128 = v115;
                    else
                        v129 = 1;
                    end;

                    if not (v128 or v129) then
                        v128 = 1;
                        v129 = 0;
                    end;

                    local v130 = -(Random_new_ret2 or Random_new_ret):NextNumber(v129, v128);
                    u127.CFrame = CFrame2 * CFrame_Angles3(math.rad(v130), 0, 0);
                    local v131 = 2;
                    local v132 = 5;

                    if not v132 and v131 then
                        v132 = v131;
                        v131 = 1;
                    end;

                    if not (v132 or v131) then
                        v131 = 0;
                        v132 = 1;
                    end;

                    local v133 = (Random_new_ret2 or Random_new_ret):NextNumber(v131, v132) * (i2 > 1 and 1.8 or (p91.Double and 1.35 or 1));
                    local v134 = 1.9;
                    local v135 = 2.4;

                    if not v135 and v134 then
                        v135 = v134;
                        v134 = 1;
                    end;

                    if not (v135 or v134) then
                        v134 = 0;
                        v135 = 1;
                    end;

                    local v136 = (Random_new_ret2 or Random_new_ret):NextNumber(v134, v135);
                    u127.Size = Vector3.new(v133, v136, v98(2, 6)) * v92;
                    u127.CFrame = u127.CFrame * CFrame.new(0, -(u127.Size.Y / 3 + u127.Size.Z / 3) / 3, 0);
                    u127.Transparency = 1;
                    u127.Parent = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);
                    local CFrame3 = u127.CFrame;
                    local v137 = u43(u127);
                    v122 = i2;
                    local v138 = {};
                    local v139 = nil;
                    local v140 = nil;

                    for _, v in pairs(v137) do
                        if v.Name ~= "invis" and (v.Parent ~= (workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace)) and u47(v, p91.Whitelist)) then
                            if v.Material ~= p91.ground.Material then
                                v139 = v;
                            end;

                            table.insert(v138, v);
                        end;

                        if v == p91.ground then
                            v140 = p91.ground;
                        end;

                        local _ = v.Name == "Stadium";
                    end;

                    local CFrame_new_ret2 = CFrame.new(0, -3, -1.5);

                    if u94 ~= 1 then
                        CFrame_new_ret2 = CFrame.new(0, -3 * u94, -1.5 * u94);
                    end;

                    local CFrame4 = u127.CFrame;
                    local CFrame_Angles4 = CFrame.Angles;
                    local v141 = -11;
                    local v142 = 11;

                    if not v142 and v141 then
                        v142 = v141;
                        v141 = 1;
                    end;

                    if not (v142 or v141) then
                        v141 = 0;
                        v142 = 1;
                    end;

                    local v143 = (Random_new_ret2 or Random_new_ret):NextNumber(v141, v142);
                    local math_rad_ret = math.rad(v143);
                    local v144 = -11;
                    local v145 = 11;

                    if not v145 and v144 then
                        v145 = v144;
                        v144 = 1;
                    end;

                    if not (v145 or v144) then
                        v144 = 0;
                        v145 = 1;
                    end;

                    local v146 = (Random_new_ret2 or Random_new_ret):NextNumber(v144, v145);
                    local math_rad_ret2 = math.rad(v146);
                    local v147 = -11;
                    local v148 = 11;

                    if not v148 and v147 then
                        v148 = v147;
                        v147 = 1;
                    end;

                    if not (v148 or v147) then
                        v147 = 0;
                        v148 = 1;
                    end;

                    local v149 = (Random_new_ret2 or Random_new_ret):NextNumber(v147, v148);
                    u127.CFrame = CFrame4 * (CFrame_new_ret2 * CFrame_Angles4(math_rad_ret, math_rad_ret2, (math.rad(v149))));
                    u127.Transparency = 0;
                    table.insert(v99, u127);
                    local v150 = #v138 == 0 and true or (p91.ground:GetAttribute("Breakable") or not p91.ground.Anchored);
                    local v151 = p91.angle and getangle(p91.anglecfr, CFrame3.Position) <= p91.angle;

                    if v150 or v151 then
                        if not haswater then
                            u127.Transparency = 1;
                        end;
                    else
                        if p91.ground.Material == Enum.Material.Grass and v140 then
                            local Preload = workspace:FindFirstChild("Preload");
                            local v152 = Preload and Preload:FindFirstChild("Dirt");
                            v139 = v152 or v139;
                        end;

                        if v139 then
                            u127.Color = v139.Color;
                            u127.Material = v139.Material;
                        end;
                    end;

                    if p91.glowStart and p91.glowOverlay == true then
                        if p91.ash == true then
                            u127.Material = Enum.Material.Slate;
                            u127.Color = Color3.new(0, 0, 0);
                        end;

                        local v153 = p91.glowTweenMin or 1.2;
                        task.defer(playGlowOverlay, u127, p91.glowColor or Color3.new(1, 0, 0), v98(v153, (math.max(p91.glowTweenMax or 1.5, v153))));
                    elseif p91.glowStart then
                        local Material = u127.Material;
                        local Color = u127.Color;

                        if p91.ash == true then
                            Material = Enum.Material.Slate;
                            Color = Color3.new(0, 0, 0);
                        end;

                        u127.Material = Enum.Material.Neon;
                        u127.Color = p91.glowColor or Color3.new(1, 0, 0);
                        local v154 = p91.glowTweenMin or 1.2;
                        local v155 = p91.glowTweenMax or 1.5;

                        if v155 < v154 then
                            v155 = v154;
                        end;

                        local v156 = v154;

                        if not v155 and v156 then
                            v155 = v156;
                            v156 = 1;
                        end;

                        if not (v155 or v156) then
                            v156 = 0;
                            v155 = 1;
                        end;

                        local v157 = (Random_new_ret2 or Random_new_ret):NextNumber(v156, v155);
                        TweenService:Create(u127, TweenInfo.new(v157), {
                            Color = Color
                        }):Play();
                        task.delay(v157 * 0.4, function() -- Line: 490
                            -- upvalues: u127 (copy), Material (ref)
                            if u127 and u127.Parent then
                                u127.Material = Material;
                            end;
                        end);
                    end;

                    u127.Transparency = p91.ground.Transparency;

                    if u127.Transparency >= 1 then
                        u127.CanCollide = false;
                        u127.CanTouch = false;
                        u127.CanQuery = false;
                    else
                        u127.CanCollide = true;
                    end;

                    if u127.Velocity.magnitude > 0 then
                        u127.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        u127.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        u127.Velocity = Vector3.new(0, 0, 0);
                    end;

                    if issand or haswater then
                        u127.CFrame = CFrame3;
                        sandDebris(u127);
                    end;

                    if v118 then
                        v118 = false;
                        local v158 = { "rbxassetid://3848076724", "rbxassetid://3848078820" };
                        local v159 = { "rbxassetid://4307208601", "rbxassetid://4307207425", "rbxassetid://4307207693", "rbxassetid://4307205188", "rbxassetid://3778609188", "rbxassetid://3778608737", "rbxassetid://3744401196", "rbxassetid://4307204962" };
                        local v160 = { "rbxassetid://4307204696", "rbxassetid://4307204452" };

                        if issand then
                            local u161 = 1;

                            if not shared.recentdebris then
                                shared.recentdebris = {};
                            end;

                            local function adaptiveWait(p162) -- Line: 543
                                return p162 >= 0.8 and 0.015 or 0.015 + (0.8 - p162) * 0.02;
                            end;

                            local u163 = (u100 + u101) / 12;
                            task.delay(u163 >= 0.8 and 0.015 or 0.015 + (0.8 - u163) * 0.02, function() -- Line: 555
                                -- upvalues: u163 (copy), u120 (ref), sfx (ref), u161 (ref), u100 (ref), u101 (ref), Random_new_ret2 (copy), Random_new_ret (ref), Debris (ref)
                                local v164 = true;

                                for i3, v in pairs(shared.recentdebris) do
                                    local v165 = v[1];
                                    local _ = v[2];

                                    if os.clock() - v[2] > 0.5 then
                                        shared.recentdebris[i3] = nil;
                                    elseif (v165.Position - v165.Position).magnitude <= 5 then
                                        v164 = false;
                                        break;
                                    end;
                                end;

                                if v164 then
                                    local v166 = u163 >= 0.8;

                                    if v166 then
                                        local shared_recentdebris = shared.recentdebris;
                                        local v167 = { u120, os.clock() };
                                        table.insert(shared_recentdebris, v167);
                                        sfx({
                                            SoundId = ({ "rbxassetid://18922680029", "rbxassetid://18922679331", "rbxassetid://18922678743", "rbxassetid://18922678349" })[math.random(1, 4)],
                                            Volume = 1.35 / u161,
                                            CFrame = u120
                                        }):Play();
                                    end;

                                    if haswater then
                                        local u168 = (u100 + u101) / 12;
                                        local v169 = v166 and { "rbxassetid://18922743710", "rbxassetid://18922743936", "rbxassetid://18922744361" } or { "rbxassetid://97900036122485", "rbxassetid://73075062841158", "rbxassetid://122164610127113", "rbxassetid://78182682399983", "rbxassetid://89999290123856", "rbxassetid://70534139031144" };
                                        local v170 = 0;

                                        if not v166 then
                                            v170 = v170 + 1;
                                        end;

                                        local v171 = {
                                            SoundId = v169[math.random(#v169)],
                                            Volume = 1.75 / u161 + math.max(u168 - 1, 0) + v170
                                        };
                                        local v172 = 0.9;
                                        local v173 = 1.1;

                                        if not v173 and v172 then
                                            v173 = v172;
                                            v172 = 1;
                                        end;

                                        if not (v173 or v172) then
                                            v172 = 0;
                                            v173 = 1;
                                        end;

                                        v171.PlaybackSpeed = (Random_new_ret2 or Random_new_ret):NextNumber(v172, v173);
                                        v171.CFrame = u120;
                                        sfx(v171):Play();
                                        local Resources = game:GetService("ReplicatedStorage"):FindFirstChild("Resources");

                                        if Resources then
                                            Resources = Resources:FindFirstChild("Splash");
                                        end;

                                        if Resources then
                                            local u174 = Resources:Clone();
                                            Debris:AddItem(u174, 5);
                                            pcall(function() -- Line: 620
                                                -- upvalues: u174 (copy), u168 (copy)
                                                u174:ScaleTo(u168 + 0.3);
                                            end);

                                            if u174:IsA("Model") and u174.PrimaryPart then
                                                u174.PrimaryPart.CFrame = u120;
                                            end;

                                            u174.Parent = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);

                                            for _, descendant in pairs(u174:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end);
                        elseif add.sounds and not p91.nosound then
                            local v175 = 1;
                            local v176 = {};
                            local v177 = #v160;
                            local v178 = nil;
                            local v179;

                            if v178 or not v177 then
                                v179 = v177;
                                v177 = v178;
                            else
                                v179 = 1;
                            end;

                            if not (v177 or v179) then
                                v179 = 0;
                                v177 = 1;
                            end;

                            v176.SoundId = v160[Random_new_ret:NextInteger(v179, v177)];
                            v176.Volume = 3.85 / v175;
                            v176.Parent = u127;
                            sfx(v176):Play();
                            local v180 = {};
                            local v181 = #v159;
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

                            v180.SoundId = v159[Random_new_ret:NextInteger(v183, v181)];
                            v180.Volume = 4.3 / v175;
                            v180.Parent = u127;
                            sfx(v180):Play();
                            local v184 = {};
                            local v185 = #v158;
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

                            v184.SoundId = v158[Random_new_ret:NextInteger(v187, v185)];
                            v184.Volume = 4.12 / v175;
                            v184.Parent = u127;
                            sfx(v184):Play();
                        end;
                    end;

                    u127:SetAttribute("OGCframe", CFrame3);

                    if not issand then
                        local v188 = p91.RiseSpeed or 1;
                        local v189 = 0.2;
                        local v190 = 0.3;

                        if not v190 and v189 then
                            v190 = v189;
                            v189 = 1;
                        end;

                        if not (v190 or v189) then
                            v189 = 0;
                            v190 = 1;
                        end;

                        TweenService:Create(u127, TweenInfo.new((Random_new_ret2 or Random_new_ret):NextNumber(v189, v190) / (v188 <= 0 and 1 or v188), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = CFrame3
                        }):Play();
                    end;

                    if issand or haswater then
                        task.delay(1, function() -- Line: 669
                            -- upvalues: u127 (copy)
                            u127:SetAttribute("OGCframe", nil);
                            u127.Anchored = true;
                            local v191 = u127;
                            v191.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            v191.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            v191.Velocity = Vector3.new(0, 0, 0);
                            u127.CFrame = CFrame.new(100000000, 100000000, 100000000);
                            u127:Destroy();
                        end);
                    else
                        local v192 = p91.DebrisLifetime or add.keep;

                        if not v192 then
                            local DebrisLifetimeMax = u18.DebrisLifetimeMax;
                            local DebrisLifetimeMin = u18.DebrisLifetimeMin;

                            if not DebrisLifetimeMax and DebrisLifetimeMin then
                                DebrisLifetimeMax = DebrisLifetimeMin;
                                DebrisLifetimeMin = 1;
                            end;

                            if not (DebrisLifetimeMax or DebrisLifetimeMin) then
                                DebrisLifetimeMin = 0;
                                DebrisLifetimeMax = 1;
                            end;

                            v192 = (Random_new_ret2 or Random_new_ret):NextNumber(DebrisLifetimeMin, DebrisLifetimeMax);
                        end;

                        local TweenInfo_new_ret = TweenInfo.new(u18.DispersalTweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

                        if p91.dispersefast then
                            v192 = p91.dispersefast;
                        end;

                        if p91.customtween then
                            TweenInfo_new_ret = p91.customtween;
                        end;

                        task.delay(v192, function() -- Line: 692
                            -- upvalues: add (copy), TweenService (ref), u127 (copy), u18 (ref), CFrame3 (copy), u94 (copy), TweenInfo_new_ret (ref)
                            if add.keep then
                                TweenService:Create(u127, TweenInfo.new(u18.DispersalTweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    CFrame = CFrame3,
                                    Size = u127.Size
                                }):Play();
                                task.wait(u18.DispersalTweenSeconds);
                            end;

                            local CFrame_new_ret3 = CFrame.new(0, -7, 0);

                            if u94 ~= 1 then
                                CFrame_new_ret3 = CFrame.new(0, -7 * u94, 0);
                            end;

                            TweenService:Create(u127, TweenInfo_new_ret, {
                                CFrame = u127.CFrame * CFrame_new_ret3,
                                Size = u127.Size / 1.5
                            }):Play();
                            task.wait(u18.PostDispersalWait);
                            u127:SetAttribute("OGCframe", nil);
                            u127.Anchored = true;
                            local v193 = u127;
                            v193.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            v193.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            v193.Velocity = Vector3.new(0, 0, 0);
                            u127.CFrame = CFrame.new(100000000, 100000000, 100000000);
                            u127:Destroy();
                        end);
                    end;

                    v123 = 3;
                    continue;
                elseif v123 == 2 then
                    v123 = -1;
                    local arcDir = p91.arcDir;
                    local arcCos = p91.arcCos;
                    local arcUp = p91.arcUp;
                    local v194 = v121.Position - p91.cframe.Position;
                    local v195 = v194 - arcUp * v194:Dot(arcUp);

                    if v195.Magnitude < 0.001 and true or v195.Unit:Dot(arcDir) >= arcCos - 1e-6 then
                        v123 = 1;
                        continue;
                    end;

                    v122 = i2;
                    v123 = 3;
                    continue;
                elseif v123 == 3 then
                    v123 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    return v99;
end;

local function GroundCrater(p197) -- Line: 726
    -- upvalues: u25 (copy), u56 (copy), u63 (copy), Debris (copy), u18 (copy), u196 (copy)
    if typeof(p197.start) == "Instance" then
        if p197.start:IsA("Attachment") then
            p197.start = p197.start.WorldPosition;
        else
            p197.start = p197.start.Position;
        end;
    end;

    local Random_new_ret2 = Random.new(p197.Seed);
    local u198 = u25;

    local function _(p199, p200) -- Line: 737
        -- upvalues: u198 (copy), Random_new_ret2 (copy)
        return u198(p199, p200, nil, Random_new_ret2);
    end;

    local v201, v202, _, v203 = u56({
        orig = p197.start,
        dir = p197["end"],
        Whitelist = p197.Whitelist,
        Ignore = p197.Ignore
    });

    if p197.Sound then
        p197.Sound.CFrame = CFrame.new(v202);
        shared.sfx(p197.Sound):Play();
    end;

    if not v201 then
        return;
    end;

    local v204 = u63(CFrame.new(v202).UpVector, v203, Vector3.new(0, 1, 0));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = v201;

    if not v201.Anchored or p197.smoked then
        Attachment.Parent = workspace.Terrain;
    end;

    Attachment.WorldCFrame = CFrame.new(v202) * v204;
    Debris:AddItem(Attachment, u18.SmokeAttachmentLifetime);
    local v205 = v201.Material == Enum.Material.Sand or v201.Material == Enum.Material.Snow;
    local v206 = tonumber(p197.arc);
    local arcLook = p197.arcLook;

    if typeof(arcLook) ~= "Vector3" and typeof(p197.refCF) == "CFrame" then
        arcLook = p197.refCF.LookVector;
    end;

    if v206 == nil and (tonumber(p197.angle) and typeof(p197.anglecfr) == "CFrame") then
        v206 = 360 - tonumber(p197.angle) * 2;
        arcLook = -p197.anglecfr.LookVector;
    end;

    if not p197.NoCrater2 then
        local v207 = {
            ground = v201,
            Whitelist = p197.Whitelist,
            cframe = CFrame.new(v202),
            amount = (p197.amount or (v205 and 7 or 10)) / 1.25,
            normal = v203,
            sand = v205 and true or nil,
            add = {
                sounds = true
            },
            sizemult = p197.sizemult,
            new = { 5 * (p197.size or 1), 5.5 * (p197.size or 1) },
            nosound = p197.nosound,
            arc = v206,
            arcRotation = p197.arcRotation,
            arcLook = arcLook
        };
        local v208;

        if typeof(p197.refCF) == "CFrame" then
            v208 = p197.refCF.UpVector or nil;
        else
            v208 = nil;
        end;

        v207.arcFallback = v208;
        v207.tiltMin = p197.tiltMin;
        v207.tiltMax = p197.tiltMax;
        v207.dontcollide = p197.dontcollide;
        v207.nodebris = p197.nodebris;
        v207.notiles = p197.notiles;
        v207.Seed = p197.Seed;
        v207.DebrisLifetime = p197.debrisLifetime or p197.DebrisLifetime;
        v207.RiseSpeed = p197.RiseSpeed;
        v207.glowStart = p197.glowStart;
        v207.glowColor = p197.glowColor;
        v207.glowTweenMin = p197.glowTweenMin;
        v207.glowTweenMax = p197.glowTweenMax;
        v207.ash = p197.ash;
        v207.glowOverlay = p197.glowOverlay;
        v207.dispersefast = p197.dispersefast;
        v207.castScale = p197.castScale;
        v207.castShadow = p197.castShadow;
        u196(v207);
    end;
end;

return {
    Config = u18,
    GroundCrater = GroundCrater,
    CastScale = true,

    Play = function(p209) -- Line: 844, Name: Play
        -- upvalues: GroundCrater (copy)
        local v210 = p209 or {};
        local v211 = v210.refPos or Vector3.new(0, 0, 0);
        local v212 = v210.rayDistance or 14;
        local v213 = type(shared.sfx) == "function";
        local v214 = {
            Whitelist = v210.Whitelist,
            Ignore = v210.Ignore,
            Parent = v210.Parent,
            start = v211 + Vector3.new(0, 5, 0),
            ["end"] = Vector3.new(0, -v212, 0),
            Seed = v210.Seed or math.random(1, 2000000000),
            amount = v210.amount or 8,
            sizemult = v210.sizemult or 2.75,
            size = v210.size or 1,
            RiseSpeed = v210.riseSpeed or (v210.RiseSpeed or 1),
            arc = v210.arc,
            arcRotation = v210.arcRotation,
            arcLook = v210.arcLook,
            refCF = v210.refCF,
            angle = v210.angle,
            anglecfr = v210.anglecfr,
            tiltMin = v210.tiltMin,
            tiltMax = v210.tiltMax
        };
        local v215;

        if v210.nosound == nil then
            v215 = not v213;
        else
            v215 = v210.nosound or not v213;
        end;

        v214.nosound = v215;
        v214.NoCrater2 = v210.NoCrater2;
        v214.DebrisLifetime = v210.debrisLifetime or v210.DebrisLifetime;
        v214.glowStart = v210.glowStart;
        v214.glowColor = v210.glowColor;
        v214.glowTweenMin = v210.glowTweenMin;
        v214.glowTweenMax = v210.glowTweenMax;
        v214.ash = v210.ash;
        v214.glowOverlay = v210.glowOverlay;
        v214.castScale = v210.castScale;
        v214.castShadow = v210.castShadow;
        GroundCrater(v214);
    end,

    CreateSim = function(p216) -- Line: 889, Name: CreateSim
        -- upvalues: u56 (copy), arcSetup (copy), u18 (copy), u63 (copy), makeGlowOverlay (copy)
        local v217 = p216 or {};
        local Random_new_ret2 = Random.new(v217.Seed or 1);

        local function rr(p218, p219) -- Line: 892
            -- upvalues: Random_new_ret2 (copy)
            return Random_new_ret2:NextNumber(p218, p219);
        end;

        local v220 = {
            Frontier = 0.05,
            Length = 0.05,

            Advance = function() -- Line: 895, Name: Advance
            end,

            Seek = function() -- Line: 896, Name: Seek
            end,

            Destroy = function() -- Line: 897, Name: Destroy
            end
        };
        local v221, v222, _, v223 = u56({
            orig = (v217.refPos or Vector3.new(0, 0, 0)) + Vector3.new(0, 5, 0),
            dir = Vector3.new(0, -(v217.rayDistance or 14), 0),
            Whitelist = v217.Whitelist,
            Ignore = v217.Ignore
        });

        if not (v221 and (v222 and v223)) then
            return v220;
        end;

        local v224;

        if typeof(v217.refCF) == "CFrame" then
            v224 = v217.refCF or nil;
        else
            v224 = nil;
        end;

        local arcLook = v217.arcLook;

        if not arcLook then
            if v224 then
                arcLook = v224.LookVector;
            else
                arcLook = v224;
            end;
        end;

        if v224 then
            v224 = v224.UpVector;
        end;

        local v225, v226, v227 = arcSetup(v217.arc, v217.arcRotation, arcLook, v224, v223);
        local v228 = tonumber(v217.tiltMin) or 6;
        local v229 = tonumber(v217.tiltMax) or 42;

        if v229 >= v228 then
            local v230 = v229;
            v229 = v228;
            v228 = v230;
        end;

        local v231 = v217.size or 1;
        local v232 = 5 * v231;
        local v233 = 5.5 * v231;
        local v234 = (v232 + v233) / 2;
        local math_floor_ret = math.floor((v217.amount or 8) / 1.25);
        local v235 = math_floor_ret < 1 and 1 or math_floor_ret;
        local v236 = v217.sizemult or 2.75;
        local v237 = v217.riseSpeed or 1;
        local v238 = v237 <= 0 and 1 or v237;
        local u239 = u18.DispersalTweenSeconds or 2;
        local v240 = (v232 == 5 or v233 == 7) and 1 or 2;
        local v241 = u63(CFrame.new(v222).UpVector, v223, Vector3.new(0, 1, 0));
        local v242 = CFrame.new(v222) * v241;
        local CFrame_Angles = CFrame.Angles;
        local v243 = Random_new_ret2:NextNumber(-360, 360);
        local v244 = v242 * CFrame_Angles(0, math.rad(v243), 0);
        local CFrame_Angles2 = CFrame.Angles;
        local v245 = Random_new_ret2:NextNumber(-16, 16);
        local v246 = v244 * CFrame_Angles2(0, math.rad(v245), 0);
        local v247 = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);
        local u248 = {};
        local v249 = 0;

        for i = 1, v235 do
            local v250 = i;

            for i2 = 1, v240 do
                local v251;

                if i2 > 1 then
                    v234 = v234 + 1;
                    v251 = v246;
                else
                    v251 = v244;
                end;

                local v252 = (360 / v235 + 360 / v235 * v250) / 57.29577951308232;
                local v253 = v251 * CFrame.new(v234 * math.sin(v252), 0, v234 * math.cos(v252));
                local v254 = v240 > 1 and 0.35 or 0.2;
                local v255 = v253 + v253.LookVector * Random_new_ret2:NextNumber(-v254, v254);
                local v256 = not v225;

                if not v256 then
                    local v257 = v255.Position - v222;
                    local v258 = v257 - v227 * v257:Dot(v227);
                    v256 = v258.Magnitude < 0.001 and true or v258.Unit:Dot(v225) >= v226 - 1e-6;
                end;

                local v259 = Random_new_ret2:NextNumber(2, 5) * (i2 > 1 and 1.8 or (v240 > 1 and 1.35 or 1));
                local v260 = Random_new_ret2:NextNumber(1.9, 2.4);
                local v261 = Vector3.new(v259, v260, rr(2, 6)) * v236;
                local v262 = v255 * CFrame.fromEulerAnglesXYZ(0, v252, 0);
                local CFrame_Angles3 = CFrame.Angles;
                local v263 = -Random_new_ret2:NextNumber(v229, v228);
                local v264 = v262 * CFrame_Angles3(math.rad(v263), 0, 0) * CFrame.new(0, -(v261.Y / 3 + v261.Z / 3) / 3, 0);
                local v265 = v264 * CFrame.new(0, -3, -1.5);
                local CFrame_Angles4 = CFrame.Angles;
                local v266 = Random_new_ret2:NextNumber(-11, 11);
                local math_rad_ret = math.rad(v266);
                local v267 = Random_new_ret2:NextNumber(-11, 11);
                local math_rad_ret2 = math.rad(v267);
                local v268 = Random_new_ret2:NextNumber(-11, 11);
                local v269 = v265 * CFrame_Angles4(math_rad_ret, math_rad_ret2, (math.rad(v268)));
                local v270 = Random_new_ret2:NextNumber(0.2, 0.3) / v238;
                local v271 = v217.debrisLifetime or Random_new_ret2:NextNumber(u18.DebrisLifetimeMin or 2.5, u18.DebrisLifetimeMax or 3.5);
                local v272;

                if v217.glowStart == true then
                    local v273 = v217.glowTweenMin or 1.2;
                    v272 = Random_new_ret2:NextNumber(v273, (math.max(v217.glowTweenMax or 1.5, v273)));
                else
                    v272 = nil;
                end;

                local v274;

                if v256 then
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = v217.castShadow == true;
                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.BottomSurface = Enum.SurfaceType.Smooth;
                    Part.Material = v221.Material;
                    Part.Color = v221.Color;
                    Part.Size = v261;
                    Part.Archivable = false;
                    local v275 = {
                        part = Part,
                        og = v264,
                        startCF = v269,
                        baseSize = v261,
                        riseDur = v270,
                        lifeEnd = v271,
                        baseMat = Part.Material,
                        baseColor = Part.Color
                    };
                    v275.endT = v275.lifeEnd + u239;

                    if v272 then
                        v275.glowDur = v272;
                        v275.glowColor = v217.glowColor or Color3.new(1, 0, 0);
                        v275.overlay = v217.glowOverlay == true;

                        if v217.ash == true then
                            v275.baseMat = Enum.Material.Slate;
                            v275.baseColor = Color3.new(0, 0, 0);
                        end;
                    end;

                    if v249 < v275.endT then
                        v249 = v275.endT;
                    end;

                    Part.CFrame = v269;
                    Part.Parent = v247;

                    if v275.overlay and v275.glowDur then
                        v275.ovl = makeGlowOverlay(Part, v275.glowColor, true);

                        if v275.ovl then
                            v275.ovl.Transparency = 1;
                        end;
                    end;

                    table.insert(u248, v275);
                    v274 = i2;
                else
                    v274 = i2;
                end;
            end;
        end;

        local v276 = v249 <= 0 and 0.05 or v249;
        local v277 = {
            Frontier = v276,
            Length = v276
        };

        local function quadOut(p278) -- Line: 1007
            return 1 - (1 - p278) * (1 - p278);
        end;

        local function quadIn(p279) -- Line: 1008
            return p279 * p279;
        end;

        function v277.Advance() -- Line: 1010
        end;

        local u280 = {};
        local u281 = {};

        function v277.Seek(p282, p283) -- Line: 1013
            -- upvalues: u248 (ref), u239 (copy), u280 (copy), u281 (copy)
            local v284 = 0;

            for _, v in ipairs(u248) do
                local part = v.part;

                if part and part.Parent then
                    if v.endT <= p283 or p283 < 0 then
                        part.Transparency = 1;

                        if v.ovl then
                            v.ovl.Transparency = 1;
                        end;
                    else
                        part.Transparency = 0;
                        local v285, v286;

                        if p283 <= v.riseDur then
                            local startCF = v.startCF;
                            local og = v.og;
                            local v287 = p283 / math.max(v.riseDur, 0.001);
                            local math_clamp_ret = math.clamp(v287, 0, 1);
                            v285 = startCF:Lerp(og, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            v286 = v.baseSize;
                        elseif p283 <= v.lifeEnd then
                            v285 = v.og;
                            v286 = v.baseSize;
                        else
                            local v288 = (p283 - v.lifeEnd) / math.max(u239, 0.001);
                            local math_clamp_ret = math.clamp(v288, 0, 1);
                            local v289 = math_clamp_ret * math_clamp_ret;
                            v285 = v.og:Lerp(v.og * CFrame.new(0, -7, 0), v289);
                            v286 = v.baseSize:Lerp(v.baseSize / 1.5, v289);
                        end;

                        v284 = v284 + 1;
                        u280[v284] = part;
                        u281[v284] = v285;
                        part.Size = v286;

                        if v.ovl then
                            local v290;

                            if p283 >= 0 and p283 < v.glowDur then
                                local v291 = 3.141592653589793 * math.clamp(p283 / v.glowDur, 0, 1);
                                local v292 = 0.5 - math.cos(v291) * 0.5;
                                v290 = math.max(v292, part.Transparency) or 1;
                            else
                                v290 = 1;
                            end;

                            v.ovl.Transparency = v290;

                            if v290 < 1 then
                                v.ovl.Size = part.Size + Vector3.new(0.01, 0.01, 0.01);
                                v284 = v284 + 1;
                                u280[v284] = v.ovl;
                                u281[v284] = v285;
                            end;
                        end;

                        if v.glowDur then
                            if v.glowDur <= p283 or v.ovl then
                                part.Material = v.baseMat;
                                part.Color = v.baseColor;
                            else
                                part.Material = p283 < v.glowDur * 0.4 and Enum.Material.Neon or v.baseMat;
                                local glowColor = v.glowColor;
                                local baseColor = v.baseColor;
                                local math_clamp_ret = math.clamp(p283 / v.glowDur, 0, 1);
                                part.Color = glowColor:Lerp(baseColor, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            end;
                        end;
                    end;
                end;
            end;

            for i = #u280, v284 + 1, -1 do
                u280[i] = nil;
                u281[i] = nil;
                local _ = i;
            end;

            if v284 > 0 then
                workspace:BulkMoveTo(u280, u281, Enum.BulkMoveMode.FireCFrameChanged);
            end;
        end;

        function v277.Destroy(p293) -- Line: 1068
            -- upvalues: u248 (ref)
            for _, v in ipairs(u248) do
                if v.part then
                    v.part:Destroy();
                end;
            end;

            u248 = {};
        end;

        return v277;
    end
};