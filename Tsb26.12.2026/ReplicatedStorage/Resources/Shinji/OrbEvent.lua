-- ModuleScript: OrbEvent
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local HttpService = game:GetService("HttpService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local CFrame_new_ret = CFrame.new(77.81, 1.315, -277.6);
local u1 = { {
        Name = "CloudDragon",
        Motion = "Cloud",
        From = 100,
        Gone = 330
    }, {
        Name = "BoltDragon",
        Motion = "Bolt",
        From = 100,
        Show = 264,
        Gone = 345
    } };
local u2 = { "Cloud", "CloudSplash", "EdgeSmoke", "KanjiCharge", "LightningCoat", "LightningBody", "CloudBurst", "hitfloor", "Charge", "hitfloor2", "Full", "Aura", "CloudGone" };
local u3 = { { 7, "Cloud" }, { 7, "CloudSplash", { "CloudBolts", "Cloud_Big", "e" } }, { 7, "CloudSplash", { "CloudBolts", "Cloud_Big", "e2" } }, { 100, "CloudSplash" }, { 100, "EdgeSmoke" }, { 216, "KanjiCharge" }, { 264, "LightningCoat" }, { 264, "LightningBody" }, { 277, "CloudDragon", { "RootPart", "Bone.006", "Body01", "scream" } }, { 314, "CloudBurst" }, { 317, "hitfloor" }, { 329, "Charge" }, { 357, "hitfloor2", { "Lightning" } }, { 388, "Full" }, { 395, "CloudGone" } };
local u4 = { "Cloud", "CloudSplash", "EdgeSmoke", "CloudBurst" };
local u5 = { { 100, 0.6, 1.2, 14 }, { 277, 0.15, 0.7, 22 }, { 317, 0, 0.8, 34 }, { 357, 0, 0.5, 26 }, { 395, 0, 0.5, 20 } };
local Color3_new_ret = Color3.new(0.149, 0.149, 0.149);
local Color3_new_ret2 = Color3.new(0.133, 0.133, 0.133);
local u6 = { { 0, 0 }, { 111, 1 }, { 172, 1 }, { 395, 0 } };
local u7 = { { 0, 0 }, { 99, 1 }, { 380, 1 }, { 524, 0 } };
local v8 = {};
local u9 = {};
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;

local function library() -- Line: 71
    -- upvalues: u10 (ref)
    u10 = u10 or require(script:WaitForChild("VoidEmitter"));

    return u10;
end;

local function curve(p15, p16) -- Line: 76
    if p16 <= p15[1][1] then
        return p15[1][2];
    end;

    for i = 1, #p15 - 1 do
        local v17 = p15[i];
        local v18 = p15[i + 1];

        if p16 < v18[1] then
            return v17[2] + (v18[2] - v17[2]) * (p16 - v17[1]) / (v18[1] - v17[1]);
        end;

        local _ = i;
    end;

    return p15[#p15][2];
end;

local function find(p19, p20) -- Line: 89
    for _, v in ipairs(p20 or {}) do
        if p19 then
            p19 = p19:FindFirstChild(v);
        end;
    end;

    return p19;
end;

local function source(p21) -- Line: 96
    local script_Kit = script.Kit;

    return script_Kit.VFX:FindFirstChild(p21) or script_Kit:FindFirstChild(p21);
end;

local function links() -- Line: 101
    -- upvalues: u12 (ref)
    if u12 then
        return u12;
    end;

    u12 = {};

    for _, descendant in ipairs(script.Kit:GetDescendants()) do
        if descendant:IsA("ObjectValue") and descendant.Value then
            u12[descendant.Value] = true;
        end;
    end;

    return u12;
end;

local function motion(p22) -- Line: 114
    -- upvalues: u13 (ref), HttpService (copy)
    u13 = u13 or {};

    if u13[p22] then
        return u13[p22];
    end;

    local v23 = require(script.Motion:WaitForChild(p22));
    local v24 = HttpService:JSONDecode(v23.Data);
    local v25 = 0;
    local v26 = {};

    for i, v in ipairs(v23.Bones) do
        local v27 = v23.Counts[i];
        local table_create_ret = table.create(v27);
        local table_create_ret2 = table.create(v27);
        local table_create_ret3 = table.create(v27);

        for i2 = 1, v27 do
            local buffer_readu16_ret = buffer.readu16(v24, v25);
            table_create_ret[i2] = buffer_readu16_ret % 32768;
            table_create_ret2[i2] = buffer_readu16_ret >= 32768;
            table_create_ret3[i2] = CFrame.new(buffer.readf32(v24, v25 + 2), buffer.readf32(v24, v25 + 6), buffer.readf32(v24, v25 + 10), buffer.readi16(v24, v25 + 14), buffer.readi16(v24, v25 + 16), buffer.readi16(v24, v25 + 18), (buffer.readi16(v24, v25 + 20)));
            v25 = v25 + 22;
            local _ = i2;
        end;

        v26[i] = {
            bone = v,
            frames = table_create_ret,
            holds = table_create_ret2,
            poses = table_create_ret3
        };
    end;

    u13[p22] = v26;

    return v26;
end;

local function pose(p28, p29) -- Line: 141
    for _, v in ipairs(p28.tracks) do
        local v30, v31, v32, v33;
        local v34 = 0;

        while true do
            if v34 == 0 then
                v34 = -1;
                v31 = v.frames;
                v30 = v.at;
                local v35 = #v.frames;
                v32 = v;

                while v30 < v35 and v31[v30 + 1] <= p29 do
                    v30 = v30 + 1;
                end;

                v32.at = v30;
                v33 = v32.poses[v30];

                if v30 < v35 and (not v32.holds[v30] and v31[v30] < p29) then
                    v34 = 1;
                    continue;
                end;

                if v32.set == v30 then
                    v34 = 2;
                    continue;
                end;

                v32.set = v30;
                v32.bone.Transform = v33;
                v34 = 3;
                continue;
            elseif v34 == 1 then
                v34 = -1;
                v32.bone.Transform = v33:Lerp(v32.poses[v30 + 1], (p29 - v31[v30]) / (v31[v30 + 1] - v31[v30]));
                v34 = 2;
                continue;
            elseif v34 == 2 then
                v34 = -1;
                v32.set = nil;
                v34 = 3;
                continue;
            elseif v34 == 3 then
                v34 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end;

local function baseLight(p36) -- Line: 160
    -- upvalues: Lighting (copy)
    local shared_oglightning = shared.oglightning;
    local v37;

    if type(shared_oglightning) == "table" then
        v37 = shared_oglightning.props and shared_oglightning.props[p36];
    else
        v37 = false;
    end;

    if v37 == nil then
        v37 = Lighting[p36];
    end;

    return v37;
end;

local function lightState() -- Line: 169
    -- upvalues: LocalPlayer (copy), Lighting (copy)
    local v38 = workspace.Terrain:FindFirstChildOfClass("Clouds");
    local v39;

    if type(shared.oglightning) == "table" then
        v39 = shared.oglightning.clouds;
    else
        v39 = false;
    end;

    local v40 = LocalPlayer:GetAttribute("S_DayNight") and not workspace:GetAttribute("FixedLighting");
    local v41 = {};
    local shared_oglightning = shared.oglightning;
    local v42;

    if type(shared_oglightning) == "table" then
        v42 = shared_oglightning.props and shared_oglightning.props.Ambient;
    else
        v42 = false;
    end;

    if v42 == nil then
        v42 = Lighting.Ambient;
    end;

    v41.ambient = v42;
    local v43 = v40 and Lighting.Brightness;

    if not v43 then
        local shared_oglightning2 = shared.oglightning;

        if type(shared_oglightning2) == "table" then
            v43 = shared_oglightning2.props and shared_oglightning2.props.Brightness;
        else
            v43 = false;
        end;

        if v43 == nil then
            v43 = Lighting.Brightness;
        end;
    end;

    v41.brightness = v43;
    v41.clouds = v38;
    local v44;

    if v38 then
        v44 = v39 and v39.Cover or v38.Cover;
    else
        v44 = v38;
    end;

    v41.cover = v44;

    if v38 then
        v38 = v39 and v39.Color or v38.Color;
    end;

    v41.color = v38;

    return v41;
end;

local function setLight(p45, p46, p47) -- Line: 182
    -- upvalues: Lighting (copy), Color3_new_ret (copy), Color3_new_ret2 (copy)
    Lighting.Ambient = p45.ambient:Lerp(Color3_new_ret, p46);
    Lighting.Brightness = p45.brightness * (1 - p46);
    local clouds = p45.clouds;

    if clouds and clouds.Parent then
        clouds.Cover = p45.cover + (1 - p45.cover) * p47;
        clouds.Color = p45.color:Lerp(Color3_new_ret2, p47);
    end;

    p45.light = p46;
    p45.cloud = p47;
end;

local function inCutscene() -- Line: 193
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v48;

    if workspace_CurrentCamera == nil then
        v48 = false;
    else
        v48 = workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable;
    end;

    return v48;
end;

local function endLight(u49, p50) -- Line: 198
    -- upvalues: u14 (ref), setLight (copy), RunService (copy), LocalPlayer (copy)
    local lighting = u49.lighting;
    u49.lighting = nil;

    if not lighting or u14 ~= u49 then
        return;
    end;

    if p50 then
        setLight(lighting, 0, 0);
        u14 = nil;

        return;
    end;

    local u51 = lighting.light or 0;
    local u52 = lighting.cloud or 0;
    local os_clock_ret = os.clock();
    local u53 = nil;
    u53 = RunService.PreRender:Connect(function() -- Line: 212
        -- upvalues: u14 (ref), u49 (copy), u53 (ref), LocalPlayer (ref), os_clock_ret (copy), setLight (ref), lighting (copy), u51 (copy), u52 (copy)
        if u14 ~= u49 then
            u53:Disconnect();

            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v54;

        if workspace_CurrentCamera == nil then
            v54 = false;
        else
            v54 = workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable;
        end;

        if v54 then
            return;
        end;

        local v55;

        if LocalPlayer:GetAttribute("InRace") then
            v55 = 0;
        else
            local v56 = (os.clock() - os_clock_ret) / 0.5;
            v55 = 1 - math.min(v56, 1);
        end;

        setLight(lighting, u51 * v55, u52 * v55);

        if v55 <= 0 then
            u14 = nil;
            u53:Disconnect();
        end;
    end);
end;

local function shake(p57, u58) -- Line: 229
    -- upvalues: script_Parent (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local u59 = 1 - math.clamp(((workspace_CurrentCamera.CFrame.Position - p57.origin.Position).Magnitude - 180) / 520, 0, 1) * 0.55;
    pcall(function() -- Line: 236
        -- upvalues: script_Parent (ref), u58 (copy), u59 (copy)
        require(script_Parent.FX).ShakeCamera(u58[2], u58[3], u58[4] * u59);
    end);
end;

local function emit(p60, p61, p62) -- Line: 241
    -- upvalues: u10 (ref)
    if not p62 then
        return;
    end;

    u10 = u10 or require(script:WaitForChild("VoidEmitter"));
    local success, result = pcall(u10.emit, p62);

    if not success or type(result) ~= "table" then
        if not success then
            warn("[Shinji] " .. p62.Name .. " did not play: " .. tostring(result));
        end;

        return;
    end;

    p60.handles[p61] = p60.handles[p61] or {};
    table.insert(p60.handles[p61], result);
end;

local function drop(p63, p64) -- Line: 254
    for _, v in ipairs(p63.handles[p64] or {}) do
        pcall(v.Clear);
    end;

    p63.handles[p64] = nil;
    local v65 = p63.copies[p64];
    p63.copies[p64] = nil;

    if v65 then
        v65:Destroy();
    end;
end;

local function place(p66, p67) -- Line: 266
    if p66:IsA("BasePart") then
        p66.CFrame = p67 * p66.CFrame;
    end;

    for _, descendant in ipairs(p66:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CFrame = p67 * descendant.CFrame;
        end;
    end;
end;

local function bring(p68, p69, p70) -- Line: 277
    -- upvalues: links (copy), place (copy)
    local script_Kit = script.Kit;
    local v71 = script_Kit.VFX:FindFirstChild(p69) or script_Kit:FindFirstChild(p69);
    local v72 = v71:Clone();
    local v73 = links();
    local Descendants = v71:GetDescendants();
    local Descendants2 = v72:GetDescendants();

    if v73[v71] then
        p70[v71] = v72;
    end;

    for i, v in ipairs(Descendants) do
        if v73[v] then
            p70[v] = Descendants2[i];
        end;
    end;

    for _, v in ipairs(Descendants2) do
        if v:IsA("ObjectValue") and v.Value then
            table.insert(p68.values, v);
        end;
    end;

    p68.copies[p69] = v72;
    place(v72, p68.shift);

    return v72;
end;

local function stage(p74) -- Line: 300
    -- upvalues: u1 (copy), bring (copy), motion (copy), u2 (copy)
    local v75 = p74.frame() > 395;
    local v76 = {};

    for _, v in ipairs(u1) do
        if v75 then
            break;
        end;

        local v77 = bring(p74, v.Name, v76);
        local v78 = {};

        for i, v2 in ipairs((motion(v.Motion))) do
            v78[i] = {
                at = 1,
                bone = v77:FindFirstChild(v2.bone, true),
                frames = v2.frames,
                holds = v2.holds,
                poses = v2.poses
            };
        end;

        table.insert(p74.rigs, {
            info = v,
            root = v77.RootPart,
            home = v77.RootPart.CFrame,
            tracks = v78
        });
        local RootPart = v77.RootPart;
        RootPart.CFrame = RootPart.CFrame + Vector3.new(0, 6000, 0);
        v77.Parent = p74.folder;
        task.wait();

        if p74.over then
            return;
        end;
    end;

    for _, v in ipairs(v75 and { "Aura" } or u2) do
        bring(p74, v, v76);
        task.wait();

        if p74.over then
            for _, v2 in pairs(p74.copies) do
                v2:Destroy();
            end;

            return;
        end;
    end;

    for _, v in ipairs(p74.values) do
        v.Value = v76[v.Value] or v.Value;
    end;

    table.clear(p74.values);

    for _, v in pairs(p74.copies) do
        if v.Parent ~= p74.folder then
            v.Parent = p74.folder;
            task.wait();

            if p74.over then
                return;
            end;
        end;
    end;

    p74.ready = true;
end;

local function preload() -- Line: 347
    -- upvalues: u2 (copy), u1 (copy), ContentProvider (copy)
    local u79 = {};
    local u80 = {};

    local function want(p81) -- Line: 349
        -- upvalues: u80 (copy), u79 (copy)
        for _, descendant in ipairs(p81:GetDescendants()) do
            if descendant:IsA("MeshPart") then
                if not u80[descendant.MeshId] then
                    u80[descendant.MeshId] = true;
                    table.insert(u79, descendant);
                end;
            elseif (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam"))) and (descendant.Texture ~= "" and not u80[descendant.Texture]) then
                u80[descendant.Texture] = true;
                table.insert(u79, descendant);
            end;
        end;
    end;

    for _, v in ipairs(u2) do
        local script_Kit = script.Kit;
        want(script_Kit.VFX:FindFirstChild(v) or script_Kit:FindFirstChild(v));
    end;

    for _, v in ipairs(u1) do
        local Name = v.Name;
        local script_Kit = script.Kit;
        want(script_Kit.VFX:FindFirstChild(Name) or script_Kit:FindFirstChild(Name));
    end;

    table.insert(u79, 1, script.Dragon);

    for i = 1, #u79, 12 do
        local task_spawn = task.spawn;
        local l_pcall = pcall;
        local PreloadAsync = ContentProvider.PreloadAsync;
        local v82 = {};
        local math_min_ret = math.min(i + 11, #u79);
        v82[1] = table.unpack(u79, i, math_min_ret);
        task_spawn(l_pcall, PreloadAsync, ContentProvider, v82);
        task.wait();
        local _ = i;
    end;
end;

local function speaker(p83, p84, p85, p86) -- Line: 377
    local Part = Instance.new("Part");
    Part.Name = p84.Name;
    Part.Size = Vector3.new(1, 1, 1);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.Transparency = 1;
    Part.CFrame = p83.origin + Vector3.new(0, p85, 0);
    Part.Parent = p83.folder;

    return shared.sfx({
        SoundId = p84.SoundId,
        Volume = p86 or p84.Volume,
        Looped = p84.Looped,
        RollOffMode = p84.RollOffMode,
        RollOffMinDistance = p84.RollOffMinDistance,
        RollOffMaxDistance = p84.RollOffMaxDistance,
        Parent = Part
    });
end;

local function sound(p87) -- Line: 399
    -- upvalues: speaker (copy)
    local v88 = (p87.frame() - 0) / 60;

    if v88 >= 12.1 then
        return;
    end;

    local v89 = speaker(p87, script.Dragon, 40);

    if v88 > 0.15 then
        v89.TimePosition = v88;
    end;

    v89:Play();
    p87.roar = v89;
end;

local function hum(p90) -- Line: 412
    -- upvalues: speaker (copy), TweenService (copy)
    local v91 = speaker(p90, script.OrbLoop, 2.9, 0);
    p90.loop = v91;
    v91:Play();
    TweenService:Create(v91, TweenInfo.new(0.3), {
        Volume = script.OrbLoop.Volume
    }):Play();
end;

local function finish(u92, p93) -- Line: 419
    -- upvalues: u9 (copy), LocalPlayer (copy), endLight (copy), TweenService (copy), u10 (ref), drop (copy)
    if u92.over then
        return;
    end;

    u92.over = true;
    u9[u92.anchor] = nil;

    if u92.con then
        u92.con:Disconnect();
    end;

    u92.race:Disconnect();
    local v94 = p93 or u92.anchor:GetAttribute("Taker") == LocalPlayer.Name;
    endLight(u92, v94);
    local v95 = {};
    local v96;

    if v94 then
        v96 = u92.roar or false;
    else
        v96 = false;
    end;

    v95[1], v95[2] = u92.loop or false, v96;

    for _, v in ipairs(v95) do
        if v then
            TweenService:Create(v, TweenInfo.new(0.4), {
                Volume = 0
            }):Play();
        end;
    end;

    local Aura = u92.copies.Aura;

    if Aura and (u92.orb and not v94) then
        u10 = u10 or require(script:WaitForChild("VoidEmitter"));
        pcall(u10.disable, Aura);
    end;

    for i in pairs(table.clone(u92.handles)) do
        if v94 or i ~= "Aura" then
            drop(u92, i);
        end;
    end;

    local v97 = 12.6 + (0 - u92.frame()) / 60;
    task.delay(math.max(3, v97), function() -- Line: 446
        -- upvalues: u92 (copy)
        for _, v in ipairs(u92.handles.Aura or {}) do
            pcall(v.Clear);
        end;

        u92.folder:Destroy();
    end);
end;

local function step(p98) -- Line: 454
    -- upvalues: finish (copy), speaker (copy), u14 (ref), setLight (copy), curve (copy), u6 (copy), u7 (copy), drop (copy), pose (copy), u3 (copy), emit (copy), find (copy), u5 (copy), shake (copy), hum (copy), u4 (copy), u10 (ref)
    local v99 = p98.frame();

    if not p98.anchor:IsDescendantOf(workspace) or p98.anchor:GetAttribute("Taken") then
        finish(p98);

        return;
    end;

    if v99 < 0 then
        return;
    end;

    if not p98.sounded and v99 >= 0 then
        p98.sounded = true;
        local v100 = (p98.frame() - 0) / 60;

        if v100 < 12.1 then
            local v101 = speaker(p98, script.Dragon, 40);

            if v100 > 0.15 then
                v101.TimePosition = v100;
            end;

            v101:Play();
            p98.roar = v101;
        end;
    end;

    if p98.lighting and u14 == p98 then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v102;

        if workspace_CurrentCamera == nil then
            v102 = false;
        else
            v102 = workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable;
        end;

        if not v102 then
            setLight(p98.lighting, curve(u6, v99), (curve(u7, v99)));

            if v99 >= 524 then
                p98.lighting = nil;
                u14 = nil;
            end;
        end;
    end;

    if not p98.ready then
        return;
    end;

    for i = #p98.rigs, 1, -1 do
        local v103 = p98.rigs[i];
        local info = v103.info;
        local v104;

        if info.Gone <= v99 then
            table.remove(p98.rigs, i);
            drop(p98, info.Name);
            v104 = i;
        elseif (info.Show or info.From) <= v99 then
            if not v103.shown then
                v103.shown = true;
                v103.root.CFrame = v103.home;
            end;

            pose(v103, v99 - info.From);
            v104 = i;
        else
            v104 = i;
        end;
    end;

    while p98.mark <= #u3 and u3[p98.mark][1] <= v99 do
        local v105 = u3[p98.mark];
        p98.mark = p98.mark + 1;

        if v99 - v105[1] <= 24 and p98.copies[v105[2]] then
            emit(p98, v105[2], (find(p98.copies[v105[2]], v105[3])));
        end;
    end;

    while p98.shook <= #u5 and u5[p98.shook][1] <= v99 do
        local v106 = u5[p98.shook];
        p98.shook = p98.shook + 1;

        if v99 - v106[1] <= 24 then
            shake(p98, v106);
        end;
    end;

    if v99 >= 395 and not p98.orb then
        p98.orb = true;
        hum(p98);

        for _, v in ipairs(u4) do
            drop(p98, v);
        end;

        local Aura = p98.copies.Aura;
        u10 = u10 or require(script:WaitForChild("VoidEmitter"));
        local success, result = pcall(u10.enable, Aura);

        if success and type(result) == "table" then
            p98.handles.Aura = { result };
        end;
    end;

    if v99 >= 695 and not p98.swept then
        p98.swept = true;

        for i in pairs(table.clone(p98.copies)) do
            if i ~= "Aura" and i ~= "CloudGone" then
                drop(p98, i);
            end;
        end;
    end;

    if v99 >= 1595 and p98.copies.CloudGone then
        drop(p98, "CloudGone");
    end;
end;

local function play(u107) -- Line: 530
    -- upvalues: u9 (copy), play (copy), LocalPlayer (copy), CFrame_new_ret (copy), finish (copy), lightState (copy), u14 (ref), preload (copy), script_Parent (copy), stage (copy), RunService (copy), step (copy)
    if u9[u107] or not u107:IsDescendantOf(workspace) then
        return;
    end;

    local Attribute = u107:GetAttribute("Scene");

    if not Attribute then
        u107:GetAttributeChangedSignal("Scene"):Once(function() -- Line: 536
            -- upvalues: play (ref), u107 (copy)
            play(u107);
        end);

        return;
    end;

    if LocalPlayer:GetAttribute("InRace") then
        LocalPlayer:GetAttributeChangedSignal("InRace"):Once(function() -- Line: 542
            -- upvalues: play (ref), u107 (copy)
            play(u107);
        end);

        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "ShinjiOrbScene";
    Folder.Parent = workspace.Thrown;
    local u108 = {
        mark = 1,
        shook = 1,
        anchor = u107,
        folder = Folder,
        origin = u107.CFrame,
        shift = u107.CFrame * CFrame_new_ret:Inverse(),
        copies = {},
        handles = {},
        values = {},
        rigs = {},

        frame = function() -- Line: 562, Name: frame
            -- upvalues: Attribute (copy)
            return (workspace:GetServerTimeNow() - Attribute) * 60;
        end
    };
    u9[u107] = u108;
    u108.race = LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(function() -- Line: 566
        -- upvalues: LocalPlayer (ref), finish (ref), u108 (copy), play (ref), u107 (copy)
        if LocalPlayer:GetAttribute("InRace") then
            finish(u108, true);
            play(u107);
        end;
    end);

    if u108.frame() < 524 then
        u108.lighting = lightState();
        u14 = u108;
    end;

    task.spawn(preload);
    task.spawn(require(script_Parent).warm);
    task.spawn(stage, u108);
    u108.con = RunService.PreRender:Connect(function() -- Line: 579
        -- upvalues: step (ref), u108 (copy)
        step(u108);
    end);
end;

function v8.start() -- Line: 584
    -- upvalues: u11 (ref), library (copy), CollectionService (copy), play (copy), u9 (copy), finish (copy)
    if u11 then
        return;
    end;

    u11 = true;
    script:WaitForChild("Kit");
    task.delay(5, library);

    for _, v in ipairs(CollectionService:GetTagged("ShinjiOrb")) do
        task.spawn(play, v);
    end;

    CollectionService:GetInstanceAddedSignal("ShinjiOrb"):Connect(play);
    CollectionService:GetInstanceRemovedSignal("ShinjiOrb"):Connect(function(p109) -- Line: 595
        -- upvalues: u9 (ref), finish (ref)
        if u9[p109] then
            finish(u9[p109]);
        end;
    end);
end;

return v8;