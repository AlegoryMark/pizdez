-- ModuleScript: FlyingRocks_042ca876
-- Path: ReplicatedStorage/Resources/Zombie/StayPutVFX/Modules/FlyingRocks_042ca876

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

local function makeGlowOverlay(u1, p2, p3, p4) -- Line: 9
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
        pcall(function() -- Line: 25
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

    local u9 = u1:GetPropertyChangedSignal("Size"):Connect(function() -- Line: 47
        -- upvalues: u5 (copy), u1 (copy)
        if u5.Parent then
            u5.Size = u1.Size + Vector3.new(0.01, 0.01, 0.01);
        end;
    end);
    u5.Destroying:Connect(function() -- Line: 50
        -- upvalues: u9 (copy)
        u9:Disconnect();
    end);

    return u5;
end;

local function glowOverlayFade(p10) -- Line: 54
    local v11 = 3.141592653589793 * math.clamp(p10, 0, 1);

    return 0.5 - math.cos(v11) * 0.5;
end;

local function playGlowOverlay(p12, p13, p14) -- Line: 58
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
    v17.Completed:Connect(function() -- Line: 63
        -- upvalues: u15 (copy)
        if u15.Parent then
            u15:Destroy();
        end;
    end);
    v17:Play();

    return u15;
end;

local RunService = game:GetService("RunService");
game:GetService("Debris");
local v18 = {};

local function buildRaycastParams(p19, p20) -- Line: 78
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if not p19 or #p19 <= 0 then
        if type(p20) == "table" and #p20 > 0 then
            local v21 = {};

            for _, v in ipairs(p20) do
                if typeof(v) == "Instance" and v ~= workspace then
                    v21[#v21 + 1] = v;
                end;
            end;

            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v21;
        end;

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = p19;

    return RaycastParams_new_ret;
end;

local function setCollisionGroupSafe(u22, p23) -- Line: 97
    local u24 = p23 or "Default";

    if not pcall(function() -- Line: 99
        -- upvalues: u22 (copy), u24 (copy)
        u22.CollisionGroup = u24;
    end) then
        u22.CollisionGroup = "Default";
    end;
end;

local function createRockPart(p25, p26, p27, p28, p29) -- Line: 103
    local Part = Instance.new("Part");
    Part.Size = p25;
    Part.Material = p26 or Enum.Material.Slate;
    Part.Color = p27 or Color3.fromRGB(100, 100, 100);
    Part.Anchored = false;
    Part.CanCollide = true;
    Part.CanQuery = false;
    Part.CanTouch = true;
    Part.CastShadow = p29 == true;
    Part.Massless = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    local u30 = p28 or "Default";

    if not pcall(function() -- Line: 99
        -- upvalues: Part (copy), u30 (copy)
        Part.CollisionGroup = u30;
    end) then
        Part.CollisionGroup = "Default";
    end;

    return Part;
end;

local function parseOrigin(p31) -- Line: 120
    if typeof(p31) == "CFrame" then
        return p31;
    end;

    if typeof(p31) == "Vector3" then
        return CFrame.new(p31);
    end;

    if typeof(p31) == "Instance" and p31:IsA("BasePart") then
        return p31.CFrame;
    end;

    return CFrame.new(0, 0, 0);
end;

local function parseDirection(p32, p33) -- Line: 127
    if typeof(p32) == "Vector3" then
        return p32.Magnitude == 0 and Vector3.new(0, 1, 0) or p32.Unit;
    end;

    if typeof(p32) == "CFrame" then
        return p32.LookVector;
    end;

    if typeof(p32) == "string" then
        local v34 = p32:lower();

        if v34 == "front" then
            return p33.LookVector;
        end;

        if v34 == "back" then
            return -p33.LookVector;
        end;

        if v34 == "left" then
            return -p33.RightVector;
        end;

        if v34 == "right" then
            return p33.RightVector;
        end;

        if v34 == "up" then
            return p33.UpVector;
        end;

        if v34 == "down" then
            return -p33.UpVector;
        end;

        if v34 == "all" then
            local v35 = math.random() - 0.5;
            local v36 = math.random() - 0.5;
            local v37 = math.random() - 0.5;
            local Vector3_new_ret = Vector3.new(v35, v36, v37);

            return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
        end;
    end;

    return p33 and p33.LookVector or Vector3.new(0, 1, 0);
end;

local function reflect(p38, p39, p40) -- Line: 149
    local v41 = p38:Dot(p39);

    return p38 - (1 + p40) * v41 * p39;
end;

local function gravityAt(p42, p43) -- Line: 154
    local GravityPath = p42.GravityPath;

    if type(GravityPath) ~= "table" or #GravityPath == 0 then
        return p42.Gravity or workspace.Gravity;
    end;

    local v44 = #GravityPath;

    if p43 <= GravityPath[1].t then
        return GravityPath[1].g;
    end;

    if GravityPath[v44].t <= p43 then
        return GravityPath[v44].g;
    end;

    local v45 = 1;

    while v44 - v45 > 1 do
        local math_floor_ret = math.floor((v45 + v44) / 2);

        if GravityPath[math_floor_ret].t <= p43 then
            v45 = math_floor_ret;
            math_floor_ret = v44;
        end;

        v44 = math_floor_ret;
    end;

    local v46 = GravityPath[v45];
    local v47 = GravityPath[v44];
    local v48 = v47.t - v46.t;

    if v48 <= 0 then
        return v46.g;
    end;

    return v46.g + (v47.g - v46.g) * (p43 - v46.t) / v48;
end;

local function applySurfaceFromHit(p49, u50, p51, p52) -- Line: 171
    if not (u50 and u50.Instance) then
        p49.Material = p51;
        p49.Color = p52;

        return;
    end;

    local Instance2 = u50.Instance;

    if not Instance2:IsA("Terrain") then
        if Instance2:IsA("BasePart") then
            p49.Material = Instance2.Material;
            p49.Color = Instance2.Color;

            return;
        end;

        p49.Material = u50.Material;
        p49.Color = p52;

        return;
    end;

    p49.Material = u50.Material;
    local success, result = pcall(function() -- Line: 178
        -- upvalues: u50 (copy)
        return workspace.Terrain:GetMaterialColor(u50.Material);
    end);

    if success then
        p52 = result or p52;
    end;

    p49.Color = p52;
end;

local function fadeAndDestroy(p53, p54) -- Line: 195
    -- upvalues: TweenService (copy)
    if not (p53 and p53.Parent) then
        return;
    end;

    local v55 = TweenService:Create(p53, TweenInfo.new(p54, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = Vector3.new(0, 0, 0),
        Transparency = 1
    });
    v55:Play();
    v55.Completed:Wait();

    if p53 then
        p53:Destroy();
    end;
end;

local function rayDown(p56, p57, p58) -- Line: 204
    return workspace:Raycast(p57, Vector3.new(0, -p58, 0), p56);
end;

local function snapToGround(p59, p60, p61) -- Line: 208
    local v62 = p60 + Vector3.new(0, p61 + 0.5, 0);
    local v63 = workspace:Raycast(v62, Vector3.new(0, -(p61 + 120), 0), p59);

    if v63 and v63.Position then
        return v63.Position + Vector3.new(0, p61, 0), v63.Normal;
    end;

    return nil, nil;
end;

local function getRestCFrame(p64, p65, p66, p67) -- Line: 216
    local Vector3_new_ret = Vector3.new(p66.X, 0, p66.Z);
    local CFrame_lookAt_ret = CFrame.lookAt(p64, p64 + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit), p65);
    local v68 = (p67 or "right"):lower();

    return CFrame_lookAt_ret * CFrame.Angles(0, 0, (v68 == "flat" or (v68 == "up" or v68 == "down")) and 0 or (v68 == "right" and -1.5707963267948966 or (v68 == "left" and 1.5707963267948966 or 0)));
end;

local function simulateEdit(p69, p70, p71, p72, p73, p74, p75, p76) -- Line: 232
    -- upvalues: gravityAt (copy), getRestCFrame (copy), TweenService (copy), fadeAndDestroy (copy)
    local v77 = p76.Gravity or workspace.Gravity;
    local v78;

    if type(p76.GravityPath) == "table" then
        v78 = #p76.GravityPath > 0;
    else
        v78 = false;
    end;

    local v79 = tonumber(p76.GravityT0) or 0;
    local v80 = p76.Drag or 0.15;
    local v81 = p76.Bounciness or 0.25;
    local v82 = p76.Friction or 0.2;
    local v83 = p76.MinSpeed or 1.2;
    local v84 = p76.MaxBounces or 5;
    local v85 = p76.Lifetime or 1;
    local v86 = p76.FadeTime or 0.35;
    local v87 = p76.HardLifetime or 12;
    local v88 = p76.Substeps or 3;
    local v89 = p76.LandSide or "right";
    local v90 = p76.RestTweenTime or 0.12;
    local v91 = p70.Size.Y * 0.5;
    local os_clock_ret = os.clock();
    local os_clock_ret2 = os.clock();
    local v92 = 0;
    local v93 = false;

    while p70 and p70.Parent do
        local os_clock_ret3 = os.clock();
        local v94 = os_clock_ret3 - os_clock_ret2;

        if v94 <= 0 then
            task.wait();
        else
            v93 = v87 <= os_clock_ret3 - os_clock_ret and true or v93;
            local v95 = (v94 > 0.05 and 0.05 or v94) / v88;
            local v96;

            if v78 then
                v96 = gravityAt(p76, v79 + (os_clock_ret3 - os_clock_ret)) or v77;
            else
                v96 = v77;
            end;

            for i = 1, v88 do
                if v93 then
                    break;
                end;

                p72 = (p72 + Vector3.new(0, -v96, 0) * v95) * math.max(0, 1 - v80 * v95);
                local v97 = p72 * v95;
                local v98;

                if v97.Magnitude > 0 then
                    v98 = workspace:Raycast(p71, v97, p69);
                else
                    v98 = nil;
                end;

                if v98 then
                    local Normal = v98.Normal;
                    p71 = v98.Position + Normal * 0.03;
                    local v99 = p72:Dot(Normal);
                    local v100 = p72 - (1 + v81) * v99 * Normal;
                    local v101 = v100:Dot(Normal);
                    p72 = Normal * v101 + (v100 - Normal * v101) * (1 - v82);
                    v92 = v92 + 1;

                    if v84 <= v92 then
                        v93 = true;
                        break;
                    end;
                else
                    p71 = p71 + v97;
                end;

                local v102 = p74 * v95;

                if v102.Magnitude > 0 then
                    p73 = p73 * CFrame.fromAxisAngle(v102.Unit, v102.Magnitude);
                end;

                p70.CFrame = CFrame.new(p71) * p73;
                local _ = i;
            end;

            if v93 then
                break;
            end;

            if p72.Magnitude < v83 then
                local v103 = p71 + Vector3.new(0, v91 + 0.5, 0);
                local v104 = workspace:Raycast(v103, Vector3.new(0, -(v91 + 120), 0), p69);
                local v105;

                if v104 and v104.Position then
                    v105 = v104.Position + Vector3.new(0, v91, 0);
                    local _ = v104.Normal;
                else
                    v105 = nil;
                end;

                if v105 and (not v78 or p71.Y - v105.Y + v91 <= 1) then
                    break;
                end;
            end;

            task.wait();
        end;

        os_clock_ret2 = os_clock_ret3;
    end;

    if p70 and p70.Parent then
        local v106 = p70.Position + Vector3.new(0, v91 + 0.5, 0);
        local v107 = workspace:Raycast(v106, Vector3.new(0, -(v91 + 120), 0), p69);
        local v108, v109;

        if v107 and v107.Position then
            v108 = v107.Position + Vector3.new(0, v91, 0);
            v109 = v107.Normal;
        else
            v108 = nil;
            v109 = nil;
        end;

        if v108 and v109 then
            local v110 = getRestCFrame(v108, v109, p75, v89);
            p70.Anchored = true;
            p70.CanCollide = false;
            p70.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            p70.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            local v111 = TweenService:Create(p70, TweenInfo.new(v90, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = v110
            });
            v111:Play();
            v111.Completed:Wait();
        end;

        if v85 and v85 > 0 then
            task.wait(v85);
        end;

        fadeAndDestroy(p70, v86);
    end;
end;

local function spawnOneRock(u112, u113, p114, p115, p116) -- Line: 317
    -- upvalues: createRockPart (copy), applySurfaceFromHit (copy), playGlowOverlay (copy), TweenService (copy), RunService (copy), getRestCFrame (copy), fadeAndDestroy (copy), simulateEdit (copy)
    local u117 = type(u113.MinSize) == "number" and (u113.MinSize or 0.5) or 0.5;
    local v118 = type(u113.MaxSize) == "number" and (u113.MaxSize or 1) or 1;
    local v119 = u113.ShapeMode or "Random";
    local v120 = u113.SpeedMin or (u113.Speed or 35);
    local v121 = u113.SpeedMax or (u113.Speed or 35);
    local v122 = math.random() * (v121 - v120) + v120;
    local v123 = u113.Material or Enum.Material.Slate;
    local v124 = u113.Color or Color3.fromRGB(100, 100, 100);
    local math_rad_ret = math.rad(u113.SpreadAngle or 45);
    local v125 = u113.SpinAmount or 10;
    local v126 = u113.CollisionGroup or "Default";
    local u127 = u113.FadeTime or 0.35;
    local v128 = u113.HardLifetime or 12;
    local u129 = u113.Lifetime or 1;
    local u130 = u113.MaxBounces or 5;
    local u131 = u113.LandSide or "right";
    local u132 = u113.RestTweenTime or 0.12;
    local u133 = v118 - u117;

    local function _r() -- Line: 345
        -- upvalues: u133 (copy), u117 (copy)
        return math.random() * u133 + u117;
    end;

    local v134;

    if v119 == "Cube" then
        local v135 = math.random() * u133 + u117;
        v134 = Vector3.new(v135, v135, v135);
    elseif v119 == "Chunks" then
        local v136 = math.random() * u133 + u117;
        local v137 = v136 * (math.random() * 0.5 + 0.5);
        local v138 = v136 * (math.random() * 0.1 + 0.35);
        local v139 = v136 * (math.random() * 0.6 + 0.6);
        v134 = Vector3.new(v137, v138, v139);
    elseif v119 == "Plates" then
        local v140 = math.random() * u133 + u117;
        local v141 = v140 * (math.random() * 1.1 + 0.5);
        local v142 = v140 * (math.random() * 0.08 + 0.08);
        local v143 = v140 * (math.random() * 1.1 + 0.5);
        v134 = Vector3.new(v141, v142, v143);
    else
        local v144 = math.random() * u133 + u117;
        local v145 = math.random() * u133 + u117;
        local v146 = math.random() * u133 + u117;
        v134 = Vector3.new(v144, v145, v146);
    end;

    local u147 = createRockPart(v134, v123, v124, v126, u113.CastShadow);

    if u147 then
        local v148 = (math.random() - 0.5) * 0.2;
        local v149 = (math.random() - 0.5) * 0.2;
        local v150 = (math.random() - 0.5) * 0.2;
        local Vector3_new_ret = Vector3.new(v148, v149, v150);
        local u151 = p114.Position + Vector3_new_ret;
        local v152;

        if u113.SurfaceMode == true then
            local UpVector = p114.UpVector;
            v152 = workspace:Raycast(u151 + UpVector * 6, -UpVector * 100, u112);
        else
            v152 = workspace:Raycast(u151 + Vector3.new(0, 6, 0), Vector3.new(0, -100, 0), u112);
        end;

        if v152 and v152.Position then
            applySurfaceFromHit(u147, v152, v123, v124);

            if u113.SurfaceMode == true then
                u151 = v152.Position + v152.Normal * (v134.Y / 2);
            else
                u151 = v152.Position + Vector3.new(0, v134.Y / 2, 0);
            end;
        end;

        local CFrame_Angles = CFrame.Angles;
        local math_random_ret = math.random(0, 360);
        local math_rad_ret2 = math.rad(math_random_ret);
        local math_random_ret2 = math.random(0, 360);
        local math_rad_ret3 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(0, 360);
        local u153 = CFrame_Angles(math_rad_ret2, math_rad_ret3, (math.rad(math_random_ret3)));
        u147.CFrame = CFrame.new(u151) * u153;
        u147.Parent = p116;

        if u113.GlowStart == true and u113.GlowOverlay == true then
            if u113.Ash == true then
                u147.Material = Enum.Material.Slate;
                u147.Color = Color3.new(0, 0, 0);
            end;

            local v154 = u113.GlowTweenMin or 1.2;
            playGlowOverlay(u147, u113.GlowColor or Color3.new(1, 0, 0), math.random() * (math.max(u113.GlowTweenMax or 1.5, v154) - v154) + v154);
        elseif u113.GlowStart == true then
            local Material = u147.Material;
            local Color = u147.Color;

            if u113.Ash == true then
                Material = Enum.Material.Slate;
                Color = Color3.new(0, 0, 0);
            end;

            u147.Material = Enum.Material.Neon;
            u147.Color = u113.GlowColor or Color3.new(1, 0, 0);
            local v155 = u113.GlowTweenMin or 1.2;
            local v156 = u113.GlowTweenMax or 1.5;

            if v156 < v155 then
                v156 = v155;
            end;

            local v157 = math.random() * (v156 - v155) + v155;
            TweenService:Create(u147, TweenInfo.new(v157), {
                Color = Color
            }):Play();
            task.delay(v157 * 0.4, function() -- Line: 428
                -- upvalues: u147 (copy), Material (ref)
                if u147 and u147.Parent then
                    u147.Material = Material;
                end;
            end);
        end;

        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ((math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret);
        local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), p115) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
        local u158 = LookVector * v122;
        local v159 = (math.random() - 0.5) * v125;
        local v160 = (math.random() - 0.5) * v125;
        local v161 = (math.random() - 0.5) * v125;
        local Vector3_new_ret2 = Vector3.new(v159, v160, v161);
        local v162 = tonumber(u113.VelocityYMin) or (tonumber(u113.VelocityY) or 0);
        local v163 = tonumber(u113.VelocityYMax) or v162;

        if v163 ~= v162 then
            v162 = math.random() * (v163 - v162) + v162 or v162;
        end;

        if v162 ~= 0 then
            u158 = u158 + Vector3.new(0, v162, 0);
        end;

        if RunService:IsRunning() then
            u147.Anchored = false;
            u147.CanCollide = true;
            u147.AssemblyLinearVelocity = u158;
            u147.AssemblyAngularVelocity = Vector3_new_ret2;
            local u164 = 0;
            local u165 = false;
            local u166 = nil;
            u166 = u147.Touched:Connect(function(p167) -- Line: 459
                -- upvalues: u165 (ref), u164 (ref), u130 (copy), u166 (ref), u147 (copy), u112 (copy), getRestCFrame (ref), LookVector (copy), u131 (copy), TweenService (ref), u132 (copy), u129 (copy), fadeAndDestroy (ref), u127 (copy)
                if u165 then
                    return;
                end;

                if not (p167 and p167:IsA("BasePart")) then
                    return;
                end;

                u164 = u164 + 1;

                if u130 <= u164 then
                    u165 = true;

                    if u166 then
                        u166:Disconnect();
                    end;

                    local v168 = u147.Size.Y * 0.5;
                    local v169 = u147.Position + Vector3.new(0, v168 + 0.5, 0);
                    local v170 = workspace:Raycast(v169, Vector3.new(0, -(v168 + 120), 0), u112);
                    local v171, v172;

                    if v170 and v170.Position then
                        v171 = v170.Position + Vector3.new(0, v168, 0);
                        v172 = v170.Normal;
                    else
                        v171 = nil;
                        v172 = nil;
                    end;

                    if v171 and v172 then
                        local v173 = getRestCFrame(v171, v172, LookVector, u131);
                        u147.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        u147.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        u147.Anchored = true;
                        u147.CanCollide = false;
                        TweenService:Create(u147, TweenInfo.new(u132, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = v173
                        }):Play();
                    end;

                    task.delay(u129, function() -- Line: 477
                        -- upvalues: u147 (ref), fadeAndDestroy (ref), u127 (ref)
                        if u147 and u147.Parent then
                            fadeAndDestroy(u147, u127);
                        end;
                    end);
                end;
            end);
            task.delay(v128, function() -- Line: 482
                -- upvalues: u147 (copy), u166 (ref), fadeAndDestroy (ref), u127 (copy)
                if u147 and u147.Parent then
                    if u166 then
                        u166:Disconnect();
                    end;

                    fadeAndDestroy(u147, u127);
                end;
            end);
        else
            u147.Anchored = true;
            u147.CanCollide = false;
            task.spawn(function() -- Line: 491
                -- upvalues: simulateEdit (ref), u112 (copy), u147 (copy), u151 (ref), u158 (ref), u153 (copy), Vector3_new_ret2 (copy), LookVector (copy), u113 (copy)
                simulateEdit(u112, u147, u151, u158, u153, Vector3_new_ret2, LookVector, u113);
            end);
        end;

        return u147;
    end;
end;

function v18.Play(p174) -- Line: 500
    -- upvalues: buildRaycastParams (copy), parseOrigin (copy), parseDirection (copy), spawnOneRock (copy)
    local v175 = p174 or {};
    local v176 = v175.Direction or "Up";
    local v177 = v175.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local v178 = v175.Offset or Vector3.new(0, 0, 0);
    local v179 = buildRaycastParams(v175.Whitelist, v175.Ignore);
    local v180;

    if v175.AmountMax and v175.AmountMin then
        v180 = math.random(math.floor(v175.AmountMin), (math.floor(v175.AmountMax)));
    else
        v180 = v175.Amount or 6;
    end;

    local v181 = {};

    for i = 1, v180 do
        local v182 = parseOrigin(v175.Origin) * CFrame.new(v178);
        local v183 = spawnOneRock(v179, v175, v182, parseDirection(v176, v182), v177);
        local v184;

        if v183 then
            table.insert(v181, v183);
            v184 = i;
        else
            v184 = i;
        end;
    end;

    return v181;
end;

function v18.CreateSim(p185) -- Line: 532
    -- upvalues: buildRaycastParams (copy), parseOrigin (copy), getRestCFrame (copy), gravityAt (copy), createRockPart (copy), applySurfaceFromHit (copy), makeGlowOverlay (copy)
    local u186 = p185 or {};
    local u187 = ((u186.Seed or 1) - 1) % 2147483646 + 1;

    local function rand() -- Line: 536
        -- upvalues: u187 (ref)
        u187 = u187 * 48271 % 2147483647;

        return (u187 - 1) / 2147483646;
    end;

    local function rrange(p188, p189) -- Line: 540
        -- upvalues: u187 (ref)
        u187 = u187 * 48271 % 2147483647;

        return p188 + (u187 - 1) / 2147483646 * (p189 - p188);
    end;

    local u190 = u186.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local u191 = buildRaycastParams(u186.Whitelist, u186.Ignore);
    local u192 = parseOrigin(u186.Origin) * CFrame.new(u186.Offset or Vector3.new(0, 0, 0));
    local u193 = type(u186.MinSize) == "number" and (u186.MinSize or 0.5) or 0.5;
    local u194 = type(u186.MaxSize) == "number" and (u186.MaxSize or 1) or 1;
    local u195 = u186.ShapeMode or "Random";
    local u196 = u186.SpeedMin or (u186.Speed or 35);
    local u197 = u186.SpeedMax or (u186.Speed or 35);
    local math_rad_ret = math.rad(u186.SpreadAngle or 45);
    local u198 = u186.SpinAmount or 10;
    local u199 = tonumber(u186.VelocityYMin) or (tonumber(u186.VelocityY) or 0);
    local u200 = tonumber(u186.VelocityYMax) or u199;
    local v201 = u186.Gravity or workspace.Gravity;
    local u202;

    if type(u186.GravityPath) == "table" then
        u202 = #u186.GravityPath > 0;
    else
        u202 = false;
    end;

    local v203 = u186.Drag or 0.15;
    local u204 = u186.Bounciness or 0.25;
    local u205 = u186.Friction or 0.2;
    local u206 = u186.MinSpeed or 1.2;
    local u207 = u186.MaxBounces or 5;
    local u208 = u186.Lifetime or 1;
    local u209 = u186.FadeTime or 0.35;
    local math_min_ret = math.min(u186.HardLifetime or 12, 10);
    local u210 = u186.LandSide or "right";
    local u211 = u186.RestTweenTime or 0.12;
    local u212 = Vector3.new(0, -v201, 0) * 0.005555555555555556;
    local math_max_ret = math.max(0, 1 - v203 * 0.005555555555555556);
    local u213 = u186.Material or Enum.Material.Slate;
    local u214 = u186.Color or Color3.fromRGB(100, 100, 100);
    local OriginPath = u186.OriginPath;
    local u215 = u186.SurfaceMode == true;

    local function originCFAt(p216) -- Line: 578
        -- upvalues: OriginPath (copy), u192 (copy), u215 (copy)
        if not OriginPath or #OriginPath == 0 then
            return u192;
        end;

        local v217 = OriginPath[1];
        local pos = v217.pos;
        local look = v217.look;
        local up = v217.up;

        for i = 2, #OriginPath do
            local v218 = OriginPath[i];

            if p216 <= v218.t then
                local v219 = v218.t - v217.t;
                local v220 = v219 > 0 and (math.clamp((p216 - v217.t) / v219, 0, 1) or 0) or 0;
                pos = v217.pos:Lerp(v218.pos, v220);

                if v217.look and v218.look then
                    look = v217.look:Lerp(v218.look, v220);
                end;

                if v217.up and v218.up then
                    up = v217.up:Lerp(v218.up, v220);
                end;

                break;
            end;

            pos = v218.pos;
            look = v218.look;
            up = v218.up;
            v217 = v218;
            local _ = i;
        end;

        local v221 = typeof(look) == "Vector3" and look.Magnitude > 0.001 and look.Unit or u192.LookVector;

        if u215 and (typeof(up) == "Vector3" and (up.Magnitude > 0.001 and up.Unit:Cross(v221).Magnitude > 0.01)) then
            return CFrame.lookAt(pos, pos + v221, up.Unit);
        end;

        return CFrame.lookAt(pos, pos + v221);
    end;

    local function dirFor(p222) -- Line: 602
        -- upvalues: u186 (ref), u187 (ref)
        local v223 = u186.Direction or "Up";

        if typeof(v223) == "Vector3" then
            return v223.Magnitude > 0 and v223.Unit or Vector3.new(0, 1, 0);
        end;

        if typeof(v223) == "CFrame" then
            return v223.LookVector;
        end;

        if type(v223) == "string" then
            local v224 = v223:lower();

            if v224 == "front" then
                return p222.LookVector;
            end;

            if v224 == "back" then
                return -p222.LookVector;
            end;

            if v224 == "left" then
                return -p222.RightVector;
            end;

            if v224 == "right" then
                return p222.RightVector;
            end;

            if v224 == "up" then
                return p222.UpVector;
            end;

            if v224 == "down" then
                return -p222.UpVector;
            end;

            if v224 == "all" then
                u187 = u187 * 48271 % 2147483647;
                local v225 = (u187 - 1) / 2147483646 - 0.5;
                u187 = u187 * 48271 % 2147483647;
                local v226 = (u187 - 1) / 2147483646 - 0.5;
                u187 = u187 * 48271 % 2147483647;
                local Vector3_new_ret = Vector3.new(v225, v226, (u187 - 1) / 2147483646 - 0.5);

                return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
            end;
        end;

        return p222.LookVector;
    end;

    local u227 = {};
    local u228 = 0;
    local u229 = 0;
    local u230 = false;
    local u231 = math_min_ret + 0.016666666666666666 + u211 + u208 + u209;

    local function finishRock(p232) -- Line: 628
        -- upvalues: u229 (ref), u191 (copy), getRestCFrame (ref), u210 (copy), u211 (copy), u208 (copy), u209 (copy)
        local fl = p232.fl;
        p232.fl = nil;
        u229 = u229 - 1;
        p232.flightEnd = fl.t;
        local v233 = p232.size.Y * 0.5;
        local v234 = fl.pos + Vector3.new(0, v233 + 0.5, 0);
        local v235 = workspace:Raycast(v234, Vector3.new(0, -(v233 + 120), 0), u191);
        local v236, v237;

        if v235 and v235.Position then
            v236 = v235.Position + Vector3.new(0, v233, 0);
            v237 = v235.Normal;
        else
            v236 = nil;
            v237 = nil;
        end;

        if v236 and v237 then
            p232.restCF = getRestCFrame(v236, v237, fl.travelDir, u210);
        end;

        p232.restDur = u211;
        p232.fadeStart = p232.flightEnd + u211 + u208;
        p232.fadeTime = u209;
        p232.endT = p232.fadeStart + u209;
    end;

    local function stepRock(p238, p239) -- Line: 643
        -- upvalues: math_min_ret (copy), u202 (copy), gravityAt (ref), u186 (ref), u212 (copy), math_max_ret (copy), u191 (copy), u204 (copy), u205 (copy), u207 (copy), u206 (copy), finishRock (copy)
        local fl = p238.fl;

        if not fl then
            return;
        end;

        local pos = fl.pos;
        local vel = fl.vel;
        local rot = fl.rot;
        local t = fl.t;
        local bounces = fl.bounces;
        local dRot = fl.dRot;
        local v240 = p238.size.Y * 0.5;
        local v241 = false;

        while true do
            local v242;

            if false then
                fl.pos = v242;
                fl.vel = vel;
                fl.rot = rot;
                fl.t = t;
                fl.bounces = bounces;

                if v241 or math_min_ret <= t then
                    finishRock(p238);
                end;

                return;
            end;

            if t >= p239 or t >= math_min_ret then
                v242 = pos;
                break;
            end;

            local v243;

            if u202 then
                local v244 = -gravityAt(u186, p238.t0 + t);
                v243 = Vector3.new(0, v244, 0) * 0.005555555555555556 or u212;
            else
                v243 = u212;
            end;

            for i = 1, 3 do
                vel = (vel + v243) * math_max_ret;
                local v245 = vel * 0.005555555555555556;
                local v246;

                if v245.Magnitude > 0 then
                    v246 = workspace:Raycast(pos, v245, u191);
                else
                    v246 = nil;
                end;

                if v246 then
                    local Normal = v246.Normal;
                    pos = v246.Position + Normal * 0.03;
                    local v247 = vel:Dot(Normal);
                    local v248 = vel - (1 + u204) * v247 * Normal;
                    local v249 = v248:Dot(Normal);
                    vel = Normal * v249 + (v248 - Normal * v249) * (1 - u205);
                    bounces = bounces + 1;

                    if u207 <= bounces then
                        v241 = true;
                        break;
                    end;
                else
                    pos = pos + v245;
                end;

                local v250;

                if dRot then
                    rot = rot * dRot;
                    v250 = i;
                else
                    v250 = i;
                end;
            end;

            t = t + 0.016666666666666666;
            local snaps = p238.snaps;
            local v251 = CFrame.new(pos) * rot;
            table.insert(snaps, v251);

            if v241 or vel.Magnitude >= u206 then
                v242 = pos;
            else
                local v252 = pos + Vector3.new(0, v240 + 0.5, 0);
                local v253 = workspace:Raycast(v252, Vector3.new(0, -(v240 + 120), 0), u191);

                if v253 and v253.Position then
                    v242 = v253.Position + Vector3.new(0, v240, 0);
                    local _ = v253.Normal;
                else
                    v242 = nil;
                end;

                if v242 and (not u202 or pos.Y - v242.Y + v240 <= 1) then
                    local snaps2 = p238.snaps;
                    local v254 = CFrame.new(v242) * rot;
                    table.insert(snaps2, v254);
                    v241 = true;
                else
                    v242 = pos;
                end;
            end;

            if v241 then
                break;
            end;

            pos = v242;
        end;
    end;

    local function bakeRock(p255, p256) -- Line: 688
        -- upvalues: u194 (copy), u193 (copy), u187 (ref), u195 (copy), createRockPart (ref), u213 (copy), u214 (copy), u186 (ref), u215 (copy), u191 (copy), applySurfaceFromHit (ref), math_rad_ret (copy), dirFor (copy), u196 (copy), u197 (copy), u198 (copy), u200 (copy), u199 (copy), makeGlowOverlay (ref), u229 (ref), u231 (copy), u228 (ref), u190 (copy), u227 (ref)
        local u257 = u194 - u193;

        local function _() -- Line: 690
            -- upvalues: u187 (ref), u257 (copy), u193 (ref)
            u187 = u187 * 48271 % 2147483647;

            return (u187 - 1) / 2147483646 * u257 + u193;
        end;

        local v258;

        if u195 == "Cube" then
            u187 = u187 * 48271 % 2147483647;
            local v259 = (u187 - 1) / 2147483646 * u257 + u193;
            v258 = Vector3.new(v259, v259, v259);
        elseif u195 == "Chunks" then
            u187 = u187 * 48271 % 2147483647;
            local v260 = (u187 - 1) / 2147483646 * u257 + u193;
            u187 = u187 * 48271 % 2147483647;
            local v261 = v260 * ((u187 - 1) / 2147483646 * 0.5 + 0.5);
            u187 = u187 * 48271 % 2147483647;
            local v262 = v260 * ((u187 - 1) / 2147483646 * 0.1 + 0.35);
            u187 = u187 * 48271 % 2147483647;
            v258 = Vector3.new(v261, v262, v260 * ((u187 - 1) / 2147483646 * 0.6 + 0.6));
        elseif u195 == "Plates" then
            u187 = u187 * 48271 % 2147483647;
            local v263 = (u187 - 1) / 2147483646 * u257 + u193;
            u187 = u187 * 48271 % 2147483647;
            local v264 = v263 * ((u187 - 1) / 2147483646 * 1.1 + 0.5);
            u187 = u187 * 48271 % 2147483647;
            local v265 = v263 * ((u187 - 1) / 2147483646 * 0.08 + 0.08);
            u187 = u187 * 48271 % 2147483647;
            v258 = Vector3.new(v264, v265, v263 * ((u187 - 1) / 2147483646 * 1.1 + 0.5));
        else
            u187 = u187 * 48271 % 2147483647;
            local v266 = (u187 - 1) / 2147483646 * u257 + u193;
            u187 = u187 * 48271 % 2147483647;
            local v267 = (u187 - 1) / 2147483646 * u257 + u193;
            u187 = u187 * 48271 % 2147483647;
            v258 = Vector3.new(v266, v267, (u187 - 1) / 2147483646 * u257 + u193);
        end;

        local v268 = createRockPart(v258, u213, u214, u186.CollisionGroup, u186.CastShadow);
        v268.Anchored = true;
        v268.CanCollide = false;
        v268.CanTouch = false;
        v268.Archivable = false;
        u187 = u187 * 48271 % 2147483647;
        local v269 = ((u187 - 1) / 2147483646 - 0.5) * 0.2;
        u187 = u187 * 48271 % 2147483647;
        local v270 = ((u187 - 1) / 2147483646 - 0.5) * 0.2;
        u187 = u187 * 48271 % 2147483647;
        local v271 = p255.Position + Vector3.new(v269, v270, ((u187 - 1) / 2147483646 - 0.5) * 0.2);
        local v272;

        if u215 then
            v272 = workspace:Raycast(v271 + p255.UpVector * 6, -p255.UpVector * 100, u191);
        else
            v272 = workspace:Raycast(v271 + Vector3.new(0, 6, 0), Vector3.new(0, -100, 0), u191);
        end;

        if v272 and v272.Position then
            applySurfaceFromHit(v268, v272, u213, u214);

            if u215 then
                v271 = v272.Position + v272.Normal * (v258.Y / 2);
            else
                v271 = v272.Position + Vector3.new(0, v258.Y / 2, 0);
            end;
        end;

        local CFrame_Angles = CFrame.Angles;
        u187 = u187 * 48271 % 2147483647;
        local math_rad_ret2 = math.rad((u187 - 1) / 2147483646 * 360);
        u187 = u187 * 48271 % 2147483647;
        local math_rad_ret3 = math.rad((u187 - 1) / 2147483646 * 360);
        u187 = u187 * 48271 % 2147483647;
        local v273 = CFrame_Angles(math_rad_ret2, math_rad_ret3, (math.rad((u187 - 1) / 2147483646 * 360)));
        u187 = u187 * 48271 % 2147483647;
        local v274 = ((u187 - 1) / 2147483646 - 0.5) * math_rad_ret;
        u187 = u187 * 48271 % 2147483647;
        local v275 = ((u187 - 1) / 2147483646 - 0.5) * math_rad_ret;
        u187 = u187 * 48271 % 2147483647;
        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(v274, v275, ((u187 - 1) / 2147483646 - 0.5) * math_rad_ret);
        local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), (dirFor(p255))) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
        local v276 = u196;
        u187 = u187 * 48271 % 2147483647;
        local v277 = LookVector * (v276 + (u187 - 1) / 2147483646 * (u197 - v276));
        u187 = u187 * 48271 % 2147483647;
        local v278 = ((u187 - 1) / 2147483646 - 0.5) * u198;
        u187 = u187 * 48271 % 2147483647;
        local v279 = ((u187 - 1) / 2147483646 - 0.5) * u198;
        u187 = u187 * 48271 % 2147483647;
        local Vector3_new_ret = Vector3.new(v278, v279, ((u187 - 1) / 2147483646 - 0.5) * u198);
        local v280;

        if u200 == u199 then
            v280 = u199;
        else
            local v281 = u199;
            u187 = u187 * 48271 % 2147483647;
            v280 = v281 + (u187 - 1) / 2147483646 * (u200 - v281) or u199;
        end;

        if v280 ~= 0 then
            v277 = v277 + Vector3.new(0, v280, 0);
        end;

        local v282 = {
            part = v268,
            size = v258,
            snaps = {},
            t0 = p256,
            baseMat = v268.Material,
            baseColor = v268.Color
        };

        if u186.GlowStart == true then
            local v283 = u186.GlowTweenMin or 1.2;
            local math_max_ret2 = math.max(u186.GlowTweenMax or 1.5, v283);
            u187 = u187 * 48271 % 2147483647;
            v282.glowDur = v283 + (u187 - 1) / 2147483646 * (math_max_ret2 - v283);
            v282.glowColor = u186.GlowColor or Color3.new(1, 0, 0);

            if u186.GlowOverlay == true then
                v282.ovl = makeGlowOverlay(v268, v282.glowColor, true);

                if v282.ovl then
                    v282.ovl.Transparency = 1;
                end;
            end;

            if u186.Ash == true then
                v282.baseMat = Enum.Material.Slate;
                v282.baseColor = Color3.new(0, 0, 0);
            end;
        end;

        local v284 = Vector3_new_ret * 0.005555555555555556;
        v282.fl = {
            t = 0,
            bounces = 0,
            pos = v271,
            vel = v277,
            rot = v273,
            travelDir = LookVector,
            dRot = v284.Magnitude > 0 and CFrame.fromAxisAngle(v284.Unit, v284.Magnitude) or nil
        };
        u229 = u229 + 1;
        local snaps = v282.snaps;
        local v285 = CFrame.new(v271) * v273;
        table.insert(snaps, v285);
        v268.CFrame = v282.snaps[1];

        if u228 < p256 + u231 then
            u228 = p256 + u231;
        end;

        v268.Parent = u190;
        table.insert(u227, v282);
    end;

    local u286 = nil;
    local u287 = 1;
    local u288 = 1;

    if u186.Continuous == true then
        local v289 = u186.Duration or 1;
        local v290 = u186.EmitRate or 10;
        local math_floor_ret = math.floor(u186.PerTick or 2);
        u288 = math.max(1, math_floor_ret);
        local v291 = 1 / (v290 <= 0 and 1 or v290);

        if v289 / v291 * u288 > 400 then
            v291 = v289 * u288 / 400;
        end;

        local v292 = 0;
        u286 = {};

        while v292 < v289 do
            u286[#u286 + 1] = v292;
            v292 = v292 + v291;
        end;

        u228 = v289 + u231;
    else
        local v293;

        if u186.AmountMax and u186.AmountMin then
            local math_floor_ret = math.floor(u186.AmountMin);
            local v294 = math.floor(u186.AmountMax) + 0.999;
            u187 = u187 * 48271 % 2147483647;
            v293 = math.floor(math_floor_ret + (u187 - 1) / 2147483646 * (v294 - math_floor_ret));
        else
            v293 = u186.Amount or 6;
        end;

        for i = 1, v293 do
            bakeRock(u192, 0);
            local _ = i;
        end;
    end;

    if u228 <= 0 then
        u228 = (u186.Duration or 1) + 0.5;
    end;

    local u295 = {
        Frontier = u228,
        Length = u228
    };

    local function quadOut(p296) -- Line: 794
        return 1 - (1 - p296) * (1 - p296);
    end;

    local function quadIn(p297) -- Line: 795
        return p297 * p297;
    end;

    function u295.Advance() -- Line: 797
    end;

    local function refreshLength() -- Line: 799
        -- upvalues: u229 (ref), u286 (ref), u287 (ref), u227 (ref), u186 (ref), u295 (copy), u230 (ref)
        if u229 > 0 or u286 and u287 <= #u286 then
            return;
        end;

        local v298 = 0;

        for _, v in ipairs(u227) do
            if v.endT and v298 < v.t0 + v.endT then
                v298 = v.t0 + v.endT;
            end;
        end;

        if v298 <= 0 then
            v298 = (u186.Duration or 1) + 0.5;
        end;

        u295.Length = v298;
        u295.Frontier = v298;
        u230 = true;
    end;

    refreshLength();

    local function bakeUpTo(p299) -- Line: 812
        -- upvalues: u286 (ref), u287 (ref), originCFAt (copy), u288 (ref), bakeRock (copy)
        if not u286 then
            return;
        end;

        while u287 <= #u286 and u286[u287] <= p299 + 0.02 do
            local v300 = u286[u287];
            u287 = u287 + 1;
            local v301 = originCFAt(v300);

            for i = 1, u288 do
                bakeRock(v301, v300);
                local _ = i;
            end;
        end;
    end;

    local u302 = {};
    local u303 = {};

    function u295.Seek(p304, p305) -- Line: 823
        -- upvalues: bakeUpTo (copy), u227 (ref), stepRock (copy), u302 (copy), u303 (copy), u230 (ref), refreshLength (copy)
        bakeUpTo(p305);
        local v306 = 0;

        for _, v in ipairs(u227) do
            if v.fl and v.t0 <= p305 then
                stepRock(v, p305 - v.t0 + 0.016666666666666666);
            end;

            local part = v.part;

            if part and part.Parent then
                if p305 < v.t0 or v.t0 + (v.endT or (1 / 0)) <= p305 then
                    if v.wTr ~= 1 then
                        part.Transparency = 1;
                        v.wTr = 1;
                    end;

                    if v.ovl and v.wOt ~= 1 then
                        v.ovl.Transparency = 1;
                        v.wOt = 1;
                    end;
                else
                    local v307 = p305 - v.t0;
                    local v308;

                    if v.fl or v307 <= v.flightEnd then
                        local v309 = math.max(0, v307) / 0.016666666666666666;
                        local v310 = math.floor(v309) + 1;

                        if #v.snaps <= v310 then
                            v308 = v.snaps[#v.snaps];
                        else
                            v308 = v.snaps[v310]:Lerp(v.snaps[v310 + 1], v309 - math.floor(v309));
                        end;
                    elseif v.restCF then
                        local v311 = (v307 - v.flightEnd) / math.max(v.restDur, 0.001);
                        local math_clamp_ret = math.clamp(v311, 0, 1);
                        v308 = v.snaps[#v.snaps]:Lerp(v.restCF, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                    else
                        v308 = v.snaps[#v.snaps];
                    end;

                    local v312, v313;

                    if v.fadeStart and v.fadeStart < v307 then
                        local v314 = (v307 - v.fadeStart) / math.max(v.fadeTime, 0.001);
                        local math_clamp_ret = math.clamp(v314, 0, 1);
                        v312 = math_clamp_ret * math_clamp_ret;
                        v313 = math.max(1 - v312, 0.001);
                    else
                        v313 = 1;
                        v312 = 0;
                    end;

                    local v315 = v308 ~= v.wCf;

                    if v315 then
                        v306 = v306 + 1;
                        u302[v306] = part;
                        u303[v306] = v308;
                        v.wCf = v308;
                    end;

                    if v.wTr ~= v312 then
                        part.Transparency = v312;
                        v.wTr = v312;
                    end;

                    local v316 = v.size * v313;

                    if v316 ~= v.wSz then
                        part.Size = v316;
                        v.wSz = v316;
                    end;

                    if v.ovl then
                        local v317;

                        if v307 >= 0 and v307 < v.glowDur then
                            local v318 = 3.141592653589793 * math.clamp(v307 / v.glowDur, 0, 1);
                            local v319 = 0.5 - math.cos(v318) * 0.5;
                            v317 = math.max(v319, v312) or 1;
                        else
                            v317 = 1;
                        end;

                        if v.wOt ~= v317 then
                            v.ovl.Transparency = v317;
                            v.wOt = v317;
                        end;

                        if v317 < 1 then
                            if v.wOs ~= v316 then
                                v.ovl.Size = v316 + Vector3.new(0.01, 0.01, 0.01);
                                v.wOs = v316;
                            end;

                            if v315 or v.wOc ~= v308 then
                                v306 = v306 + 1;
                                u302[v306] = v.ovl;
                                u303[v306] = v308;
                                v.wOc = v308;
                            end;
                        end;
                    end;

                    if v.glowDur then
                        local v320, v321;

                        if v.glowDur <= v307 or v.ovl then
                            v320 = v.baseMat;
                            v321 = v.baseColor;
                        else
                            v320 = v307 < v.glowDur * 0.4 and Enum.Material.Neon or v.baseMat;
                            local glowColor = v.glowColor;
                            local baseColor = v.baseColor;
                            local math_clamp_ret = math.clamp(v307 / v.glowDur, 0, 1);
                            v321 = glowColor:Lerp(baseColor, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                        end;

                        if v.wMat ~= v320 then
                            part.Material = v320;
                            v.wMat = v320;
                        end;

                        if v.wCol ~= v321 then
                            part.Color = v321;
                            v.wCol = v321;
                        end;
                    end;
                end;
            end;
        end;

        for i = #u302, v306 + 1, -1 do
            u302[i] = nil;
            u303[i] = nil;
            local _ = i;
        end;

        if v306 > 0 then
            workspace:BulkMoveTo(u302, u303, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        if not u230 then
            refreshLength();
        end;
    end;

    function u295.Destroy(p322) -- Line: 926
        -- upvalues: u227 (ref)
        for _, v in ipairs(u227) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        u227 = {};
    end;

    return u295;
end;

v18.FlyingRocks = v18.Play;

return v18;