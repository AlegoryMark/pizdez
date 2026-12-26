-- ModuleScript: Effects
-- Path: ReplicatedStorage/Fishing/Effects

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Assets = script_Parent:WaitForChild("Assets");
local u1 = {};
local u2 = nil;

function u1.folder() -- Line: 13
    -- upvalues: u2 (ref)
    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "FishingFX";
        u2.Parent = workspace:WaitForChild("Thrown");
    end;

    return u2;
end;

function u1.quiet(p3) -- Line: 22
    for _, descendant in ipairs(p3:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy();
        end;
    end;

    local Descendants = p3:GetDescendants();
    table.insert(Descendants, p3);

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
            v.CastShadow = false;
        end;
    end;
end;

local function find(p4) -- Line: 39
    -- upvalues: Assets (copy)
    local v5 = Assets;

    for i in string.gmatch(p4, "[^/]+") do
        if v5 then
            v5 = v5:FindFirstChild(i);
        end;
    end;

    return v5;
end;

u1.find = find;

function u1.isWater(p6, p7) -- Line: 48
    if not p6 then
        return false;
    end;

    if p6:IsA("Terrain") then
        return true;
    end;

    local v8 = p6.CFrame:PointToObjectSpace(p7);
    local v9;

    if math.abs(v8.X) <= p6.Size.X / 2 + 0.5 then
        v9 = math.abs(v8.Z) <= p6.Size.Z / 2 + 0.5;
    else
        v9 = false;
    end;

    return v9;
end;

local function scaleEmitter(p10, p11) -- Line: 55
    if p11 == 1 then
        return;
    end;

    local v12 = {};

    for _, v in ipairs(p10.Size.Keypoints) do
        table.insert(v12, NumberSequenceKeypoint.new(v.Time, v.Value * p11, v.Envelope * p11));
    end;

    p10.Size = NumberSequence.new(v12);
    p10.Speed = NumberRange.new(p10.Speed.Min * p11, p10.Speed.Max * p11);
    p10.Acceleration = p10.Acceleration * p11;
end;

local function burst(p13, p14, p15, p16, p17) -- Line: 66
    -- upvalues: u1 (copy), scaleEmitter (copy), Debris (copy)
    if not (p13 and p13:IsA("BasePart")) then
        return;
    end;

    local v18 = p13:Clone();
    u1.quiet(v18);
    v18.CFrame = CFrame.new(p14) * p13.CFrame.Rotation;
    v18.Parent = u1.folder();
    local v19 = 0;

    if p17 then
        p17 = ColorSequence.new(p17);
    end;

    for _, descendant in ipairs(v18:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;

            if p17 and (descendant.Name ~= "no" and (descendant.Parent and descendant.Parent.Name == "color")) then
                descendant.Color = p17;
            end;

            local v20 = p15 or 1;
            local v21 = descendant.Parent and descendant.Parent:GetAttribute("MinScale");

            if typeof(v21) == "number" then
                if v20 >= v21 then
                    v21 = v20;
                end;
            else
                v21 = v20;
            end;

            scaleEmitter(descendant, v21);
            local Attribute = descendant:GetAttribute("EmitCount");
            local Attribute2 = descendant:GetAttribute("EmitDelay");
            local u22 = typeof(Attribute) == "number" and (Attribute or 1) or 1;

            if p16 and (p16 ~= 1 and descendant.Speed.Max > 0) then
                local math_floor_ret = math.floor(u22 * p16 + 0.5);
                u22 = math.max(1, math_floor_ret);
            end;

            local v23 = typeof(Attribute2) == "number" and Attribute2 and Attribute2 or 0;

            if v23 > 0 then
                task.delay(v23, function() -- Line: 88
                    -- upvalues: descendant (copy), u22 (ref)
                    if descendant.Parent then
                        descendant:Emit(u22);
                    end;
                end);
            else
                descendant:Emit(u22);
            end;

            local v24 = v23 + descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.01);
            v19 = math.max(v19, v24);
        end;
    end;

    Debris:AddItem(v18, v19 + 0.25);
end;

local function pick(p25) -- Line: 98
    if typeof(p25) == "NumberRange" then
        return p25.Min + math.random() * (p25.Max - p25.Min);
    end;

    return typeof(p25) == "number" and p25 and p25 or nil;
end;

local function colorAt(p26, p27) -- Line: 103
    local Keypoints = p26.Keypoints;

    for i = 1, #Keypoints - 1 do
        local v28 = Keypoints[i];
        local v29 = Keypoints[i + 1];

        if p27 <= v29.Time then
            return v28.Value:Lerp(v29.Value, (p27 - v28.Time) / math.max(v29.Time - v28.Time, 1e-6));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local u30 = {};
local u31 = nil;

local function paint(p32, p33, p34) -- Line: 116
    -- upvalues: colorAt (copy), u30 (copy), u31 (ref), RunService (copy)
    p32.Color = colorAt(p33, 0);
    local v35 = {
        age = 0,
        part = p32,
        seq = p33,
        life = math.max(p34, 0.001)
    };
    table.insert(u30, v35);

    if u31 then
        return;
    end;

    u31 = RunService.RenderStepped:Connect(function(p36) -- Line: 120
        -- upvalues: u30 (ref), colorAt (ref), u31 (ref)
        for i = #u30, 1, -1 do
            local v37 = u30[i];
            v37.age = v37.age + p36;

            if v37.part.Parent then
                v37.part.Color = colorAt(v37.seq, (math.min(v37.age / v37.life, 1)));
            end;

            local v38;

            if v37.part.Parent and v37.age < v37.life then
                v38 = i;
            else
                table.remove(u30, i);
                v38 = i;
            end;
        end;

        if #u30 == 0 then
            u31:Disconnect();
            u31 = nil;
        end;
    end);
end;

local function meshes(p39, p40, p41, p42) -- Line: 134
    -- upvalues: u1 (copy), paint (copy), TweenService (copy), Debris (copy)
    local v43 = p42 or 1;

    for _, child in ipairs(p39:GetChildren()) do
        local Start = child:FindFirstChild("Start");
        local End = child:FindFirstChild("End");

        if child:IsA("Model") and (Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart")))) then
            local Attribute = child:GetAttribute("EmitCount");
            local v44 = typeof(Attribute) == "number" and Attribute and Attribute or 1;
            local Attribute2 = child:GetAttribute("Part_Transparency_Start");
            local Attribute3 = child:GetAttribute("Part_Transparency_End");
            local v45 = typeof(Attribute2) == "number" and Attribute2 and Attribute2 or Start.Transparency;
            local v46 = typeof(Attribute3) == "number" and Attribute3 and Attribute3 or End.Transparency;
            local Attribute4 = child:GetAttribute("Part_Color");
            local v47 = child;

            for i = 1, v44 do
                local Attribute5 = v47:GetAttribute("EffectDuration");
                local v48;

                if typeof(Attribute5) == "NumberRange" then
                    v48 = Attribute5.Min + math.random() * (Attribute5.Max - Attribute5.Min);
                else
                    v48 = typeof(Attribute5) == "number" and Attribute5 and Attribute5 or nil;
                end;

                local v49 = v48 or 0.5;
                local v50 = Start:Clone();
                u1.quiet(v50);
                v50.Size = Start.Size * v43;
                v50.CFrame = Start.CFrame.Rotation + (p41 + (Start.Position - p40) * v43);
                v50.Transparency = v45;
                v50.Parent = u1.folder();
                local v51 = {
                    Size = End.Size * v43,
                    CFrame = End.CFrame.Rotation + (p41 + (End.Position - p40) * v43),
                    Transparency = v46
                };

                if typeof(Attribute4) == "ColorSequence" then
                    paint(v50, Attribute4, v49);
                else
                    v51.Color = End.Color;
                end;

                TweenService:Create(v50, TweenInfo.new(v49, Enum.EasingStyle.Linear), v51):Play();
                Debris:AddItem(v50, v49 + 0.1);
                local _ = i;
            end;
        end;
    end;
end;

local u52 = {};
local u53 = nil;

local function rimOf(p54, p55) -- Line: 172
    -- upvalues: u1 (copy)
    local OutlineRim = p54:FindFirstChild("OutlineRim");

    if not (OutlineRim and (OutlineRim:IsA("RayValue") and OutlineRim:GetAttribute("Enabled") ~= false)) then
        return nil;
    end;

    local u56 = p54:Clone();

    for _, child in ipairs(u56:GetChildren()) do
        child:Destroy();
    end;

    if u56:IsA("MeshPart") then
        pcall(function() -- Line: 177
            -- upvalues: u56 (copy)
            u56.TextureID = "";
        end);
    end;

    u1.quiet(u56);
    local Attribute = OutlineRim:GetAttribute("Material");
    u56.Material = typeof(Attribute) == "EnumItem" and Attribute and Attribute or Enum.Material.Neon;
    u56.Transparency = tonumber(OutlineRim:GetAttribute("Transparency")) or 0;
    u56.Size = p54.Size + Vector3.new(1, 1, 1) * (tonumber(OutlineRim:GetAttribute("Thickness")) or 0.05);
    local Attribute2 = OutlineRim:GetAttribute("Rotation");
    local v57 = typeof(Attribute2) == "Vector3" and Attribute2 and Attribute2 or Vector3.new(0, -5, 0);
    local Attribute3 = OutlineRim:GetAttribute("Color");

    if typeof(Attribute3) == "Color3" then
        Attribute3 = ColorSequence.new(Attribute3);
    end;

    local v58 = tonumber(OutlineRim:GetAttribute("ColorCycle")) or 2.5;
    local math_max_ret = math.max(0.01, v58);

    return {
        part = u56,
        push = tonumber(OutlineRim:GetAttribute("Push")) or 0.6,
        turn = CFrame.Angles(math.rad(v57.X), math.rad(v57.Y), (math.rad(v57.Z))),
        color = typeof(Attribute3) == "ColorSequence" and Attribute3 and Attribute3 or ColorSequence.new(u56.Color),
        cycle = math_max_ret,
        age = p55 and p55:NextNumber(0, math_max_ret) or 0
    };
end;

local function placeRim(p59, p60, p61, p62) -- Line: 198
    -- upvalues: colorAt (copy)
    local Position = p60.Position;
    local v63 = p60.Rotation + Position;
    local v64 = p61 and Position - p61 or Vector3.new(0, 0, 0);

    if v64.Magnitude > 0 then
        v63 = v63 + v64.Unit * p59.push;
    end;

    p59.part.CFrame = v63 * p59.turn;
    p59.age = p59.age + p62;
    p59.part.Color = colorAt(p59.color, (math.sin(p59.age * 6.283185307179586 / p59.cycle) + 1) * 0.5);
end;

local function flightFrame(p65, p66, p67) -- Line: 208
    local v68 = p66.Magnitude > 0.0001 and p66.Unit or Vector3.new(0, 1, 0);
    local v69 = p67:Cross(v68);

    if v69.Magnitude < 0.0001 then
        return CFrame.new(p65);
    end;

    return CFrame.fromMatrix(p65, p67, v69.Unit, -v68);
end;

local function stepDrops(p70) -- Line: 215
    -- upvalues: u52 (copy), Debris (copy), u1 (copy), burst (copy), find (copy), flightFrame (copy), placeRim (copy), u53 (ref)
    local math_min_ret = math.min(p70, 0.05);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    for i = #u52, 1, -1 do
        local v71 = u52[i];
        v71.vel = v71.vel - Vector3.new(0, v71.gravity * math_min_ret, 0);
        v71.pos = v71.pos + v71.vel * math_min_ret;
        local v72;

        if v71.vel.Y < 0 and v71.pos.Y <= v71.surface then
            u52[i] = u52[#u52];
            u52[#u52] = nil;
            local Vector3_new_ret = Vector3.new(v71.pos.X, v71.surface, v71.pos.Z);
            v71.part.CFrame = (v71.side or v71.spin) and v71.part.CFrame.Rotation + Vector3_new_ret or CFrame.new(Vector3_new_ret);
            v72 = i;

            for _, v in ipairs(v71.looks) do
                v.Transparency = 1;
            end;

            for _, v in ipairs(v71.emitters) do
                v:Clear();
            end;

            for _, v in ipairs(v71.trails) do
                v.Enabled = false;
            end;

            if v71.rim then
                v71.rim.part:Destroy();
            end;

            Debris:AddItem(v71.part, v71.fade);

            if u1.isWater(v71.water, Vector3_new_ret) then
                burst(find(v71.splash) or find("water/smallsplash"), Vector3_new_ret, nil, nil, v71.color);
            end;
        else
            local v73;

            if v71.side then
                v73 = flightFrame(v71.pos, v71.vel, v71.side);
            elseif v71.spin then
                v71.angle = v71.angle + v71.spin * math_min_ret;
                v73 = CFrame.new(v71.pos) * CFrame.fromAxisAngle(v71.axis, v71.angle) * v71.start;
            else
                v73 = CFrame.new(v71.pos);
            end;

            v71.part.CFrame = v73;

            if v71.rim then
                placeRim(v71.rim, v73, workspace_CurrentCamera, math_min_ret);
                v72 = i;
            else
                v72 = i;
            end;
        end;
    end;

    if #u52 == 0 and u53 then
        u53:Disconnect();
        u53 = nil;
    end;
end;

local function randomAxis(p74) -- Line: 254
    local v75 = p74:NextNumber(-1, 1);
    local v76 = p74:NextNumber(0, 6.283185307179586);
    local math_sqrt_ret = math.sqrt(1 - v75 * v75);
    local v77 = math_sqrt_ret * math.cos(v76);
    local v78 = math_sqrt_ret * math.sin(v76);

    return Vector3.new(v77, v75, v78);
end;

local function throwDrops(p79, p80, p81, p82, p83, p84, p85, p86, p87) -- Line: 261
    -- upvalues: find (copy), Config (copy), u1 (copy), rimOf (copy), flightFrame (copy), placeRim (copy), u52 (copy), u53 (ref), RunService (copy), stepDrops (copy)
    local v88 = p83 and find(p83) or find("water/trail");
    local v89 = {};

    if v88 and v88:IsA("BasePart") then
        v89 = { v88 };
    elseif v88 then
        for _, child in ipairs(v88:GetChildren()) do
            if child:IsA("BasePart") then
                table.insert(v89, child);
            end;
        end;

        table.sort(v89, function(p90, p91) -- Line: 270
            return p90.Name < p91.Name;
        end);
    end;

    local Drops = Config.Drops;

    if #v89 == 0 or (not Drops or (Drops.Count or 0) <= 0) then
        return;
    end;

    local v92 = p82 or 1;

    if v92 <= 0 then
        return;
    end;

    local v93 = p85 and math.floor(p85);

    if not v93 then
        local math_floor_ret = math.floor(Drops.Count * v92 + 0.5);
        v93 = math.max(1, math_floor_ret);
    end;

    if v93 <= 0 then
        return;
    end;

    local math_sqrt_ret = math.sqrt(v92);
    local math_rad_ret = math.rad(Drops.Spread or 45);
    local math_cos_ret = math.cos(math_rad_ret);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i = 1, v93 do
        local v94 = #v89 > 1 and v89[p81:NextInteger(1, #v89)] or v89[1];
        local v95 = v94:GetAttribute("FaceFlight") == true;
        local v96;

        if p86 and #p86 > 0 then
            v96 = p86[p81:NextInteger(1, #p86)] or nil;
        else
            v96 = nil;
        end;

        local Attribute = v94:GetAttribute("Spin");
        local v97 = typeof(Attribute) == "NumberRange" and p81:NextNumber(Attribute.Min, Attribute.Max) or (typeof(Attribute) == "number" and Attribute and Attribute or nil);

        if v95 or v97 and v97 <= 0 then
            v97 = nil;
        end;

        local v98;

        if v97 then
            local v99 = p81:NextNumber(-1, 1);
            local v100 = p81:NextNumber(0, 6.283185307179586);
            local math_sqrt_ret2 = math.sqrt(1 - v99 * v99);
            local v101 = math_sqrt_ret2 * math.cos(v100);
            local v102 = math_sqrt_ret2 * math.sin(v100);
            v98 = Vector3.new(v101, v99, v102) or nil;
        else
            v98 = nil;
        end;

        local v103;

        if v97 then
            local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
            local v104 = p81:NextNumber(-1, 1);
            local v105 = p81:NextNumber(0, 6.283185307179586);
            local math_sqrt_ret2 = math.sqrt(1 - v104 * v104);
            local v106 = math_sqrt_ret2 * math.cos(v105);
            local v107 = math_sqrt_ret2 * math.sin(v105);
            v103 = CFrame_fromAxisAngle(Vector3.new(v106, v104, v107), p81:NextNumber(0, 6.283185307179586)) or nil;
        else
            v103 = nil;
        end;

        local v108 = p81:NextNumber(math_cos_ret, 1);
        local math_max_ret = math.max(0, 1 - v108 * v108);
        local math_sqrt_ret2 = math.sqrt(math_max_ret);
        local v109 = p81:NextNumber(0, 6.283185307179586);
        local v110 = math.cos(v109) * math_sqrt_ret2;
        local v111 = math.sin(v109) * math_sqrt_ret2;
        local v112 = Vector3.new(v110, v108, v111) * p81:NextNumber(Drops.Speed[1], Drops.Speed[2]) * math_sqrt_ret;
        local v113;

        if v95 then
            local v114 = -math.sin(v109);
            local math_cos_ret2 = math.cos(v109);
            v113 = Vector3.new(v114, 0, math_cos_ret2) or nil;
        else
            v113 = nil;
        end;

        local v115 = v94:Clone();
        u1.quiet(v115);
        local _ = i;
        local v116 = {};
        local v117 = 0;
        local v118 = {};
        local v119 = { v115 };

        for _, descendant in ipairs(v115:GetDescendants()) do
            if descendant:IsA("Trail") then
                descendant.Enabled = false;
                table.insert(v116, descendant);
                v117 = math.max(v117, descendant.Lifetime);
            elseif descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
                table.insert(v118, descendant);
            elseif descendant:IsA("BasePart") or descendant:IsA("Decal") then
                table.insert(v119, descendant);
            end;
        end;

        local v120 = rimOf(v115, p81);

        if v96 then
            local ColorSequence_new_ret = ColorSequence.new(v96);

            for _, v in ipairs(v116) do
                v.Color = ColorSequence_new_ret;
            end;

            for _, v in ipairs(v118) do
                if v.Name ~= "no" then
                    v.Color = ColorSequence_new_ret;
                end;
            end;

            if v120 then
                v120.color = ColorSequence_new_ret;
            end;
        end;

        v115.CFrame = v113 and flightFrame(p79, v112, v113) or (v97 and CFrame.new(p79) * v103 or CFrame.new(p79));
        v115.Parent = u1.folder();

        if v120 then
            local v121;

            if workspace_CurrentCamera then
                v121 = workspace_CurrentCamera.CFrame.Position;
            else
                v121 = workspace_CurrentCamera;
            end;

            placeRim(v120, v115.CFrame, v121, 0);
            v120.part.Parent = u1.folder();
        end;

        for _, v in ipairs(v116) do
            v:Clear();
            v.Enabled = true;
        end;

        for _, v in ipairs(v118) do
            local Attribute2 = v:GetAttribute("EmitCount");
            v:Emit(typeof(Attribute2) == "number" and Attribute2 and Attribute2 or 1);
        end;

        table.insert(u52, {
            angle = 0,
            part = v115,
            trails = v116,
            emitters = v118,
            looks = v119,
            rim = v120,
            fade = v117 + 0.1,
            pos = p79,
            surface = p79.Y,
            water = p80,
            side = v113,
            color = v96,
            spin = v97,
            axis = v98,
            start = v103,
            splash = p84 or "water/smallsplash",
            vel = v112,
            gravity = p87 or (Drops.Gravity or 90)
        });
    end;

    if not u53 then
        u53 = RunService.RenderStepped:Connect(stepDrops);
    end;
end;

function u1.splash(p122, p123, p124, p125, p126) -- Line: 346
    -- upvalues: find (copy), burst (copy), meshes (copy), throwDrops (copy)
    local v127 = p125 or 1;
    local v128 = p126 or {};
    local v129;

    if v128.Splash then
        v129 = find(v128.Splash) or nil;
    else
        v129 = nil;
    end;

    local v130;

    if v129 then
        v130 = v129:FindFirstChild("watersplash");

        if v130 then
            if not v130:IsA("Folder") then
                v130 = v129;
            end;
        else
            v130 = v129;
        end;
    else
        v130 = find("water/watersplash");
    end;

    if v130 then
        local v131 = v130:FindFirstChildWhichIsA("BasePart");

        if v131 then
            burst(v131, p122, v127, v128.Particles);
        end;

        local v132;

        if v131 then
            v132 = v131.Position or p122;
        else
            v132 = p122;
        end;

        meshes(v130, v132, p122, v127);
    end;

    if v128.Extra then
        local v133 = v128.ExtraScale or v127;
        burst(find(v128.Extra), p122 + Vector3.new(0, 1.5 * v133, 0), v133);
    end;

    throwDrops(p122, p123, p124 or Random.new(), v128.Drops or v127, v128.Drop, v128.DropSplash, v128.DropCount, v128.DropColors, v128.DropGravity);
end;

function u1.stay(p134) -- Line: 369
    -- upvalues: find (copy), u1 (copy), Debris (copy)
    local v135 = find("Stay/waterstay");

    if not v135 then
        return function() -- Line: 371
        end;
    end;

    local u136 = v135:Clone();
    u1.quiet(u136);
    u136.CFrame = CFrame.new(p134) * v135.CFrame.Rotation;
    u136.Parent = u1.folder();
    local u137 = {};
    local u138 = 0;

    for _, descendant in ipairs(u136:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            table.insert(u137, descendant);
            local Attribute = descendant:GetAttribute("EmitCount");

            if typeof(Attribute) == "number" and Attribute > 0 then
                descendant:Emit(Attribute);
            end;

            local v139 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.01);
            u138 = math.max(u138, v139);
        end;
    end;

    return function() -- Line: 385
        -- upvalues: u137 (copy), Debris (ref), u136 (copy), u138 (ref)
        for _, v in ipairs(u137) do
            v.Enabled = false;
        end;

        Debris:AddItem(u136, u138 + 0.1);
    end;
end;

local function backOut(p140) -- Line: 391
    local v141 = p140 - 1;

    return 1 + 3.382212 * v141 * v141 * v141 + 2.382212 * v141 * v141;
end;

local function popMark(u142, u143, p144) -- Line: 397
    -- upvalues: find (copy), u1 (copy), RunService (copy)
    local u145;

    if u142 then
        u145 = find(u142.Model);
    else
        u145 = u142;
    end;

    local u146;

    if u145 then
        u146 = u143();
    end;

    if not u146 then
        return function() -- Line: 400
        end;
    end;

    local u147 = u145:Clone();
    local u148 = {};

    for _, descendant in ipairs(u147:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
            descendant.Material = Enum.Material.Neon;
            descendant.Color = u142.Color;
            descendant.Transparency = 1;
            table.insert(u148, descendant);
        end;
    end;

    if #u148 == 0 then
        u147:Destroy();

        return function() -- Line: 414
        end;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = u142.Color;
    PointLight.Range = u142.LightRange or 6;
    PointLight.Brightness = 0;
    PointLight.Parent = u148[1];
    local Scale = u145:GetScale();
    local _, v149 = u145:GetBoundingBox();
    local Y = v149.Y;

    if u142.Sound then
        u1.sound(u142.Sound, u146 + Vector3.new(0, u142.Height or 1.2, 0), u142.SoundVolume, nil, u142.SoundPitch);
    end;

    local u150 = u142.In or 0.3;
    local u151 = u142.Out or 0.35;
    local u152 = u150 + (p144 or (u142.Hold or 0.9));
    local u153 = u142.Size or 1;
    local u154 = 0;
    local u155 = nil;

    local function draw() -- Line: 429
        -- upvalues: u154 (ref), u150 (copy), u152 (ref), u151 (copy), u153 (copy), u147 (copy), Scale (copy), u148 (copy), PointLight (copy), u142 (copy), u146 (ref), Y (copy), u145 (copy)
        local math_min_ret = math.min(u154 / u150, 1);
        local math_clamp_ret = math.clamp((u154 - u152) / u151, 0, 1);
        local v156 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v157 = math_min_ret - 1;
        local math_max_ret = math.max(0.01, u153 * (1 + 3.382212 * v157 * v157 * v157 + 2.382212 * v157 * v157) * (1 - v156));
        local v158 = (1 - (1 - math_min_ret) ^ 3) * (1 - v156);
        u147:ScaleTo(Scale * math_max_ret);

        for _, v in ipairs(u148) do
            v.Transparency = 1 - v158;
        end;

        PointLight.Brightness = (u142.Glow or 1.5) * v158;
        local v159 = -(u142.Rise or 1) * (1 - math_min_ret) ^ 3 + math.sin(u154 * 5) * 0.08 + v156 * 0.6;
        local Vector3_new_ret = Vector3.new(u146.X, u146.Y + (u142.Height or 1.2) + v159 + Y * math_max_ret / 2, u146.Z);

        if workspace_CurrentCamera then
            workspace_CurrentCamera = (workspace_CurrentCamera.CFrame.Position - Vector3_new_ret) * Vector3.new(1, 0, 1);
        end;

        if workspace_CurrentCamera and workspace_CurrentCamera.Magnitude > 0.001 then
            u147:PivotTo(CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + workspace_CurrentCamera) * u145:GetPivot().Rotation);

            return;
        end;

        u147:PivotTo(CFrame.new(Vector3_new_ret) * u145:GetPivot().Rotation);
    end;

    draw();
    u147.Parent = u1.folder();
    u155 = RunService.RenderStepped:Connect(function(p160) -- Line: 451
        -- upvalues: u154 (ref), u143 (copy), u152 (ref), u151 (copy), u155 (ref), u147 (copy), u146 (ref), draw (copy)
        u154 = u154 + p160;
        local v161 = u143();

        if v161 and u154 < u152 + u151 then
            u146 = v161;
            draw();

            return;
        end;

        u155:Disconnect();
        u147:Destroy();
    end);

    return function() -- Line: 462
        -- upvalues: u152 (ref), u154 (ref)
        u152 = math.min(u152, u154);
    end;
end;

local function overHead(p162, u163, p164) -- Line: 465
    -- upvalues: popMark (copy)
    if u163 then
        u163 = u163:FindFirstChild("Head");
    end;

    return not u163 and function() -- Line: 467
    end or popMark(p162, function() -- Line: 468
        -- upvalues: u163 (copy)
        if u163.Parent then
            return u163.Position;
        end;

        return nil;
    end, p164);
end;

function u1.reelFlash(p165) -- Line: 471
    -- upvalues: Config (copy)
    local ReelFlash = Config.ReelFlash;

    if not (ReelFlash and p165) then
        return;
    end;

    require(game:GetService("ReplicatedStorage").Utility.highlight_emit).tweenHighlight(p165, ReelFlash.Color, ReelFlash.Color, ReelFlash.Time, Enum.HighlightDepthMode.Occluded, "In", ReelFlash.Transparency);
end;

function u1.hookAlert(p166, p167) -- Line: 478
    -- upvalues: Config (copy), overHead (copy)
    local HookAlert = Config.HookAlert;
    local v168;

    if HookAlert then
        v168 = math.max(0, p167 - (HookAlert.In or 0.3) - (HookAlert.Out or 0.35));
    else
        v168 = HookAlert;
    end;

    return overHead(HookAlert, p166, v168);
end;

function u1.sound(p169, p170, p171, p172, p173, p174) -- Line: 484
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "FishingSound";
    Attachment.WorldPosition = p170;
    local Sound = Instance.new("Sound");
    Sound.SoundId = p169;
    Sound.Volume = p171 or 0.5;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    Sound.PlaybackSpeed = (p173 or 1) * (1 + (math.random() * 2 - 1) * (p172 or 0));

    if p174 then
        Sound.PlaybackRegionsEnabled = true;
        Sound.PlaybackRegion = p174;
    end;

    Sound.Parent = Attachment;
    Attachment.Parent = workspace.Terrain;
    Sound.Ended:Connect(function() -- Line: 499
        -- upvalues: Attachment (copy)
        Attachment:Destroy();
    end);
    Sound:Play();
    Debris:AddItem(Attachment, 15);
end;

return u1;