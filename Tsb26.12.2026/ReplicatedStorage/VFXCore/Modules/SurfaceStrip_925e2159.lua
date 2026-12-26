-- ModuleScript: SurfaceStrip_925e2159
-- Path: ReplicatedStorage/VFXCore/Modules/SurfaceStrip_925e2159

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {
    CastScale = true,
    PathLayers = {
        {
            w = 0.6,
            t = 0,
            off = 0.14,
            fade = 1,
            col = Color3.fromRGB(255, 240, 210)
        },
        {
            w = 2,
            t = 0.35,
            off = 0.1,
            fade = 0.75,
            col = Color3.fromRGB(255, 150, 45)
        },
        {
            w = 4.5,
            t = 0.7,
            off = 0.06,
            fade = 0.5,
            col = Color3.fromRGB(255, 90, 15)
        }
    },
    ArmLayers = {
        {
            w = 0.5,
            t = 0,
            off = 0.22,
            fade = 1,
            col = Color3.fromRGB(255, 245, 220)
        },
        {
            w = 1.6,
            t = 0.25,
            off = 0.16,
            fade = 0.8,
            col = Color3.fromRGB(255, 170, 60)
        },
        {
            w = 3.6,
            t = 0.6,
            off = 0.1,
            fade = 0.6,
            col = Color3.fromRGB(255, 110, 20)
        },
        {
            w = 7,
            t = 0.82,
            off = 0.05,
            fade = 0.45,
            col = Color3.fromRGB(255, 80, 10)
        }
    }
};
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 130, 35)),
    ColorSequenceKeypoint.new(0.22, Color3.fromRGB(255, 175, 80)),
    ColorSequenceKeypoint.new(0.36, Color3.fromRGB(255, 230, 175)),
    ColorSequenceKeypoint.new(0.43, Color3.fromRGB(255, 255, 250)),
    ColorSequenceKeypoint.new(0.57, Color3.fromRGB(255, 255, 250)),
    ColorSequenceKeypoint.new(0.64, Color3.fromRGB(255, 230, 175)),
    ColorSequenceKeypoint.new(0.78, Color3.fromRGB(255, 175, 80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 130, 35))
});
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.18, 0.7),
    NumberSequenceKeypoint.new(0.33, 0.25),
    NumberSequenceKeypoint.new(0.42, 0),
    NumberSequenceKeypoint.new(0.58, 0),
    NumberSequenceKeypoint.new(0.67, 0.25),
    NumberSequenceKeypoint.new(0.82, 0.7),
    NumberSequenceKeypoint.new(1, 1)
});

local function num(p2, p3) -- Line: 40
    local v4 = tonumber(p2);

    if v4 == nil or v4 ~= v4 then
        return p3;
    end;

    return v4;
end;

local function pair(p5, p6, p7, p8) -- Line: 46
    local v9 = tonumber(p5);

    if v9 ~= nil and v9 == v9 then
        p7 = v9;
    end;

    local v10 = tonumber(p6);

    if v10 ~= nil and v10 == v10 then
        p8 = v10;
    end;

    if p8 >= p7 then
        local v11 = p7;
        p7 = p8;
        p8 = v11;
    end;

    return p8, p7;
end;

local function parseColor(p12, p13) -- Line: 52
    if typeof(p12) == "Color3" then
        return p12;
    end;

    if type(p12) == "table" then
        local v14 = tonumber(p12.x or (p12.r or p12[1]));
        local v15 = tonumber(p12.y or (p12.g or p12[2]));
        local v16 = tonumber(p12.z or (p12.b or p12[3]));

        if v14 and (v15 and v16) then
            return Color3.fromRGB(math.clamp(v14, 0, 255), math.clamp(v15, 0, 255), (math.clamp(v16, 0, 255)));
        end;
    end;

    if type(p12) == "string" then
        local v17, v18, v19 = p12:match("^%s*(%-?[%d%.]+)%s*,%s*(%-?[%d%.]+)%s*,%s*(%-?[%d%.]+)%s*$");
        local v20 = tonumber(v17);
        local v21 = tonumber(v18);
        local v22 = tonumber(v19);

        if v20 and (v21 and v22) then
            return Color3.fromRGB(math.clamp(v20, 0, 255), math.clamp(v21, 0, 255), (math.clamp(v22, 0, 255)));
        end;
    end;

    return p13;
end;

local function quadOut(p23) -- Line: 66
    return 1 - (1 - p23) * (1 - p23);
end;

local function quadIn(p24) -- Line: 67
    return p24 * p24;
end;

local function backOut(p25) -- Line: 68
    return 1 + 2.70158 * (p25 - 1) ^ 3 + 1.70158 * (p25 - 1) ^ 2;
end;

local function settings(u26) -- Line: 74
    -- upvalues: u1 (copy), parseColor (copy)
    local u27 = type(u26.Fields) == "table" and (u26.Fields or {}) or {};

    local function f(p28, p29) -- Line: 76
        -- upvalues: u27 (copy), u26 (copy)
        local v30 = tonumber(u27["ss" .. p28] ~= nil and u27["ss" .. p28] or u26[p28]);

        if v30 == nil or v30 ~= v30 then
            return p29;
        end;

        return v30;
    end;

    local function fb(p31, p32) -- Line: 77
        -- upvalues: u27 (copy), u26 (copy)
        local v33 = u27["ss" .. p31];

        if v33 == nil then
            v33 = u26[p31];
        end;

        if v33 == nil then
            return p32;
        end;

        return v33 == true;
    end;

    local v34 = u27.ssMode or (u26.Mode or "Path");
    local v35 = v34 ~= "Arm" and "Path" or v34;
    local v36 = {
        mode = v35
    };
    local v37 = tonumber(u26.Scale);
    v36.scale = math.max((v37 == nil or v37 ~= v37) and 1 or v37, 0.01);
    local v38 = tonumber(u26.castScale);
    v36.cs = math.max((v38 == nil or v38 ~= v38) and 1 or v38, 0.01);
    local v39 = tonumber(u27.ssAngle ~= nil and u27.ssAngle or u26.Angle);
    local math_clamp_ret = math.clamp((v39 == nil or v39 ~= v39) and 52 or v39, 0, 89);
    v36.angle = math.rad(math_clamp_ret);
    local ssGlow = u27.ssGlow;

    if ssGlow == nil then
        ssGlow = u26.Glow;
    end;

    v36.glow = ssGlow == nil and true or ssGlow == true;
    local v40 = tonumber(u27.ssGlowIn ~= nil and u27.ssGlowIn or u26.GlowIn);
    v36.glowIn = math.max((v40 == nil or v40 ~= v40) and 0.08 or v40, 0.001);
    local v41 = v35 == "Arm" and 3.5 or 3;
    local v42 = tonumber(u27.ssGlowTime ~= nil and u27.ssGlowTime or u26.GlowTime);

    if v42 ~= nil and v42 == v42 then
        v41 = v42;
    end;

    v36.glowTime = math.max(v41, 0.01);
    local v43 = v35 == "Arm";
    local ssShrink = u27.ssShrink;

    if ssShrink == nil then
        ssShrink = u26.Shrink;
    end;

    if ssShrink ~= nil then
        v43 = ssShrink == true;
    end;

    v36.shrink = v43;
    local v44 = v35 == "Arm" and u1.ArmLayers or u1.PathLayers;
    local v45 = #v44;
    local v46 = tonumber(u27.ssLayers ~= nil and u27.ssLayers or u26.Layers);

    if v46 == nil or v46 ~= v46 then
        v46 = v45;
    end;

    local math_floor_ret = math.floor(v46);
    local math_clamp_ret2 = math.clamp(math_floor_ret, 0, 4);
    v36.layers = {};

    for i = 1, math_clamp_ret2 do
        local v47 = v44[i] or v44[#v44];
        local layers = v36.layers;
        local v48 = {};
        local v49 = "L" .. i .. "W";
        local w = v47.w;
        local v50 = tonumber(u27["ss" .. v49] ~= nil and u27["ss" .. v49] or u26[v49]);

        if v50 == nil or v50 ~= v50 then
            v50 = w;
        end;

        v48.w = v50;
        local v51 = "L" .. i .. "T";
        local t = v47.t;
        local v52 = tonumber(u27["ss" .. v51] ~= nil and u27["ss" .. v51] or u26[v51]);

        if v52 == nil or v52 ~= v52 then
            v52 = t;
        end;

        v48.t = math.clamp(v52, 0, 1);
        v48.col = parseColor(u27["ssL" .. i .. "Col"], v47.col);
        local v53 = "L" .. i .. "Off";
        local off = v47.off;
        local v54 = tonumber(u27["ss" .. v53] ~= nil and u27["ss" .. v53] or u26[v53]);

        if v54 == nil or v54 ~= v54 then
            v54 = off;
        end;

        v48.off = v54;
        local v55 = "L" .. i .. "Fade";
        local fade = v47.fade;
        local v56 = tonumber(u27["ss" .. v55] ~= nil and u27["ss" .. v55] or u26[v55]);

        if v56 == nil or v56 ~= v56 then
            v56 = fade;
        end;

        v48.fade = math.max(v56, 0.01);
        layers[i] = v48;
        local _ = i;
    end;

    local v57 = tonumber(u27.ssMaxParts ~= nil and u27.ssMaxParts or u26.MaxParts);
    local math_floor_ret2 = math.floor((v57 == nil or v57 ~= v57) and 400 or v57);
    v36.maxParts = math.max(math_floor_ret2, 1);
    local v58 = tonumber(u27.ssRayUp ~= nil and u27.ssRayUp or u26.RayUp);
    v36.rayUp = ((v58 == nil or v58 ~= v58) and 10 or v58) * v36.cs;
    local v59 = tonumber(u27.ssRayDepth ~= nil and u27.ssRayDepth or u26.RayDepth);
    v36.rayDepth = math.max((v59 == nil or v59 ~= v59) and 50 or v59, 0) * v36.cs + v36.rayUp;
    local v60 = tonumber(u27.ssStep ~= nil and u27.ssStep or u26.Step);
    v36.step = math.max(((v60 == nil or v60 ~= v60) and 7 or v60) * v36.cs, 0.25);
    local v61 = tonumber(u27.ssStepRnd ~= nil and u27.ssStepRnd or u26.StepRnd);
    v36.stepRnd = math.clamp((v61 == nil or v61 ~= v61) and 0.4 or v61, 0, 0.95);
    local v62 = tonumber(u27.ssMerge ~= nil and u27.ssMerge or u26.Merge);
    local math_floor_ret3 = math.floor((v62 == nil or v62 ~= v62) and 3 or v62);
    v36.merge = math.max(math_floor_ret3, 1);
    local v63 = tonumber(u27.ssLiftMax ~= nil and u27.ssLiftMax or u26.LiftMax);
    v36.liftMax = ((v63 == nil or v63 ~= v63) and 21.6 or v63) * v36.cs;
    local v64 = tonumber(u27.ssGrowDist ~= nil and u27.ssGrowDist or u26.GrowDist);
    v36.growDist = math.max(((v64 == nil or v64 ~= v64) and 600 or v64) * v36.cs, 0.01);
    local v65 = tonumber(u27.ssWidthGrow ~= nil and u27.ssWidthGrow or u26.WidthGrow);
    v36.widthGrow = (v65 == nil or v65 ~= v65) and 3.1 or v65;
    local v66 = tonumber(u27.ssHalf ~= nil and u27.ssHalf or u26.Half);
    v36.half = ((v66 == nil or v66 ~= v66) and 22.5 or v66) * v36.cs;
    local ssHalfMax = u27.ssHalfMax;
    local v67 = tonumber(u27.ssHalfMin);
    local v68 = (v67 == nil or v67 ~= v67) and 12 or v67;
    local v69 = tonumber(ssHalfMax);
    local v70 = (v69 == nil or v69 ~= v69) and 200 or v69;

    if v70 >= v68 then
        local v71 = v68;
        v68 = v70;
        v70 = v71;
    end;

    v36.halfMin = v70;
    v36.halfMax = v68;
    local v72 = v36.halfMax * v36.cs;
    v36.halfMin = v36.halfMin * v36.cs;
    v36.halfMax = v72;
    local v73 = tonumber(u27.ssLift ~= nil and u27.ssLift or u26.Lift);
    v36.lift = ((v73 == nil or v73 ~= v73) and 3.6 or v73) * v36.cs;
    local v74 = tonumber(u27.ssWidthRef ~= nil and u27.ssWidthRef or u26.WidthRef);
    v36.widthRef = math.max(((v74 == nil or v74 ~= v74) and 30 or v74) * v36.cs, 0.01);
    local ssWidthMax = u27.ssWidthMax;
    local v75 = tonumber(u27.ssWidthMin);
    local v76 = (v75 == nil or v75 ~= v75) and 1 or v75;
    local v77 = tonumber(ssWidthMax);
    local v78 = (v77 == nil or v77 ~= v77) and 2.2 or v77;

    if v78 < v76 then
        local v79 = v78;
        v78 = v76;
        v76 = v79;
    end;

    v36.widthMin = v76;
    v36.widthMax = v78;
    local v80 = tonumber(u27.ssDelay ~= nil and u27.ssDelay or u26.Delay);
    v36.delay = math.max((v80 == nil or v80 ~= v80) and 0.06 or v80, 0);
    local v81 = v35 == "Arm" and 6 or 0;
    local v82 = tonumber(u27.ssCore ~= nil and u27.ssCore or u26.Core);

    if v82 ~= nil and v82 == v82 then
        v81 = v82;
    end;

    v36.core = math.max(v81, 0);
    local v83 = tonumber(u27.ssCoreWidth ~= nil and u27.ssCoreWidth or u26.CoreWidth);
    v36.coreWidth = (v83 == nil or v83 ~= v83) and 3.2 or v83;
    local ssEdgeRocks = u27.ssEdgeRocks;

    if ssEdgeRocks == nil then
        ssEdgeRocks = u26.EdgeRocks;
    end;

    local v84;

    if ssEdgeRocks == nil then
        v84 = false;
    else
        v84 = ssEdgeRocks == true;
    end;

    v36.edgeRocks = v84;
    local ssRockMax = u27.ssRockMax;
    local v85 = tonumber(u27.ssRockMin);
    local v86 = (v85 == nil or v85 ~= v85) and 1.4 or v85;
    local v87 = tonumber(ssRockMax);
    local v88 = (v87 == nil or v87 ~= v87) and 3.6 or v87;

    if v88 < v86 then
        local v89 = v88;
        v88 = v86;
        v86 = v89;
    end;

    v36.rockMin = v86;
    v36.rockMax = v88;
    local v90 = tonumber(u27.ssRockClear ~= nil and u27.ssRockClear or u26.RockClear);
    v36.rockClear = (v90 == nil or v90 ~= v90) and 3.8 or v90;
    local ssRockFallMax = u27.ssRockFallMax;
    local v91 = tonumber(u27.ssRockFallMin);
    local v92 = (v91 == nil or v91 ~= v91) and 4 or v91;
    local v93 = tonumber(ssRockFallMax);
    local v94 = (v93 == nil or v93 ~= v93) and 6 or v93;

    if v94 >= v92 then
        local v95 = v92;
        v92 = v94;
        v94 = v95;
    end;

    v36.rockFallMin = v94;
    v36.rockFallMax = v92;
    local v96 = tonumber(u27.ssChunks ~= nil and u27.ssChunks or u26.Chunks);
    local math_floor_ret4 = math.floor((v96 == nil or v96 ~= v96) and 0 or v96);
    v36.chunks = math.max(math_floor_ret4, 0);
    local ssChunkMax = u27.ssChunkMax;
    local v97 = tonumber(u27.ssChunkMin);
    local v98 = (v97 == nil or v97 ~= v97) and 1 or v97;
    local v99 = tonumber(ssChunkMax);
    local v100 = (v99 == nil or v99 ~= v99) and 2.8 or v99;

    if v100 >= v98 then
        local v101 = v98;
        v98 = v100;
        v100 = v101;
    end;

    v36.chunkMin = v100;
    v36.chunkMax = v98;
    local v102 = tonumber(u27.ssChunkLife ~= nil and u27.ssChunkLife or u26.ChunkLife);
    v36.chunkLife = math.max((v102 == nil or v102 ~= v102) and 4 or v102, 0.05);
    local ssChunkOutMax = u27.ssChunkOutMax;
    local v103 = tonumber(u27.ssChunkOutMin);
    local v104 = (v103 == nil or v103 ~= v103) and 35 or v103;
    local v105 = tonumber(ssChunkOutMax);
    local v106 = (v105 == nil or v105 ~= v105) and 80 or v105;

    if v106 >= v104 then
        local v107 = v104;
        v104 = v106;
        v106 = v107;
    end;

    v36.chunkOutMin = v106;
    v36.chunkOutMax = v104;
    local ssChunkUpMax = u27.ssChunkUpMax;
    local v108 = tonumber(u27.ssChunkUpMin);
    local v109 = (v108 == nil or v108 ~= v108) and 20 or v108;
    local v110 = tonumber(ssChunkUpMax);
    local v111 = (v110 == nil or v110 ~= v110) and 50 or v110;

    if v111 < v109 then
        local v112 = v111;
        v111 = v109;
        v109 = v112;
    end;

    v36.chunkUpMin = v109;
    v36.chunkUpMax = v111;
    local v113 = tonumber(u27.ssChunkSide ~= nil and u27.ssChunkSide or u26.ChunkSide);
    v36.chunkSide = (v113 == nil or v113 ~= v113) and 15 or v113;

    return v36;
end;

local function buildParams(p114, p115, p116) -- Line: 137
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if type(p114) == "table" and #p114 > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = p114;

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v117 = {};

    if p115 and p115 ~= workspace then
        v117[#v117 + 1] = p115;
    end;

    if type(p116) == "table" then
        for _, v in ipairs(p116) do
            if typeof(v) == "Instance" and v ~= workspace then
                v117[#v117 + 1] = v;
            end;
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v117;

    return RaycastParams_new_ret;
end;

local function lookOf(u118) -- Line: 157
    local Instance2 = u118.Instance;

    if Instance2 ~= workspace.Terrain then
        if Instance2:IsA("BasePart") then
            return Instance2.Color, Instance2.Material;
        end;

        return Color3.fromRGB(120, 120, 120), Enum.Material.Slate;
    end;

    local Color3_fromRGB_ret = Color3.fromRGB(227, 206, 157);
    local Sand = Enum.Material.Sand;
    local v119;

    if u118.Material and u118.Material ~= Enum.Material.Water then
        Sand = u118.Material;
        local v120;
        v120, v119 = pcall(function() -- Line: 163
            -- upvalues: u118 (copy)
            return workspace.Terrain:GetMaterialColor(u118.Material);
        end);

        if v120 then
            if not v119 then
                v119 = Color3_fromRGB_ret;
            end;
        else
            v119 = Color3_fromRGB_ret;
        end;
    else
        v119 = Color3_fromRGB_ret;
    end;

    return v119, Sand;
end;

local function newPart(p121, p122, p123) -- Line: 172
    local Part = Instance.new("Part");
    Part.Name = p121;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Size = p122;
    Part.CFrame = p123;
    Part.Transparency = 1;
    Part:SetAttribute("CanGoThroughCamera", true);

    return Part;
end;

function u1.CreateSim(p124) -- Line: 189
    -- upvalues: settings (copy), buildParams (copy), lookOf (copy), newPart (copy), TweenService (copy), ColorSequence_new_ret (copy), NumberSequence_new_ret (copy)
    local u125 = p124 or {};
    local u126 = settings(u125);
    local Random_new = Random.new;
    local v127 = tonumber(u125.Seed);
    local u128 = Random_new((v127 == nil or v127 ~= v127) and 1 or v127);

    local function rr(p129, p130) -- Line: 193
        -- upvalues: u128 (copy)
        return u128:NextNumber(math.min(p129, p130), (math.max(p129, p130)));
    end;

    local Parent = u125.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local u131 = buildParams(u125.Whitelist, Parent, u125.Ignore);
    local u132 = {};
    local u133 = {};
    local u134 = {};
    local u135 = {};
    local u136 = 0;
    local u137 = 0;

    local function bump(p138) -- Line: 208
        -- upvalues: u137 (ref)
        if u137 < p138 then
            u137 = p138;
        end;
    end;

    local function addStrip(p139, p140, p141, p142, p143, p144) -- Line: 210
        -- upvalues: u126 (copy), u136 (ref), u137 (ref), u132 (ref)
        if not u126.glow then
            return;
        end;

        local Magnitude = p141.Magnitude;

        if Magnitude <= 0.05 then
            return;
        end;

        local v145 = p141 / Magnitude;

        for _, v in ipairs(u126.layers) do
            if u136 >= u126.maxParts then
                return;
            end;

            u136 = u136 + 1;
            local v146 = v.w * p143;
            local v147 = {
                cf = CFrame.fromMatrix(p139 + p140 * v.off, v145, p140),
                len = Magnitude + v146 * 0.5,
                w = v146,
                T = v.t,
                col = v.col,
                t0 = p142 + (p144 or 0),
                fadeDur = u126.glowTime * v.fade
            };
            v147.endT = v147.t0 + u126.glowIn + v147.fadeDur;
            local endT = v147.endT;

            if u137 < endT then
                u137 = endT;
            end;

            u132[#u132 + 1] = v147;
        end;
    end;

    local function addCore(p148, p149, p150, p151, p152, p153) -- Line: 230
        -- upvalues: u126 (copy), u136 (ref), u137 (ref), u133 (ref)
        if not u126.glow or u126.core <= 0 then
            return;
        end;

        local Magnitude = p150.Magnitude;

        if Magnitude <= 0.05 or u136 >= u126.maxParts then
            return;
        end;

        u136 = u136 + 1;
        local v154 = u126.coreWidth * p152;
        local v155 = {
            cf = CFrame.fromMatrix(p148 + p149 * 0.27, p150 / Magnitude, p149),
            len = Magnitude + 0.05,
            w = v154,
            t0 = p151 + (p153 or 0)
        };
        v155.endT = v155.t0 + u126.glowIn + u126.glowTime;
        local endT = v155.endT;

        if u137 < endT then
            u137 = endT;
        end;

        u133[#u133 + 1] = v155;
    end;

    if u126.mode == "Path" then
        local OriginPath = u125.OriginPath;

        if type(OriginPath) ~= "table" or #OriginPath == 0 then
            local Origin = u125.Origin;
            local v156 = typeof(Origin) == "CFrame" and Origin or (typeof(Origin) == "Vector3" and CFrame.new(Origin) or CFrame.new());
            OriginPath = {
                {
                    t = 0,
                    pos = v156.Position,
                    look = v156.LookVector,
                    up = v156.UpVector
                }
            };
        end;

        local v157 = 0;

        for i = 2, #OriginPath do
            v157 = v157 + (OriginPath[i].pos - OriginPath[i - 1].pos).Magnitude;
            local _ = i;
        end;

        local function groundAt(p158) -- Line: 256
            -- upvalues: u126 (copy), u131 (copy)
            return workspace:Raycast(p158 + Vector3.new(0, 1, 0) * u126.rayUp, Vector3.new(-0, -1, -0) * u126.rayDepth, u131);
        end;

        local math_tan_ret = math.tan(u126.angle);
        local v159 = nil;
        local v160 = 0;
        local v161 = 0;
        local v162 = {};
        local v163 = {};

        for i = 1, #OriginPath do
            local v164 = OriginPath[i];
            local v165 = OriginPath[i - 1] or v164;
            local v166 = v164.pos - v165.pos;
            local Magnitude = v166.Magnitude;
            local v167 = Magnitude > 0.0001 and v166 / Magnitude;
            local v168;

            if v167 then
                v168 = i;
                v159 = v167;
            elseif v159 then
                v168 = i;
            else
                v159 = v164.look;

                if v159 then
                    v168 = i;
                else
                    v168 = i;
                    v159 = Vector3.new(0, 0, 1);
                end;
            end;

            while v161 <= v160 + Magnitude do
                local v169 = Magnitude > 0.0001 and (math.clamp((v161 - v160) / Magnitude, 0, 1) or 1) or 1;
                local v170 = v165.pos + v166 * v169;
                local v171 = v165.t + (v164.t - v165.t) * v169;
                local v172 = 1 - u126.stepRnd;
                local v173 = 1 + u126.stepRnd;
                local v174 = v161 + u126.step * u128:NextNumber(math.min(v172, v173), (math.max(v172, v173)));
                local v175 = workspace:Raycast(v170 + Vector3.new(0, 1, 0) * u126.rayUp, Vector3.new(-0, -1, -0) * u126.rayDepth, u131);

                if v175 then
                    local math_max_ret = math.max(0, (v170 - v175.Position):Dot(Vector3.new(0, 1, 0)));
                    local math_clamp_ret = math.clamp(v161 / u126.growDist, 0, 1);
                    local v176 = (math_max_ret + u126.liftMax * math_clamp_ret) * math_tan_ret;
                    local v177 = 1 + (u126.widthGrow - 1) * math_clamp_ret;
                    local v178 = v159 - Vector3.new(0, 1, 0) * v159:Dot(Vector3.new(0, 1, 0));
                    local Unit = (v178.Magnitude < 0.0001 and Vector3.new(1, 0, 0) or v178).Unit:Cross(Vector3.new(0, 1, 0)).Unit;

                    for _, v in ipairs({ -1, 1 }) do
                        local v179 = workspace:Raycast(v170 + Unit * (v * v176) + Vector3.new(0, 1, 0) * u126.rayUp, Vector3.new(-0, -1, -0) * u126.rayDepth, u131);

                        if v179 then
                            local Position = v179.Position;
                            local v180 = v163[v];
                            v162[v] = (v162[v] or 0) + 1;

                            if v180 and (Position - v180).Magnitude < u126.step * (u126.merge + 2) then
                                if v162[v] >= u126.merge or v157 - u126.step * 1.5 < v161 then
                                    v163[v] = Position;
                                    v162[v] = 0;
                                    local Normal = v179.Normal;
                                    local v181 = Position - v180;
                                    local v182 = v181 - Normal * v181:Dot(Normal);
                                    addStrip((Position + v180) / 2, Normal, v182, v171, v177, 0);
                                end;
                            else
                                v163[v] = Position;
                                v162[v] = 0;
                            end;
                        end;
                    end;
                end;

                v161 = v174;
            end;

            v160 = v160 + Magnitude;
        end;
    else
        local Origin = u125.Origin;
        local v183 = typeof(Origin) == "CFrame" and Origin or (typeof(Origin) == "Vector3" and CFrame.new(Origin) or CFrame.new());
        local UpVector = v183.UpVector;
        local LookVector = v183.LookVector;
        local v184 = LookVector:Cross(UpVector);
        local v185 = v184.Magnitude > 0.0001 and v184.Unit or v183.RightVector;
        local math_clamp_ret = math.clamp(u126.half * u126.scale, u126.halfMin, u126.halfMax);
        local math_clamp_ret2 = math.clamp(math_clamp_ret / u126.widthRef, u126.widthMin, u126.widthMax);
        local math_max_ret = math.max(math_clamp_ret * 0.6, 30 * u126.cs);

        local function project(p186) -- Line: 317
            -- upvalues: UpVector (copy), math_max_ret (copy), u131 (copy)
            return workspace:Raycast(p186 + UpVector * math_max_ret, -UpVector * (math_max_ret * 2), u131);
        end;

        local v187 = v183.Position + LookVector * (u126.lift * math.max(u126.scale - 1, 0));
        local v188 = workspace:Raycast(v187 + UpVector * math_max_ret, -UpVector * (math_max_ret * 2), u131);

        if v188 then
            v187 = v188.Position;
        end;

        local v189 = {};

        for _, v in ipairs({ 1, -1 }) do
            v189[#v189 + 1] = (LookVector * math.cos(u126.angle) + v185 * (v * math.sin(u126.angle))).Unit;
        end;

        if u126.edgeRocks then
            local v190 = u126.rockClear * math_clamp_ret2;

            for i, v in ipairs(v189) do
                local v191 = v189[3 - i];
                local Unit = v:Cross(UpVector).Unit;
                local v192 = v;

                for _, v2 in ipairs({ -1, 1 }) do
                    local v193 = -math_clamp_ret;
                    local v194 = v2;

                    while v193 <= math_clamp_ret do
                        local rockMin = u126.rockMin;
                        local rockMax = u126.rockMax;
                        local v195 = u128:NextNumber(math.min(rockMin, rockMax), (math.max(rockMin, rockMax))) * math_clamp_ret2;
                        local v196 = v187 + v192 * v193 + Unit * (v194 * (v190 + v195 * 0.5 + u128:NextNumber(0, 1) * v195 * 0.4));
                        local v197 = v196 - v187;
                        local v198 = v197 - UpVector * v197:Dot(UpVector);

                        if (v198 - v191 * v198:Dot(v191)).Magnitude > v190 + v195 * 0.4 then
                            local v199 = workspace:Raycast(v196 + UpVector * math_max_ret, -UpVector * (math_max_ret * 2), u131);

                            if v199 and u136 < u126.maxParts then
                                u136 = u136 + 1;
                                local Normal = v199.Normal;
                                local v200, v201 = lookOf(v199);
                                local CFrame_new_ret = CFrame.new(v199.Position + Normal * (v195 * u128:NextNumber(0.05, 0.3)));
                                local CFrame_Angles = CFrame.Angles;
                                local v202 = u128:NextInteger(-360, 360);
                                local math_rad_ret = math.rad(v202);
                                local v203 = u128:NextInteger(-360, 360);
                                local math_rad_ret2 = math.rad(v203);
                                local v204 = u128:NextInteger(-360, 360);
                                local v205 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v204)));
                                local v206 = {
                                    t0 = 0,
                                    pop = 0.2
                                };
                                local v207 = v195 * u128:NextNumber(0.7, 1.3);
                                local v208 = v195 * u128:NextNumber(0.7, 1.3);
                                local v209 = v195 * u128:NextNumber(0.7, 1.3);
                                v206.size = Vector3.new(v207, v208, v209);
                                v206.col = v200;
                                v206.mat = v201;
                                v206.final = v205;
                                v206.sunk = v205 - Normal * v195;
                                local rockFallMin = u126.rockFallMin;
                                local rockFallMax = u126.rockFallMax;
                                v206.fallAt = u128:NextNumber(math.min(rockFallMin, rockFallMax), (math.max(rockFallMin, rockFallMax)));
                                v206.endT = v206.fallAt + 1;
                                local endT = v206.endT;

                                if u137 < endT then
                                    u137 = endT;
                                end;

                                u134[#u134 + 1] = v206;
                            end;
                        end;

                        v193 = v193 + v195 * u128:NextNumber(0.75, 1.2);
                    end;
                end;
            end;
        end;

        local math_clamp_ret3 = math.clamp(math_clamp_ret / 15, 2.5 * u126.cs, 8 * u126.cs);
        local v210 = {};

        for _, v in ipairs(v189) do
            local v211 = -math_clamp_ret;
            local v212 = v;
            local v213 = nil;

            while v211 <= math_clamp_ret + 0.01 do
                local v214 = workspace:Raycast(v187 + v212 * v211 + UpVector * math_max_ret, -UpVector * (math_max_ret * 2), u131);

                if v214 then
                    v210[#v210 + 1] = v214;

                    if v213 and (v214.Position - v213.Position).Magnitude < math_clamp_ret3 * 2.5 then
                        local v215 = v214.Normal + v213.Normal;
                        local v216 = v215.Magnitude > 0.01 and v215.Unit or v214.Normal;
                        local v217 = v214.Position - v213.Position;
                        local v218 = v217 - v216 * v217:Dot(v216);
                        local v219 = (v214.Position + v213.Position) / 2;
                        local v220 = math.abs(v211) / math_clamp_ret * u126.delay;
                        addStrip(v219, v216, v218, 0, math_clamp_ret2, v220);
                        addCore(v219, v216, v218, 0, math_clamp_ret2, v220);
                    end;
                else
                    v214 = nil;
                end;

                v211 = v211 + math_clamp_ret3;
                v213 = v214;
            end;
        end;

        if u126.chunks > 0 then
            local v221 = workspace:Raycast(v187 + UpVector * math_max_ret, -UpVector * (math_max_ret * 2), u131);

            for i = 1, u126.chunks do
                local v222;

                if #v210 > 0 then
                    v222 = v210[u128:NextInteger(1, #v210)] or v221;
                else
                    v222 = v221;
                end;

                if not v222 or u126.maxParts <= u136 then
                    break;
                end;

                u136 = u136 + 1;
                local Normal = v222.Normal;
                local v223 = v189[u128:NextInteger(1, #v189)];
                local chunkMin = u126.chunkMin;
                local chunkMax = u126.chunkMax;
                local v224 = u128:NextNumber(math.min(chunkMin, chunkMax), (math.max(chunkMin, chunkMax))) * math_clamp_ret2;
                local v225, v226 = lookOf(v222);
                local v227 = v222.Position + Normal * (v224 + 1);
                local CFrame_Angles_ret = CFrame.Angles(u128:NextNumber(0, 6), u128:NextNumber(0, 6), rr(0, 6));
                local chunkOutMin = u126.chunkOutMin;
                local chunkOutMax = u126.chunkOutMax;
                local v228 = Normal * u128:NextNumber(math.min(chunkOutMin, chunkOutMax), (math.max(chunkOutMin, chunkOutMax))) * u126.cs + v223 * (u128:NextNumber(-1, 1) * u126.chunkSide * u126.cs);
                local chunkUpMin = u126.chunkUpMin;
                local chunkUpMax = u126.chunkUpMax;
                local v229 = u128:NextNumber(math.min(chunkUpMin, chunkUpMax), (math.max(chunkUpMin, chunkUpMax))) * u126.cs;
                local v230 = v228 + Vector3.new(0, v229, 0);
                local v231 = u128:NextNumber(-12, 12);
                local v232 = u128:NextNumber(-12, 12);
                local Vector3_new_ret = Vector3.new(v231, v232, rr(-12, 12));
                local v233 = v224 * u128:NextNumber(0.6, 1.1);
                local v234 = v224 * u128:NextNumber(0.6, 1.1);
                local v235 = {
                    t0 = 0,
                    size = Vector3.new(v224, v233, v234),
                    col = v225,
                    mat = v226,
                    endT = u126.chunkLife,
                    fly = {
                        pos = v227,
                        vel = v230,
                        rot = CFrame_Angles_ret,
                        spin = Vector3_new_ret
                    }
                };
                local endT = v235.endT;

                if u137 < endT then
                    u137 = endT;
                end;

                u135[#u135 + 1] = v235;
                local _ = i;
            end;
        end;
    end;

    local u236 = workspace.Gravity * u126.cs;

    local function bakeChunk(p237) -- Line: 414
        -- upvalues: u236 (copy), u131 (copy)
        local fly = p237.fly;
        local pos = fly.pos;
        local vel = fly.vel;
        local rot = fly.rot;
        local v238 = { CFrame.new(pos) * rot };
        local v239 = 0;
        local v240 = false;

        while v239 < p237.endT do
            if not v240 then
                vel = vel - Vector3.new(0, u236 * 0.016666666666666666, 0);
                local v241 = vel * 0.016666666666666666;
                local v242 = workspace:Raycast(pos, v241, u131);

                if v242 then
                    pos = v242.Position + v242.Normal * (p237.size.Y * 0.5);
                    v240 = true;
                else
                    pos = pos + v241;
                    rot = rot * CFrame.Angles(fly.spin.X * 0.016666666666666666, fly.spin.Y * 0.016666666666666666, fly.spin.Z * 0.016666666666666666);
                end;
            end;

            v238[#v238 + 1] = CFrame.new(pos) * rot;
            v239 = v239 + 0.016666666666666666;
        end;

        p237.snaps = v238;
        p237.fly = nil;
    end;

    local v243 = {
        Length = math.max(u137, 0.05)
    };
    v243.Frontier = v243.Length;
    v243.Parts = u136;

    local function show(p244, p245) -- Line: 444
        if p244.Transparency ~= p245 then
            p244.Transparency = p245;
        end;
    end;

    local u246 = u125.Forward == true;
    local u247;

    if u246 then
        local function byT0(p248, p249) -- Line: 451
            return p248.t0 < p249.t0;
        end;

        table.sort(u132, byT0);
        table.sort(u133, byT0);
        table.sort(u134, byT0);
        table.sort(u135, byT0);
        u247 = {
            gi = 1,
            ci = 1,
            ri = 1,
            ki = 1,
            lastT = nil,
            flying = {}
        };
    else
        u247 = nil;
    end;

    local function later(u250, p251) -- Line: 458
        task.delay(math.max(p251, 0), function() -- Line: 459
            -- upvalues: u250 (copy)
            if u250 and u250.Parent then
                u250:Destroy();
            end;
        end);
    end;

    local Quad = Enum.EasingStyle.Quad;

    local function spawnGlowFw(u252) -- Line: 464
        -- upvalues: newPart (ref), Parent (ref), u126 (copy), TweenService (ref), Quad (copy)
        local u253 = newPart("SurfaceStripGlow", Vector3.new(u252.len, 0.1, u252.w * 0.3), u252.cf);
        u253.Material = Enum.Material.Neon;
        u253.Color = u252.col;
        u253.Parent = Parent;
        u252.part = u253;
        local u254 = {
            Transparency = 1
        };

        if u126.shrink then
            u254.Size = Vector3.new(u252.len, 0.1, u252.w * 0.25);
        end;

        local v255 = TweenService:Create(u253, TweenInfo.new(u126.glowIn, Quad, Enum.EasingDirection.Out), {
            Transparency = u252.T,
            Size = Vector3.new(u252.len, 0.1, u252.w)
        });
        v255.Completed:Once(function() -- Line: 473
            -- upvalues: u253 (copy), TweenService (ref), u252 (copy), Quad (ref), u254 (copy)
            if u253.Parent then
                TweenService:Create(u253, TweenInfo.new(u252.fadeDur, Quad, Enum.EasingDirection.In), u254):Play();
            end;
        end);
        v255:Play();
        task.delay(math.max(u126.glowIn + u252.fadeDur + 0.1, 0), function() -- Line: 459
            -- upvalues: u253 (copy)
            if u253 and u253.Parent then
                u253:Destroy();
            end;
        end);
    end;

    local function spawnCoreFw(u256) -- Line: 481
        -- upvalues: newPart (ref), ColorSequence_new_ret (ref), NumberSequence_new_ret (ref), Parent (ref), u126 (copy), Quad (copy), TweenService (ref)
        local u257 = newPart("SurfaceStripCore", Vector3.new(u256.len, 0.1, u256.w * 0.3), u256.cf);
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Face = Enum.NormalId.Top;
        SurfaceGui.LightInfluence = 0;
        SurfaceGui.Brightness = 1;
        SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
        SurfaceGui.CanvasSize = Vector2.new(32, 32);
        local Frame = Instance.new("Frame");
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame.BackgroundTransparency = 1;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Color = ColorSequence_new_ret;
        UIGradient.Transparency = NumberSequence_new_ret;
        UIGradient.Parent = Frame;
        Frame.Parent = SurfaceGui;
        SurfaceGui.Parent = u257;
        u257.Parent = Parent;
        u256.part = u257;
        local TweenInfo_new_ret = TweenInfo.new(u126.glowIn, Quad, Enum.EasingDirection.Out);
        local v258 = TweenService:Create(Frame, TweenInfo_new_ret, {
            BackgroundTransparency = 0
        });
        TweenService:Create(SurfaceGui, TweenInfo_new_ret, {
            Brightness = math.max(u126.core, 1)
        }):Play();
        TweenService:Create(u257, TweenInfo_new_ret, {
            Size = Vector3.new(u256.len, 0.1, u256.w)
        }):Play();
        v258.Completed:Once(function() -- Line: 506
            -- upvalues: u257 (copy), u126 (ref), Quad (ref), TweenService (ref), Frame (copy), SurfaceGui (copy), u256 (copy)
            if u257.Parent then
                local TweenInfo_new_ret2 = TweenInfo.new(u126.glowTime, Quad, Enum.EasingDirection.In);
                TweenService:Create(Frame, TweenInfo_new_ret2, {
                    BackgroundTransparency = 1
                }):Play();
                TweenService:Create(SurfaceGui, TweenInfo_new_ret2, {
                    Brightness = 1
                }):Play();
                TweenService:Create(u257, TweenInfo_new_ret2, {
                    Size = Vector3.new(u256.len, 0.1, u256.w * 0.35)
                }):Play();
            end;
        end);
        v258:Play();
        task.delay(math.max(u126.glowIn + u126.glowTime + 0.1, 0), function() -- Line: 459
            -- upvalues: u257 (copy)
            if u257 and u257.Parent then
                u257:Destroy();
            end;
        end);
    end;

    local function spawnRockFw(p259) -- Line: 517
        -- upvalues: newPart (ref), u125 (ref), Parent (ref), TweenService (ref), Quad (copy), u236 (copy)
        local u260 = newPart("SurfaceStripRock", p259.size, p259.sunk);
        u260.CastShadow = u125.CastShadow == true;
        u260.Color = p259.col;
        u260.Material = p259.mat;
        u260.Transparency = 0;
        u260.Parent = Parent;
        p259.part = u260;
        TweenService:Create(u260, TweenInfo.new(p259.pop, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            CFrame = p259.final
        }):Play();
        task.delay(math.max(p259.fallAt - p259.t0, 0), function() -- Line: 526
            -- upvalues: u260 (copy), TweenService (ref), Quad (ref), u236 (ref)
            if u260.Parent then
                TweenService:Create(u260, TweenInfo.new(1, Quad, Enum.EasingDirection.In), {
                    CFrame = u260.CFrame - Vector3.new(0, 0.5 * u236, 0)
                }):Play();
            end;
        end);
        task.delay(math.max(p259.endT - p259.t0 + 0.05, 0), function() -- Line: 459
            -- upvalues: u260 (copy)
            if u260 and u260.Parent then
                u260:Destroy();
            end;
        end);
    end;

    local function spawnChunkFw(p261) -- Line: 535
        -- upvalues: newPart (ref), u125 (ref), Parent (ref), u247 (ref)
        local fly = p261.fly;
        local u262 = newPart("SurfaceStripChunk", p261.size, CFrame.new(fly.pos) * fly.rot);
        u262.CastShadow = u125.CastShadow == true;
        u262.Color = p261.col;
        u262.Material = p261.mat;
        u262.Transparency = 0;
        u262.Parent = Parent;
        p261.part = u262;
        p261.live = {
            pos = fly.pos,
            vel = fly.vel,
            rot = fly.rot
        };
        u247.flying[#u247.flying + 1] = p261;
        task.delay(math.max(p261.endT - p261.t0 + 0.05, 0), function() -- Line: 459
            -- upvalues: u262 (copy)
            if u262 and u262.Parent then
                u262:Destroy();
            end;
        end);
    end;

    local function seekForward(p263) -- Line: 548
        -- upvalues: u247 (ref), u132 (ref), spawnGlowFw (copy), u133 (ref), spawnCoreFw (copy), u134 (ref), spawnRockFw (copy), u135 (ref), spawnChunkFw (copy), u236 (copy), u131 (copy)
        if u247.lastT and p263 < u247.lastT then
            return;
        end;

        local v264 = u247.lastT and (math.min(p263 - u247.lastT, 0.1) or 0) or 0;
        u247.lastT = p263;

        while u247.gi <= #u132 and u132[u247.gi].t0 <= p263 do
            local v265 = u132[u247.gi];

            if p263 < v265.endT then
                spawnGlowFw(v265);
            end;

            local v266 = u247;
            v266.gi = v266.gi + 1;
        end;

        while u247.ci <= #u133 and u133[u247.ci].t0 <= p263 do
            local v267 = u133[u247.ci];

            if p263 < v267.endT then
                spawnCoreFw(v267);
            end;

            local v268 = u247;
            v268.ci = v268.ci + 1;
        end;

        while u247.ri <= #u134 and u134[u247.ri].t0 <= p263 do
            local v269 = u134[u247.ri];

            if p263 < v269.endT then
                spawnRockFw(v269);
            end;

            local v270 = u247;
            v270.ri = v270.ri + 1;
        end;

        while u247.ki <= #u135 and u135[u247.ki].t0 <= p263 do
            local v271 = u135[u247.ki];

            if p263 < v271.endT then
                spawnChunkFw(v271);
            end;

            local v272 = u247;
            v272.ki = v272.ki + 1;
        end;

        if v264 <= 0 then
            return;
        end;

        local flying = u247.flying;

        for i = #flying, 1, -1 do
            local v273 = flying[i];
            local part = v273.part;
            local live = v273.live;
            local v274;

            if part and part.Parent then
                live.vel = live.vel - Vector3.new(0, u236 * v264, 0);
                local v275 = live.vel * v264;
                local v276 = workspace:Raycast(live.pos, v275, u131);

                if v276 then
                    live.pos = v276.Position + v276.Normal * (v273.size.Y * 0.5);
                    part.CFrame = CFrame.new(live.pos) * live.rot;
                    table.remove(flying, i);
                    v274 = i;
                else
                    live.pos = live.pos + v275;
                    live.rot = live.rot * CFrame.Angles(v273.fly.spin.X * v264, v273.fly.spin.Y * v264, v273.fly.spin.Z * v264);
                    part.CFrame = CFrame.new(live.pos) * live.rot;
                    v274 = i;
                end;
            else
                table.remove(flying, i);
                v274 = i;
            end;
        end;
    end;

    function v243.Advance() -- Line: 596
    end;

    function v243.Seek(p277, p278) -- Line: 598
        -- upvalues: u246 (copy), seekForward (copy), u132 (ref), newPart (ref), Parent (ref), u126 (copy), u133 (ref), ColorSequence_new_ret (ref), NumberSequence_new_ret (ref), u134 (ref), u125 (ref), u236 (copy), u135 (ref), bakeChunk (copy)
        if u246 then
            seekForward(p278);

            return;
        end;

        for _, v in ipairs(u132) do
            local part = v.part;

            if p278 < v.t0 or v.endT <= p278 then
                if part and (part.Parent and part.Transparency ~= 1) then
                    part.Transparency = 1;
                end;
            else
                if not part then
                    part = newPart("SurfaceStripGlow", Vector3.new(v.len, 0.1, v.w * 0.3), v.cf);
                    part.Material = Enum.Material.Neon;
                    part.Color = v.col;
                    part.Parent = Parent;
                    v.part = part;
                end;

                local v279 = p278 - v.t0;
                local v280, v281;

                if v279 < u126.glowIn then
                    local v282 = v279 / u126.glowIn;
                    local v283 = 1 - (1 - v282) * (1 - v282);
                    v280 = 1 + (v.T - 1) * v283;
                    v281 = v.w * (0.3 + 0.7 * v283);
                else
                    local math_clamp_ret = math.clamp((v279 - u126.glowIn) / v.fadeDur, 0, 1);
                    local v284 = math_clamp_ret * math_clamp_ret;
                    v280 = v.T + (1 - v.T) * v284;
                    v281 = u126.shrink and v.w * (1 - 0.75 * v284) or v.w;
                end;

                if part.Transparency ~= v280 then
                    part.Transparency = v280;
                end;

                if math.abs(part.Size.Z - v281) > 0.001 then
                    part.Size = Vector3.new(v.len, 0.1, v281);
                end;
            end;
        end;

        for _, v in ipairs(u133) do
            local part = v.part;

            if p278 < v.t0 or v.endT <= p278 then
                if part and v.fr then
                    v.fr.BackgroundTransparency = 1;
                end;
            else
                if not part then
                    part = newPart("SurfaceStripCore", Vector3.new(v.len, 0.1, v.w * 0.3), v.cf);
                    local SurfaceGui = Instance.new("SurfaceGui");
                    SurfaceGui.Face = Enum.NormalId.Top;
                    SurfaceGui.LightInfluence = 0;
                    SurfaceGui.Brightness = 1;
                    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
                    SurfaceGui.CanvasSize = Vector2.new(32, 32);
                    local Frame = Instance.new("Frame");
                    Frame.Size = UDim2.fromScale(1, 1);
                    Frame.BorderSizePixel = 0;
                    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
                    Frame.BackgroundTransparency = 1;
                    local UIGradient = Instance.new("UIGradient");
                    UIGradient.Color = ColorSequence_new_ret;
                    UIGradient.Transparency = NumberSequence_new_ret;
                    UIGradient.Parent = Frame;
                    Frame.Parent = SurfaceGui;
                    SurfaceGui.Parent = part;
                    part.Parent = Parent;
                    v.part = part;
                    v.sg = SurfaceGui;
                    v.fr = Frame;
                end;

                local v285 = p278 - v.t0;
                local v286, v287, v288;

                if v285 < u126.glowIn then
                    local v289 = v285 / u126.glowIn;
                    local v290 = 1 - (1 - v289) * (1 - v289);
                    v286 = 1 - v290;
                    v287 = 1 + (u126.core - 1) * v290;
                    v288 = v.w * (0.3 + 0.7 * v290);
                else
                    local math_clamp_ret = math.clamp((v285 - u126.glowIn) / u126.glowTime, 0, 1);
                    v286 = math_clamp_ret * math_clamp_ret;
                    v287 = u126.core + (1 - u126.core) * v286;
                    v288 = v.w * (1 - 0.65 * v286);
                end;

                v.fr.BackgroundTransparency = v286;
                v.sg.Brightness = math.max(v287, 1);

                if math.abs(part.Size.Z - v288) > 0.001 then
                    part.Size = Vector3.new(v.len, 0.1, v288);
                end;
            end;
        end;

        for _, v in ipairs(u134) do
            local part = v.part;

            if p278 < v.t0 or v.endT <= p278 then
                if part and (part.Parent and part.Transparency ~= 1) then
                    part.Transparency = 1;
                end;
            else
                if not part then
                    part = newPart("SurfaceStripRock", v.size, v.sunk);
                    part.CastShadow = u125.CastShadow == true;
                    part.Color = v.col;
                    part.Material = v.mat;
                    part.Parent = Parent;
                    v.part = part;
                end;

                local v291 = p278 - v.t0;
                local v292;

                if v291 < v.pop then
                    local v293 = v291 / v.pop;
                    v292 = v.sunk:Lerp(v.final, 1 + 2.70158 * (v293 - 1) ^ 3 + 1.70158 * (v293 - 1) ^ 2);
                else
                    v292 = v.final;
                end;

                if v.fallAt < p278 then
                    local v294 = p278 - v.fallAt;
                    v292 = v292 - Vector3.new(0, 0.5 * u236 * v294 * v294, 0);
                end;

                if part.Transparency ~= 0 then
                    part.Transparency = 0;
                end;

                if part.CFrame ~= v292 then
                    part.CFrame = v292;
                end;
            end;
        end;

        for _, v in ipairs(u135) do
            local part = v.part;

            if p278 < v.t0 or v.endT <= p278 then
                if part and (part.Parent and part.Transparency ~= 1) then
                    part.Transparency = 1;
                end;
            else
                if not v.snaps then
                    bakeChunk(v);
                end;

                if not part then
                    part = newPart("SurfaceStripChunk", v.size, v.snaps[1]);
                    part.CastShadow = u125.CastShadow == true;
                    part.Color = v.col;
                    part.Material = v.mat;
                    part.Parent = Parent;
                    v.part = part;
                end;

                local v295 = (p278 - v.t0) / 0.016666666666666666;
                local v296 = math.floor(v295) + 1;
                local v297;

                if #v.snaps <= v296 then
                    v297 = v.snaps[#v.snaps];
                else
                    v297 = v.snaps[v296]:Lerp(v.snaps[v296 + 1], v295 - math.floor(v295));
                end;

                if part.Transparency ~= 0 then
                    part.Transparency = 0;
                end;

                if part.CFrame ~= v297 then
                    part.CFrame = v297;
                end;
            end;
        end;
    end;

    function v243.Destroy(p298) -- Line: 731
        -- upvalues: u132 (ref), u133 (ref), u134 (ref), u135 (ref)
        for _, v in ipairs({
            u132,
            u133,
            u134,
            u135
        }) do
            for _, v2 in ipairs(v) do
                if v2.part then
                    v2.part:Destroy();
                    v2.part = nil;
                end;
            end;
        end;

        u132 = {};
        u133 = {};
        u134 = {};
        u135 = {};
    end;

    return v243;
end;

function u1.Play(p299) -- Line: 743
    -- upvalues: u1 (copy), RunService (copy)
    local v300 = p299 or {};
    v300.Forward = true;
    local u301 = u1.CreateSim(v300);
    local GetTime = v300.GetTime;
    local os_clock_ret = os.clock();
    shared.__VFXCoreRockTrailActive = shared.__VFXCoreRockTrailActive or {};
    local u302 = "ss_" .. tostring(math.random(1, 2147483647)) .. "_" .. tostring(os.clock());
    local u303 = nil;
    shared.__VFXCoreRockTrailActive[u302] = {
        stop = function() -- Line: 752, Name: stop
            -- upvalues: u303 (ref), u302 (copy), u301 (copy)
            if u303 then
                u303:Disconnect();
                u303 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u302] = nil;
            u301:Destroy();
        end,

        finish = function() -- Line: 757, Name: finish
        end
    };
    u303 = RunService.Heartbeat:Connect(function() -- Line: 758
        -- upvalues: os_clock_ret (copy), GetTime (copy), u301 (copy), u303 (ref), u302 (copy)
        local v304 = os.clock() - os_clock_ret;
        local v305;

        if GetTime then
            local v306;
            v306, v305 = pcall(GetTime);

            if v306 then
                if type(v305) ~= "number" then
                    v305 = v304;
                end;
            else
                v305 = v304;
            end;
        else
            v305 = v304;
        end;

        u301:Seek((math.max(v305, 0)));

        if u301.Length + 0.1 < v305 then
            if u303 then
                u303:Disconnect();
                u303 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u302] = nil;
            u301:Destroy();
        end;
    end);
    u301:Seek(0);

    return u301;
end;

return u1;