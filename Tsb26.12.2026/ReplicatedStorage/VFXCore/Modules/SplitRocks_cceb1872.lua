-- ModuleScript: SplitRocks_cceb1872
-- Path: ReplicatedStorage/VFXCore/Modules/SplitRocks_cceb1872

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

local function newShell(p1, p2, p3, p4, p5) -- Line: 11
    local Part = Instance.new("Part");
    Part.Anchored = p5;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Material = Enum.Material.Neon;
    Part.Color = p1.glowColor or Color3.new(1, 0, 0);
    Part.Transparency = p4;
    Part.Size = p2 + Vector3.new(0.01, 0.01, 0.01);
    Part.Archivable = false;
    Part.Name = "GlowOverlay";
    Part.CFrame = p3;

    return Part;
end;

local function glowOverlayFade(p6) -- Line: 31
    local v7 = 3.141592653589793 * math.clamp(p6, 0, 1);

    return 0.5 - math.cos(v7) * 0.5;
end;

local Debris = game:GetService("Debris");
local v8 = {
    CastScale = true
};

local function cubicOut(p9) -- Line: 39
    return 1 - (1 - p9) * (1 - p9) * (1 - p9);
end;

local function cubicIn(p10) -- Line: 40
    return p10 * p10 * p10;
end;

local function buildLayout(u11) -- Line: 42
    local Random_new_ret = Random.new(u11.Seed or 1);

    local function rr(p12, p13) -- Line: 44
        -- upvalues: Random_new_ret (copy)
        if p13 < p12 then
            local v14 = p13;
            p13 = p12;
            p12 = v14;
        end;

        return Random_new_ret:NextNumber(p12, p13);
    end;

    local u15 = u11.refCF or CFrame.new(u11.refPos or Vector3.new(0, 0, 0));
    local _, v16, _ = u15:ToOrientation();
    local u17 = CFrame.new(u15.Position) * CFrame.Angles(0, v16, 0);
    local u18;

    if u11.SurfaceMode == true then
        u18 = u11.refCF ~= nil;
    else
        u18 = false;
    end;

    if u18 then
        u17 = u15;
    end;

    local v19 = u11.between or 3;
    local math_floor_ret = math.floor(u11.distance or 12);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 200);
    local v20 = u11.sideInc or 0.1;
    local v21 = u11.inc or 1;
    local v22 = v21 <= 0 and 1 or v21;
    local v23 = u11.angle or -13.5;
    local v24 = u11.angleRnd or 2.5;
    local v25 = u11.scale or 1;
    local v26 = u11.maxScale or 4;
    local math_max_ret = math.max(u11.iterInc or 2, 0.25);
    local math_floor_ret2 = math.floor(u11.iterMax or 3);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, 6);
    local v27 = u11.time or 4;
    local v28 = u11.riseSpeed or 1;
    local v29 = v28 <= 0 and 1 or v28;
    local v30 = u11.wave ~= false;
    local v31 = u11.waveStep or 0.05;
    local v32 = tonumber(u11.castScale) or 1;
    local u33 = (v32 <= 0 or v32 >= (1 / 0)) and 1 or v32;
    local v34, v35;

    if u33 == 1 then
        v34 = Vector3.new(0, 1, 0);
        v35 = 0.5;
    else
        local math_max_ret2 = math.max(u33, 1);
        v34 = Vector3.new(0, math_max_ret2, 0);
        v35 = 0.5 * u33;
    end;

    if u18 then
        v34 = u15.UpVector * math.max(u33, 1);
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if type(u11.Whitelist) == "table" and #u11.Whitelist > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = u11.Whitelist;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        local v36 = {};

        if workspace.CurrentCamera then
            table.insert(v36, workspace.CurrentCamera);
        end;

        local Effects = workspace:FindFirstChild("Effects");

        if Effects then
            table.insert(v36, Effects);
        end;

        local Thrown = workspace:FindFirstChild("Thrown");

        if Thrown then
            table.insert(v36, Thrown);
        end;

        if type(u11.Ignore) == "table" then
            for _, v in ipairs(u11.Ignore) do
                if typeof(v) == "Instance" then
                    table.insert(v36, v);
                end;
            end;
        end;

        RaycastParams_new_ret.FilterDescendantsInstances = v36;
    end;

    local v37 = u11.Crawl == true and true or u18;

    local function flat(p38, p39) -- Line: 101
        local v40 = p38 - p39 * p38:Dot(p39);

        if v40.Magnitude < 0.0001 then
            return nil;
        end;

        return v40.Unit;
    end;

    local function fold(p41, p42, p43) -- Line: 106
        local v44 = p42:Cross(p43);

        if v44.Magnitude < 0.0001 then
            local v45 = p41 - p43 * p41:Dot(p43);

            if v45.Magnitude < 0.0001 then
                return nil;
            end;

            return v45.Unit;
        end;

        local Unit = v44.Unit;
        local v46 = Unit * p41:Dot(Unit) + Unit:Cross(p43) * p41:Dot(Unit:Cross(p42));

        if v46.Magnitude >= 0.0001 then
            return v46.Unit;
        end;

        local v47 = p41 - p43 * p41:Dot(p43);

        if v47.Magnitude < 0.0001 then
            return nil;
        end;

        return v47.Unit;
    end;

    local function newWalker() -- Line: 114
        -- upvalues: u33 (ref), u18 (copy), u15 (copy), u11 (copy), RaycastParams_new_ret (copy), u17 (ref), fold (copy)
        local u48 = 0.5 * u33;
        local u49 = 2 * u33;
        local u50 = 2 * u33;
        local v51 = u18 and u15.UpVector or Vector3.new(0, 1, 0);
        local u52 = {
            pos = u15.Position,
            n = v51
        };
        local v53 = workspace:Raycast(u15.Position + v51 * u48, -v51 * (u48 + (u11.rayDistance or 15)), RaycastParams_new_ret);

        if v53 then
            local Normal = v53.Normal;
            u52.pos = v53.Position;
            u52.n = Normal;
        end;

        local LookVector = u17.LookVector;
        local n = u52.n;
        local v54 = LookVector - n * LookVector:Dot(n);
        local v55;

        if v54.Magnitude < 0.0001 then
            v55 = nil;
        else
            v55 = v54.Unit;
        end;

        if not v55 then
            local n2 = u52.n;
            local v56 = Vector3.new(1, 0, 0) - n2 * (Vector3.new(1, 0, 0)):Dot(n2);
            local v57;

            if v56.Magnitude < 0.0001 then
                v57 = nil;
            else
                v57 = v56.Unit;
            end;

            v55 = v57 or Vector3.new(0, 0, 1);
        end;

        u52.f = v55;

        function u52.advance(p58) -- Line: 121
            -- upvalues: u52 (copy), u50 (copy), u48 (copy), RaycastParams_new_ret (ref), fold (ref), u49 (copy)
            if u52.dead then
                return;
            end;

            local v59 = 0;

            while p58 > 0.0001 and v59 < 400 do
                v59 = v59 + 1;
                local pos = u52.pos;
                local n2 = u52.n;
                local f = u52.f;
                local math_min_ret = math.min(p58, u50);
                local v60 = workspace:Raycast(pos + n2 * u48, f * (math_min_ret + u48), RaycastParams_new_ret);

                if v60 and v60.Normal:Dot(n2) < 0.7 then
                    local v61 = fold(f, n2, v60.Normal);

                    if not v61 then
                        local Normal = v60.Normal;
                        local v62 = n2 - Normal * n2:Dot(Normal);

                        if v62.Magnitude < 0.0001 then
                            v61 = nil;
                        else
                            v61 = v62.Unit;
                        end;
                    end;

                    p58 = p58 - (v60.Position - (pos + n2 * u48)).Magnitude;
                    local Normal = v60.Normal;
                    u52.pos = v60.Position;
                    u52.n = Normal;

                    if v61 then
                        u52.f = v61;
                    end;
                else
                    local v63 = pos + f * math_min_ret;
                    local v64 = u48 + math_min_ret;
                    local v65 = workspace:Raycast(v63 + n2 * v64, -n2 * (v64 + u49), RaycastParams_new_ret);

                    if v65 and v65.Normal:Dot(n2) > 0.2 then
                        u52.pos = v65.Position;
                        u52.f = fold(f, n2, v65.Normal) or f;
                        u52.n = v65.Normal;
                    else
                        local v66 = workspace:Raycast(v63 - n2 * u48, -f * (math_min_ret + u48 * 2), RaycastParams_new_ret);

                        if v66 then
                            local v67 = fold(f, n2, v66.Normal);

                            if not v67 then
                                local v68 = -n2;
                                local Normal = v66.Normal;
                                local v69 = v68 - Normal * v68:Dot(Normal);

                                if v69.Magnitude < 0.0001 then
                                    v67 = nil;
                                else
                                    v67 = v69.Unit;
                                end;
                            end;

                            local Normal = v66.Normal;
                            u52.pos = v66.Position;
                            u52.n = Normal;

                            if v67 then
                                u52.f = v67;
                            end;
                        else
                            u52.pos = v63;
                        end;
                    end;

                    p58 = p58 - math_min_ret;
                end;

                if u52.n.Y < -0.5 then
                    u52.dead = true;

                    return;
                end;
            end;
        end;

        return u52;
    end;

    local function evalSize(p70) -- Line: 163
        -- upvalues: Random_new_ret (copy), rr (copy)
        local v71 = Random_new_ret:NextInteger(1, 3);
        local v72;

        if v71 == 1 then
            v72 = Vector3.new(2, 2, 2);
        elseif v71 == 2 then
            local v73 = 2;
            local v74 = 3.75;

            if v74 >= v73 then
                local v75 = v73;
                v73 = v74;
                v74 = v75;
            end;

            local v76 = Random_new_ret:NextNumber(v74, v73);
            v72 = Vector3.new(v76, 2, 2);
        else
            local v77 = 1.8;
            local v78 = 3;

            if v78 >= v77 then
                local v79 = v77;
                v77 = v78;
                v78 = v79;
            end;

            local v80 = Random_new_ret:NextNumber(v78, v77);
            local v81 = 2;
            local v82 = 3;

            if v82 >= v81 then
                local v83 = v81;
                v81 = v82;
                v82 = v83;
            end;

            local v84 = Random_new_ret:NextNumber(v82, v81);
            v72 = Vector3.new(v80, v84, rr(2, 3));
        end;

        return v72 * p70;
    end;

    local v85 = 0.1;
    local u86 = nil;
    local v87 = {};
    local v88 = {};

    for i = 1, 2 do
        local v89 = i == 1 and 1 or -1;
        local v90 = i == 1 and -1 or 1;
        local v91 = v89 * v19 * 0.5;
        local v92 = 0;
        local v93 = (v26 - v25) / math.max(math_clamp_ret - 1, 1);
        local math_min_ret = math.min(v25, v26);
        local math_max_ret2 = math.max(v25, v26);
        local u94;

        if v37 then
            if i == 1 then
                u94 = newWalker();
                u86 = {
                    {
                        u94.pos,
                        u94.n,
                        u94.f,
                        u94.dead
                    }
                };
                local advance = u94.advance;
                local u95 = 0;

                function u94.advance(p96) -- Line: 197
                    -- upvalues: advance (copy), u95 (ref), u86 (ref), u94 (ref)
                    advance(p96);
                    u95 = u95 + 1;
                    u86[u95] = {
                        u94.pos,
                        u94.n,
                        u94.f,
                        u94.dead
                    };
                end;
            else
                local v97 = u86[0];
                u94 = {
                    pos = v97[1],
                    n = v97[2],
                    f = v97[3],
                    dead = v97[4]
                };
                local u98 = 0;

                function u94.advance() -- Line: 206
                    -- upvalues: u98 (ref), u86 (ref), u94 (ref)
                    u98 = u98 + 1;
                    local v99 = u86[u98];

                    if v99 then
                        local v100 = v99[2];
                        local v101 = v99[3];
                        local v102 = v99[4];
                        u94.pos = v99[1];
                        u94.n = v100;
                        u94.f = v101;
                        u94.dead = v102;
                    end;
                end;
            end;
        else
            u94 = nil;
        end;

        local v103 = v25;
        local v104 = v35;
        local _ = i;

        for i2 = 1, math_clamp_ret do
            local math_floor_ret3 = math.floor(i2 / math_max_ret);
            local math_clamp_ret3 = math.clamp(math_floor_ret3, 1, math_clamp_ret2);
            local v105 = v88[i2];

            if not v105 then
                v105 = evalSize(v25);
                v88[i2] = v105;
            end;

            local v106 = i2;
            local v107 = nil;
            local v108 = nil;
            local v109 = nil;
            local v110 = nil;

            for i3 = 1, math_clamp_ret3 do
                local v111, v112;

                if i3 == 1 then
                    local v113 = (v35 + v105.Z * 0.5) * v22;
                    v92 = v92 - v113;
                    v111 = v91 + v89 * v20 * v106;

                    if u94 then
                        u94.advance(v113);
                        v112 = v92;
                        v91 = v111;
                    else
                        v112 = v92;
                        v91 = v111;
                    end;
                else
                    v111 = v91 + v89 * v20 * v106 * i3 * 5;
                    v112 = v92;
                end;

                local v114;

                if v107 == nil then
                    v114 = false;
                else
                    v114 = math.abs(v111 - v107) < v105.X * 0.25;
                end;

                if not v114 then
                    v107 = v111;
                end;

                local v115 = u17 * CFrame.new(v111, 0, v92);
                local u116 = nil;

                if i3 > 1 and (v111 == v110 and v92 == v108) then
                    v111 = v110;
                    v92 = v108;
                    u116 = v109;
                else
                    if u94 then
                        if not u94.dead then
                            local v117 = u94.pos + u94.n * math.max(u33, 1);
                            local v118 = u94.f:Cross(u94.n) * v111;

                            if v118.Magnitude < 0.001 or not workspace:Raycast(v117, v118, RaycastParams_new_ret) then
                                u116 = workspace:Raycast(v117 + v118, -u94.n * (u11.rayDistance or 15), RaycastParams_new_ret);
                            end;
                        end;
                    else
                        u116 = workspace:Raycast(v115.Position + v34, Vector3.new(0, -(u11.rayDistance or 15), 0), RaycastParams_new_ret);
                    end;

                    v109 = u116;
                end;

                if u116 then
                    local v119 = -v24 * v25;
                    local v120 = v24 * v25;

                    if v120 >= v119 then
                        local v121 = v119;
                        v119 = v120;
                        v120 = v121;
                    end;

                    local v122 = Random_new_ret:NextNumber(v120, v119) * v90;
                    local v123;

                    if u94 then
                        local Normal = u116.Normal;
                        local v124 = u94.f - Normal * u94.f:Dot(Normal);

                        if v124.Magnitude < 0.0001 then
                            v124 = u94.n - Normal * u94.n:Dot(Normal);
                        end;

                        if v124.Magnitude < 0.0001 then
                            v124 = Normal:Cross(Vector3.new(1, 0, 0));
                        end;

                        if v124.Magnitude < 0.0001 then
                            v124 = Normal:Cross(Vector3.new(0, 0, 1));
                        end;

                        v123 = CFrame.lookAt(u116.Position, u116.Position + v124.Unit, Normal) * CFrame.Angles(0, 0, math.rad(v23) * v90 + math.rad(v122));
                    else
                        v123 = CFrame.new(v115.Position.X, u116.Position.Y, v115.Position.Z) * CFrame.Angles(0, v16, 0) * CFrame.Angles(0, 0, math.rad(v23) * v90 + math.rad(v122));
                    end;

                    local v125 = -v105.Y * 0.5;
                    local v126 = -v105.Y * 0.35;

                    if v126 >= v125 then
                        local v127 = v125;
                        v125 = v126;
                        v126 = v127;
                    end;

                    local v128 = v123 * CFrame.new(0, Random_new_ret:NextNumber(v126, v125), 0);
                    local v129 = {
                        settled = v128,
                        sunk = v128 * CFrame.new(0, -v105.Y * 1.5, 0),
                        startCF = v128 * CFrame.new(0, -v105.Y, 0),
                        size = v105,
                        material = u116.Material,
                        hitInst = u116.Instance,
                        castShadow = u11.castShadow == true
                    };

                    if u116.Instance and u116.Instance:IsA("Terrain") then
                        local success, result = pcall(function() -- Line: 280
                            -- upvalues: u116 (ref)
                            return workspace.Terrain:GetMaterialColor(u116.Material);
                        end);
                        v129.color = success and result and result or Color3.fromRGB(110, 110, 110);
                    elseif u116.Instance and u116.Instance:IsA("BasePart") then
                        v129.color = u116.Instance.Color;
                    end;

                    v129.riseDelay = ((i3 - 1) * 0.03 + (v30 and ((v106 - 1) * v31 or 0) or 0)) / v29;
                    local v130 = 0.125;
                    local v131 = 0.175;

                    if v131 < v130 then
                        local v132 = v131;
                        v131 = v130;
                        v130 = v132;
                    end;

                    v129.riseDur = Random_new_ret:NextNumber(v130, v131) / v29;
                    local v133 = 0;
                    local v134 = 2;

                    if v134 >= v133 then
                        local v135 = v133;
                        v133 = v134;
                        v134 = v135;
                    end;

                    local v136 = v27 + Random_new_ret:NextNumber(v134, v133);
                    v129.sinkStart = math.max(v136, v129.riseDelay + v129.riseDur + 0.1);
                    v129.sinkDur = 2;
                    v129.endT = v129.sinkStart + v129.sinkDur;

                    if u11.glowStart == true then
                        local v137 = u11.glowTweenMin or 1.2;
                        local math_max_ret3 = math.max(u11.glowTweenMax or 1.5, v137);

                        if math_max_ret3 >= v137 then
                            local v138 = v137;
                            v137 = math_max_ret3;
                            math_max_ret3 = v138;
                        end;

                        v129.glowDur = Random_new_ret:NextNumber(math_max_ret3, v137);
                        v129.glowColor = u11.glowColor or Color3.new(1, 0, 0);
                        v129.glowOverlay = u11.glowOverlay == true;
                        v129.baseMat = v129.material;
                        v129.baseColor = v129.color or Color3.fromRGB(110, 110, 110);

                        if u11.ash == true then
                            v129.baseMat = Enum.Material.Slate;
                            v129.baseColor = Color3.new(0, 0, 0);
                        end;
                    end;

                    if not v114 then
                        if v85 < v129.endT then
                            v85 = v129.endT;
                        end;

                        table.insert(v87, v129);
                    end;
                end;

                if i3 == 1 then
                    v35 = v105.Z * 0.5;
                    v25 = math.clamp(v25 + v93, math_min_ret, math_max_ret2);
                end;

                v110 = v111;
                v108 = v92;
                v92 = v112;
                local _ = i3;
            end;
        end;

        v25 = v103;
        v35 = v104;
    end;

    return v87, v85;
end;

local function makePart(p139, p140, p141, p142, p143) -- Line: 318
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = p139.castShadow == true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Material = p142 or (p139.material or Enum.Material.Slate);
    local v144 = p143 or p139.color;

    if v144 then
        Part.Color = v144;
    end;

    Part.Size = p139.size;
    Part.Archivable = false;
    Part.Name = "SplitRock";
    Part.CFrame = p141;
    Part.Parent = p140;

    return Part;
end;

function v8.Play(p145) -- Line: 338
    -- upvalues: buildLayout (copy), makePart (copy), newShell (copy), TweenService (copy), Debris (copy)
    local v146 = p145 or {};

    if v146.Seed == nil then
        v146.Seed = math.random(1, 2000000000);
    end;

    local v147, v148 = buildLayout(v146);
    local v149 = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);

    for _, v in ipairs(v147) do
        local u150 = v.glowDur and v.glowOverlay;
        local u151;

        if u150 then
            u151 = makePart(v, v149, v.startCF, v.baseMat, v.baseColor);
        elseif v.glowDur then
            u151 = makePart(v, v149, v.startCF, Enum.Material.Neon, v.glowColor);
        else
            u151 = makePart(v, v149, v.startCF);
        end;

        u151.CanCollide = true;
        task.delay(v.riseDelay, function() -- Line: 354
            -- upvalues: u151 (ref), u150 (copy), newShell (ref), v (copy), TweenService (ref)
            if not u151.Parent then
                return;
            end;

            if u150 then
                if u151.Transparency < 1 then
                    local u152 = newShell(v, u151.Size, u151.CFrame, 0, false);
                    local WeldConstraint = Instance.new("WeldConstraint");
                    WeldConstraint.Part0 = u151;
                    WeldConstraint.Part1 = u152;
                    WeldConstraint.Parent = u152;
                    u152.Parent = u151;
                    local v153 = TweenService:Create(u152, TweenInfo.new(math.max(v.glowDur, 0.05), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Transparency = 1
                    });
                    v153.Completed:Connect(function() -- Line: 365
                        -- upvalues: u152 (copy)
                        if u152.Parent then
                            u152:Destroy();
                        end;
                    end);
                    v153:Play();
                end;
            elseif v.glowDur then
                TweenService:Create(u151, TweenInfo.new(v.glowDur), {
                    Color = v.baseColor
                }):Play();
            end;

            TweenService:Create(u151, TweenInfo.new(v.riseDur, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                CFrame = v.settled
            }):Play();
        end);

        if v.glowDur and not u150 then
            task.delay(v.riseDelay + v.glowDur * 0.4, function() -- Line: 376
                -- upvalues: u151 (ref), v (copy)
                if u151.Parent then
                    u151.Material = v.baseMat;
                end;
            end);
        end;

        task.delay(v.sinkStart, function() -- Line: 380
            -- upvalues: u151 (ref), TweenService (ref), v (copy)
            if u151.Parent then
                TweenService:Create(u151, TweenInfo.new(v.sinkDur, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                    CFrame = v.sunk
                }):Play();
            end;
        end);
        Debris:AddItem(u151, v148 + 1);
    end;
end;

local u154 = {};

local function layoutKey(p155) -- Line: 392
    local v156 = { tostring(p155.refCF), (tostring(p155.refPos)) };

    for _, v in ipairs({ "Seed", "between", "distance", "sideInc", "inc", "angle", "angleRnd", "scale", "maxScale", "iterInc", "iterMax", "time", "riseSpeed", "wave", "waveStep", "castScale", "rayDistance", "SurfaceMode", "Crawl", "glowStart", "glowColor", "glowTweenMin", "glowTweenMax", "ash", "glowOverlay", "castShadow" }) do
        v156[#v156 + 1] = tostring(p155[v]);
    end;

    for _, v in ipairs({ p155.Whitelist, p155.Ignore }) do
        if type(v) == "table" then
            for _, v2 in ipairs(v) do
                v156[#v156 + 1] = typeof(v2) == "Instance" and v2:GetFullName() or tostring(v2);
            end;
        end;

        v156[#v156 + 1] = ";";
    end;

    return table.concat(v156, "|");
end;

local function memoLayout(p157) -- Line: 407
    -- upvalues: u154 (ref), layoutKey (copy), buildLayout (copy)
    local os_clock_ret = os.clock();

    for i, v in pairs(u154) do
        if os_clock_ret - v.t > 30 then
            u154[i] = nil;
        end;
    end;

    local v158 = layoutKey(p157);
    local v159 = u154[v158];

    if not v159 then
        local v160, v161 = buildLayout(p157);
        local v162 = 0;

        for _ in pairs(u154) do
            v162 = v162 + 1;
        end;

        if v162 >= 4 then
            u154 = {};
        end;

        v159 = {
            src = v160,
            maxEnd = v161,
            t = os_clock_ret
        };
        u154[v158] = v159;
    end;

    local table_create_ret = table.create(#v159.src);

    for i, v in ipairs(v159.src) do
        table_create_ret[i] = table.clone(v);
    end;

    return table_create_ret, v159.maxEnd;
end;

function v8.CreateSim(p163) -- Line: 427
    -- upvalues: memoLayout (copy), makePart (copy), newShell (copy)
    local u164, v165 = memoLayout(p163 or {});
    local v166 = {
        Frontier = 0.05,
        Length = 0.05,

        Advance = function() -- Line: 431, Name: Advance
        end,

        Seek = function() -- Line: 432, Name: Seek
        end,

        Destroy = function() -- Line: 433, Name: Destroy
        end
    };

    if #u164 == 0 then
        return v166;
    end;

    local u167 = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);

    for _, v in ipairs(u164) do
        if v.glowDur and v.glowOverlay then
            local baseColor = v.baseColor;
            v.mat = v.baseMat;
            v.col = baseColor;
        else
            local color = v.color;
            v.mat = v.material or Enum.Material.Slate;
            v.col = color;
        end;
    end;

    local u168 = 0;
    local u169 = (1 / 0);
    local u170 = {};
    local u171 = {};
    local u172 = nil;
    local u173 = nil;

    for _, v in ipairs(u164) do
        local v174 = v.riseDelay + math.max(v.riseDur, v.glowDur or 0);

        if u168 < v174 then
            u168 = v174;
        end;

        if v.sinkStart < u169 then
            u169 = v.sinkStart;
        end;
    end;

    return {
        Frontier = v165,
        Length = v165,

        Advance = function() -- Line: 452, Name: Advance
        end,

        Seek = function(p175, p176) -- Line: 453, Name: Seek
            -- upvalues: u172 (ref), u173 (ref), u168 (ref), u169 (ref), u164 (copy), makePart (ref), u167 (copy), u170 (copy), u171 (copy), newShell (ref)
            if u172 or p176 == u173 then
                return;
            end;

            if u173 and (u168 <= u173 and (u173 < u169 and (u168 <= p176 and p176 < u169))) then
                u173 = p176;

                return;
            end;

            u173 = p176;
            local v177 = 0;

            for _, v in ipairs(u164) do
                local part = v.part;

                if not part or part.Parent then
                    if p176 >= 0 and (v.riseDelay <= p176 and p176 < v.endT) then
                        local v178;

                        if p176 < v.riseDelay + v.riseDur then
                            local startCF = v.startCF;
                            local settled = v.settled;
                            local v179 = (p176 - v.riseDelay) / math.max(v.riseDur, 0.001);
                            local math_clamp_ret = math.clamp(v179, 0, 1);
                            v178 = startCF:Lerp(settled, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret) * (1 - math_clamp_ret));
                        elseif p176 < v.sinkStart then
                            v178 = v.settled;
                        else
                            local settled = v.settled;
                            local sunk = v.sunk;
                            local v180 = (p176 - v.sinkStart) / math.max(v.sinkDur, 0.001);
                            local math_clamp_ret = math.clamp(v180, 0, 1);
                            v178 = settled:Lerp(sunk, math_clamp_ret * math_clamp_ret * math_clamp_ret);
                        end;

                        local v181 = p176 - v.riseDelay;

                        if v.glowDur and not v.glowOverlay then
                            local v182, v183;

                            if v.glowDur <= v181 then
                                v182 = v.baseMat;
                                v183 = v.baseColor;
                            else
                                v182 = v181 < v.glowDur * 0.4 and Enum.Material.Neon or v.baseMat;
                                local glowColor = v.glowColor;
                                local baseColor = v.baseColor;
                                local math_clamp_ret = math.clamp(v181 / v.glowDur, 0, 1);
                                v183 = glowColor:Lerp(baseColor, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            end;

                            if part then
                                if v182 ~= v.mat then
                                    part.Material = v182;
                                end;

                                if v183 ~= v.col then
                                    part.Color = v183;
                                end;
                            end;

                            v.mat = v182;
                            v.col = v183;
                        end;

                        if part then
                            if not v.shown then
                                v.shown = true;
                                part.Transparency = 0;
                            end;

                            if v178 ~= v.cf then
                                v.cf = v178;
                                v177 = v177 + 1;
                                u170[v177] = part;
                                u171[v177] = v178;
                            end;
                        else
                            part = makePart(v, u167, v178, v.mat, v.col);
                            v.part = part;
                            v.cf = v178;
                            v.shown = true;
                        end;

                        if v.glowDur and (v.glowOverlay and not v.ovlGone) then
                            local ovl = v.ovl;

                            if ovl and not ovl.Parent then
                                v.ovlGone = true;
                            elseif v181 < v.glowDur then
                                local v184 = 3.141592653589793 * math.clamp(v181 / v.glowDur, 0, 1);
                                local v185 = 0.5 - math.cos(v184) * 0.5;

                                if ovl then
                                    if v178 ~= v.ovlCF then
                                        v.ovlCF = v178;
                                        v177 = v177 + 1;
                                        u170[v177] = ovl;
                                        u171[v177] = v178;
                                    end;

                                    if v185 ~= v.ovlT then
                                        v.ovlT = v185;
                                        ovl.Transparency = v185;
                                    end;
                                else
                                    local v186 = newShell(v, part.Size, v178, v185, true);
                                    v186.Parent = part;
                                    v.ovl = v186;
                                    v.ovlCF = v178;
                                    v.ovlT = v185;
                                end;
                            elseif ovl then
                                ovl:Destroy();
                                v.ovl = nil;
                            end;
                        end;
                    elseif part then
                        if v.endT <= p176 then
                            part:Destroy();
                            v.part = nil;
                            v.ovl = nil;
                        else
                            if v.shown then
                                v.shown = false;
                                part.Transparency = 1;
                            end;

                            local ovl = v.ovl;

                            if ovl and v.ovlT ~= 1 then
                                v.ovlT = 1;
                                ovl.Transparency = 1;
                            end;
                        end;
                    end;
                end;
            end;

            for i = #u170, v177 + 1, -1 do
                u170[i] = nil;
                u171[i] = nil;
                local _ = i;
            end;

            if v177 > 0 then
                workspace:BulkMoveTo(u170, u171, Enum.BulkMoveMode.FireCFrameChanged);
            end;
        end,

        Destroy = function(p187) -- Line: 552, Name: Destroy
            -- upvalues: u172 (ref), u164 (copy)
            u172 = true;

            for _, v in ipairs(u164) do
                if v.part then
                    v.part:Destroy();
                end;

                v.part = nil;
                v.ovl = nil;
            end;
        end
    };
end;

return v8;