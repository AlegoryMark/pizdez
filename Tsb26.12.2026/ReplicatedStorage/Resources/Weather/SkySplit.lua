-- ModuleScript: SkySplit
-- Path: ReplicatedStorage/Resources/Weather/SkySplit

-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local Unit = (Vector3.new(1, 0, 0.4)).Unit;
local Color3_fromRGB_ret = Color3.fromRGB(235, 228, 210);
local u1 = { {
        width = 340,
        length = 680,
        spacing = 175,
        offset = 130
    }, {
        width = 560,
        length = 840,
        spacing = 240,
        offset = 340
    } };
local Color3_fromRGB_ret2 = Color3.fromRGB(228, 234, 245);
local Color3_fromRGB_ret3 = Color3.fromRGB(85, 90, 102);
local Color3_fromRGB_ret4 = Color3.fromRGB(100, 106, 120);
local u2 = {
    Circle = {
        R = 25.3125
    },
    Wedge = {
        L = 1400,
        Angle = 40
    },
    Rect = {
        W = 33.75,
        L = 67.5
    }
};
local u3 = {
    Circle = {
        R = 101
    },
    Wedge = {
        L = 1400,
        Angle = 40
    },
    Rect = {
        W = 135,
        L = 270
    }
};
local v4 = {};
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = {};
local u13 = {};
local u14 = false;
local u15 = false;
local u16 = 0;
local u17 = {
    HIGH = 1,
    MID = 2,
    LOW = 3,
    POTATO = 4
};
local u18 = { 1, 0.6, 0.35, 0.2 };
local u19 = { 1, 2, 3, 0 };
local u20 = 1;
local u21 = 0;
local u22 = nil;
local u23 = 0;
local u24 = {};
local u25 = 0;
local u26 = false;
local u27 = 0;
local u28 = nil;
local u29 = false;
local u30 = 0;
local u31 = 0;
local u32 = 0;
local u33 = nil;

local function effectsIn(p34) -- Line: 139
    local v35 = {};

    for _, v in { p34, unpack(p34:GetDescendants()) } do
        if v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Light")) then
            table.insert(v35, v);
        end;
    end;

    return v35;
end;

local function setEnabled(p36, p37) -- Line: 149
    for _, v in p36 do
        v.Enabled = p37;

        if p37 and v:IsA("ParticleEmitter") then
            local Attribute = v:GetAttribute("EmitCount");

            if Attribute then
                v:Emit(Attribute);
            end;
        end;
    end;
end;

local function fader(p38) -- Line: 162
    local v39 = {};

    for _, v in p38 do
        if v:IsA("Beam") then
            table.insert(v39, {
                effect = v,
                base = v.Transparency,
                width0 = v.Width0,
                width1 = v.Width1
            });
        end;
    end;

    return v39;
end;

local function applyAlpha(p40, p41) -- Line: 172
    for _, v in p40 do
        local v42 = {};

        for i, v2 in v.base.Keypoints do
            v42[i] = NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * p41);
        end;

        v.effect.Transparency = NumberSequence.new(v42);
    end;
end;

local u43 = {
    Trees = true,
    Stuff = true,
    Benchs = true,
    Trash = true,
    Railing = true,
    ["Character Champions"] = true,
    ["Like Leaderboard"] = true,
    ["Total Kills Leaderboard"] = true,
    ["Total Kills Leaderboard Real"] = true
};
local u44 = nil;
local u45 = nil;

local function groundFilter() -- Line: 189
    -- upvalues: u44 (ref), u45 (ref), u11 (ref), Players (copy), u43 (copy)
    if u44 and os.clock() - u45 < 5 then
        return u44;
    end;

    local v46 = { u11 };

    for _, v in { "Live", "Thrown" } do
        local v47 = workspace:FindFirstChild(v);

        if v47 then
            table.insert(v46, v47);
        end;
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v46, v.Character);
        end;
    end;

    local Map = workspace:FindFirstChild("Map");

    if Map then
        for _, child in Map:GetChildren() do
            if u43[child.Name] then
                table.insert(v46, child);
            end;
        end;

        local v48 = Map:FindFirstChild("Floor/Roads");

        if v48 then
            v48 = v48:FindFirstChild("Railing");
        end;

        if v48 then
            table.insert(v46, v48);
        end;
    end;

    for _, v in game:GetService("CollectionService"):GetTagged("InvisibleWalls") do
        if v:IsDescendantOf(workspace) then
            table.insert(v46, v);
        end;
    end;

    u44 = RaycastParams.new();
    u44.FilterDescendantsInstances = v46;
    u44.RespectCanCollide = true;
    u45 = os.clock();

    return u44;
end;

local function groundY(p49, p50) -- Line: 230
    -- upvalues: groundFilter (copy)
    local v51 = groundFilter();
    local Vector3_new_ret = Vector3.new(p49.X, p50 or 843, p49.Z);
    local v52 = workspace:Raycast(Vector3_new_ret, Vector3.new(0, -1343, 0), v51);

    return v52 and v52.Position.Y or p49.Y;
end;

local function makeCloud(p53, p54, p55, p56) -- Line: 237
    -- upvalues: u10 (ref)
    local v57 = u10[p53:NextInteger(1, #u10)]:Clone();
    v57.Anchored = true;
    v57.CanCollide = false;
    v57.CanQuery = false;
    v57.CanTouch = false;
    v57.CastShadow = false;
    v57.Size = Vector3.new(p54, 1, p55);
    v57.CFrame = p56;
    local v58 = {};

    for _, descendant in v57:GetDescendants() do
        local v59 = descendant:IsA("ImageLabel") and "ImageTransparency" or descendant:IsA("Decal") and "Transparency";

        if v59 then
            local v60 = descendant:IsA("ImageLabel") and "ImageColor3" or "Color3";
            table.insert(v58, {
                instance = descendant,
                property = v59,
                base = descendant[v59],
                colorProperty = v60,
                color = descendant[v60]
            });
            descendant[v59] = 1;
        end;
    end;

    return v57, v58;
end;

local function patchStart(p61, p62) -- Line: 259
    local v63 = math.noise(p61.X / 650, p61.Z / 650, 11.7) * 1.8 + 0.5 + (p62 - 0.5) * 0.25;
    local math_clamp_ret = math.clamp(v63, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.78;
end;

local function build() -- Line: 266
    -- upvalues: u5 (ref), script_Parent (copy), u10 (ref), u11 (ref), u6 (ref), u7 (ref), effectsIn (copy), u9 (ref), u8 (ref), u22 (ref), u24 (copy), makeCloud (copy), Unit (copy), u12 (copy)
    if u5 then
        return;
    end;

    u5 = {};

    for _, v in { "Circle", "Wedge", "Rect" } do
        u5[v] = script_Parent:WaitForChild(v):Clone();
    end;

    u10 = script_Parent:WaitForChild("CloudParts"):Clone():GetChildren();
    u11 = Instance.new("Folder");
    u11.Name = "WeatherFX";
    u11.Parent = workspace;
    u6 = Instance.new("Folder");
    u6.Name = "Active";
    u6.Parent = u11;
    u7 = {
        asset = script_Parent:WaitForChild("Rain"):Clone()
    };
    u7.asset.Parent = u11;
    u7.effects = effectsIn(u7.asset);
    u9 = u7.asset:GetPivot().Rotation;
    u8 = {
        asset = script_Parent:WaitForChild("Splash"):Clone()
    };
    u8.asset.Parent = u11;
    u8.effects = effectsIn(u8.asset);

    for _, v in u7.effects do
        v.Enabled = false;
    end;

    for _, v in u8.effects do
        v.Enabled = false;
    end;

    u22 = Instance.new("Sound");
    u22.Name = "RainSound";
    u22.SoundId = "rbxassetid://1516791621";
    u22.Looped = true;
    u22.Volume = 0;
    u22.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    u22.Parent = u11;

    for _, v in { u7.asset, u8.asset } do
        for _, v2 in { v, unpack(v:GetDescendants()) } do
            if v2:IsA("BasePart") then
                v2.CanQuery = false;
            end;
        end;
    end;

    for _, v in { u7.effects, u8.effects } do
        for _, v2 in v do
            if v2:IsA("ParticleEmitter") then
                u24[v2] = v2.Rate;
            end;
        end;
    end;

    local Random_new_ret = Random.new(1);
    local Random_new_ret2 = Random.new(2);
    local Random_new_ret3 = Random.new(3);
    local Random_new_ret4 = Random.new(4);

    for i = -5, 5 do
        local v64 = i;

        for i2 = -5, 5 do
            local v65;

            if v64 * v64 + i2 * i2 <= 25 then
                local v66 = v64 * 240 + Random_new_ret:NextNumber(-60, 60);
                local v67 = 843 + Random_new_ret:NextNumber(-30, 30);
                local v68 = i2 * 240 + Random_new_ret:NextNumber(-60, 60);
                local v69 = Vector3.new(220, 0, 5) + Vector3.new(v66, v67, v68);
                local v70 = CFrame.new(v69) * CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), 0);
                local v71, v72 = makeCloud(Random_new_ret, 990, 990, v70);
                v71.Parent = u6;
                local v73 = (v69 - Vector3.new(220, 0, 5)):Dot(Unit) / 2430 + 0.5;
                local math_clamp_ret = math.clamp(v73, 0, 1);
                local v74 = 0.65 * (math_clamp_ret * 0.55 + 0.45 * Random_new_ret2:NextNumber());
                local v75 = math.noise(v69.X / 500, v69.Z / 500, 3.7) + 0.5;
                local math_clamp_ret2 = math.clamp(v75, 0, 1);
                local v76 = math.clamp((1 - math_clamp_ret) * 0.75 + math_clamp_ret2 * 0.25, 0, 1) * 0.65;
                local v77 = {
                    offset = Vector3.new(0, 0, 0),
                    fadeValue = 0,
                    alpha = 0,
                    size = 1,
                    asset = v71,
                    position = v69,
                    cframe = v70,
                    images = v72,
                    jitter = Random_new_ret:NextNumber(),
                    fadeStart = v74,
                    clearStart = v76,
                    shrinks = Random_new_ret3:NextNumber() < 0.5
                };
                local v78 = Random_new_ret4:NextNumber();
                local v79 = math.noise(v69.X / 650, v69.Z / 650, 11.7) * 1.8 + 0.5 + (v78 - 0.5) * 0.25;
                local math_clamp_ret3 = math.clamp(v79, 0, 1);
                v77.patch = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 0.78;
                table.insert(u12, v77);
                v65 = i2;
            else
                v65 = i2;
            end;
        end;
    end;
end;

local u80 = nil;
local u81 = nil;
local u82 = nil;
local u83 = nil;
local u84 = nil;
local u85 = false;
local u86 = {};
local u87 = 0;

local function moodTargets() -- Line: 352
    -- upvalues: Lighting (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), u80 (ref), u84 (ref), Color3_fromRGB_ret2 (copy)
    local v88 = {
        {
            Lighting,
            {
                Brightness = 1.3,
                Ambient = Color3_fromRGB_ret3,
                OutdoorAmbient = Color3_fromRGB_ret4
            }
        },
        {
            u80,
            {
                Density = 0.2,
                Color = Color3.fromRGB(56, 60, 70)
            }
        },
        {
            u84,
            {
                TintColor = Color3_fromRGB_ret2
            }
        }
    };
    local v89 = Lighting:FindFirstChildOfClass("Atmosphere");

    if v89 then
        table.insert(v88, {
            v89,
            {
                Density = 0.2,
                Offset = 0.2,
                Haze = 0,
                Glare = 0
            }
        });
    end;

    local v90 = Lighting:FindFirstChildOfClass("SunRaysEffect");

    if v90 then
        table.insert(v88, {
            v90,
            {
                Intensity = 0
            }
        });
    end;

    return v88;
end;

local function originalsOf(p91) -- Line: 371
    -- upvalues: u86 (copy), u84 (ref)
    return u86[p91] or p91 == u84 and {
        TintColor = Color3.new(1, 1, 1)
    } or nil;
end;

local function baselineOf(p92) -- Line: 375
    -- upvalues: Lighting (copy), u80 (ref)
    local shared_oglightning = shared.oglightning;

    if type(shared_oglightning) ~= "table" then
        return nil;
    end;

    if p92 == Lighting then
        return shared_oglightning.props;
    end;

    if p92 == u80 then
        return shared_oglightning.clouds;
    end;

    local v93;

    if type(shared_oglightning.children) == "table" then
        v93 = shared_oglightning.children[p92];
    else
        v93 = false;
    end;

    return v93 and v93.props and v93.props.tween;
end;

local function ensureMood() -- Line: 389
    -- upvalues: u80 (ref), u84 (ref), Lighting (copy), u85 (ref), Color3_fromRGB_ret2 (copy)
    if not u80 then
        local v94 = workspace.Terrain:FindFirstChildOfClass("Clouds");

        if not v94 then
            v94 = Instance.new("Clouds");
            v94.Cover = 0;
            v94.Density = 0;
            v94.Parent = workspace.Terrain;
        end;

        u80 = v94;
    end;

    if not u84 or u84.Parent ~= Lighting then
        u84 = Instance.new("ColorCorrectionEffect");
        u84.Name = "SkySplitStorm";

        if u85 then
            u84.TintColor = Color3_fromRGB_ret2;
        end;

        u84.Parent = Lighting;
    end;

    local shared_oglightning = shared.oglightning;

    if type(shared_oglightning) == "table" and (type(shared_oglightning.children) == "table" and not shared_oglightning.children[u84]) then
        shared_oglightning.children[u84] = {
            parent = Lighting,
            props = {
                tween = {
                    TintColor = u84.TintColor
                },
                set = {
                    Enabled = true
                }
            }
        };
    end;
end;

local function writeBaseline(p95) -- Line: 414
    -- upvalues: moodTargets (copy), Lighting (copy), u80 (ref), u86 (copy), u84 (ref), u81 (ref)
    for _, v in moodTargets() do
        local v96 = v[1];
        local shared_oglightning = shared.oglightning;
        local v97;

        if type(shared_oglightning) == "table" then
            if v96 == Lighting then
                v97 = shared_oglightning.props;
            elseif v96 == u80 then
                v97 = shared_oglightning.clouds;
            else
                local v98;

                if type(shared_oglightning.children) == "table" then
                    v98 = shared_oglightning.children[v96];
                else
                    v98 = false;
                end;

                v97 = v98 and v98.props and v98.props.tween;
            end;
        else
            v97 = nil;
        end;

        local v99 = p95 and v[2];

        if not v99 then
            local v100 = v[1];
            v99 = u86[v100] or (v100 == u84 and {
                TintColor = Color3.new(1, 1, 1)
            } or nil);
        end;

        if v97 and v99 then
            for i, v2 in v99 do
                v97[i] = v2;
            end;
        end;
    end;

    local shared_oglightning = shared.oglightning;

    if type(shared_oglightning) == "table" and (type(shared_oglightning.clouds) == "table" and u81) then
        shared_oglightning.clouds.Cover = p95 and 0.8 or u81;
    end;
end;

local function setMood(p101) -- Line: 430
    -- upvalues: ensureMood (copy), u85 (ref), u86 (copy), moodTargets (copy), Lighting (copy), u80 (ref), u84 (ref), u81 (ref), writeBaseline (copy), TweenService (copy)
    ensureMood();

    if p101 and not u85 then
        local shared_oglightning = shared.oglightning;

        if type(shared_oglightning) == "table" or not next(u86) then
            table.clear(u86);

            for _, v in moodTargets() do
                local v102 = v[1];
                local shared_oglightning2 = shared.oglightning;
                local v103;

                if type(shared_oglightning2) == "table" then
                    if v102 == Lighting then
                        v103 = shared_oglightning2.props;
                    elseif v102 == u80 then
                        v103 = shared_oglightning2.clouds;
                    else
                        local v104;

                        if type(shared_oglightning2.children) == "table" then
                            v104 = shared_oglightning2.children[v102];
                        else
                            v104 = false;
                        end;

                        v103 = v104 and v104.props and v104.props.tween;
                    end;
                else
                    v103 = nil;
                end;

                local v105 = v;
                local v106 = {};

                for i in v[2] do
                    local v107;

                    if v103 then
                        v107 = v103[i];
                    else
                        v107 = v103;
                    end;

                    if v107 == nil then
                        v107 = v105[1][i];
                    end;

                    v106[i] = v107;
                end;

                u86[v105[1]] = v106;
            end;

            u86[u84] = {
                TintColor = Color3.new(1, 1, 1)
            };
            local v108;

            if type(shared_oglightning) == "table" and type(shared_oglightning.clouds) == "table" then
                v108 = shared_oglightning.clouds.Cover;
            else
                v108 = false;
            end;

            u81 = v108 or (u81 or u80.Cover);
        end;
    end;

    u85 = p101;
    writeBaseline(p101);
    local TweenInfo_new_ret = TweenInfo.new(p101 and 2 or 6, Enum.EasingStyle.Sine);
    local TweenInfo_new_ret2 = TweenInfo.new(8.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0);

    for _, v in moodTargets() do
        local v109 = p101 and v[2];

        if not v109 then
            local v110 = v[1];
            v109 = u86[v110] or (v110 == u84 and {
                TintColor = Color3.new(1, 1, 1)
            } or nil);
        end;

        if v109 then
            local v111;

            if p101 or (v[1] ~= u80 or not TweenInfo_new_ret2) then
                v111 = TweenInfo_new_ret;
            else
                v111 = TweenInfo_new_ret2;
            end;

            TweenService:Create(v[1], v111, v109):Play();
        end;
    end;
end;

local function holeProgress(p112, p113, p114) -- Line: 469
    if p112.age < p112.duration then
        return 1 - (1 - math.clamp((p112.age - p113) / p112.openTime, 0, 1)) ^ 5;
    end;

    local v115 = 3.141592653589793 * math.clamp((p112.age - p112.duration - p114) / p112.closeTime, 0, 1);

    return (math.cos(v115) + 1) / 2;
end;

local function clearAt(p116, p117) -- Line: 478
    if not p116.taper then
        return p116.clear;
    end;

    local math_clamp_ret = math.clamp(p117 / p116.taper, 0, 1);

    return p116.clear * (p116.taperStart + (1 - p116.taperStart) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)));
end;

local function wedgePush(p118, p119, p120) -- Line: 488
    local RightVector = p119.cframe.RightVector;
    local v121 = p120:Dot(RightVector);
    local L = p119.size.L;
    local v122 = p120:Dot(p119.cframe.LookVector) + L / 2;
    local math_clamp_ret = math.clamp(v122 / L, 0, 1);
    local v123 = 1;

    if v122 < 0 then
        v123 = math.max(0, 1 + v122 / p119.clear);
    elseif L < v122 then
        v123 = math.max(0, 1 - (v122 - L) / p119.clear);
    end;

    local v124 = math_clamp_ret * p119.openSweep + p118.jitter * 0.12;
    local v125 = math_clamp_ret * p119.closeSweep + p118.jitter * p119.closeStagger;
    local v126;

    if p119.age < p119.duration then
        v126 = 1 - (1 - math.clamp((p119.age - v124) / p119.openTime, 0, 1)) ^ 5;
    else
        local v127 = 3.141592653589793 * math.clamp((p119.age - p119.duration - v125) / p119.closeTime, 0, 1);
        v126 = (math.cos(v127) + 1) / 2;
    end;

    local v128 = math_clamp_ret * L * p119.wedgeTan;
    local v129;

    if p119.taper then
        local math_clamp_ret2 = math.clamp(v122 / p119.taper, 0, 1);
        v129 = p119.clear * (p119.taperStart + (1 - p119.taperStart) * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2)));
    else
        v129 = p119.clear;
    end;

    local v130 = (v128 + v129) * v123 * v126;

    return RightVector * (math.abs(v121) > 1 and math.sign(v121) or (p118.jitter > 0.5 and 1 or -1)) * (math.sqrt(v121 * v121 + v130 * v130) - math.abs(v121));
end;

local function updateBanks(p131) -- Line: 511
    -- upvalues: u29 (ref), u26 (ref), u25 (ref)
    local cframe = p131.cframe;
    local L = p131.size.L;
    local v132 = u29 and not u26;
    local v133 = math.clamp((u25 - 0.25) / 0.6, 0, 1) * 20 + 0.5;
    local v134 = math.floor(v133) / 20;

    for _, v in p131.banks do
        local v135 = v.t / L;
        local v136 = v135 * p131.openSweep + v.jitter * 0.08;
        local v137 = v135 * p131.closeSweep + v.jitter * p131.closeStagger;
        local v138;

        if p131.age < p131.duration then
            v138 = 1 - (1 - math.clamp((p131.age - v136) / p131.openTime, 0, 1)) ^ 5;
        else
            local v139 = 3.141592653589793 * math.clamp((p131.age - p131.duration - v137) / p131.closeTime, 0, 1);
            v138 = (math.cos(v139) + 1) / 2;
        end;

        if v138 ~= v.progress then
            v.progress = v138;
            local v140 = v.t * p131.wedgeTan + v.offset;
            local t = v.t;
            local v141;

            if p131.taper then
                local math_clamp_ret = math.clamp(t / p131.taper, 0, 1);
                v141 = p131.clear * (p131.taperStart + (1 - p131.taperStart) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)));
            else
                v141 = p131.clear;
            end;

            local v142 = cframe.Position + cframe.LookVector * (v.t - L / 2) + cframe.RightVector * v.side * ((v140 + v141 - 640) * v138);
            v.asset.CFrame = CFrame.new(v142.X, v.y, v142.Z) * v.rotation;
        end;

        local math_min_ret = math.min(v138 * 5, 1);
        local v143;

        if v132 then
            local v144 = math.clamp((u25 - v.patch) / 0.22, 0, 1) * 20 + 0.5;
            v143 = math.floor(v144) / 20 or v134;
        else
            v143 = v134;
        end;

        local v145 = math_min_ret * v143;

        if v145 ~= v.alpha then
            v.alpha = v145;

            for _, v2 in v.images do
                v2.instance[v2.property] = 1 - (1 - v2.base) * v145;
            end;
        end;
    end;
end;

local u146 = 0;
local u147 = false;

local function updateCells(p148) -- Line: 541
    -- upvalues: u25 (ref), u146 (ref), u147 (ref), u29 (ref), u26 (ref), u12 (copy), u13 (copy), wedgePush (copy)
    local v149 = u25 ~= u146;
    u146 = u25;
    local v150 = v149 or u147;
    u147 = false;
    local v151 = u29 and not u26;
    local v152 = p148 / ((v151 and 0.22 or 0.35) * (u26 and 4 or (u29 and 12 or 6)));

    for _, v in u12 do
        if v.shrinks or (v151 or v.size ~= 1) then
            local v153;

            if v.fadeValue > 0 then
                local v154 = v151 and 0.35 or 0.4;
                v153 = v.size + math.clamp((u26 and 1 or v154 + (1 - v154) * v.fadeValue) - v.size, -v152, v152);
            else
                v153 = 1;
            end;

            if math.abs(v153 - v.size) > 0.005 or v153 == 1 and v.size ~= 1 then
                v.size = v153;
                v.asset.Size = Vector3.new(v153 * 990, 1, v153 * 990);
            end;
        end;

        local v155 = v;
        local v156 = Vector3.new(0, 0, 0);

        for _, v2 in u13 do
            local v157 = (v155.position - v2.cframe.Position) * Vector3.new(1, 0, 1);

            if v2.kind == "Wedge" then
                v156 = v156 + wedgePush(v155, v2, v157);
            else
                local Magnitude = v157.Magnitude;
                local v158 = Magnitude > 1 and v157 / Magnitude or v2.cframe.LookVector;
                local v159 = v155.jitter * 0.12 + Magnitude / 1215 * 0.2;
                local pushRadius = v2.pushRadius;
                local v160 = v155.jitter * v2.closeStagger;
                local v161;

                if v2.age < v2.duration then
                    v161 = 1 - (1 - math.clamp((v2.age - v159) / v2.openTime, 0, 1)) ^ 5;
                else
                    local v162 = 3.141592653589793 * math.clamp((v2.age - v2.duration - v160) / v2.closeTime, 0, 1);
                    v161 = (math.cos(v162) + 1) / 2;
                end;

                local v163 = pushRadius * v161;
                v156 = v156 + v158 * (math.sqrt(Magnitude * Magnitude + v163 * v163) - Magnitude);
            end;
        end;

        if (v156 - v155.offset).Magnitude > 0.05 or v156 == Vector3.new(0, 0, 0) and v155.offset ~= v156 then
            v155.offset = v156;
            v155.asset.CFrame = v155.cframe + v156;
        end;

        if v150 then
            local v164 = v155.cut and 0 or math.clamp((u25 - (u26 and v155.fadeStart or (v151 and v155.patch or v155.clearStart))) / (v151 and 0.22 or 0.35), 0, 1);
            v155.fadeValue = v155.fadeValue + math.clamp(v164 - v155.fadeValue, -v152, v152);

            if v155.fadeValue ~= v164 then
                u147 = true;
            end;

            local v165 = math.floor(v155.fadeValue * 20 + 0.5) / 20;

            if v165 ~= v155.alpha then
                v155.alpha = v165;

                for _, v2 in v155.images do
                    v2.instance[v2.property] = 1 - (1 - v2.base) * v165;
                end;
            end;
        end;
    end;
end;

local function applyShapeImages(p166, p167) -- Line: 602
    local math_min_ret = math.min(p167 * 4, 1);

    for _, v in p166.images do
        v.instance[v.property] = 1 - (1 - v.base) * math_min_ret;
    end;
end;

local function updateHole(p168, p169) -- Line: 609
    -- upvalues: u26 (ref), u25 (ref), updateBanks (copy), applyAlpha (copy), applyShapeImages (copy)
    p168.age = p168.age + p169;

    if p168.age >= p168.duration and not p168.closing then
        p168.closing = true;
    end;

    local math_min_ret = math.min(p168.lightHold, p168.duration);

    if not (p168.particlesStopped or p168.age < math_min_ret + 1 and (u26 or u25 >= 0.85)) then
        p168.particlesStopped = true;

        for _, v in p168.effects do
            if v:IsA("ParticleEmitter") then
                v.Enabled = false;
            end;
        end;
    end;

    if p168.banks then
        updateBanks(p168);
    end;

    if p168.age >= p168.duration + p168.closeTime + p168.closeStagger + p168.closeSweep then
        return false;
    end;

    local v170;

    if p168.age < p168.duration then
        v170 = 1 - (1 - math.clamp((p168.age - 0) / p168.openTime, 0, 1)) ^ 5;
    else
        local v171 = 3.141592653589793 * math.clamp((p168.age - p168.duration - 0) / p168.closeTime, 0, 1);
        v170 = (math.cos(v171) + 1) / 2;
    end;

    p168.scale = v170;
    local math_clamp_ret = math.clamp((p168.age - p168.lightHold) / p168.lightFade, 0, 1);
    local scale = p168.scale;
    local v172 = (math.cos(3.141592653589793 * math_clamp_ret) + 1) / 2;
    local math_clamp_ret2 = math.clamp((u25 - 0.25) / 0.6, 0, 1);
    local math_min_ret2 = math.min(scale, v172, math_clamp_ret2);

    if math_min_ret2 ~= p168.lastLight then
        p168.lastLight = math_min_ret2;
        applyAlpha(p168.fader, math_min_ret2);
        applyShapeImages(p168, math_min_ret2);
        local math_clamp_ret3 = math.clamp(1 - (p168.age - math_min_ret) / ((p168.lightHold < p168.duration and p168.lightFade or p168.closeTime) * 0.4), 0, 1);
        local math_min_ret3 = math.min(math_min_ret2, math_clamp_ret3);

        for _, v in p168.flares do
            v.source:SetAttribute("LensFlareStrength", v.strength * math_min_ret3);
        end;

        if p168.kind ~= "Wedge" and math_min_ret < p168.age then
            local v173 = math_min_ret2 * 0.7 + 0.3;

            for _, v in p168.fader do
                v.effect.Width0 = v.width0 * v173;
                v.effect.Width1 = v.width1 * v173;
            end;
        end;

        if math_min_ret2 < 0.001 and (math_min_ret < p168.age and not p168.lightOff) then
            p168.lightOff = true;

            for _, v in p168.effects do
                if not v:IsA("ParticleEmitter") then
                    v.Enabled = false;
                end;
            end;
        end;
    end;

    return true;
end;

local function destroyHole(u174) -- Line: 660
    for _, v in u174.effects do
        v.Enabled = false;
    end;

    local v175 = 0;

    for _, v in u174.effects do
        if v:IsA("ParticleEmitter") then
            v175 = math.max(v175, v.Lifetime.Max);
        end;
    end;

    task.delay(v175, function() -- Line: 671
        -- upvalues: u174 (copy)
        u174.asset:Destroy();
    end);
end;

local function inSunZone(p176) -- Line: 676
    -- upvalues: u13 (copy)
    for _, v in u13 do
        if v.scale > 0.5 then
            local zone = v.zone;
            local v177 = v.zoneCFrame or v.cframe;
            local v178 = (p176 - v177.Position) * Vector3.new(1, 0, 1);
            local v179 = v178:Dot(v177.RightVector);
            local v180 = v178:Dot(v177.LookVector);
            local v181;

            if v.kind == "Circle" then
                v181 = v179 * v179 + v180 * v180 <= zone.R * zone.R;
            elseif v.kind == "Rect" then
                if math.abs(v179) <= zone.W / 2 then
                    v181 = math.abs(v180) <= zone.L / 2;
                else
                    v181 = false;
                end;
            else
                local v182 = v180 + zone.L / 2;

                if v182 >= 0 and v182 <= zone.L then
                    local math_abs_ret = math.abs(v179);
                    local math_rad_ret = math.rad(zone.Angle / 2);
                    v181 = math_abs_ret <= v182 * math.tan(math_rad_ret);
                else
                    v181 = false;
                end;
            end;

            if v181 then
                return true;
            end;
        end;
    end;

    return false;
end;

local function setRainLevel(p183) -- Line: 702
    -- upvalues: u24 (copy), u18 (copy), u20 (ref)
    for i, v in u24 do
        i.Rate = v * p183 * p183 * u18[u20];
    end;
end;

local function setTier(p184) -- Line: 708
    -- upvalues: u20 (ref), u19 (copy), u12 (copy), u147 (ref), u16 (ref), u24 (copy), u18 (copy)
    if p184 == u20 then
        return;
    end;

    u20 = p184;
    local v185 = u19[u20];

    for i, v in u12 do
        v.cut = v185 == 0 and true or i % v185 ~= 0;
    end;

    u147 = true;
    local v186 = u16;

    for i, v in u24 do
        i.Rate = v * v186 * v186 * u18[u20];
    end;
end;

local function checkTier(p187) -- Line: 721
    -- upvalues: u21 (ref), Players (copy), u20 (ref), u17 (copy), u19 (copy), u12 (copy), u147 (ref), u16 (ref), u24 (copy), u18 (copy)
    u21 = u21 - p187;

    if u21 > 0 then
        return;
    end;

    u21 = 0.5;
    local v188 = u17[string.match(tostring(Players.LocalPlayer:GetAttribute("LodTier")), "^%a+")] or 1;
    local math_max_ret = math.max(u20, v188);

    if math_max_ret == u20 then
        return;
    end;

    u20 = math_max_ret;
    local v189 = u19[u20];

    for i, v in u12 do
        v.cut = v189 == 0 and true or i % v189 ~= 0;
    end;

    u147 = true;
    local v190 = u16;

    for i, v in u24 do
        i.Rate = v * v190 * v190 * u18[u20];
    end;
end;

local function tintImages(p191, p192) -- Line: 731
    -- upvalues: Color3_fromRGB_ret (copy)
    for _, v in p191 do
        if v.color then
            v.instance[v.colorProperty] = v.color:Lerp(Color3_fromRGB_ret, p192);
        end;
    end;
end;

local function applyBrightness() -- Line: 739
    -- upvalues: u31 (ref), u32 (ref), u12 (copy), tintImages (copy), u13 (copy)
    local v193 = math.floor(u31 * 20 + 0.5) / 20;

    if v193 == u32 then
        return;
    end;

    u32 = v193;

    for _, v in u12 do
        tintImages(v.images, v193);
    end;

    for _, v in u13 do
        if v.banks then
            for _, v2 in v.banks do
                tintImages(v2.images, v193);
            end;
        end;
    end;
end;

local function offField(p194) -- Line: 757
    return p194.Y > 843 and true or ((p194 - Vector3.new(220, 0, 5)) * Vector3.new(1, 0, 1)).Magnitude > 1215;
end;

local function updateSound(p195) -- Line: 762
    -- upvalues: u14 (ref), u15 (ref), u23 (ref), u29 (ref), u22 (ref)
    local v196 = u14 and u15 and 1 or 0;

    if u23 == v196 then
        return;
    end;

    local v197 = v196 == 1 and 1.8 or ((u14 or u29) and 0.5 or 3);
    u23 = v196 == 1 and math.min(u23 + p195 / v197, 1) or math.max(u23 - p195 / v197, 0);
    u22.Volume = u23 * 0.75 * u23;

    if u23 == 0 then
        u22:Stop();

        return;
    end;

    if not u22.Playing then
        u22:Play();
    end;
end;

local function step(p198) -- Line: 777
    -- upvalues: u14 (ref), u21 (ref), Players (copy), u20 (ref), u17 (copy), u19 (copy), u12 (copy), u147 (ref), u16 (ref), u24 (copy), u18 (copy), u26 (ref), setMood (copy), u85 (ref), u87 (ref), ensureMood (copy), writeBaseline (copy), u30 (ref), u29 (ref), u25 (ref), u13 (copy), updateHole (copy), destroyHole (copy), u31 (ref), updateCells (copy), applyBrightness (copy), u80 (ref), u81 (ref), u83 (ref), u82 (ref), TweenService (copy), u15 (ref), u27 (ref), u28 (ref), groundFilter (copy), u7 (ref), u9 (ref), u8 (ref), inSunZone (copy), setEnabled (copy), updateSound (copy)
    local v199 = u14;

    if u14 then
        u21 = u21 - p198;

        if u21 <= 0 then
            u21 = 0.5;
            local v200 = u17[string.match(tostring(Players.LocalPlayer:GetAttribute("LodTier")), "^%a+")] or 1;
            local math_max_ret = math.max(u20, v200);

            if math_max_ret ~= u20 then
                u20 = math_max_ret;
                local v201 = u19[u20];

                for i, v in u12 do
                    v.cut = v201 == 0 and true or i % v201 ~= 0;
                end;

                u147 = true;
                local v202 = u16;

                for i, v in u24 do
                    i.Rate = v * v202 * v202 * u18[u20];
                end;
            end;
        end;
    end;

    local Position = workspace.CurrentCamera.CFrame.Position;

    if v199 ~= u26 then
        u26 = v199;
        setMood(u26);
    end;

    if u85 then
        u87 = u87 - p198;

        if u87 <= 0 then
            u87 = 1;
            ensureMood();
            writeBaseline(true);
        end;
    end;

    local v203 = u26 or os.clock() < u30;
    local v204 = p198 / (v203 and 4 or (u29 and 12 or 6));
    u25 = v203 and math.min(u25 + v204, 1) or math.max(u25 - v204, 0);

    for i = #u13, 1, -1 do
        local v205;

        if updateHole(u13[i], p198) then
            v205 = i;
        else
            destroyHole(u13[i]);
            table.remove(u13, i);
            v205 = i;
        end;
    end;

    local v206 = u29 and 1 or 0;

    if u25 <= 0 and not u147 then
        u31 = v206;
    else
        u31 = u31 + math.clamp(v206 - u31, -p198 / 4, p198 / 4);
    end;

    if v203 or (u25 > 0 or u147) then
        updateCells(p198);
        applyBrightness();
    end;

    if u80 then
        local v207 = (#u13 > 0 or u80:FindFirstChild("Gone")) and 0 or (u26 and 0.8 or (u81 or u80.Cover));

        if v207 ~= u82 or u83 and (u83.PlaybackState == Enum.PlaybackState.Completed and true or u83.PlaybackState == Enum.PlaybackState.Cancelled) and math.abs(u80.Cover - v207) > 0.02 then
            u82 = v207;
            local v208;

            if #u13 > 0 or u26 then
                v208 = TweenInfo.new(1.6, Enum.EasingStyle.Sine);
            else
                v208 = TweenInfo.new(8.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0);
            end;

            u83 = TweenService:Create(u80, v208, {
                Cover = v207
            });
            u83:Play();
        end;
    end;

    if u14 or u15 then
        local v209 = Players.LocalPlayer and Players.LocalPlayer.Character;

        if v209 then
            v209 = v209:FindFirstChild("HumanoidRootPart");
        end;

        local v210 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
        local v211 = Position + (v210.Magnitude > 0.01 and v210.Unit * 40 or Vector3.new(0, 0, 0));
        u27 = u27 - p198;

        if u27 <= 0 or not u28 then
            u27 = 0.25;
            local v212 = groundFilter();
            local Vector3_new_ret = Vector3.new(v211.X, 843, v211.Z);
            local v213 = workspace:Raycast(Vector3_new_ret, Vector3.new(0, -1343, 0), v212);
            u28 = v213 and v213.Position.Y or v211.Y;
        end;

        local math_max_ret = math.max(u28 + 3 + 75, Position.Y + 20);
        u7.asset:PivotTo(CFrame.new(v211.X, math_max_ret, v211.Z) * u9);
        u8.asset:PivotTo(CFrame.new(v211.X, u28, v211.Z));
        local v214 = Position.Y <= 843 and ((Position - Vector3.new(220, 0, 5)) * Vector3.new(1, 0, 1)).Magnitude <= 1215;

        if v214 then
            if v209 then
                Position = v209.Position or Position;
            end;

            v214 = not inSunZone(Position) and (u14 or u16 > 0);
        end;

        if v214 ~= u15 then
            u15 = v214;
            u16 = 0;

            for i, v in u24 do
                i.Rate = v * 0 * 0 * u18[u20];
            end;

            setEnabled(u7.effects, v214);
            setEnabled(u8.effects, v214);
        end;

        if v214 then
            if u14 and u16 < 1 then
                u16 = math.min(u16 + p198 / 1.8, 1);
                local v215 = u16;

                for i, v in u24 do
                    i.Rate = v * v215 * v215 * u18[u20];
                end;
            elseif not u14 then
                u16 = math.max(u16 - p198 / 3, 0);
                local v216 = u16;

                for i, v in u24 do
                    i.Rate = v * v216 * v216 * u18[u20];
                end;

                if u16 == 0 then
                    u15 = false;

                    for _, v in u7.effects do
                        v.Enabled = false;
                    end;

                    for _, v in u8.effects do
                        v.Enabled = false;
                    end;
                end;
            end;
        end;
    end;

    updateSound(p198);
end;

local function start() -- Line: 875
    -- upvalues: build (copy), u33 (ref), RunService (copy), step (copy)
    build();

    if not u33 then
        u33 = RunService.RenderStepped:Connect(step);
    end;
end;

local function resolveSize(p217, p218) -- Line: 883
    -- upvalues: u2 (copy), u3 (copy)
    local v219 = u2[p217];
    local v220 = u3[p217];
    local v221 = p218.Scale or 1;

    if p217 == "Circle" then
        local v222 = (p218.R or v219.R) / v219.R * v221;

        return {
            R = v219.R * v222
        }, {
            R = v220.R * v222
        }, v222, v222;
    end;

    if p217 == "Rect" then
        local v223 = (p218.W or v219.W) / v219.W * v221;
        local v224 = (p218.L or v219.L) / v219.L * v221;

        return {
            W = v219.W * v223,
            L = v219.L * v224
        }, {
            W = v220.W * v223,
            L = v220.L * v224
        }, v223, v224;
    end;

    local v225 = p218.Angle or v219.Angle;
    local v226 = (p218.L or v219.L) / v219.L * v221;
    local math_rad_ret = math.rad(v225 / 2);
    local v227 = v226 * math.tan(math_rad_ret);
    local math_rad_ret2 = math.rad(v219.Angle / 2);
    local v228 = v227 / math.tan(math_rad_ret2) * (p218.LightWidth or 1);
    local math_rad_ret3 = math.rad(v220.Angle / 2);
    local v229 = math.tan(math_rad_ret3) * v228 / v226;
    local math_atan_ret = math.atan(v229);
    local v230 = math.deg(math_atan_ret) * 2;

    return {
        L = v219.L * v226,
        Angle = v225
    }, {
        L = v220.L * v226,
        Angle = v230
    }, v228, v226;
end;

local function stretch(p231, u232, u233) -- Line: 904
    if math.abs(u232 - 1) < 0.001 and math.abs(u233 - 1) < 0.001 then
        return;
    end;

    local Pivot = p231:GetPivot();

    local function map(p234) -- Line: 909
        -- upvalues: Pivot (copy), u232 (copy), u233 (copy)
        local v235 = Pivot:PointToObjectSpace(p234);

        return Pivot:PointToWorldSpace((Vector3.new(v235.X * u232, v235.Y, v235.Z * u233)));
    end;

    local function factor(p236) -- Line: 913
        -- upvalues: u232 (copy), u233 (copy)
        return math.abs(p236.X) * u232 + math.abs(p236.Y) + math.abs(p236.Z) * u233;
    end;

    local math_sqrt_ret = math.sqrt(u232 * u233);
    local Descendants = p231:GetDescendants();
    table.insert(Descendants, p231);
    local v237 = {};

    for _, v in Descendants do
        if v:IsA("Attachment") then
            local v238 = Pivot:PointToObjectSpace(v.WorldPosition);
            v237[v] = Pivot:PointToWorldSpace((Vector3.new(v238.X * u232, v238.Y, v238.Z * u233)));
        end;
    end;

    for _, v in Descendants do
        if v:IsA("BasePart") then
            local v239 = Pivot:ToObjectSpace(v.CFrame);
            local Size = v.Size;
            local RightVector = v239.RightVector;
            local v240 = Size.X * (math.abs(RightVector.X) * u232 + math.abs(RightVector.Y) + math.abs(RightVector.Z) * u233);
            local UpVector = v239.UpVector;
            local v241 = Size.Y * (math.abs(UpVector.X) * u232 + math.abs(UpVector.Y) + math.abs(UpVector.Z) * u233);
            local LookVector = v239.LookVector;
            local v242 = Size.Z * (math.abs(LookVector.X) * u232 + math.abs(LookVector.Y) + math.abs(LookVector.Z) * u233);
            v.Size = Vector3.new(v240, v241, v242);
            local Rotation = v.CFrame.Rotation;
            local v243 = Pivot:PointToObjectSpace(v.Position);
            v.CFrame = Rotation + Pivot:PointToWorldSpace((Vector3.new(v243.X * u232, v243.Y, v243.Z * u233)));
        elseif v:IsA("Beam") then
            v.Width0 = v.Width0 * math_sqrt_ret;
            v.Width1 = v.Width1 * math_sqrt_ret;
        elseif v:IsA("ParticleEmitter") then
            local v244 = v;
            local v245 = {};

            for i, v2 in v.Size.Keypoints do
                v245[i] = NumberSequenceKeypoint.new(v2.Time, v2.Value * math_sqrt_ret, v2.Envelope * math_sqrt_ret);
            end;

            v244.Size = NumberSequence.new(v245);
            v244.Rate = v244.Rate * (u232 * u233);
        end;
    end;

    for i, v in v237 do
        i.WorldPosition = v;
    end;
end;

local function thinBeams(p246, p247) -- Line: 951
    if p247 >= 0.999 then
        return;
    end;

    local Pivot = p246:GetPivot();
    local v248 = {};

    for _, descendant in p246:GetDescendants() do
        if descendant:IsA("Beam") and (descendant.Attachment0 and descendant.Attachment1) then
            local v249 = Pivot:PointToObjectSpace(descendant.Attachment0.WorldPosition);
            local v250 = Pivot:PointToObjectSpace(descendant.Attachment1.WorldPosition);

            if math.abs(v249.Y - v250.Y) > 1 then
                local v251 = descendant.Name:gsub("%d+$", "");
                v248[v251] = v248[v251] or {};
                local math_floor_ret = math.floor(v249.Z + 0.5);
                local v252 = v248[v251];
                v252[math_floor_ret] = v252[math_floor_ret] or {};
                table.insert(v252[math_floor_ret], descendant);
            end;
        end;
    end;

    for _, v in v248 do
        local v253 = v;
        local v254 = {};

        for i in v do
            table.insert(v254, i);
        end;

        table.sort(v254);
        local v255 = #v254;
        local math_floor_ret = math.floor(v255 * p247 + 0.5);
        local math_max_ret = math.max(1, math_floor_ret);
        local v256 = {};

        for i = 1, math_max_ret do
            v256[math.floor((i - 0.5) * v255 / math_max_ret) + 1] = true;
            local _ = i;
        end;

        for i, v2 in v254 do
            if not v256[i] then
                for _, v3 in v253[v2] do
                    v3:Destroy();
                end;
            end;
        end;
    end;
end;

local function scatterBeams(p257, p258, p259) -- Line: 995
    if p258 == "Wedge" then
        return;
    end;

    local Pivot = p257:GetPivot();
    local Random_new_ret = Random.new();
    local v260 = {};

    for _, descendant in p257:GetDescendants() do
        local v261 = descendant:IsA("Beam") and descendant.Attachment0;
        local v262 = descendant:IsA("Beam") and descendant.Attachment1;

        if v261 and (v262 and (descendant.Name:find("^ShaftInner") and not v260[v261])) then
            v260[v261] = true;
            local v263, v264;

            if p258 == "Circle" then
                local v265 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local v266 = p259.R * 0.65;
                local v267 = Random_new_ret:NextNumber();
                local v268 = v266 * math.sqrt(v267);
                v263 = math.cos(v265) * v268;
                v264 = math.sin(v265) * v268;
            else
                v263 = Random_new_ret:NextNumber(-1, 1) * p259.W / 2 * 0.65;
                v264 = Random_new_ret:NextNumber(-1, 1) * p259.L / 2 * 0.65;
            end;

            for _, v in { v261, v262 } do
                local Y = Pivot:PointToObjectSpace(v.WorldPosition).Y;
                v.WorldPosition = Pivot:PointToWorldSpace((Vector3.new(v263, Y, v264)));
            end;
        end;
    end;
end;

local function tiltLight(p269, u270, p271) -- Line: 1023
    local u272 = 843 - u270.Y;

    if u272 <= 1 then
        return;
    end;

    local u273 = p271 - u270.Position;
    local Unit2 = (Vector3.new(0, u272, 0) - u273).Unit;
    local v274 = (Vector3.new(0, 1, 0)):Cross(Unit2);
    local v275;

    if v274.Magnitude > 0.0001 then
        local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
        local Unit3 = v274.Unit;
        local math_clamp_ret = math.clamp(Unit2.Y, -1, 1);
        v275 = CFrame_fromAxisAngle(Unit3, (math.acos(math_clamp_ret))) or CFrame.identity;
    else
        v275 = CFrame.identity;
    end;

    local function moved(p276) -- Line: 1032
        -- upvalues: u270 (copy), u272 (copy), u273 (copy)
        return p276 + u273 * math.clamp(1 - (p276.Y - u270.Y) / u272, 0, 1);
    end;

    local Descendants = p269:GetDescendants();
    local v277 = {};

    for _, v in Descendants do
        if v:IsA("Attachment") then
            v277[v] = v.WorldCFrame;
        end;
    end;

    for _, v in Descendants do
        if v:IsA("BasePart") then
            local CFrame2 = v.CFrame;
            local v278 = CFrame2.Position.Y - u270.Y > 2;
            local Position = CFrame2.Position;
            v.CFrame = CFrame.new(Position + u273 * math.clamp(1 - (Position.Y - u270.Y) / u272, 0, 1)) * (v278 and v275 and v275 or CFrame.identity) * CFrame2.Rotation;
        end;
    end;

    for i, v in v277 do
        local Position = v.Position;
        i.WorldCFrame = CFrame.new(Position + u273 * math.clamp(1 - (Position.Y - u270.Y) / u272, 0, 1)) * v.Rotation;
    end;
end;

function v4.SetRain(p279, p280, p281) -- Line: 1055
    -- upvalues: build (copy), u33 (ref), RunService (copy), step (copy), u29 (ref), u14 (ref), u21 (ref), u20 (ref), u19 (copy), u12 (copy), u147 (ref), u16 (ref), u24 (copy), u18 (copy), u30 (ref), u15 (ref), u7 (ref), u8 (ref)
    build();

    if not u33 then
        u33 = RunService.RenderStepped:Connect(step);
    end;

    if p279 then
        u29 = false;

        if not u14 then
            u21 = 0;

            if u20 ~= 1 then
                u20 = 1;
                local v282 = u19[u20];

                for i, v in u12 do
                    v.cut = v282 == 0 and true or i % v282 ~= 0;
                end;

                u147 = true;
                local v283 = u16;

                for i, v in u24 do
                    i.Rate = v * v283 * v283 * u18[u20];
                end;
            end;
        end;
    elseif p280 and u14 then
        u29 = true;
        u30 = os.clock() + (p281 or 4);
        u16 = 0;
        u15 = false;

        for i, v in u24 do
            i.Rate = v * 0 * 0 * u18[u20];
        end;

        for _, v in { u7.effects, u8.effects } do
            for _, v2 in v do
                v2.Enabled = false;

                if v2:IsA("ParticleEmitter") then
                    v2:Clear();
                end;
            end;
        end;
    end;

    u14 = p279;
end;

function v4.SetRainTimeScale(p284, p285) -- Line: 1081
    -- upvalues: build (copy), u33 (ref), RunService (copy), step (copy), u24 (copy), TweenService (copy)
    build();

    if not u33 then
        u33 = RunService.RenderStepped:Connect(step);
    end;

    local TweenInfo_new_ret = TweenInfo.new(p285 or 0.15, Enum.EasingStyle.Sine);

    for i in u24 do
        TweenService:Create(i, TweenInfo_new_ret, {
            TimeScale = p284
        }):Play();
    end;
end;

function v4.Open(p286, p287, p288, p289) -- Line: 1089
    -- upvalues: u14 (ref), build (copy), u33 (ref), RunService (copy), step (copy), u13 (copy), resolveSize (copy), groundFilter (copy), u5 (ref), stretch (copy), thinBeams (copy), scatterBeams (copy), tiltLight (copy), u6 (ref), effectsIn (copy), fader (copy), applyAlpha (copy), setEnabled (copy), u1 (copy), makeCloud (copy), updateBanks (copy)
    if not u14 then
        return nil;
    end;

    build();

    if not u33 then
        u33 = RunService.RenderStepped:Connect(step);
    end;

    if #u13 >= 3 then
        return nil;
    end;

    local v290 = p288 or {};
    local v291, v292, v293, v294 = resolveSize(p286, v290);
    local Position = p287.Position;

    if p286 == "Wedge" then
        Position = Position + p287.LookVector * v291.L / 2;
    end;

    local X = Position.X;
    local v295, v296, v297, v298;

    if p286 == "Wedge" then
        local Position2 = p287.Position;
        local v299 = p287.Position.Y + 2;
        local v300 = groundFilter();
        local Vector3_new_ret = Vector3.new(Position2.X, v299 or 843, Position2.Z);
        local v301 = workspace:Raycast(Vector3_new_ret, Vector3.new(0, -1343, 0), v300);
        v295 = v301 and v301.Position.Y or Position2.Y;

        if not v295 then
            v296 = groundFilter();
            v297 = Vector3.new(Position.X, 843, Position.Z);
            v298 = workspace:Raycast(v297, Vector3.new(0, -1343, 0), v296);
            v295 = v298 and v298.Position.Y or Position.Y;
        end;
    else
        v296 = groundFilter();
        v297 = Vector3.new(Position.X, 843, Position.Z);
        v298 = workspace:Raycast(v297, Vector3.new(0, -1343, 0), v296);
        v295 = v298 and v298.Position.Y or Position.Y;
    end;

    local Vector3_new_ret = Vector3.new(X, v295, Position.Z);
    local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3_new_ret, p287.LookVector);
    local v302 = u5[p286]:Clone();
    stretch(v302, v293, v294);

    if p286 == "Wedge" then
        thinBeams(v302, (math.sqrt(v293 * v294)));
    end;

    scatterBeams(v302, p286, v292);
    local Random_new_ret = Random.new();

    for _, descendant in v302:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant.TextureSpeed = descendant.TextureSpeed * Random_new_ret:NextNumber(0.8, 1.2);
        end;
    end;

    v302:PivotTo(CFrame_lookAlong_ret);

    if typeof(v290.LightTo) == "Vector3" then
        tiltLight(v302, CFrame_lookAlong_ret, v290.LightTo);
    end;

    for _, descendant in v302:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanQuery = false;
        end;
    end;

    v302.Parent = u6;
    local v303 = effectsIn(v302);
    local v304 = {
        age = 0,
        scale = 0,
        closeSweep = 0,
        kind = p286,
        size = v291,
        zone = v292,
        cframe = CFrame_lookAlong_ret
    };
    local v305;

    if typeof(v290.LightTo) == "Vector3" then
        v305 = CFrame.lookAlong(Vector3.new(v290.LightTo.X, CFrame_lookAlong_ret.Y, v290.LightTo.Z), CFrame_lookAlong_ret.LookVector) or nil;
    else
        v305 = nil;
    end;

    v304.zoneCFrame = v305;
    v304.asset = v302;
    v304.effects = v303;
    v304.fader = fader(v303);
    v304.duration = v290.Duration or (p289 or 30);
    v304.openTime = v290.OpenTime or 1.6;
    v304.closeTime = v290.CloseTime or 6;
    v304.lightHold = v290.LightHold or 6;
    v304.lightFade = v290.LightFade or 8;
    v304.clear = v290.Clear or 640;
    v304.taper = v290.Taper;
    v304.taperStart = v290.TaperStart or 0.6;
    local size = v304.size;
    local R = size.R;

    if not R then
        if size.Angle then
            local v306 = (size.L / 2) ^ 2;
            local L = size.L;
            local math_rad_ret = math.rad(size.Angle / 2);
            local v307 = v306 + (L * math.tan(math_rad_ret)) ^ 2;
            R = math.sqrt(v307) or math.sqrt((size.W / 2) ^ 2 + (size.L / 2) ^ 2);
        else
            R = math.sqrt((size.W / 2) ^ 2 + (size.L / 2) ^ 2);
        end;
    end;

    v304.pushRadius = R + (v290.CloudPush or 400);
    v304.closeStagger = 1 * v304.closeTime / 6;
    v304.openSweep = 0.7 * v304.openTime / 1.6;
    applyAlpha(v304.fader, 0);
    v304.images = {};

    for _, descendant in v302:GetDescendants() do
        local v308 = descendant:IsA("ImageLabel") and "ImageTransparency" or descendant:IsA("Decal") and "Transparency";

        if v308 then
            table.insert(v304.images, {
                instance = descendant,
                property = v308,
                base = descendant[v308] < 1 and descendant[v308] or 0
            });
        end;
    end;

    for _, v in v304.images do
        v.instance[v.property] = 1 - (1 - v.base) * 0;
    end;

    setEnabled(v303, true);

    if p286 == "Wedge" then
        local math_rad_ret = math.rad(v291.Angle / 2);
        v304.wedgeTan = math.tan(math_rad_ret);
        v304.closeSweep = 2 * v304.closeTime / 6;
        v304.banks = {};
        local Random_new_ret2 = Random.new();

        for _, v in u1 do
            local v309 = v;

            for _, v2 in { 1, -1 } do
                local v310 = v2;

                for i = v309.spacing / 2, v291.L, v309.spacing do
                    local v311 = CFrame_lookAlong_ret.LookVector + CFrame_lookAlong_ret.RightVector * v310 * v304.wedgeTan;
                    local v312 = Random_new_ret2:NextInteger(0, 1) * 3.141592653589793;
                    local v313 = CFrame.lookAlong(Vector3.new(0, 0, 0), v311) * CFrame.Angles(0, v312 + Random_new_ret2:NextNumber(-0.03, 0.03), 0);
                    local v314, v315 = makeCloud(Random_new_ret2, v309.width, v309.length, CFrame.new(Vector3_new_ret.X, 808, Vector3_new_ret.Z));
                    v314.Parent = v302;
                    local banks = v304.banks;
                    local v316 = {
                        asset = v314,
                        images = v315,
                        rotation = v313,
                        side = v310,
                        t = i,
                        offset = v309.offset,
                        y = 808 + Random_new_ret2:NextNumber(-8, 8),
                        jitter = Random_new_ret2:NextNumber()
                    };
                    local v317 = CFrame_lookAlong_ret.Position + CFrame_lookAlong_ret.LookVector * (i - v291.L / 2) + CFrame_lookAlong_ret.RightVector * v310 * (i * v304.wedgeTan + v309.offset);
                    local v318 = Random_new_ret2:NextNumber();
                    local v319 = math.noise(v317.X / 650, v317.Z / 650, 11.7) * 1.8 + 0.5 + (v318 - 0.5) * 0.25;
                    local math_clamp_ret = math.clamp(v319, 0, 1);
                    v316.patch = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.78;
                    table.insert(banks, v316);
                    local _ = i;
                end;
            end;
        end;

        updateBanks(v304);
    end;

    v304.flares = {};

    for _, descendant in v302:GetDescendants() do
        if descendant.Name == "LensFlareSource" and (descendant:IsA("BasePart") or descendant:IsA("Attachment")) then
            local flares = v304.flares;
            local v320 = {
                source = descendant,
                strength = descendant:GetAttribute("LensFlareStrength") or 1
            };
            table.insert(flares, v320);
            descendant:SetAttribute("LensFlareStrength", 0);
            descendant:AddTag("LensFlare");
        end;
    end;

    table.insert(u13, v304);

    return v304;
end;

v4.DEFAULT_SIZE = u2;
v4.DEFAULT_DURATION = 30;
v4.CLOUD_PUSH = 400;
v4.OPEN_TIME = 1.6;
v4.CLOSE_TIME = 6;
v4.CLOUD_HEIGHT = 843;

return v4;