-- ModuleScript: NoiseExplosion
-- Path: ReplicatedStorage/RaceGame/KartShared/NoiseExplosion

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local AssetService = game:GetService("AssetService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local u2 = {
    ClusterWidth = 27,
    TexLevels = { {
            Width = 192,
            Height = 96,
            UpTo = 20
        }, {
            Width = 96,
            Height = 48,
            UpTo = 70
        }, {
            Width = 64,
            Height = 32
        } },
    EdgeSoftness = 1.5,
    UpdateRate = 30,
    TexBudget = 3,
    TexFar = 120,
    TexFarther = 320,
    NoiseSets = 4,
    SphereSegments = 32,
    SphereRings = 16,
    GreyBlobs = {
        Freq = 2.3,
        YStretch = 1,
        Octaves = 2
    },
    Holes = {
        Freq = 1.5,
        YStretch = 1,
        Octaves = 2
    },
    Yellow = Color3.fromRGB(241, 219, 93),
    Grey = Color3.fromRGB(50, 52, 60),
    DomeColor = Color3.fromRGB(14, 14, 17),
    LightColor = Color3.fromRGB(255, 110, 60),
    EmberOrange = Color3.fromRGB(255, 100, 18),
    EmberGrey = Color3.fromRGB(70, 70, 78),
    EmberDark = Color3.fromRGB(48, 22, 14),
    DebrisColor = Color3.fromRGB(20, 20, 22),
    Curve = {
        GreyStart = 0.07,
        GreyFull = 0.34,
        GreyPower = 1.25,
        HoleStart = 0.42,
        HolePower = 1.15
    },
    CoreSize = 0.98,
    FireStart = 0.03,
    EmitGap = 0.045,
    FireLife = { 1.15, 1.8 },
    PopTime = 0.1,
    Rings = { {
            Count = 3,
            Ring = 0.22,
            Height = 0.15,
            Size = 0.38
        }, {
            Count = 3,
            Ring = 0.17,
            Height = 0.35,
            Size = 0.36
        }, {
            Count = 2,
            Ring = 0.07,
            Height = 0.55,
            Size = 0.4
        } },
    FireGrow = 1.55,
    FireRise = { 0.08, 0.3 },
    FireSpread = 0.08,
    DomeCount = { 3, 4 },
    DomeSize = { 0.24, 0.33 },
    DomeGrow = 1.6,
    DomeRise = { 0.07, 0.13 },
    DomeLife = { 1.2, 1.8 },
    DomeHoleStart = 0.45,
    PuffCount = { 3, 5 },
    PuffDistance = { 0.75, 1 },
    PuffHeight = { 0.1, 0.5 },
    PuffSize = { 0.06, 0.1 },
    PuffStart = { 0.12, 0.4 },
    PuffLife = { 1, 1.35 },
    PuffGrow = 1.5,
    PuffDrift = 0.15,
    BlastSize = 1,
    BlastHeight = 0.25,
    LightTime = 1.1,
    LightRange = 58,
    LightBrightness = 9,
    ShakePreset = "",
    ShakeRange = 5,
    SoundVolume = 1,
    SoundPitch = { 0.94, 1.06 },
    SoundNear = 40,
    SoundReach = 800,
    BoomVolume = 0.75,
    BoomClose = 0.35,
    BoomFull = 160,
    BoomReach = 2200,
    BoomPitch = 0.62,
    BoomOnset = 0.01,
    BoomMuffle = { 4, -10, -38 },
    SoundSpeed = 1200,
    HeatColors = { Color3.fromRGB(255, 150, 40), Color3.fromRGB(255, 70, 22) },
    HeatDark = Color3.fromRGB(60, 24, 14),
    HeatTime = { 2.4, 3.6 },
    HeatEdge = 1.45,
    HeatWatch = 0.5,
    HeatMax = 120,
    RingTime = { 0.05, 0.95 },
    RingSize = { 0.5, 1.9 },
    RingHeight = 0.06,
    RingTransparency = 0.15,
    RingThickness = 0.12,
    RingThin = 0.05,
    SphereRingChance = 0.45,
    SphereRingColor = Color3.fromRGB(255, 112, 20),
    SphereRingSize = { 1.3, 1.65 },
    SphereRingTime = 0.5,
    SphereRingTilt = 0,
    DebrisCount = { 15, 30 },
    DebrisSize = { 0.02, 0.04 },
    DebrisSpeed = { 1.2, 2.8 },
    DebrisGravity = 0.7,
    DebrisTime = 2.6,
    EmberCount = { 2, 4 },
    EmberAir = { 1.2, 1.8 },
    EmberSize = 0.03,
    EmberTrail = 0.2,
    EmberTrailGrey = 0.25,
    EmberCool = 1.2,
    EmberStay = 1.9,
    PrintStats = false
};
local u3 = {
    CONFIG = u2
};
task.spawn(function() -- Line: 135
    local Sounds = script:FindFirstChild("Sounds");

    if Sounds then
        pcall(function() -- Line: 138
            -- upvalues: Sounds (copy)
            game:GetService("ContentProvider"):PreloadAsync(Sounds:GetChildren());
        end);
    end;
end);
u3.Debug = {
    TimeScale = 1,
    FreezeAt = nil
};
u3.Stats = {
    Redraws = 0,
    AverageMs = 0,
    MaxMs = 0,
    MaxFrameMs = 0
};
local Random_new_ret = Random.new();

local function clamp01(p4: number) -- Line: 151
    return math.clamp(p4, 0, 1);
end;

local function lerp(p5: number, p6: number, p7: number) -- Line: 154
    return p5 + (p6 - p5) * p7;
end;

local function smooth(p8: number, p9: number, p10: number) -- Line: 157
    local math_clamp_ret = math.clamp((p10 - p8) / (p9 - p8), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function easeOut(p11: number) -- Line: 161
    local v12 = 1 - math.clamp(p11, 0, 1);

    return 1 - v12 * v12 * v12;
end;

local function grownAt(p13: number, p14: boolean?) -- Line: 166
    if p14 then
        return p13;
    end;

    local v15 = 1 - math.clamp(p13, 0, 1);

    return (p13 + (1 - v15 * v15 * v15)) / 2;
end;

local function between(p16) -- Line: 169
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p16[1], p16[2]);
end;

local function count(p17) -- Line: 172
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextInteger(p17[1], p17[2]);
end;

local function pack(p18, p19: number) -- Line: 176
    return math.floor(p18.R * 255 + 0.5) + math.floor(p18.G * 255 + 0.5) * 256 + math.floor(p18.B * 255 + 0.5) * 65536 + p19 * 16777216;
end;

local function alongX(p20: vector, p21: vector) -- Line: 180
    local v22 = math.abs(p21.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.fromMatrix(p20, p21, p21:Cross(v22).Unit);
end;

local u23 = nil;

local function folder() -- Line: 186
    -- upvalues: u23 (ref)
    if not (u23 and u23.Parent) then
        local Folder = Instance.new("Folder");
        Folder.Name = "NoiseExplosionFx";
        Folder.Parent = workspace;
        u23 = Folder;
    end;

    return u23;
end;

local function plain(p24: userdata) -- Line: 196
    p24.Anchored = true;
    p24.CanCollide = false;
    p24.CanQuery = false;
    p24.CanTouch = false;
    p24.CastShadow = false;
    p24.TopSurface = Enum.SurfaceType.Smooth;
    p24.BottomSurface = Enum.SurfaceType.Smooth;

    return p24;
end;

local u25 = nil;
local u26 = nil;
local u27 = false;

local function buildField(p28: any, p29: number, p30: number) -- Line: 211
    -- upvalues: Random_new_ret (copy), u2 (copy)
    local v31 = Random_new_ret:NextNumber(-500, 500);
    local v32 = Random_new_ret:NextNumber(-500, 500);
    local v33 = Random_new_ret:NextNumber(-500, 500);
    local v34 = p29 * p30;
    local table_create_ret = table.create(v34, 0);
    local table_create_ret2 = table.create(p30, 0);
    local v35 = (-1 / 0);
    local v36 = (1 / 0);

    for i = 0, p30 - 1 do
        local v37 = 3.141592653589793 * (i + 0.5) / p30;
        local math_sin_ret = math.sin(v37);
        local math_cos_ret = math.cos(v37);
        table_create_ret2[i + 1] = math_sin_ret;
        local v38 = i;

        for i2 = 0, p29 - 1 do
            local v39 = 6.283185307179586 * (i2 + 0.5) / p29;
            local v40 = math_sin_ret * math.cos(v39);
            local v41 = math_sin_ret * math.sin(v39);
            local Freq = p28.Freq;
            local v42 = 1;
            local v43 = 0;

            for i3 = 1, p28.Octaves do
                v43 = v43 + v42 * math.noise(v40 * Freq + v31, math_cos_ret * Freq * p28.YStretch + v32, v41 * Freq + v33);
                v42 = v42 * 0.5;
                Freq = Freq * 2.03;
                local _ = i3;
            end;

            table_create_ret[v38 * p29 + i2 + 1] = v43;
            v36 = math.min(v36, v43);
            v35 = math.max(v35, v43);
        end;
    end;

    local math_max_ret = math.max(v35 - v36, 1e-6);
    local table_create_ret3 = table.create(1024, 0);
    local v44 = 0;

    for i = 0, p30 - 1 do
        local v45 = table_create_ret2[i + 1];
        local v46 = i;

        for i2 = 0, p29 - 1 do
            local v47 = math.floor((table_create_ret[v46 * p29 + i2 + 1] - v36) / math_max_ret * 1024) + 1;
            local math_min_ret = math.min(1024, v47);
            table_create_ret3[math_min_ret] = table_create_ret3[math_min_ret] + v45;
            v44 = v44 + v45;
            local _ = i2;
        end;
    end;

    local table_create_ret4 = table.create(1025, 0);
    local v48 = 0;

    for i = 1, 1024 do
        table_create_ret4[i] = v48 / v44;
        v48 = v48 + table_create_ret3[i];
        local _ = i;
    end;

    table_create_ret4[1025] = 1;
    local table_create_ret5 = table.create(v34, 0);

    for i = 1, v34 do
        local v49 = (table_create_ret[i] - v36) / math_max_ret * 1024;
        local math_floor_ret = math.floor(v49);
        local math_min_ret = math.min(1023, math_floor_ret);
        table_create_ret5[i] = table_create_ret4[math_min_ret + 1] + (table_create_ret4[math_min_ret + 2] - table_create_ret4[math_min_ret + 1]) * math.min(v49 - math_min_ret, 1);
        local _ = i;
    end;

    local buffer_create_ret = buffer.create(v34 * 4);
    local buffer_create_ret2 = buffer.create(v34 * 4);

    for i = 0, p30 - 1 do
        local v50 = math.max(i - 1, 0) * p29;
        local v51 = math.min(i + 1, p30 - 1) * p29;
        local v52 = i;

        for i2 = 0, p29 - 1 do
            local v53 = v52 * p29 + i2;
            local v54 = (table_create_ret5[v52 * p29 + (i2 + 1) % p29 + 1] - table_create_ret5[v52 * p29 + (i2 - 1) % p29 + 1]) / 2;
            local v55 = (table_create_ret5[v51 + i2 + 1] - table_create_ret5[v50 + i2 + 1]) / 2;
            buffer.writef32(buffer_create_ret, v53 * 4, table_create_ret5[v53 + 1]);
            local math_sqrt_ret = math.sqrt(v54 * v54 + v55 * v55);
            local v56 = 1 / (math.max(math_sqrt_ret, 0.00001) * u2.EdgeSoftness);
            buffer.writef32(buffer_create_ret2, v53 * 4, v56);
            local _ = i2;
        end;
    end;

    return {
        n = buffer_create_ret,
        inv = buffer_create_ret2
    };
end;

local function buildSphere() -- Line: 274
    -- upvalues: u2 (copy), AssetService (copy)
    local SphereSegments = u2.SphereSegments;
    local SphereRings = u2.SphereRings;
    local u57 = AssetService:CreateEditableMesh();
    local u58 = {};
    local u59 = {};
    local u60 = {};

    for i = 0, SphereRings do
        u58[i] = {};
        u59[i] = {};
        u60[i] = {};
        local v61 = 3.141592653589793 * i / SphereRings;
        local v62 = i;

        for i2 = 0, SphereSegments do
            local v63 = 6.283185307179586 * i2 / SphereSegments;
            local v64 = math.sin(v61) * math.cos(v63);
            local math_cos_ret = math.cos(v61);
            local v65 = math.sin(v61) * math.sin(v63);
            local Vector3_new_ret = Vector3.new(v64, math_cos_ret, v65);

            if i2 < SphereSegments then
                u58[v62][i2] = u57:AddVertex(Vector3_new_ret * 0.5);
                u59[v62][i2] = u57:AddNormal(Vector3_new_ret);
            else
                u58[v62][i2] = u58[v62][0];
                u59[v62][i2] = u59[v62][0];
            end;

            u60[v62][i2] = u57:AddUV(Vector2.new(i2 / SphereSegments, v62 / SphereRings));
            local _ = i2;
        end;
    end;

    local function tri(p66, p67, p68, p69, p70, p71) -- Line: 294
        -- upvalues: u57 (copy), u58 (copy), u59 (copy), u60 (copy)
        local v72 = u57:AddTriangle(u58[p66][p67], u58[p68][p69], u58[p70][p71]);
        u57:SetFaceNormals(v72, { u59[p66][p67], u59[p68][p69], u59[p70][p71] });
        u57:SetFaceUVs(v72, { u60[p66][p67], u60[p68][p69], u60[p70][p71] });
    end;

    for i = 0, SphereRings - 1 do
        local v73 = i;

        for i2 = 0, SphereSegments - 1 do
            if v73 > 0 then
                tri(v73, i2, v73, i2 + 1, v73 + 1, i2 + 1);
            end;

            local v74;

            if v73 < SphereRings - 1 then
                tri(v73, i2, v73 + 1, i2 + 1, v73 + 1, i2);
                v74 = i2;
            else
                v74 = i2;
            end;
        end;
    end;

    local v75 = AssetService:CreateMeshPartAsync(Content.fromObject(u57), {
        CollisionFidelity = Enum.CollisionFidelity.Box
    });
    v75.Name = "NoiseSphere";
    v75.Material = Enum.Material.SmoothPlastic;
    v75.Color = Color3.new(1, 1, 1);
    v75.Anchored = true;
    v75.CanCollide = false;
    v75.CanQuery = false;
    v75.CanTouch = false;
    v75.CastShadow = false;
    v75.TopSurface = Enum.SurfaceType.Smooth;
    v75.BottomSurface = Enum.SurfaceType.Smooth;

    return v75;
end;

local function ensureAssets() -- Line: 317
    -- upvalues: u27 (ref), u25 (ref), u26 (ref), buildSphere (copy), u2 (copy), buildField (copy)
    while u27 do
        task.wait();
    end;

    if u25 then
        return true;
    end;

    if u26 then
        return false;
    end;

    u27 = true;
    local success, result = pcall(function() -- Line: 327
        -- upvalues: buildSphere (ref), u2 (ref), buildField (ref), u25 (ref)
        local v76 = buildSphere();
        local v77 = {};

        for i, v in u2.TexLevels do
            local v78 = v;
            local v79 = {};

            for i2 = 1, u2.NoiseSets do
                v79[i2] = {
                    hole = buildField(u2.Holes, v78.Width, v78.Height),
                    grey = buildField(u2.GreyBlobs, v78.Width, v78.Height)
                };
                task.wait();
                local _ = i2;
            end;

            v77[i] = v79;
        end;

        u25 = {
            template = v76,
            noise = v77
        };
    end);

    if not success then
        u26 = tostring(result);
        warn("[NoiseExplosion] couldn\'t make the sphere mesh / noise (is Game Settings > Security > Allow Mesh / Image APIs on?): " .. u26);
    end;

    u27 = false;

    return success;
end;

local function destroyUnit(p80) -- Line: 348
    if p80.core then
        p80.core:Destroy();
    end;

    p80.part:Destroy();
    p80.img:Destroy();
end;

local function createUnit(u81: string, p82: number) -- Line: 356
    -- upvalues: ensureAssets (copy), u2 (copy), AssetService (copy), u25 (ref)
    if not ensureAssets() then
        return nil;
    end;

    local Width = u2.TexLevels[p82].Width;
    local Height = u2.TexLevels[p82].Height;
    local u83 = AssetService:CreateEditableImage({
        Size = Vector2.new(Width, Height)
    });

    if not u83 then
        warn("[NoiseExplosion] no EditableImage (out of memory budget?)");

        return nil;
    end;

    local u84 = u25.template:Clone();
    local u85 = {
        core = nil,
        part = u84,
        img = u83,
        buf = buffer.create(Width * Height * 4),
        level = p82,
        n = Width * Height,
        size = Vector2.new(Width, Height)
    };
    local success, result = pcall(function() -- Line: 368
        -- upvalues: AssetService (ref), u83 (copy), u84 (copy), u81 (copy), u2 (ref), u85 (copy)
        local v86 = AssetService:CreateSurfaceAppearanceAsync({
            ColorMap = Content.fromObject(u83)
        });
        v86.AlphaMode = Enum.AlphaMode.Transparency;
        v86.Parent = u84;

        if u81 ~= "fire" then
            return;
        end;

        local SphereReference = script:FindFirstChild("SphereReference");
        local v87;

        if SphereReference and SphereReference:IsA("BasePart") then
            v87 = SphereReference:Clone();
        else
            v87 = Instance.new("Part");
            v87.Shape = Enum.PartType.Ball;
            v87.Material = Enum.Material.Glass;
            local Highlight = Instance.new("Highlight");
            Highlight.FillColor = u2.Yellow;
            Highlight.FillTransparency = 0;
            Highlight.OutlineTransparency = 1;
            Highlight.Parent = v87;
        end;

        v87.Anchored = true;
        v87.CanCollide = false;
        v87.CanQuery = false;
        v87.CanTouch = false;
        v87.CastShadow = false;
        v87.TopSurface = Enum.SurfaceType.Smooth;
        v87.BottomSurface = Enum.SurfaceType.Smooth;
        v87.Name = "FireCore";

        for _, descendant in v87:GetDescendants() do
            if descendant:IsA("Highlight") then
                descendant.DepthMode = Enum.HighlightDepthMode.Occluded;
            end;
        end;

        u85.core = v87;
    end);

    if success then
        return u85;
    end;

    warn("[NoiseExplosion] couldn\'t set a sphere up: " .. tostring(result));

    if u85.core then
        u85.core:Destroy();
    end;

    u85.part:Destroy();
    u85.img:Destroy();

    return nil;
end;

local buffer_readf32 = buffer.readf32;
local buffer_writeu32 = buffer.writeu32;

local function paint(p88: buffer, p89: any, p90: any, p91: number, p92: number, p93: number, p94: number) -- Line: 411
    -- upvalues: buffer_readf32 (copy), buffer_writeu32 (copy)
    local n = p89.n;
    local inv = p89.inv;
    local n2 = p90.n;
    local inv2 = p90.inv;
    local v95 = p93 >= 1;
    local v96 = p93 <= 0;
    local v97 = p92 <= 0;

    for i = 0, p91 - 1 do
        local v98 = i * 4;
        local v99;

        if v95 or v96 then
            v99 = v96 and 0 or 1;
        else
            local v100 = (p93 - buffer_readf32(n2, v98)) * buffer_readf32(inv2, v98) + 0.5;
            v99 = v100 <= 0 and 0 or (v100 >= 1 and 1 or v100);
        end;

        if v99 > 0 and not v97 then
            local v101 = (p92 - buffer_readf32(n, v98)) * buffer_readf32(inv, v98) + 0.5;

            if v101 >= 1 then
                v99 = 0;
            elseif v101 > 0 then
                v99 = v99 * (1 - v101);
            end;
        end;

        buffer_writeu32(p88, v98, p94 + math.floor(v99 * 255 + 0.5) * 16777216);
        local _ = i;
    end;
end;

local u102 = {};
local u103 = nil;
local u104 = {};
local u105 = 0;
local u106 = {
    redraws = 0,
    total = 0,
    max = 0,
    frame = 0,
    maxFrame = 0
};
local u107 = Vector3.new(0, 0, 0);
local u108 = Vector3.new(0, 0, 1);

local function layer(p109: any, p110: number, p111: number, p112: any) -- Line: 440
    table.insert(p109.layers, {
        started = false,
        t0 = p110,
        t1 = p111,
        start = p112.start,
        update = p112.update,
        stop = p112.stop
    });
end;

local function finish() -- Line: 444
    -- upvalues: u3 (copy), u106 (copy), u2 (copy)
    local Stats = u3.Stats;
    Stats.Redraws = u106.redraws;
    Stats.AverageMs = u106.redraws <= 0 and 0 or u106.total / u106.redraws * 1000;
    Stats.MaxMs = u106.max * 1000;
    Stats.MaxFrameMs = u106.maxFrame * 1000;

    if u2.PrintStats then
        print(string.format("[NoiseExplosion] %d texture redraws: %.3f ms each on average, %.3f ms worst, %.3f ms worst frame", Stats.Redraws, Stats.AverageMs, Stats.MaxMs, Stats.MaxFrameMs));
    end;
end;

local function step(p113: number) -- Line: 455
    -- upvalues: u3 (copy), u104 (copy), u106 (copy), u107 (ref), u108 (ref), u102 (copy), finish (copy), u2 (copy), u103 (ref)
    local Debug = u3.Debug;
    table.clear(u104);
    u106.frame = 0;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local CFrame2 = workspace_CurrentCamera.CFrame;
        u107 = CFrame2.Position;
        u108 = CFrame2.LookVector;
    end;

    for i = #u102, 1, -1 do
        local v114 = u102[i];
        local v115 = math.min(p113, 0.1) * Debug.TimeScale * (v114.speed or 1);

        if Debug.FreezeAt and v114.t + v115 > Debug.FreezeAt then
            v115 = math.max(Debug.FreezeAt - v114.t, 0);
        end;

        v114.t = v114.t + v115;
        local t = v114.t;
        local layers = v114.layers;
        local v116 = i;

        for i2 = #layers, 1, -1 do
            local v117 = layers[i2];
            local v118;

            if v117.t1 <= t then
                if v117.stop then
                    v117.stop();
                end;

                layers[i2] = layers[#layers];
                layers[#layers] = nil;
                v118 = i2;
            elseif v117.t0 <= t then
                if not (v117.started or v117.start ~= nil and v117.start() == false) then
                    v117.started = true;
                end;

                if v117.started and v117.update then
                    v117.update(t - v117.t0, (t - v117.t0) / (v117.t1 - v117.t0), v115);
                    v118 = i2;
                else
                    v118 = i2;
                end;
            else
                v118 = i2;
            end;
        end;

        if #layers == 0 then
            table.remove(u102, v116);
            finish();
        end;
    end;

    if #u104 > 0 then
        table.sort(u104, function(p119, p120) -- Line: 497
            return p119.overdue > p120.overdue;
        end);
        local v121 = u2.TexBudget / 1000;
        local os_clock_ret = os.clock();

        for _, v in u104 do
            local os_clock_ret2 = os.clock();

            if v121 < os_clock_ret2 - os_clock_ret then
                break;
            end;

            if v.redraw() then
                local v122 = os.clock() - os_clock_ret2;
                local v123 = u106;
                v123.redraws = v123.redraws + 1;
                local v124 = u106;
                v124.total = v124.total + v122;
                u106.max = math.max(u106.max, v122);
            end;
        end;

        u106.frame = os.clock() - os_clock_ret;
    end;

    u106.maxFrame = math.max(u106.maxFrame, u106.frame);

    if #u102 == 0 and u103 then
        u103:Disconnect();
        u103 = nil;
    end;
end;

local function levelFor(p125: boolean?, p126: vector?) -- Line: 523
    -- upvalues: u2 (copy), u105 (ref)
    local TexLevels = u2.TexLevels;
    local v127 = #TexLevels;

    if not p125 then
        for i, v in TexLevels do
            if not v.UpTo or u105 <= v.UpTo then
                v127 = i;
                break;
            end;
        end;
    end;

    if p126 then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v128 = not workspace_CurrentCamera and 0 or (p126 - workspace_CurrentCamera.CFrame.Position).Magnitude;
        local math_min_ret = math.min(u2.TexFarther < v128 and 3 or (u2.TexFar < v128 and 2 or 1), #TexLevels);
        v127 = math.max(v127, math_min_ret);
    end;

    return v127;
end;

local function addSphere(p129, u130) -- Line: 543
    -- upvalues: u105 (ref), levelFor (copy), createUnit (copy), Random_new_ret (copy), u2 (copy), paint (copy), u25 (ref), u23 (ref), u107 (ref), u108 (ref), u104 (copy)
    local u131 = nil;
    local u132 = false;
    local u133 = u130.kind == "fire";
    u105 = u105 + 1;
    local u134 = levelFor(u130.small, u130.pos);
    task.spawn(function() -- Line: 549
        -- upvalues: createUnit (ref), u130 (copy), u134 (copy), u132 (ref), u131 (ref)
        local v135 = createUnit(u130.kind, u134);

        if not (v135 and u132) then
            u131 = v135;

            return;
        end;

        if v135.core then
            v135.core:Destroy();
        end;

        v135.part:Destroy();
        v135.img:Destroy();
    end);
    local u136 = nil;
    local u137 = CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), 0) * CFrame.Angles(Random_new_ret:NextNumber(-0.25, 0.25), 0, Random_new_ret:NextNumber(-0.25, 0.25));
    local Curve = u2.Curve;
    local v138 = u130.colour or u2.Grey;
    local u139 = math.floor(v138.R * 255 + 0.5) + math.floor(v138.G * 255 + 0.5) * 256 + math.floor(v138.B * 255 + 0.5) * 65536 + 0;
    local u140 = 0;
    local u141 = 0;
    local u142 = 0;
    local u143 = -1;
    local u144 = -1;
    local u145 = {
        overdue = 0,
        every = 1
    };

    function u145.redraw() -- Line: 565
        -- upvalues: u140 (ref), u141 (ref), u145 (copy), u2 (ref), u130 (copy), Curve (copy), u142 (ref), u133 (copy), u143 (ref), u144 (ref), paint (ref), u131 (ref), u136 (ref), u139 (copy)
        u140 = u141 + u145.every / u2.UpdateRate;
        local v146 = u130.holeStart or Curve.HoleStart;
        local v147 = math.clamp((u142 - v146) / (1 - v146), 0, 1) ^ Curve.HolePower;
        local v148 = not u133 and 1 or math.clamp((u142 - Curve.GreyStart) / (Curve.GreyFull - Curve.GreyStart), 0, 1) ^ Curve.GreyPower;

        if v147 == u143 and v148 == u144 then
            return false;
        end;

        u143 = v147;
        u144 = v148;
        paint(u131.buf, u136.hole, u136.grey, u131.n, v147, v148, u139);
        u131.img:WritePixelsBuffer(Vector2.zero, u131.size, u131.buf);

        if u131.core and v148 >= 1 then
            u131.core:Destroy();
            u131.core = nil;
        end;

        return true;
    end;

    local v158 = {
        start = function() -- Line: 584, Name: start
            -- upvalues: u131 (ref), u136 (ref), u25 (ref), Random_new_ret (ref), u2 (ref)
            if not u131 then
                return false;
            end;

            u136 = u25.noise[u131.level][Random_new_ret:NextInteger(1, u2.NoiseSets)];

            return true;
        end,

        update = function(p149, p150) -- Line: 591, Name: update
            -- upvalues: u131 (ref), u130 (copy), u2 (ref), u137 (copy), u23 (ref), u141 (ref), u142 (ref), u140 (ref), u107 (ref), u108 (ref), u145 (copy), u104 (ref)
            local part = u131.part;
            local v151;

            if u130.steady then
                v151 = p150;
            else
                local v152 = 1 - math.clamp(p150, 0, 1);
                v151 = (p150 + (1 - v152 * v152 * v152)) / 2;
            end;

            local size = u130.size;
            local v153 = 1 - math.clamp(p149 / u2.PopTime, 0, 1);
            local v154 = size * ((1 - v153 * v153 * v153) * 0.7 + 0.3) * ((u130.grow - 1) * v151 + 1);
            part.Size = Vector3.new(v154, v154, v154);
            part.CFrame = CFrame.new(u130.pos + u130.rise * v151) * u137;

            if not part.Parent then
                if not (u23 and u23.Parent) then
                    local Folder = Instance.new("Folder");
                    Folder.Name = "NoiseExplosionFx";
                    Folder.Parent = workspace;
                    u23 = Folder;
                end;

                part.Parent = u23;
            end;

            local core = u131.core;

            if core then
                local v155 = v154 * u2.CoreSize;
                core.Size = Vector3.new(v155, v155, v155);
                core.CFrame = part.CFrame;

                if not core.Parent then
                    if not (u23 and u23.Parent) then
                        local Folder = Instance.new("Folder");
                        Folder.Name = "NoiseExplosionFx";
                        Folder.Parent = workspace;
                        u23 = Folder;
                    end;

                    core.Parent = u23;
                end;
            end;

            u141 = p149;
            u142 = p150;

            if u140 <= p149 then
                local v156 = u130.pos + u130.rise * v151 - u107;

                if v156:Dot(u108) > -v154 then
                    local Magnitude = v156.Magnitude;
                    u145.every = u2.TexFarther < Magnitude and 3 or (u2.TexFar < Magnitude and 2 or 1);
                    u145.overdue = p149 - u140;
                    table.insert(u104, u145);
                end;
            end;
        end,

        stop = function() -- Line: 620, Name: stop
            -- upvalues: u132 (ref), u105 (ref), u131 (ref)
            u132 = true;
            u105 = u105 - 1;

            if u131 then
                local v157 = u131;

                if v157.core then
                    v157.core:Destroy();
                end;

                v157.part:Destroy();
                v157.img:Destroy();
            end;
        end
    };
    table.insert(p129.layers, {
        started = false,
        t0 = u130.t0,
        t1 = u130.t0 + u130.life,
        start = v158.start,
        update = v158.update,
        stop = v158.stop
    });
end;

local Ring = script:FindFirstChild("Ring");

local function addRingAt(p159: any, p160: number, p161: number, u162, u163: number, u164: number, u165: number, u166: number, u167: number?, p168, u169: function?) -- Line: 632
    -- upvalues: Ring (copy), u23 (ref)
    if not (Ring and Ring:IsA("BasePart")) then
        return;
    end;

    local u170 = Ring:Clone();
    u170.Anchored = true;
    u170.CanCollide = false;
    u170.CanQuery = false;
    u170.CanTouch = false;
    u170.CastShadow = false;
    u170.TopSurface = Enum.SurfaceType.Smooth;
    u170.BottomSurface = Enum.SurfaceType.Smooth;
    u170.Name = p168 and "SphereRing" or "ShockwaveRing";

    if p168 then
        u170.Material = Enum.Material.Neon;
        u170.Color = p168;
    end;

    local v178 = {
        update = function(p171, p172) -- Line: 643, Name: update
            -- upvalues: u163 (copy), u164 (copy), u170 (copy), u165 (copy), u166 (copy), u169 (copy), u162 (copy), u167 (copy), u23 (ref)
            local v173 = u163;
            local v174 = v173 + (u164 - v173) * p172;
            local math_max_ret = math.max(u165 * ((u166 - 1) * p172 + 1), 0.01);
            u170.Size = Vector3.new(math_max_ret, v174, v174);
            local v175;

            if u169 then
                v175 = u162 + u169(p171);
            else
                v175 = u162;
            end;

            u170.CFrame = v175;
            local v176;

            if u167 then
                local v177 = u167;
                v176 = v177 + (1 - v177) * p172 ^ 1.5;
            else
                v176 = 0;
            end;

            u170.Transparency = v176;

            if not (u23 and u23.Parent) then
                local Folder = Instance.new("Folder");
                Folder.Name = "NoiseExplosionFx";
                Folder.Parent = workspace;
                u23 = Folder;
            end;

            u170.Parent = u23;
        end,

        stop = function() -- Line: 650, Name: stop
            -- upvalues: u170 (copy)
            u170:Destroy();
        end
    };
    table.insert(p159.layers, {
        started = false,
        t0 = p160,
        t1 = p161,
        start = v178.start,
        update = v178.update,
        stop = v178.stop
    });
end;

local function addCluster(p179: any, u180: vector, p181: number, p182: number?) -- Line: 656
    -- upvalues: Random_new_ret (copy), u2 (copy), addSphere (copy), addRingAt (copy)
    local v183 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local math_clamp_ret = math.clamp(p182 or 0, 0, 1);
    local u184 = 1 + Random_new_ret:NextNumber(-0.3, 0.45) * math_clamp_ret;
    local u185 = 1 + Random_new_ret:NextNumber(-0.2, 0.3) * math_clamp_ret;
    local v186 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local math_cos_ret = math.cos(v186);
    local math_sin_ret = math.sin(v186);
    local u187 = Vector3.new(math_cos_ret, 0, math_sin_ret) * (Random_new_ret:NextNumber(0, 0.55) * math_clamp_ret);

    local function at(p188: number, p189: number, p190: number) -- Line: 664
        -- upvalues: u184 (copy), u180 (copy), u185 (copy), u187 (copy)
        local v191 = math.max(p190, 0) * u184;
        local v192 = math.cos(p188) * p189 * u185;

        if p190 >= 0 then
            p190 = v191;
        end;

        local v193 = math.sin(p188) * p189 * u185;

        return u180 + Vector3.new(v192, p190, v193) + u187 * v191;
    end;

    local FireStart = u2.FireStart;
    local DomeCount = u2.DomeCount;

    for i = 1, Random_new_ret:NextInteger(DomeCount[1], DomeCount[2]) do
        local v194 = v183 + 0.6 + i * 2.4 + Random_new_ret:NextNumber(-0.35, 0.35);
        local v195 = {
            kind = "smoke",
            steady = true,
            t0 = FireStart
        };
        local DomeLife = u2.DomeLife;
        v195.life = Random_new_ret:NextNumber(DomeLife[1], DomeLife[2]);
        local v196 = Random_new_ret:NextNumber(0.3, 0.38) * p181;
        local v197 = p181 * -0.01;
        local v198 = math.max(v197, 0) * u184;
        local v199 = math.cos(v194) * v196 * u185;

        if v197 >= 0 then
            v197 = v198;
        end;

        local v200 = math.sin(v194) * v196 * u185;
        v195.pos = u180 + Vector3.new(v199, v197, v200) + u187 * v198;
        local DomeSize = u2.DomeSize;
        v195.size = Random_new_ret:NextNumber(DomeSize[1], DomeSize[2]) * p181;
        v195.grow = u2.DomeGrow;
        local DomeRise = u2.DomeRise;
        v195.rise = Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(DomeRise[1], DomeRise[2]) * p181;
        v195.colour = u2.DomeColor;
        v195.holeStart = u2.DomeHoleStart;
        addSphere(p179, v195);
        FireStart = FireStart + u2.EmitGap / 2;
        local _ = i;
    end;

    local v201 = {};
    local v202 = 0;

    for i, v in u2.Rings do
        local Count = v.Count;

        if math_clamp_ret > 0 and Random_new_ret:NextNumber() < math_clamp_ret * 0.6 then
            local v203 = Count + Random_new_ret:NextInteger(-1, 1);
            Count = math.max(1, v203);
        end;

        local v204 = i;
        local v205 = v;

        for i2 = 1, Count do
            local v206 = v205.Height + Random_new_ret:NextNumber(-0.03, 0.03);
            v202 = math.max(v202, v206);
            local v207 = {
                angle = v183 + v204 * 1.1 + (i2 - 1) * 2 * 3.141592653589793 / Count + Random_new_ret:NextNumber(-0.3, 0.3),
                radius = v205.Ring * Random_new_ret:NextNumber(0.85, 1.15),
                height = v206,
                size = v205.Size * Random_new_ret:NextNumber(0.9 - math_clamp_ret * 0.15, math_clamp_ret * 0.2 + 1.1)
            };
            table.insert(v201, v207);
            local _ = i2;
        end;
    end;

    table.sort(v201, function(p208, p209) -- Line: 696
        return p208.height < p209.height;
    end);

    for i, v in v201 do
        local math_cos_ret2 = math.cos(v.angle);
        local math_sin_ret2 = math.sin(v.angle);
        local Vector3_new_ret = Vector3.new(math_cos_ret2, 0, math_sin_ret2);
        local v210 = u2.FireLife[1];
        local v211 = u2.FireLife[2];
        local v212 = (i - 1) / math.max(#v201 - 1, 1);
        local u213 = (v210 + (v211 - v210) * v212) * Random_new_ret:NextNumber(0.94, 1.06);
        local angle = v.angle;
        local v214 = v.radius * p181;
        local v215 = v.height * p181;
        local v216 = math.max(v215, 0) * u184;
        local v217 = math.cos(angle) * v214 * u185;

        if v215 >= 0 then
            v215 = v216;
        end;

        local v218 = math.sin(angle) * v214 * u185;
        local v219 = u180 + Vector3.new(v217, v215, v218) + u187 * v216;
        local v220 = u2.FireRise[1];
        local u221 = Vector3.new(0, 1, 0) * (v220 + (u2.FireRise[2] - v220) * (v.height / v202)) * p181 + Vector3_new_ret * u2.FireSpread * p181;
        addSphere(p179, {
            kind = "fire",
            t0 = FireStart,
            life = u213,
            pos = v219,
            size = v.size * p181,
            grow = u2.FireGrow,
            rise = u221
        });

        if Random_new_ret:NextNumber() < u2.SphereRingChance then
            local math_rad_ret = math.rad(u2.SphereRingTilt);
            local UpVector = CFrame.Angles(Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret), 0, Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret)).UpVector;
            local v222 = FireStart + u2.SphereRingTime;
            local v223 = math.abs(UpVector.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
            addRingAt(p179, FireStart, v222, CFrame.fromMatrix(v219, UpVector, UpVector:Cross(v223).Unit), v.size * p181 * u2.SphereRingSize[1], v.size * p181 * u2.SphereRingSize[2], u2.RingThickness * p181, 0, nil, u2.SphereRingColor, function(p224) -- Line: 711
                -- upvalues: u221 (copy), u213 (copy)
                local v225 = p224 / u213;
                local v226 = 1 - math.clamp(v225, 0, 1);

                return u221 * ((v225 + (1 - v226 * v226 * v226)) / 2);
            end);
        end;

        FireStart = FireStart + u2.EmitGap;
    end;

    local PuffCount = u2.PuffCount;

    for i = 1, Random_new_ret:NextInteger(PuffCount[1], PuffCount[2]) do
        local v227 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret2 = math.cos(v227);
        local math_sin_ret2 = math.sin(v227);
        local Vector3_new_ret = Vector3.new(math_cos_ret2, 0, math_sin_ret2);
        local v228 = {
            kind = "fire",
            small = true
        };
        local PuffStart = u2.PuffStart;
        v228.t0 = Random_new_ret:NextNumber(PuffStart[1], PuffStart[2]);
        local PuffLife = u2.PuffLife;
        v228.life = Random_new_ret:NextNumber(PuffLife[1], PuffLife[2]);
        local PuffDistance = u2.PuffDistance;
        local v229 = Random_new_ret:NextNumber(PuffDistance[1], PuffDistance[2]) * p181;
        local PuffHeight = u2.PuffHeight;
        local v230 = Random_new_ret:NextNumber(PuffHeight[1], PuffHeight[2]) * p181;
        local v231 = math.max(v230, 0) * u184;
        local v232 = math.cos(v227) * v229 * u185;

        if v230 >= 0 then
            v230 = v231;
        end;

        local v233 = math.sin(v227) * v229 * u185;
        v228.pos = u180 + Vector3.new(v232, v230, v233) + u187 * v231;
        local PuffSize = u2.PuffSize;
        v228.size = Random_new_ret:NextNumber(PuffSize[1], PuffSize[2]) * p181;
        v228.grow = u2.PuffGrow;
        v228.rise = Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(0.05, 0.15) * p181 + Vector3_new_ret * u2.PuffDrift * p181;
        addSphere(p179, v228);
        local _ = i;
    end;
end;

local function scaled(p234: userdata, p235: number) -- Line: 729
    local v236 = {};

    for _, v in p234.Keypoints do
        table.insert(v236, NumberSequenceKeypoint.new(v.Time, v.Value * p235, v.Envelope * p235));
    end;

    return NumberSequence.new(v236);
end;

local function addBlast(p237: any, p238: vector, p239: number) -- Line: 737
    -- upvalues: u2 (copy), u3 (copy), scaled (copy)
    local BlastVFX = script:FindFirstChild("BlastVFX");
    local u240;

    if BlastVFX and BlastVFX:IsA("Attachment") then
        u240 = BlastVFX:Clone();
    else
        u240 = Instance.new("Attachment");
    end;

    u240.Name = "NoiseExplosionBlast";
    u240.Position = p238 + Vector3.new(0, 1, 0) * u2.BlastHeight * p239;
    u240.Parent = workspace.Terrain;
    local v241 = p239 / u2.ClusterWidth * u2.BlastSize;
    local math_clamp_ret = math.clamp(u3.Debug.TimeScale, 0.01, 1);
    local u242 = {};

    for _, child in u240:GetChildren() do
        if child:IsA("ParticleEmitter") then
            child.Enabled = false;
            child.Size = scaled(child.Size, v241);
            child.Speed = NumberRange.new(child.Speed.Min * v241, child.Speed.Max * v241);
            child.Acceleration = child.Acceleration * v241;
            child.TimeScale = math_clamp_ret;
            local v243 = (p237.life or 1) * (p237.particleLife or 1);

            if v243 ~= 1 then
                child.Lifetime = NumberRange.new(child.Lifetime.Min * v243, child.Lifetime.Max * v243);
            end;

            local v244 = {
                emitter = child,
                at = child:GetAttribute("EmitDelay") or 0,
                count = child:GetAttribute("EmitCount") or 1
            };
            table.insert(u242, v244);
        end;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = u2.LightColor;
    PointLight.Range = math.min(u2.LightRange * p239 / u2.ClusterWidth, 60);
    PointLight.Brightness = u2.LightBrightness;
    PointLight.Shadows = false;
    PointLight.Parent = u240;
    local v248 = {
        update = function(p245, p246) -- Line: 767, Name: update
            -- upvalues: PointLight (copy), u2 (ref), u242 (copy)
            PointLight.Brightness = u2.LightBrightness * (1 - p246) ^ 1.5;

            for i = #u242, 1, -1 do
                local v247;

                if u242[i].at <= p245 then
                    u242[i].emitter:Emit(u242[i].count);
                    table.remove(u242, i);
                    v247 = i;
                else
                    v247 = i;
                end;
            end;
        end,

        stop = function() -- Line: 776, Name: stop
            -- upvalues: u240 (copy)
            u240:Destroy();
        end
    };
    table.insert(p237.layers, {
        t0 = 0,
        started = false,
        t1 = u2.LightTime,
        start = v248.start,
        update = v248.update,
        stop = v248.stop
    });
end;

local function shake(p249: vector, p250: number) -- Line: 782
    -- upvalues: u2 (copy)
    if u2.ShakePreset == "" then
        return;
    end;

    local Modules = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):FindFirstChild("Modules");

    if Modules then
        Modules = Modules:FindFirstChild("CameraShakeController");
    end;

    if Modules then
        local success, result = pcall(require, Modules);

        if success then
            result.Play(u2.ShakePreset, p249, u2.ShakeRange * p250);
        end;
    end;
end;

local function addRing(p251: any, p252: vector, p253: number) -- Line: 796
    -- upvalues: addRingAt (copy), u2 (copy)
    addRingAt(p251, u2.RingTime[1], u2.RingTime[2], CFrame.fromMatrix(p252 + Vector3.new(0, 1, 0) * u2.RingHeight * p253, Vector3.new(0, 1, 0), (Vector3.new(0, 1, 0)):Cross(Vector3.new(1, 0, 0)).Unit), u2.RingSize[1] * p253, u2.RingSize[2] * p253, u2.RingThickness * p253, u2.RingThin, u2.RingTransparency);
end;

local u254 = {
    [Enum.Material.Neon] = true,
    [Enum.Material.ForceField] = true,
    [Enum.Material.Glass] = true
};

local function surfaceOf(p255) -- Line: 802
    -- upvalues: u2 (copy), u254 (copy)
    if not p255 then
        return {
            variant = "",
            material = Enum.Material.SmoothPlastic,
            colour = u2.DebrisColor
        };
    end;

    local Instance2 = p255.Instance;
    local v256;

    if u254[p255.Material] then
        v256 = Enum.Material.SmoothPlastic;
    else
        v256 = p255.Material;
    end;

    if not Instance2:IsA("Terrain") then
        return {
            material = v256,
            variant = Instance2.MaterialVariant,
            colour = Instance2.Color
        };
    end;

    local success, result = pcall(Instance2.GetMaterialColor, Instance2, p255.Material);
    local v257 = {
        variant = "",
        material = v256
    };

    if not success then
        result = u2.DebrisColor;
    end;

    v257.colour = result;

    return v257;
end;

local function dress(u258: userdata, u259: any) -- Line: 814
    u258.Color = u259.colour;
    pcall(function() -- Line: 816
        -- upvalues: u258 (copy), u259 (copy)
        u258.Material = u259.material;
        u258.MaterialVariant = u259.variant;
    end);
end;

local function worldParams() -- Line: 822
    -- upvalues: u23 (ref), Players (copy)
    local v260 = {};

    if not (u23 and u23.Parent) then
        local Folder = Instance.new("Folder");
        Folder.Name = "NoiseExplosionFx";
        Folder.Parent = workspace;
        u23 = Folder;
    end;

    v260[1] = u23;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v260, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v260;
    RaycastParams_new_ret.RespectCanCollide = true;
    RaycastParams_new_ret.IgnoreWater = true;

    return RaycastParams_new_ret;
end;

local function addDebris(p261: any, p262: vector, p263: number, u264: userdata, u265: any) -- Line: 837
    -- upvalues: u2 (copy), Random_new_ret (copy), u23 (ref)
    local Vector3_new_ret = Vector3.new(0, -workspace.Gravity * u2.DebrisGravity, 0);
    local DebrisCount = u2.DebrisCount;
    local u266 = {};

    for i = 1, Random_new_ret:NextInteger(DebrisCount[1], DebrisCount[2]) do
        local DebrisSize = u2.DebrisSize;
        local v267 = Random_new_ret:NextNumber(DebrisSize[1], DebrisSize[2]) * p263;
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Name = "Debris";
        Part.Color = u265.colour;
        pcall(function() -- Line: 816
            -- upvalues: Part (copy), u265 (copy)
            Part.Material = u265.material;
            Part.MaterialVariant = u265.variant;
        end);
        Part.Size = Vector3.new(v267, v267, v267);
        local v268 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v269 = Random_new_ret:NextNumber(15, 75);
        local math_rad_ret = math.rad(v269);
        local v270 = math.cos(v268) * math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        local v271 = math.sin(v268) * math.cos(math_rad_ret);
        local Vector3_new_ret2 = Vector3.new(v270, math_sin_ret, v271);
        local v272 = {
            hops = 0,
            part = Part,
            half = v267 / 2,
            size = v267,
            pos = p262 + Vector3.new(0, 1, 0) * (v267 + 0.1) + Vector3_new_ret2 * 0.1 * p263
        };
        local DebrisSpeed = u2.DebrisSpeed;
        v272.vel = Vector3_new_ret2 * Random_new_ret:NextNumber(DebrisSpeed[1], DebrisSpeed[2]) * p263;
        v272.rot = CFrame.Angles(Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28));
        v272.spin = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(4, 14);
        u266[i] = v272;
        local _ = i;
    end;

    local u273 = {};
    local u274 = {};
    local v283 = {
        start = function() -- Line: 858, Name: start
            -- upvalues: u266 (copy), u23 (ref)
            for _, v in u266 do
                v.part.CFrame = CFrame.new(v.pos) * v.rot;
                local part = v.part;

                if not (u23 and u23.Parent) then
                    local Folder = Instance.new("Folder");
                    Folder.Name = "NoiseExplosionFx";
                    Folder.Parent = workspace;
                    u23 = Folder;
                end;

                part.Parent = u23;
            end;

            return true;
        end,

        update = function(p275, p276, p277) -- Line: 865, Name: update
            -- upvalues: u273 (copy), u274 (copy), u266 (copy), Vector3_new_ret (copy), u264 (copy)
            table.clear(u273);
            table.clear(u274);
            local math_clamp_ret = math.clamp((p276 - 0.85) / 0.15000000000000002, 0, 1);
            local v278 = 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);

            for _, v in u266 do
                if v.hops < 2 and p277 > 0 then
                    v.vel = v.vel + Vector3_new_ret * p277;
                    local v279 = v.vel * p277;
                    local v280;

                    if v.vel.Y < 0 then
                        v280 = workspace:Raycast(v.pos, v279 + v279.Unit * v.half, u264);
                    else
                        v280 = nil;
                    end;

                    if v280 then
                        v.hops = v.hops + 1;
                        v.pos = v280.Position + v280.Normal * v.half;
                        v.vel = (v.vel - 2 * v.vel:Dot(v280.Normal) * v280.Normal) * 0.28;
                        v.spin = v.spin * 0.3;
                    else
                        v.pos = v.pos + v279;
                    end;

                    v.rot = v.rot * CFrame.Angles(v.spin.X * p277, v.spin.Y * p277, v.spin.Z * p277);
                    table.insert(u273, v.part);
                    local v281 = CFrame.new(v.pos) * v.rot;
                    table.insert(u274, v281);
                end;

                if v278 < 1 then
                    local v282 = v.size * v278;
                    v.part.Size = Vector3.new(v282, v282, v282);
                end;
            end;

            if #u273 > 0 then
                workspace:BulkMoveTo(u273, u274, Enum.BulkMoveMode.FireCFrameChanged);
            end;
        end,

        stop = function() -- Line: 895, Name: stop
            -- upvalues: u266 (copy)
            for _, v in u266 do
                v.part:Destroy();
            end;
        end
    };
    table.insert(p261.layers, {
        t0 = 0,
        started = false,
        t1 = u2.DebrisTime,
        start = v283.start,
        update = v283.update,
        stop = v283.stop
    });
end;

local function addEmbers(p284: any, p285: vector, p286: number, u287: userdata, u288: any) -- Line: 903
    -- upvalues: u2 (copy), Random_new_ret (copy), u23 (ref)
    local Vector3_new_ret = Vector3.new(0, p286 * -4.2, 0);
    local EmberCount = u2.EmberCount;

    for i = 1, Random_new_ret:NextInteger(EmberCount[1], EmberCount[2]) do
        local EmberAir = u2.EmberAir;
        local v289 = Random_new_ret:NextNumber(EmberAir[1], EmberAir[2]);
        local v290 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v290);
        local math_sin_ret = math.sin(v290);
        local u291 = Vector3.new(math_cos_ret, 0, math_sin_ret) * Random_new_ret:NextNumber(0.35, 0.75) * p286 - Vector3_new_ret * v289 / 2;
        local u292 = p285 + Vector3.new(0, 0.2, 0) * p286;
        local u293 = u2.EmberSize * p286;
        local u294 = u293 / 2;
        local CFrame_Angles_ret = CFrame.Angles(Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28));
        local u295 = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(3, 9);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Name = "Ember";
        Part.Material = Enum.Material.Neon;
        Part.Color = u2.EmberOrange;
        Part.Size = Vector3.new(u293, u293, u293);
        local Attachment = Instance.new("Attachment");
        local Attachment2 = Instance.new("Attachment");
        local Vector3_new_ret2 = Vector3.new(0, u294, 0);
        local Vector3_new_ret3 = Vector3.new(0, -u294, 0);
        Attachment.Position = Vector3_new_ret2;
        Attachment2.Position = Vector3_new_ret3;
        Attachment.Parent = Part;
        Attachment2.Parent = Part;
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.FaceCamera = true;
        Trail.Lifetime = u2.EmberTrail;
        Trail.MinLength = 0;
        Trail.LightEmission = 0.25;
        Trail.LightInfluence = 0;
        Trail.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, u2.EmberOrange),
            ColorSequenceKeypoint.new(u2.EmberTrailGrey * 0.35, u2.EmberOrange),
            ColorSequenceKeypoint.new(u2.EmberTrailGrey, u2.EmberGrey),
            ColorSequenceKeypoint.new(1, u2.EmberGrey)
        });
        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1) });
        Trail.WidthScale = NumberSequence.new(1, 0.2);
        Trail.Parent = Part;
        local u296 = 0;
        local u297 = nil;
        local u298 = false;
        local v307 = {
            start = function() -- Line: 938, Name: start
                -- upvalues: Part (copy), u292 (ref), CFrame_Angles_ret (ref), u23 (ref)
                Part.CFrame = CFrame.new(u292) * CFrame_Angles_ret;

                if not (u23 and u23.Parent) then
                    local Folder = Instance.new("Folder");
                    Folder.Name = "NoiseExplosionFx";
                    Folder.Parent = workspace;
                    u23 = Folder;
                end;

                Part.Parent = u23;

                return true;
            end,

            update = function(p299, p300, p301) -- Line: 943, Name: update
                -- upvalues: u296 (ref), u291 (ref), Vector3_new_ret (copy), u292 (ref), u294 (copy), u287 (copy), u297 (ref), u295 (ref), CFrame_Angles_ret (ref), Part (copy), u298 (ref), u2 (ref), u288 (copy), Trail (copy), u293 (copy)
                if u296 < 2 and p301 > 0 then
                    u291 = u291 + Vector3_new_ret * p301;
                    local v302 = u291 * p301;
                    local v303;

                    if u291.Y < 0 then
                        v303 = workspace:Raycast(u292, v302 + v302.Unit * u294, u287);
                    else
                        v303 = nil;
                    end;

                    if v303 then
                        u296 = u296 + 1;
                        u297 = u297 or p299;
                        u292 = v303.Position + v303.Normal * u294;
                        u291 = (u291 - 2 * u291:Dot(v303.Normal) * v303.Normal) * 0.25;
                        u295 = u295 * 0.3;
                    else
                        u292 = u292 + v302;
                    end;

                    CFrame_Angles_ret = CFrame_Angles_ret * CFrame.Angles(u295.X * p301, u295.Y * p301, u295.Z * p301);
                    Part.CFrame = CFrame.new(u292) * CFrame_Angles_ret;
                end;

                if u297 and not u298 then
                    local math_clamp_ret = math.clamp((p299 - u297) / u2.EmberCool, 0, 1);

                    if math_clamp_ret < 0.6 then
                        Part.Color = u2.EmberOrange:Lerp(u2.EmberDark, math_clamp_ret / 0.6);
                    else
                        if Part.Material == Enum.Material.Neon then
                            local u304 = Part;
                            local u305 = u288;
                            u304.Color = u305.colour;
                            pcall(function() -- Line: 816
                                -- upvalues: u304 (copy), u305 (copy)
                                u304.Material = u305.material;
                                u304.MaterialVariant = u305.variant;
                            end);
                            Trail.Enabled = false;
                        end;

                        Part.Color = u2.EmberDark:Lerp(u288.colour, (math_clamp_ret - 0.6) / 0.4);
                        u298 = math_clamp_ret >= 1;
                    end;
                end;

                local math_clamp_ret = math.clamp((p300 - 0.9) / 0.09999999999999998, 0, 1);
                local v306 = 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);

                if v306 < 1 then
                    Part.Size = Vector3.new(u293 * v306, u293 * v306, u293 * v306);
                end;
            end,

            stop = function() -- Line: 979, Name: stop
                -- upvalues: Part (copy)
                Part:Destroy();
            end
        };
        table.insert(p284.layers, {
            t0 = 0,
            started = false,
            t1 = v289 + u2.EmberStay,
            start = v307.start,
            update = v307.update,
            stop = v307.stop
        });
        local _ = i;
    end;
end;

local function sound(p308: vector, p309: number) -- Line: 986
    -- upvalues: u2 (copy), Random_new_ret (copy)
    local Sounds = script:FindFirstChild("Sounds");

    if not Sounds or u2.SoundVolume <= 0 then
        return;
    end;

    local v310 = p308 + Vector3.new(0, 1, 0) * u2.BlastHeight * p309;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v311 = not workspace_CurrentCamera and 0 or (workspace_CurrentCamera.CFrame.Position - v310).Magnitude;

    if math.max(u2.SoundReach, u2.BoomReach) < v311 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "NoiseExplosionSound";
    Attachment.Position = v310;
    Attachment.Parent = workspace.Terrain;
    local SoundPitch = u2.SoundPitch;
    local v312 = Random_new_ret:NextNumber(SoundPitch[1], SoundPitch[2]);
    local u313 = {};
    local v314 = 0;

    for _, child in Sounds:GetChildren() do
        if child:IsA("Sound") then
            local v315 = child:Clone();
            v315.Volume = v315.Volume * u2.SoundVolume;
            v315.PlaybackSpeed = v315.PlaybackSpeed * v312;
            v315.TimePosition = child:GetAttribute("StartAt") or 0;
            v315.RollOffMinDistance = u2.SoundNear;
            v315.RollOffMaxDistance = u2.SoundReach;
            v315.Parent = Attachment;
            table.insert(u313, v315);
            local v316 = child:GetAttribute("MaxPlayTime") or 5;
            v314 = math.max(v314, v316);
        end;
    end;

    local v317 = Sounds:FindFirstChild("Explosion") or Sounds:FindFirstChildWhichIsA("Sound");

    if v317 and u2.BoomVolume > 0 then
        local v318 = v317:Clone();
        v318.Name = "Boom";
        v318.Volume = u2.BoomVolume * u2.SoundVolume * (u2.BoomClose + (1 - u2.BoomClose) * math.clamp(v311 / u2.BoomFull, 0, 1));
        v318.PlaybackSpeed = v317.PlaybackSpeed * v312 * u2.BoomPitch;
        v318.RollOffMode = Enum.RollOffMode.Linear;
        v318.RollOffMinDistance = u2.SoundNear;
        v318.RollOffMaxDistance = u2.BoomReach;
        local v319 = v317:GetAttribute("StartAt") or 0;
        v318.TimePosition = math.max(u2.BoomOnset - (u2.BoomOnset - v319) * u2.BoomPitch, 0);
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect");
        local v320 = u2.BoomMuffle[2];
        local v321 = u2.BoomMuffle[3];
        EqualizerSoundEffect.LowGain = u2.BoomMuffle[1];
        EqualizerSoundEffect.MidGain = v320;
        EqualizerSoundEffect.HighGain = v321;
        EqualizerSoundEffect.Parent = v318;
        v318.Parent = Attachment;
        table.insert(u313, v318);
        local v322 = (v317:GetAttribute("MaxPlayTime") or 5) / u2.BoomPitch;
        v314 = math.max(v314, v322);
    end;

    local v323 = u2.SoundSpeed <= 0 and 0 or v311 / u2.SoundSpeed;

    local function play() -- Line: 1040
        -- upvalues: u313 (copy)
        for _, v in u313 do
            v:Play();
        end;
    end;

    if v323 > 0.03 then
        task.delay(v323, play);
    else
        for _, v in u313 do
            v:Play();
        end;
    end;

    task.delay(v323 + v314 + 0.5, Attachment.Destroy, Attachment);
end;

local u324 = {};
local u325 = 0;
local u326 = 0;
local u327 = nil;

local function unheat(p328: userdata, p329: any) -- Line: 1057
    p328.Color = p329.colour;
    p328.Material = p329.material;
    p328.MaterialVariant = p329.variant;

    if p329.usePartColor ~= nil then
        p328.UsePartColor = p329.usePartColor;
    end;
end;

local function heatStep() -- Line: 1066
    -- upvalues: u324 (copy), unheat (copy), u325 (ref), u2 (copy), u326 (ref), u327 (ref)
    local os_clock_ret = os.clock();

    for i, v in u324 do
        local v330 = (os_clock_ret - v.t0) / v.time;

        if v330 >= 1 or not i.Parent then
            pcall(unheat, i, v);
            u324[i] = nil;
            u325 = u325 - 1;
        elseif v330 < 0.6 then
            local v331 = v330 / 0.6;
            i.Color = v.hot:Lerp(u2.HeatDark, v331 * v331);
        else
            if not v.swapped then
                v.swapped = true;
                i.Material = v.material;
                i.MaterialVariant = v.variant;
            end;

            i.Color = u2.HeatDark:Lerp(v.colour, (v330 - 0.6) / 0.4);
        end;
    end;

    if u325 == 0 and (u326 == 0 and u327) then
        u327:Disconnect();
        u327 = nil;
    end;
end;

local function heatPart(p332: userdata, p333: number) -- Line: 1094
    -- upvalues: u324 (copy), u325 (ref), u2 (copy), Random_new_ret (copy)
    local v334 = u324[p332];

    if v334 then
        v334.t0 = p333;
        v334.swapped = false;
        p332.Material = Enum.Material.Neon;

        return;
    end;

    if u325 >= u2.HeatMax or p332.Transparency >= 0.9 then
        return;
    end;

    local v335 = {
        swapped = false,
        hot = u2.HeatColors[1]:Lerp(u2.HeatColors[2], Random_new_ret:NextNumber()),
        t0 = p333
    };
    local HeatTime = u2.HeatTime;
    v335.time = Random_new_ret:NextNumber(HeatTime[1], HeatTime[2]);
    v335.colour = p332.Color;
    v335.material = p332.Material;
    v335.variant = p332.MaterialVariant;
    local v336;

    if p332:IsA("PartOperation") then
        v336 = p332.UsePartColor;
    else
        v336 = nil;
    end;

    v335.usePartColor = v336;

    if p332:IsA("PartOperation") then
        p332.UsePartColor = true;
    end;

    p332.Material = Enum.Material.Neon;
    p332.Color = v335.hot;
    u324[p332] = v335;
    u325 = u325 + 1;
end;

function u3.heat(u337: vector, u338: number) -- Line: 1119
    -- upvalues: u326 (ref), u327 (ref), RunService (copy), heatStep (copy), u1 (copy), heatPart (copy), u2 (copy)
    local os_clock_ret = os.clock();
    u326 = u326 + 1;

    if not u327 then
        u327 = RunService.Heartbeat:Connect(heatStep);
    end;

    task.spawn(function() -- Line: 1125
        -- upvalues: u1 (ref), os_clock_ret (copy), u337 (copy), u338 (copy), heatPart (ref), u2 (ref), u326 (ref)
        local Map = u1:FindFirstChild("Map");
        local OverlapParams_new_ret = OverlapParams.new();
        OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        OverlapParams_new_ret.FilterDescendantsInstances = { Map };

        while true do
            local v339 = os.clock() - os_clock_ret;
            local DestructionDebris = workspace:FindFirstChild("DestructionDebris");

            for _, v in DestructionDebris and DestructionDebris:GetChildren() or {} do
                if v:IsA("BasePart") and (v.Position - u337).Magnitude <= u338 + 4 + 60 * v339 then
                    heatPart(v, os_clock_ret);
                end;
            end;

            if Map then
                for _, v in workspace:GetPartBoundsInRadius(u337, u338 * u2.HeatEdge + 1.5, OverlapParams_new_ret) do
                    if v.Name == "Shard" then
                        heatPart(v, os_clock_ret);
                    end;
                end;
            end;

            task.wait(0.08);

            if os.clock() - os_clock_ret > u2.HeatWatch then
                u326 = u326 - 1;

                return;
            end;
        end;
    end);
end;

function u3.play(p340: vector, p341: number?, p342: vector?, p343: number?, p344: number?, p345: number?, p346: string?) -- Line: 1152
    -- upvalues: u2 (copy), shake (copy), sound (copy), worldParams (copy), surfaceOf (copy), u102 (copy), u106 (copy), addBlast (copy), addCluster (copy), addRingAt (copy), addDebris (copy), addEmbers (copy), u103 (ref), RunService (copy), step (copy)
    local v347 = typeof(p344) ~= "number" and 1 or p344;
    local math_clamp_ret = math.clamp(v347, 0.1, 2);
    local v348 = typeof(p345) ~= "number" and 1 or p345;
    local math_clamp_ret2 = math.clamp(v348, 0.05, 2);
    local v349 = u2.ClusterWidth * (p341 or 1);

    if p346 == "heard" then
        shake(p340, v349);
        sound(p340, v349);

        return;
    end;

    local v350 = worldParams();
    local v351;

    if p342 then
        v351 = workspace:Raycast(p340 + p342, -p342 * 4, v350);
    else
        v351 = workspace:Raycast(p340 + Vector3.new(0, 3, 0), Vector3.new(-0, -30, -0), v350);
    end;

    if v351 and not p342 then
        p340 = v351.Position;
    end;

    local v352 = surfaceOf(v351);

    if #u102 == 0 then
        u106.redraws = 0;
        u106.total = 0;
        u106.max = 0;
        u106.maxFrame = 0;
    end;

    local v353 = {
        t = 0,
        layers = {},
        life = math_clamp_ret,
        speed = 1 / math_clamp_ret,
        particleLife = math_clamp_ret2
    };
    addBlast(v353, p340, v349);

    if p346 ~= "plain" then
        addCluster(v353, p340, v349, p343);
    end;

    addRingAt(v353, u2.RingTime[1], u2.RingTime[2], CFrame.fromMatrix(p340 + Vector3.new(0, 1, 0) * u2.RingHeight * v349, Vector3.new(0, 1, 0), (Vector3.new(0, 1, 0)):Cross(Vector3.new(1, 0, 0)).Unit), u2.RingSize[1] * v349, u2.RingSize[2] * v349, u2.RingThickness * v349, u2.RingThin, u2.RingTransparency);

    if p346 ~= "plain" then
        addDebris(v353, p340, v349, v350, v352);
        addEmbers(v353, p340, v349, v350, v352);
    end;

    shake(p340, v349);
    sound(p340, v349);
    table.insert(u102, v353);

    if not u103 then
        u103 = RunService.RenderStepped:Connect(step);
    end;
end;

if RunService:IsClient() then
    task.spawn(ensureAssets);
end;

return u3;