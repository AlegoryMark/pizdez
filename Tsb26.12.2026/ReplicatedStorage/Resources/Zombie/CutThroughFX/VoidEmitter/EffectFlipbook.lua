-- ModuleScript: EffectFlipbook
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectFlipbook

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local RunService = game:GetService("RunService");
local EffectMath = require(script.Parent.EffectMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Get = Attributes.Get;
local u1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local success = pcall(function() -- Line: 11
    return Instance.new("Decal").UVOffset;
end);
local u3 = RunService:IsStudio();
local u4 = {};
local u5 = {};
local u6 = 0;

local function packable(p7) -- Line: 20
    local v8;

    if p7 >= 0 and p7 < 9007199254740992 then
        v8 = p7 == math.floor(p7);
    else
        v8 = false;
    end;

    return v8;
end;

local function remember(p9, p10) -- Line: 23
    -- upvalues: u6 (ref), u5 (ref), u4 (ref)
    if u6 >= 512 then
        u5 = u4;
        u4 = {};
        u6 = 0;
    end;

    u4[p9] = p10;
    u6 = u6 + 1;
end;

function u1.Decode(p11) -- Line: 32
    -- upvalues: u4 (ref), u5 (ref), u6 (ref)
    local v12 = typeof(p11);

    if v12 == "string" then
        local v13 = u4[p11];

        if v13 then
            return v13;
        end;

        local v14 = u5[p11];

        if v14 then
            if u6 >= 512 then
                u5 = u4;
                u4 = {};
                u6 = 0;
            end;

            u4[p11] = v14;
            u6 = u6 + 1;

            return v14;
        end;
    end;

    local v15 = {};
    local v16;

    if v12 == "buffer" or v12 == "string" and (#p11 % 8 == 0 and not p11:find("rbxasset", 1, true)) then
        v16 = true;
        local v17;

        if v12 == "buffer" then
            v17 = p11;
        else
            v17 = buffer.fromstring(p11);
        end;

        local buffer_len_ret = buffer.len(v17);

        for i = 0, math.min(buffer_len_ret, 8192) - 8, 8 do
            local buffer_readf64_ret = buffer.readf64(v17, i);
            local v18;

            if buffer_readf64_ret >= 0 and buffer_readf64_ret < 9007199254740992 then
                v18 = buffer_readf64_ret == math.floor(buffer_readf64_ret);
            else
                v18 = false;
            end;

            if not v18 then
                table.clear(v15);
                v16 = false;
                break;
            end;

            local v19 = "rbxassetid://" .. string.format("%.0f", (math.abs(buffer_readf64_ret)));
            table.insert(v15, v19);
            local _ = i;
        end;
    else
        v16 = false;
    end;

    if not v16 and v12 == "string" then
        for i in p11:gmatch("%d+") do
            table.insert(v15, "rbxassetid://" .. i);
        end;
    end;

    if v12 == "string" then
        if u6 >= 512 then
            u5 = u4;
            u4 = {};
            u6 = 0;
        end;

        u4[p11] = v15;
        u6 = u6 + 1;
    end;

    return v15;
end;

local u20 = {};

local function preload(p21, p22) -- Line: 73
    -- upvalues: u20 (copy), ContentProvider (copy)
    if u20[p21] then
        return;
    end;

    u20[p21] = true;
    local u23 = {};

    for _, v in p22 do
        if v ~= "rbxassetid://0" then
            local Decal = Instance.new("Decal");
            Decal.Texture = v;
            table.insert(u23, Decal);
        end;
    end;

    if #u23 == 0 then
        return;
    end;

    task.spawn(function() -- Line: 89
        -- upvalues: ContentProvider (ref), u23 (copy)
        pcall(ContentProvider.PreloadAsync, ContentProvider, u23);

        for _, v in u23 do
            v:Destroy();
        end;
    end);
end;

local u24 = {
    once = "Once",
    loop = "Loop",
    pingpong = "PingPong",
    random = "Random"
};
local u25 = {};

local function keys(p26) -- Line: 100
    return {
        Mode = p26 .. "_Mode",
        Loops = p26 .. "_Loops",
        Speed = p26 .. "_Speed",
        Delay = p26 .. "_Delay",
        StartRandom = p26 .. "_StartRandom"
    };
end;

local u27 = {
    Mode = "Flipbook_Mode",
    Loops = "Flipbook_Loops",
    Speed = "Flipbook_Speed",
    Delay = "Flipbook_Delay",
    StartRandom = "Flipbook_StartRandom"
};
local u28 = {
    Mode = "UV_Mode",
    Loops = "UV_Loops",
    Speed = "UV_Speed",
    Delay = "UV_Delay",
    StartRandom = "UV_StartRandom"
};

local function mode(p29, p30) -- Line: 110
    -- upvalues: Get (copy), u25 (copy), u24 (copy)
    local v31 = Get(p29, p30.Mode);

    if typeof(v31) ~= "string" then
        return "Once";
    end;

    local v32 = u25[v31];

    if not v32 then
        v32 = u24[string.lower(v31):gsub("%A", "")] or "Once";

        if #v31 <= 32 then
            u25[v31] = v32;
        end;
    end;

    return v32;
end;

local function loops(p33, p34) -- Line: 124
    -- upvalues: EffectMath (copy)
    local v35 = EffectMath.Number(p33, p34.Loops, 0);
    local math_floor_ret = math.floor(v35);

    return math.max(0, math_floor_ret);
end;

local function speed(p36, p37) -- Line: 127
    -- upvalues: EffectMath (copy)
    return math.max(0, EffectMath.Number(p36, p37.Speed, 1));
end;

local function delay(p38, p39) -- Line: 130
    -- upvalues: EffectMath (copy)
    return math.max(0, EffectMath.Number(p38, p39.Delay, 0));
end;

local function state(p40) -- Line: 133
    -- upvalues: u2 (copy)
    local v41 = u2[p40];

    if not v41 then
        v41 = {
            seed = math.random(1, 2147483646)
        };
        u2[p40] = v41;
    end;

    return v41;
end;

local function plays(p42, p43, p44, p45, p46) -- Line: 141
    -- upvalues: EffectMath (copy), Get (copy), u2 (copy)
    local v47 = p44 - math.max(0, EffectMath.Number(p42, p43.Delay, 0));
    local v48 = math.max(0, v47) * math.max(0, EffectMath.Number(p42, p43.Speed, 1)) / math.max(0.001, p45);

    if p46 and Get(p42, p43.StartRandom) == true then
        local v49 = u2[p46];

        if not v49 then
            v49 = {
                seed = math.random(1, 2147483646)
            };
            u2[p46] = v49;
        end;

        v48 = v48 + v49.seed % 1000 / 1000;
    end;

    return v48;
end;

local function sweep(p50, p51, p52) -- Line: 148
    if p50 == "Once" then
        return math.min(p51, 1), false, p51 >= 1;
    end;

    if p52 > 0 and p52 <= p51 then
        local v53;

        if p50 == "PingPong" then
            v53 = p52 % 2 == 0;
        else
            v53 = false;
        end;

        return v53 and 0 or 1, v53, true;
    end;

    local math_floor_ret = math.floor(p51);
    local v54 = p51 - math_floor_ret;

    if p50 == "PingPong" and math_floor_ret % 2 == 1 then
        return 1 - v54, true, false;
    end;

    return v54, false, false;
end;

local u55 = setmetatable({}, {
    __mode = "k"
});

local function planOf(p56) -- Line: 167
    -- upvalues: Attributes (copy), u55 (copy), Get (copy), u1 (copy), mode (copy), u27 (copy), EffectMath (copy), u3 (copy), preload (copy)
    local v57 = Attributes.Snapshot(p56);
    local v58 = u55[p56];

    if v58 then
        if v57 then
            if v58.snapshot == v57 then
                return v58;
            end;
        elseif v58.snapshot == nil and os.clock() < v58.expires then
            return v58;
        end;
    end;

    local v59 = Get(p56, "FlipbookTextures");
    local v60 = u1.Decode(v59);
    local v61 = {
        snapshot = v57,
        expires = os.clock() + 0.25,
        enabled = Get(p56, "FlipbookEnabled") == true,
        frames = v60,
        shown = v60,
        kind = mode(p56, u27)
    };
    local v62 = EffectMath.Number(p56, u27.Loops, 0);
    local math_floor_ret = math.floor(v62);
    v61.loops = math.max(0, math_floor_ret);
    v61.speed = math.max(0, EffectMath.Number(p56, u27.Speed, 1));
    v61.delay = math.max(0, EffectMath.Number(p56, u27.Delay, 0));
    v61.startRandom = Get(p56, u27.StartRandom) == true;
    v61.reverse = Get(p56, "Flipbook_Reverse") == true;
    v61.fps = EffectMath.Number(p56, "Flipbook_FPS", 0);
    v61.sync = Get(p56, "SyncDuration") and true or false;
    v61.change = EffectMath.Number(p56, "Flipbook_Change_Duration", nil);
    v61.startFrame = EffectMath.Number(p56, "Flipbook_StartFrame", 1);
    v61.endFrame = EffectMath.Number(p56, "Flipbook_EndFrame", 0);
    v61.ease = EffectMath.Easer(Get(p56, "Flipbook_Change_Curve"), p56, "Flipbook_Change");
    local v63 = false;

    if u3 then
        for _, v in p56:GetTags() do
            if v:sub(1, 16) == "_local_flipbook_" then
                v63 = true;
                break;
            end;
        end;
    end;

    if v63 then
        local v64 = {};

        for i, v in v60 do
            v64[i] = v:gsub("rbxassetid://", "rbxtemp://");
        end;

        v61.shown = v64;
    elseif v61.enabled and typeof(v59) == "string" then
        preload(v59, v60);
    end;

    u55[p56] = v61;

    return v61;
end;

local function range(p65, p66) -- Line: 222
    local math_floor_ret = math.floor(p65.startFrame);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, p66);
    local math_floor_ret2 = math.floor(p65.endFrame);

    if math_floor_ret2 < 1 then
        return math_clamp_ret, p66;
    end;

    return math_clamp_ret, math.clamp(math_floor_ret2, math_clamp_ret, p66);
end;

local function span(p67, p68, p69) -- Line: 228
    if p67.fps > 0 then
        return p69 / p67.fps;
    end;

    if p67.sync and (p67.kind == "Once" or p67.loops > 0) then
        return math.max(0.001, p68 - p67.delay) / (p67.kind == "Once" and 1 or p67.loops);
    end;

    return p67.change or p68;
end;

function u1.Span(p70, p71, p72) -- Line: 237
    -- upvalues: planOf (copy)
    local v73 = planOf(p70);

    if v73.fps > 0 then
        return p72 / v73.fps;
    end;

    if v73.sync and (v73.kind == "Once" or v73.loops > 0) then
        return math.max(0.001, p71 - v73.delay) / (v73.kind == "Once" and 1 or v73.loops);
    end;

    return v73.change or p71;
end;

function u1.Length(p74, p75, p76) -- Line: 240
    -- upvalues: Get (copy), planOf (copy)
    if p76 == nil and Get(p74, "FlipbookEnabled") ~= true then
        return 0;
    end;

    local v77 = planOf(p74);
    local v78 = p76 == nil and #v77.frames or p76;

    if v78 < 1 then
        return 0;
    end;

    if v77.kind ~= "Once" and v77.loops == 0 or v77.speed <= 0 then
        return 0;
    end;

    local math_floor_ret = math.floor(v77.startFrame);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, v78);
    local math_floor_ret2 = math.floor(v77.endFrame);

    if math_floor_ret2 >= 1 then
        v78 = math.clamp(math_floor_ret2, math_clamp_ret, v78);
    end;

    local delay2 = v77.delay;
    local v79 = v78 - math_clamp_ret + 1;
    local v80;

    if v77.fps > 0 then
        v80 = v79 / v77.fps;
    elseif v77.sync and (v77.kind == "Once" or v77.loops > 0) then
        v80 = math.max(0.001, p75 - v77.delay) / (v77.kind == "Once" and 1 or v77.loops);
    else
        v80 = v77.change or p75;
    end;

    return delay2 + v80 * (v77.kind == "Once" and 1 or v77.loops) / v77.speed;
end;

local function randomFrame(p81, p82, p83) -- Line: 258
    -- upvalues: u2 (copy)
    if p83 < 2 then
        return 1;
    end;

    local v84 = u2[p81];

    if not v84 then
        v84 = {
            seed = math.random(1, 2147483646)
        };
        u2[p81] = v84;
    end;

    if v84.step ~= p82 then
        local Random_new_ret = Random.new(v84.seed + p82 * 7919);
        local v85;

        if v84.frame then
            v85 = Random_new_ret:NextInteger(1, p83 - 1);

            if v84.frame <= v85 then
                v85 = v85 + 1;
            end;
        else
            v85 = Random_new_ret:NextInteger(1, p83);
        end;

        v84.step = p82;
        v84.frame = v85;
    end;

    return v84.frame;
end;

local function frameAt(p86, p87, p88, p89, p90) -- Line: 279
    -- upvalues: u2 (copy), randomFrame (copy)
    if p89 < 1 then
        return nil;
    end;

    local math_floor_ret = math.floor(p86.startFrame);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, p89);
    local math_floor_ret2 = math.floor(p86.endFrame);

    if math_floor_ret2 >= 1 then
        p89 = math.clamp(math_floor_ret2, math_clamp_ret, p89);
    end;

    local v91 = p89 - math_clamp_ret + 1;
    local kind = p86.kind;
    local loops2 = p86.loops;
    local v92 = math.max(0, p87 - p86.delay) * p86.speed;
    local v93;

    if p86.fps > 0 then
        v93 = v91 / p86.fps;
    elseif p86.sync and (p86.kind == "Once" or p86.loops > 0) then
        v93 = math.max(0.001, p88 - p86.delay) / (p86.kind == "Once" and 1 or p86.loops);
    else
        v93 = p86.change or p88;
    end;

    local v94 = v92 / math.max(0.001, v93);

    if p86.startRandom then
        local v95 = u2[p90];

        if not v95 then
            v95 = {
                seed = math.random(1, 2147483646)
            };
            u2[p90] = v95;
        end;

        v94 = v94 + v95.seed % 1000 / 1000;
    end;

    local v96;

    if kind == "Random" then
        local math_floor_ret3 = math.floor(v94 * v91);

        if loops2 > 0 then
            math_floor_ret3 = math.min(math_floor_ret3, loops2 * v91 - 1);
        end;

        v96 = randomFrame(p90, math_floor_ret3, v91);
    else
        local v97, v98, v99;

        if kind == "Once" then
            v97 = math.min(v94, 1);
            v98 = v94 >= 1;
            v99 = false;
        elseif loops2 > 0 and loops2 <= v94 then
            if kind == "PingPong" then
                v99 = loops2 % 2 == 0;
            else
                v99 = false;
            end;

            v97 = v99 and 0 or 1;
            v98 = true;
        else
            local math_floor_ret3 = math.floor(v94);
            v97 = v94 - math_floor_ret3;

            if kind == "PingPong" and math_floor_ret3 % 2 == 1 then
                v97 = 1 - v97;
                v98 = false;
                v99 = true;
            else
                v98 = false;
                v99 = false;
            end;
        end;

        local v100 = p86.ease(v97);
        local math_clamp_ret2 = math.clamp(v100, 0, 1);
        local v101;

        if kind == "Once" and p86.fps <= 0 then
            v101 = math.round(math_clamp_ret2 * v91);
        elseif kind == "PingPong" and v91 > 1 then
            if v98 then
                v101 = v99 and 1 or v91;
            else
                v101 = math.floor(math_clamp_ret2 * (v91 - 1)) + (v99 and 2 or 1);
            end;
        else
            v101 = math.floor(math_clamp_ret2 * v91) + 1;
        end;

        v96 = math.clamp(v101, 1, v91);
    end;

    local v102 = math_clamp_ret + v96 - 1;

    if p86.reverse then
        v102 = math_clamp_ret + p89 - v102;
    end;

    return v102;
end;

function u1.Index(p103, p104, p105, p106, p107) -- Line: 315
    -- upvalues: frameAt (copy), planOf (copy)
    return frameAt(planOf(p103), p104, p105, p106, p107 or p103);
end;

local u108 = setmetatable({}, {
    __mode = "k"
});

local function slotOf(p109) -- Line: 320
    -- upvalues: u108 (copy)
    local v110 = u108[p109];

    if v110 == nil then
        v110 = (p109:IsA("Decal") or (p109:IsA("Beam") or p109:IsA("Trail"))) and "Texture" or (p109:IsA("MeshPart") and "TextureID" or (p109:IsA("SpecialMesh") and "TextureId" or false));
        u108[p109] = v110;
    end;

    return v110;
end;

function u1.Apply(p111, p112, p113, p114) -- Line: 337
    -- upvalues: Get (copy), slotOf (copy), planOf (copy), frameAt (copy)
    if Get(p111, "FlipbookEnabled") ~= true then
        return;
    end;

    local v115 = slotOf(p112);

    if not v115 then
        return;
    end;

    local v116 = planOf(p111);
    local v117 = frameAt(v116, p113, p114, #v116.frames, p112);

    if not v117 then
        return;
    end;

    local v118 = v116.shown[v117];

    if p112[v115] ~= v118 then
        p112[v115] = v118;
    end;
end;

local function vector(p119) -- Line: 357
    if typeof(p119) == "Vector2" then
        return p119;
    end;

    return nil;
end;

function u1.UV(p120, p121, p122, p123) -- Line: 360
    -- upvalues: success (copy), Get (copy), mode (copy), u28 (copy), EffectMath (copy), plays (copy)
    if not (success and p121:IsA("Decal")) then
        return;
    end;

    local v124 = Get(p120, "UVOffset_Start");

    if typeof(v124) ~= "Vector2" then
        v124 = nil;
    end;

    local v125 = Get(p120, "UVOffset_End");

    if typeof(v125) ~= "Vector2" then
        v125 = nil;
    end;

    local v126 = Get(p120, "UVScale_Start");

    if typeof(v126) ~= "Vector2" then
        v126 = nil;
    end;

    local v127 = Get(p120, "UVScale_End");

    if typeof(v127) ~= "Vector2" then
        v127 = nil;
    end;

    if not (v124 or (v125 or (v126 or v127))) then
        return;
    end;

    local v128 = mode(p120, u28);
    local v129 = v128 == "Random" and "Loop" or v128;
    local v130 = EffectMath.Number(p120, "UV_Duration", 0);

    if v130 <= 0 then
        v130 = p123;
    end;

    local v131 = plays(p120, u28, p122, v130, p121);
    local v132 = EffectMath.Number(p120, u28.Loops, 0);
    local math_floor_ret = math.floor(v132);
    local math_max_ret = math.max(0, math_floor_ret);
    local v133;

    if v129 == "Once" then
        v133 = math.min(v131, 1);
        local _ = v131 >= 1;
    elseif math_max_ret > 0 and math_max_ret <= v131 then
        local v134;

        if v129 == "PingPong" then
            v134 = math_max_ret % 2 == 0;
        else
            v134 = false;
        end;

        v133 = v134 and 0 or 1;
    else
        local math_floor_ret2 = math.floor(v131);
        v133 = v131 - math_floor_ret2;

        if v129 == "PingPong" and math_floor_ret2 % 2 == 1 then
            v133 = 1 - v133;
        end;
    end;

    local v135 = EffectMath.Ease(Get(p120, "UV_Curve"), v133, p120, "UV");
    local v136 = p120:IsA("Decal");

    if v124 or v125 then
        if not v124 then
            if v136 then
                v124 = p120.UVOffset;
            else
                v124 = Vector2.zero;
            end;
        end;

        local v137 = v124 + ((v125 or v124) - v124) * v135;

        if p121.UVOffset ~= v137 then
            p121.UVOffset = v137;
        end;
    end;

    if v126 or v127 then
        if not v126 then
            if v136 then
                v126 = p120.UVScale;
            else
                v126 = Vector2.one;
            end;
        end;

        local v138 = v126 + ((v127 or v126) - v126) * v135;

        if p121.UVScale ~= v138 then
            p121.UVScale = v138;
        end;
    end;
end;

local function frameNumber(p139) -- Line: 395
    return tonumber(string.match(p139.Name, "%d+")) or 0;
end;

function u1.InnerFrames(p140) -- Line: 398
    local v141 = {};

    for _, child in p140:GetChildren() do
        if child:IsA("Decal") then
            table.insert(v141, child);
        end;
    end;

    if #v141 == 0 then
        return nil;
    end;

    table.sort(v141, function(p142, p143) -- Line: 408
        return (tonumber(string.match(p142.Name, "%d+")) or 0) < (tonumber(string.match(p143.Name, "%d+")) or 0);
    end);

    return v141;
end;

function u1.FrameId(p144) -- Line: 413
    return tonumber(string.match(p144.Texture, "%d+")) or 0;
end;

function u1.IsOlder(p145) -- Line: 416
    local v146 = p145:IsA("Decal") and not p145:GetAttribute("FlipbookEnabled") and p145:FindFirstChildWhichIsA("Decal") ~= nil;

    return v146;
end;

function u1.Merge(p147) -- Line: 419
    -- upvalues: u1 (copy)
    if not u1.IsOlder(p147) then
        return false;
    end;

    local v148 = u1.InnerFrames(p147);

    if #v148 > 1024 then
        return false;
    end;

    local buffer_create_ret = buffer.create(#v148 * 8);

    for i, v in v148 do
        local v149 = u1.FrameId(v);
        local v150;

        if v149 >= 0 and v149 < 9007199254740992 then
            v150 = v149 == math.floor(v149);
        else
            v150 = false;
        end;

        if not v150 then
            return false;
        end;

        buffer.writef64(buffer_create_ret, (i - 1) * 8, v149);
    end;

    p147:SetAttribute("FlipbookTextures", buffer.tostring(buffer_create_ret));
    p147:SetAttribute("FlipbookEnabled", true);

    for _, v in v148 do
        v:Destroy();
    end;

    return true;
end;

return u1;