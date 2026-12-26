-- ModuleScript: Atomic
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic

-- Decompiled with Potassium's decompiler.

local v1 = {};
local FrameEvents = require(script:WaitForChild("FrameEvents"));
require(game.ReplicatedStorage.Resources.EmitModule);
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});

function v1.Stop(p4) -- Line: 14
    -- upvalues: u2 (copy)
    if p4 then
        p4 = u2[p4];
    end;

    if not p4 then
        return false;
    end;

    p4();

    return true;
end;

local u5 = {
    Back = Enum.EasingStyle.Back,
    Bounce = Enum.EasingStyle.Bounce,
    Circular = Enum.EasingStyle.Circular,
    Circ = Enum.EasingStyle.Circular,
    Cubic = Enum.EasingStyle.Cubic,
    Elastic = Enum.EasingStyle.Elastic,
    Exponential = Enum.EasingStyle.Exponential,
    Expo = Enum.EasingStyle.Exponential,
    Quad = Enum.EasingStyle.Quad,
    Quart = Enum.EasingStyle.Quart,
    Quint = Enum.EasingStyle.Quint,
    Sine = Enum.EasingStyle.Sine
};

local function _(u6) -- Line: 38
    task.delay(25, function() -- Line: 39
        -- upvalues: u6 (copy)
        if u6 and u6.Parent then
            u6:Destroy();
        end;
    end);
end;

local u7 = {
    In = Enum.EasingDirection.In,
    Out = Enum.EasingDirection.Out,
    InOut = Enum.EasingDirection.InOut
};

local function cframeFromComponents(p8) -- Line: 52
    if typeof(p8) == "CFrame" then
        return p8;
    end;

    if type(p8) == "table" then
        if #p8 >= 12 then
            return CFrame.new(table.unpack(p8, 1, 12));
        end;

        if #p8 >= 3 then
            return CFrame.new(p8[1] or 0, p8[2] or 0, p8[3] or 0);
        end;
    end;

    return CFrame.new();
end;

local function asNameList(p9, p10) -- Line: 66
    if type(p9) == "table" then
        return p9;
    end;

    return type(p9) == "string" and { p9 } or (type(p10) ~= "table" and (type(p10) == "string" and { p10 } or {}) or p10);
end;

local function getPath(p11, p12) -- Line: 79
    if not p11 then
        return nil;
    end;

    if type(p12) ~= "table" then
        return p11;
    end;

    for _, v in ipairs(p12) do
        if type(v) ~= "string" or not p11 then
            return nil;
        end;

        p11 = p11:FindFirstChild(v);
    end;

    return p11;
end;

local function getChild(p13, ...) -- Line: 96
    for _, v in ipairs({ ... }) do
        if not p13 then
            return nil;
        end;

        p13 = p13:FindFirstChild(v);
    end;

    return p13;
end;

local function applyEasing(p14, p15) -- Line: 107
    -- upvalues: u5 (copy), u7 (copy)
    if type(p15) ~= "table" then
        return p14;
    end;

    local v16 = p15.Type or (p15.type or p15.Style or (p15.style or "Linear"));

    if v16 == "Constant" then
        return p14 >= 1 and 1 or 0;
    end;

    if v16 == "Linear" then
        return p14;
    end;

    if v16 == "Smoother" then
        return p14 * p14 * p14 * (p14 * (p14 * 6 - 15) + 10);
    end;

    local v17 = u5[v16];
    local v18 = u7[p15.Direction or (p15.direction or "Out")];

    if v17 and v18 then
        return game:GetService("TweenService"):GetValue(p14, v17, v18);
    end;

    return p14;
end;

local function interpolateValue(p19, p20, p21, p22) -- Line: 128
    -- upvalues: applyEasing (copy)
    if type(p19) ~= "table" or not next(p19) then
        return nil;
    end;

    local v23 = nil;
    local v24 = nil;
    local v25 = nil;
    local v26 = nil;

    for i, v in pairs(p19) do
        local v27 = tonumber(i);

        if v27 then
            if v27 <= p20 and (not v23 or v23 < v27) then
                v25 = v;
                v23 = v27;
            end;

            if p20 <= v27 and (not v24 or v27 < v24) then
                v26 = v;
                v24 = v27;
            end;
        end;
    end;

    if v23 == v24 or not (v23 and v24) then
        return v25 or v26;
    end;

    if p22 then
        p22 = p22[v23] or p22[tostring(v23)];
    end;

    local v28 = applyEasing((p20 - v23) / (v24 - v23), p22);

    if p21 == "Color3" then
        return v25:lerp(v26, v28);
    end;

    if p21 == "Vector3" then
        return v25:Lerp(v26, v28);
    end;

    if p21 == "CFrame" then
        return v25:Lerp(v26, v28);
    end;

    if p21 == "number" then
        return v25 + (v26 - v25) * v28;
    end;

    if p21 == "boolean" then
        if v28 >= 1 then
            v25 = v26 or v25;
        end;

        return v25;
    end;

    if v28 >= 1 then
        v25 = v26 or v25;
    end;

    return v25;
end;

function v1.FirstEvent(p29) -- Line: 168
    -- upvalues: u3 (copy), getPath (copy), FrameEvents (copy), interpolateValue (copy), u2 (copy)
    local Char = p29.Char;
    local u30 = p29.targChar or p29.Victim;
    local u31 = p29.CleanupTable or p29.cleanup;
    local RealAnim = p29.RealAnim;
    local Bind = p29.Bind;
    local _ = p29.Outside;
    local u32 = { "Camera", "Lighting", "Bloom" };
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Workspace = game:GetService("Workspace");
    local Lighting = game:GetService("Lighting");
    local TweenService = game:GetService("TweenService");
    local ContentProvider = game:GetService("ContentProvider");
    local LocalPlayer = Players.LocalPlayer;
    local CurrentCamera = Workspace.CurrentCamera;
    local u33 = LocalPlayer and LocalPlayer:GetAttribute("S_FOV") or (CurrentCamera and (CurrentCamera.FieldOfView or 70) or 70);
    local u34 = {
        Brightness = Lighting.Brightness,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ColorShift_Top = Lighting.ColorShift_Top,
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        ClockTime = Lighting.ClockTime,
        ExposureCompensation = Lighting.ExposureCompensation,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale
    };
    local u35;

    if LocalPlayer then
        u35 = Char == LocalPlayer.Character and true or u30 == LocalPlayer.Character;
    else
        u35 = LocalPlayer;
    end;

    if not u35 then
        return require(script:WaitForChild("Outside")).Play(p29);
    end;

    local u36 = {
        connections = {},
        callbacks = {},
        objects = {},
        tweens = {},
        particles = {},
        beams = {},
        trails = {},
        lights = {},
        tasks = {},
        controllers = {},
        restores = {}
    };
    local u37 = {
        running = true
    };
    local u38 = {};

    if Char then
        u3[Char] = u38;
    end;

    local u39 = nil;
    local u40 = false;
    local u41 = false;
    local u42 = false;
    local u43 = -1;
    local u44 = false;
    local u45 = {};
    local u46 = false;
    local u47 = nil;
    local u48 = nil;
    local u49 = false;
    local u50 = nil;
    local u51 = false;
    local u52 = {};

    local function vegPath(p53) -- Line: 248
        return p53 and p53:GetFullName() or "nil";
    end;

    local function vegLog(...) -- Line: 252
    end;

    vegLog("FirstEvent", "char", Char and (Char:GetFullName() or "nil") or "nil", "victim", u30 and (u30:GetFullName() or "nil") or "nil", "isme", tostring(u35), "realanim", tostring(RealAnim), "bind", Bind and (Bind:GetFullName() or "nil") or "nil");
    local u54 = false;

    local function _() -- Line: 261
        -- upvalues: u54 (ref), RealAnim (copy), Bind (copy)
        if not u54 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u54 = true;

        return false;
    end;

    local u55 = nil;

    local function mark(u56) -- Line: 273
        if u56 then
            pcall(function() -- Line: 275
                -- upvalues: u56 (copy)
                u56:SetAttribute("EmoteEffect", true);
            end);
        end;
    end;

    local function markTree(u57) -- Line: 281
        if u57 then
            pcall(function() -- Line: 275
                -- upvalues: u57 (copy)
                u57:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u57:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 275
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;
    end;

    local function addTask(p58) -- Line: 288
        -- upvalues: u36 (copy), u31 (copy)
        if p58 then
            table.insert(u36.tasks, p58);

            if u31 then
                table.insert(u31, p58);
            end;
        end;

        return p58;
    end;

    local function stopControllers() -- Line: 298
        -- upvalues: u36 (copy)
        for _, v in pairs(u36.controllers) do
            if v and v.Stop then
                pcall(function() -- Line: 301
                    -- upvalues: v (copy)
                    v:Stop();
                end);
            end;
        end;

        table.clear(u36.controllers);
    end;

    local function destroyLater(u59) -- Line: 309
        -- upvalues: stopControllers (copy), u36 (copy), u31 (copy)
        local u60 = nil;
        u60 = task.delay(40, function() -- Line: 312
            -- upvalues: stopControllers (ref), u59 (copy), u36 (ref), u60 (ref)
            stopControllers();

            if u59 then
                pcall(function() -- Line: 315
                    -- upvalues: u59 (ref)
                    u59:Destroy();
                end);
            end;

            local table_find_ret = table.find(u36.tasks, u60);

            if table_find_ret then
                table.remove(u36.tasks, table_find_ret);
            end;
        end);
        local v61 = u60;

        if v61 then
            table.insert(u36.tasks, v61);

            if u31 then
                table.insert(u31, v61);
            end;
        end;
    end;

    local function trackParticleEffect(p62) -- Line: 327
        -- upvalues: u36 (copy)
        if p62:IsA("ParticleEmitter") then
            table.insert(u36.particles, p62);

            return;
        end;

        if p62:IsA("Beam") then
            table.insert(u36.beams, p62);

            return;
        end;

        if p62:IsA("Trail") then
            table.insert(u36.trails, p62);

            return;
        end;

        if p62:IsA("PointLight") then
            table.insert(u36.lights, p62);
        end;
    end;

    local function trackTreeEffects(p63) -- Line: 339
        -- upvalues: trackParticleEffect (copy)
        trackParticleEffect(p63);

        for _, descendant in pairs(p63:GetDescendants()) do
            trackParticleEffect(descendant);
        end;
    end;

    local function trackInstance(u64, p65, p66) -- Line: 346
        -- upvalues: u36 (copy), u31 (copy), stopControllers (copy)
        if not u64 then
            return u64;
        end;

        if u64 then
            pcall(function() -- Line: 275
                -- upvalues: u64 (copy)
                u64:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u64:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 275
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;

        table.insert(u36.objects, u64);

        if u31 and not p66 then
            table.insert(u31, u64);
        end;

        if not p65 then
            local u67 = nil;
            u67 = task.delay(40, function() -- Line: 312
                -- upvalues: stopControllers (ref), u64 (copy), u36 (ref), u67 (ref)
                stopControllers();

                if u64 then
                    pcall(function() -- Line: 315
                        -- upvalues: u64 (ref)
                        u64:Destroy();
                    end);
                end;

                local table_find_ret = table.find(u36.tasks, u67);

                if table_find_ret then
                    table.remove(u36.tasks, table_find_ret);
                end;
            end);
            local v68 = u67;

            if v68 then
                table.insert(u36.tasks, v68);

                if u31 then
                    table.insert(u31, v68);
                end;
            end;
        end;

        return u64;
    end;

    local function trackExternal(u69) -- Line: 361
        -- upvalues: u36 (copy), u31 (copy), stopControllers (copy)
        if not u69 then
            return u69;
        end;

        if u69 then
            pcall(function() -- Line: 275
                -- upvalues: u69 (copy)
                u69:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u69:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 275
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;

        table.insert(u36.objects, u69);

        if u31 then
            table.insert(u31, u69);
        end;

        local u70 = nil;
        u70 = task.delay(40, function() -- Line: 312
            -- upvalues: stopControllers (ref), u69 (copy), u36 (ref), u70 (ref)
            stopControllers();

            if u69 then
                pcall(function() -- Line: 315
                    -- upvalues: u69 (ref)
                    u69:Destroy();
                end);
            end;

            local table_find_ret = table.find(u36.tasks, u70);

            if table_find_ret then
                table.remove(u36.tasks, table_find_ret);
            end;
        end);
        local v71 = u70;

        if v71 then
            table.insert(u36.tasks, v71);

            if u31 then
                table.insert(u31, v71);
            end;
        end;

        return u69;
    end;

    local u72 = {};

    local function rememberProperty(u73, u74) -- Line: 376
        -- upvalues: Lighting (copy), u72 (copy), u36 (copy)
        if not u73 then
            return;
        end;

        if u73:IsDescendantOf(Lighting) then
            return;
        end;

        if u72[u73] and u72[u73][u74] then
            return;
        end;

        local success, result = pcall(function() -- Line: 387
            -- upvalues: u73 (copy), u74 (copy)
            return u73[u74];
        end);

        if success then
            u72[u73] = u72[u73] or {};
            u72[u73][u74] = true;
            table.insert(u36.restores, {
                object = u73,
                property = u74,
                value = result
            });
        end;
    end;

    local function canTweenValue(p75) -- Line: 401
        local v76 = typeof(p75);

        return (v76 == "number" or (v76 == "Color3" or (v76 == "Vector3" or (v76 == "CFrame" or (v76 == "UDim" or v76 == "UDim2"))))) and true or v76 == "Rect";
    end;

    local function isExternalRestoreObject(p77) -- Line: 406
        -- upvalues: u35 (copy), CurrentCamera (copy), Lighting (copy), Workspace (copy)
        if not (u35 and (p77 and p77.Parent)) then
            return false;
        end;

        if p77:GetAttribute("EmoteEffect") then
            return false;
        end;

        return (p77 == CurrentCamera or p77 == Lighting) and true or (p77:IsDescendantOf(Lighting) or p77:IsDescendantOf(Workspace));
    end;

    local function setPropertyNow(u78, u79, u80) -- Line: 416
        if u78 and u78.Parent then
            pcall(function() -- Line: 418
                -- upvalues: u78 (copy), u79 (copy), u80 (copy)
                u78[u79] = u80;
            end);
        end;
    end;

    local function tweenPropertyBack(u81, u82, u83, p84) -- Line: 424
        -- upvalues: isExternalRestoreObject (copy), TweenService (copy), u36 (copy)
        if isExternalRestoreObject(u81) then
            local v85 = typeof(u83);

            if (v85 == "number" or (v85 == "Color3" or (v85 == "Vector3" or (v85 == "CFrame" or (v85 == "UDim" or v85 == "UDim2"))))) and true or v85 == "Rect" then
                local u86 = nil;

                if pcall(function() -- Line: 430
                    -- upvalues: u86 (ref), TweenService (ref), u81 (copy), u82 (copy), u83 (copy)
                    u86 = TweenService:Create(u81, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        [u82] = u83
                    });
                end) and u86 then
                    table.insert(u36.tweens, u86);
                    table.insert(p84, {
                        object = u81,
                        property = u82,
                        value = u83
                    });
                    u86:Play();
                elseif u81 and u81.Parent then
                    pcall(function() -- Line: 418
                        -- upvalues: u81 (copy), u82 (copy), u83 (copy)
                        u81[u82] = u83;
                    end);
                end;

                return;
            end;
        end;

        if u81 and u81.Parent then
            pcall(function() -- Line: 418
                -- upvalues: u81 (copy), u82 (copy), u83 (copy)
                u81[u82] = u83;
            end);
        end;
    end;

    local function restoreProperties(p87) -- Line: 449
        -- upvalues: u36 (copy), tweenPropertyBack (copy), u72 (copy), Char (copy), u3 (ref), u38 (copy)
        local u88 = {};

        for _, v in ipairs(u36.restores) do
            if p87 then
                tweenPropertyBack(v.object, v.property, v.value, u88);
            else
                local object = v.object;
                local property = v.property;
                local value = v.value;

                if object and object.Parent then
                    pcall(function() -- Line: 418
                        -- upvalues: object (copy), property (copy), value (copy)
                        object[property] = value;
                    end);
                end;
            end;
        end;

        table.clear(u36.restores);
        table.clear(u72);

        if #u88 > 0 then
            task.delay(0.6000000000000001, function() -- Line: 461
                -- upvalues: Char (ref), u3 (ref), u38 (ref), u88 (copy)
                if Char and u3[Char] ~= u38 then
                    return;
                end;

                for _, v in ipairs(u88) do
                    local object = v.object;
                    local property = v.property;
                    local value = v.value;

                    if object and object.Parent then
                        pcall(function() -- Line: 418
                            -- upvalues: object (copy), property (copy), value (copy)
                            object[property] = value;
                        end);
                    end;
                end;
            end);
        end;
    end;

    local function setModelTransparency(p89, p90) -- Line: 472
        -- upvalues: rememberProperty (copy)
        if not p89 then
            return;
        end;

        if p89:IsA("BasePart") or (p89:IsA("Decal") or p89:IsA("Texture")) then
            rememberProperty(p89, "Transparency");
            p89.Transparency = p90;
        end;

        for _, descendant in ipairs(p89:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                rememberProperty(descendant, "Transparency");
                descendant.Transparency = p90;
            end;
        end;
    end;

    local function setModelVisible(p91, p92) -- Line: 488
        if not p91 then
            return;
        end;

        for _, descendant in pairs(p91:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                if p92 then
                    local Attribute = descendant:GetAttribute("AtomicOriginalTransparency");
                    descendant.Transparency = typeof(Attribute) == "number" and Attribute and Attribute or 0;
                else
                    if descendant:GetAttribute("AtomicOriginalTransparency") == nil then
                        descendant:SetAttribute("AtomicOriginalTransparency", descendant.Transparency);
                    end;

                    descendant.Transparency = 1;
                end;
            end;
        end;
    end;

    local function resolvePropertyRoot(p93, p94) -- Line: 507
        -- upvalues: CurrentCamera (copy), Lighting (copy), Char (copy), u30 (copy), Workspace (copy)
        if p94 == "camera" then
            return CurrentCamera;
        end;

        if p94 == "lighting" then
            return Lighting;
        end;

        if p94 == "vfx" then
            return p93.vfx;
        end;

        if p94 == "character" then
            return Char;
        end;

        if p94 == "victim" or p94 == "Victim" then
            return u30;
        end;

        if p94 == "camera_rig" or p94 == "cameraRig" then
            return p93.camera_rig or p93.cameraRig;
        end;

        if p94 == "workspace" then
            return Workspace;
        end;

        return p93[p94];
    end;

    local function resolvePropertyTarget(p95, p96) -- Line: 518
        -- upvalues: getPath (ref), CurrentCamera (copy), Lighting (copy), Char (copy), u30 (copy), Workspace (copy)
        if typeof(p96) == "Instance" then
            return p96;
        end;

        if type(p96) ~= "table" then
            return nil;
        end;

        local v97 = p96.root or p96.Root;

        if type(v97) ~= "string" then
            return nil;
        end;

        local v98;

        if v97 == "camera" then
            v98 = CurrentCamera;
        elseif v97 == "lighting" then
            v98 = Lighting;
        elseif v97 == "vfx" then
            v98 = p95.vfx;
        elseif v97 == "character" then
            v98 = Char;
        elseif v97 == "victim" or v97 == "Victim" then
            v98 = u30;
        elseif v97 == "camera_rig" or v97 == "cameraRig" then
            v98 = p95.camera_rig or p95.cameraRig;
        elseif v97 == "workspace" then
            v98 = Workspace;
        else
            v98 = p95[v97];
        end;

        return getPath(v98, p96.path or p96.Path);
    end;

    local function shouldApplyTrack(p99) -- Line: 532
        -- upvalues: u35 (copy)
        local v100 = p99.target or p99.Target;
        local v101;

        if type(v100) == "table" then
            v101 = v100.root or v100.Root;
        else
            v101 = false;
        end;

        return v101 ~= "camera" and (v101 ~= "lighting" and v101 ~= "workspace") and true or u35;
    end;

    local function setPropertyValue(p102, u103, u104, p105, p106) -- Line: 541
        -- upvalues: rememberProperty (copy), setModelTransparency (copy)
        local v107 = p106.value_type or p106.valueType;
        local v108 = p106.property_type or p106.propertyType;
        local u109 = p105;
        local v110;

        if p106.relative_to_origin == true then
            v110 = true;
        elseif type(p106.target) == "table" then
            v110 = p106.target.relative_to_origin == true;
        else
            v110 = false;
        end;

        if v107 == "CFrame" and (v110 and p102.cutscene_origin) then
            local v111 = p102.authored_origin or CFrame.new();
            u109 = p102.cutscene_origin * v111:ToObjectSpace(p105);
        end;

        if v108 == "ColorSequence" and typeof(u109) == "Color3" then
            u109 = ColorSequence.new(u109);
        end;

        if u104 == "CFrame" and (u103:IsA("Model") and typeof(u109) == "CFrame") then
            rememberProperty(u103, "WorldPivot");
            u103:PivotTo(u109);

            return;
        end;

        if u104 == "Transparency" and (typeof(u109) == "number" and not (u103:IsA("BasePart") or (u103:IsA("Decal") or u103:IsA("Texture")))) then
            setModelTransparency(u103, u109);

            return;
        end;

        rememberProperty(u103, u104);
        pcall(function() -- Line: 563
            -- upvalues: u103 (copy), u104 (copy), u109 (ref)
            u103[u104] = u109;
        end);
    end;

    local function updatePropertyKeyframes(u112, u113) -- Line: 568
        -- upvalues: FrameEvents (ref), u35 (copy), getPath (ref), CurrentCamera (copy), Lighting (copy), Char (copy), u30 (copy), Workspace (copy), u52 (copy), vegLog (copy), interpolateValue (ref), u32 (copy), setPropertyValue (copy)
        local v114 = FrameEvents.property_keyframes or FrameEvents.propertyKeyframes;

        if type(v114) ~= "table" then
            return;
        end;

        for i, v in ipairs(v114) do
            local v115 = v.target or v.Target;
            local v116;

            if type(v115) == "table" then
                v116 = v115.root or v115.Root;
            else
                v116 = false;
            end;

            if v116 ~= "camera" and (v116 ~= "lighting" and v116 ~= "workspace") and true or u35 then
                local v117 = v.target or v.Target;
                local u118;

                if typeof(v117) == "Instance" then
                    u118 = v117;
                elseif type(v117) == "table" then
                    local v119 = v117.root or v117.Root;

                    if type(v119) == "string" then
                        local v120;

                        if v119 == "camera" then
                            v120 = CurrentCamera;
                        elseif v119 == "lighting" then
                            v120 = Lighting;
                        elseif v119 == "vfx" then
                            v120 = u112.vfx;
                        elseif v119 == "character" then
                            v120 = Char;
                        elseif v119 == "victim" or v119 == "Victim" then
                            v120 = u30;
                        elseif v119 == "camera_rig" or v119 == "cameraRig" then
                            v120 = u112.camera_rig or u112.cameraRig;
                        elseif v119 == "workspace" then
                            v120 = Workspace;
                        else
                            v120 = u112[v119];
                        end;

                        u118 = getPath(v120, v117.path or v117.Path);
                    else
                        u118 = nil;
                    end;
                else
                    u118 = nil;
                end;

                local u121 = v.property or v.Property;
                local u122 = v.values or v.Values;
                local u123 = v.value_type or (v.valueType or "number");
                local v124;

                if type(v117) == "table" then
                    v124 = v117.root or (v117.Root or nil);
                else
                    v124 = nil;
                end;

                local v125 = v.name or (v.Name or "track_" .. tostring(i));

                if not (v124 ~= "backgroundUI" and (v124 ~= "background_ui" and (v124 ~= "backgroundImage" and (v124 ~= "background_image" and (v124 ~= "impactUI" and (v124 ~= "impact_ui" and (v124 ~= "impactImage" and v124 ~= "impact_image")))))) or u52[v125]) then
                    u52[v125] = true;
                    vegLog("property track", v125, "root", tostring(v124), "property", tostring(u121), "target", u118 and (u118:GetFullName() or "nil") or "nil", "values", (type(u122)));
                end;

                if u118 and (type(u121) == "string" and type(u122) == "table") then
                    local success, result = pcall(function() -- Line: 588
                        -- upvalues: interpolateValue (ref), u122 (copy), u113 (copy), u123 (copy), v (copy), u35 (ref), u32 (ref), u118 (copy), setPropertyValue (ref), u112 (copy), u121 (copy)
                        local v126 = interpolateValue(u122, u113, u123, v.eases or v.Eases);

                        if v126 ~= nil then
                            if u35 then
                                setPropertyValue(u112, u118, u121, v126, v);
                            elseif not table.find(u32, (tostring(u118))) then
                                setPropertyValue(u112, u118, u121, v126, v);
                            end;
                        end;
                    end);

                    if not (success or u52["ERR_" .. v125]) then
                        u52["ERR_" .. v125] = true;
                        warn("[Atomic] property track failed:", v125, result);
                    end;
                end;
            end;
        end;
    end;

    local function executeFrameEvents(p127, u128) -- Line: 609
        -- upvalues: FrameEvents (ref), u43 (ref), vegLog (copy), u40 (ref), u36 (copy), u31 (copy)
        local v129 = FrameEvents.frame_events or FrameEvents.frameEvents;

        if not v129 then
            return;
        end;

        local math_floor_ret = math.floor(p127 + 0.5);

        if math_floor_ret <= u43 then
            return;
        end;

        for i = math.max(0, u43 + 1), math_floor_ret do
            local u130 = v129[i];
            local v131;

            if u130 then
                local backgroundUI = u128.backgroundUI;
                local v132 = backgroundUI and backgroundUI:GetFullName() or "nil";
                local backgroundImage = u128.backgroundImage;
                local v133 = backgroundImage and backgroundImage:GetFullName() or "nil";
                local camera_rig = u128.camera_rig;
                local v134 = camera_rig and camera_rig:GetFullName() or "nil";
                local vfx = u128.vfx;
                vegLog("frame event", i, "backgroundUI", v132, "backgroundImage", v133, "cameraRig", v134, "vfx", vfx and vfx:GetFullName() or "nil");
                local u135 = nil;
                u135 = task.spawn(function() -- Line: 624
                    -- upvalues: u130 (copy), u128 (copy), u40 (ref), i (copy), u36 (ref), u135 (ref)
                    local success, result = pcall(u130, u128);

                    if not (success or u40) then
                        warn("Atomic frame event error:", i, result);
                    end;

                    local table_find_ret = table.find(u36.tasks, u135);

                    if table_find_ret then
                        table.remove(u36.tasks, table_find_ret);
                    end;
                end);
                local v136 = u135;

                if v136 then
                    table.insert(u36.tasks, v136);

                    if u31 then
                        table.insert(u31, v136);
                    end;
                end;

                v131 = i;
            else
                v131 = i;
            end;
        end;

        u43 = math_floor_ret;
    end;

    local function addPreloadAsset(p137, p138, p139) -- Line: 640
        if type(p139) ~= "string" or (p139 == "" or p138[p139]) then
            return;
        end;

        p138[p139] = true;
        table.insert(p137, p139);
    end;

    local function collectPreloadAssets(p140, p141, p142, p143) -- Line: 648
        if not p140 then
            return;
        end;

        for _, descendant in ipairs(p140:GetDescendants()) do
            if descendant:IsA("Animation") then
                local AnimationId = descendant.AnimationId;

                if type(AnimationId) == "string" and AnimationId ~= "" then
                    if not p142[AnimationId] then
                        p142[AnimationId] = true;
                        table.insert(p141, AnimationId);
                    end;
                end;
            elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                local Texture = descendant.Texture;

                if type(Texture) == "string" and (Texture ~= "" and not p142[Texture]) then
                    p142[Texture] = true;
                    table.insert(p141, Texture);
                end;

                local list = p143.list;
                local seen = p143.seen;
                local Texture2 = descendant.Texture;

                if type(Texture2) == "string" and Texture2 ~= "" then
                    if not seen[Texture2] then
                        seen[Texture2] = true;
                        table.insert(list, Texture2);
                    end;
                end;
            elseif descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") then
                local Image = descendant.Image;

                if type(Image) == "string" and (Image ~= "" and not p142[Image]) then
                    p142[Image] = true;
                    table.insert(p141, Image);
                end;

                local list = p143.list;
                local seen = p143.seen;
                local Image2 = descendant.Image;

                if type(Image2) == "string" and Image2 ~= "" then
                    if not seen[Image2] then
                        seen[Image2] = true;
                        table.insert(list, Image2);
                    end;
                end;
            elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                local Texture = descendant.Texture;

                if type(Texture) == "string" and (Texture ~= "" and not p142[Texture]) then
                    p142[Texture] = true;
                    table.insert(p141, Texture);
                end;

                local list = p143.list;
                local seen = p143.seen;

                if type(Texture) == "string" and Texture ~= "" then
                    if not seen[Texture] then
                        seen[Texture] = true;
                        table.insert(list, Texture);
                    end;
                end;
            elseif descendant:IsA("MeshPart") then
                local MeshId = descendant.MeshId;

                if type(MeshId) == "string" and (MeshId ~= "" and not p142[MeshId]) then
                    p142[MeshId] = true;
                    table.insert(p141, MeshId);
                end;

                local TextureID = descendant.TextureID;

                if type(TextureID) == "string" and TextureID ~= "" then
                    if not p142[TextureID] then
                        p142[TextureID] = true;
                        table.insert(p141, TextureID);
                    end;
                end;
            elseif descendant:IsA("SpecialMesh") then
                local MeshId = descendant.MeshId;

                if type(MeshId) == "string" and (MeshId ~= "" and not p142[MeshId]) then
                    p142[MeshId] = true;
                    table.insert(p141, MeshId);
                end;

                local TextureId = descendant.TextureId;

                if type(TextureId) == "string" and TextureId ~= "" then
                    if not p142[TextureId] then
                        p142[TextureId] = true;
                        table.insert(p141, TextureId);
                    end;
                end;
            elseif descendant:IsA("Sound") then
                local SoundId = descendant.SoundId;

                if type(SoundId) == "string" and SoundId ~= "" then
                    if not p142[SoundId] then
                        p142[SoundId] = true;
                        table.insert(p141, SoundId);
                    end;
                end;
            end;
        end;
    end;

    local function buildPreloadList(...) -- Line: 677
        -- upvalues: FrameEvents (ref), collectPreloadAssets (copy)
        local v144 = {};
        local v145 = {};
        local v146 = {
            list = {},
            seen = {}
        };
        local v147 = FrameEvents.preload_assets or FrameEvents.preloadAssets;

        if type(v147) == "table" then
            for _, v in ipairs(v147) do
                if type(v) == "string" and (v ~= "" and not v145[v]) then
                    v145[v] = true;
                    table.insert(v144, v);
                end;

                local list = v146.list;
                local seen = v146.seen;

                if type(v) == "string" and v ~= "" then
                    if not seen[v] then
                        seen[v] = true;
                        table.insert(list, v);
                    end;
                end;
            end;
        end;

        for _, v in ipairs({ ... }) do
            collectPreloadAssets(v, v144, v145, v146);
        end;

        return v144, v146.seen;
    end;

    local function startPreload(...) -- Line: 698
        -- upvalues: u44 (ref), u35 (copy), LocalPlayer (copy), u36 (copy), u31 (copy), stopControllers (copy), buildPreloadList (copy), u37 (copy), ContentProvider (copy)
        if u44 or not (u35 and LocalPlayer) then
            return;
        end;

        u44 = true;
        local v148 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui");
        local v149 = v148:FindFirstChild("MobileJunk") or v148:WaitForChild("MobileJunk", 2);
        local Instance_new_ret, v150, v151 = Instance.new(v149 and "Folder" or "ScreenGui");

        if Instance_new_ret then
            if Instance_new_ret then
                pcall(function() -- Line: 275
                    -- upvalues: Instance_new_ret (copy)
                    Instance_new_ret:SetAttribute("EmoteEffect", true);
                end);
            end;

            for _, descendant in pairs(Instance_new_ret:GetDescendants()) do
                if descendant then
                    pcall(function() -- Line: 275
                        -- upvalues: descendant (copy)
                        descendant:SetAttribute("EmoteEffect", true);
                    end);
                end;
            end;

            table.insert(u36.objects, Instance_new_ret);

            if u31 and not v151 then
                table.insert(u31, Instance_new_ret);
            end;

            if not v150 then
                local u152 = nil;
                u152 = task.delay(40, function() -- Line: 312
                    -- upvalues: stopControllers (ref), Instance_new_ret (copy), u36 (ref), u152 (ref)
                    stopControllers();

                    if Instance_new_ret then
                        pcall(function() -- Line: 315
                            -- upvalues: Instance_new_ret (ref)
                            Instance_new_ret:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u36.tasks, u152);

                    if table_find_ret then
                        table.remove(u36.tasks, table_find_ret);
                    end;
                end);
                local v153 = u152;

                if v153 then
                    table.insert(u36.tasks, v153);

                    if u31 then
                        table.insert(u31, v153);
                    end;
                end;
            end;
        end;

        Instance_new_ret.Name = "AtomicPreload";

        if Instance_new_ret:IsA("ScreenGui") then
            Instance_new_ret.ResetOnSpawn = false;
            Instance_new_ret.IgnoreGuiInset = true;
            Instance_new_ret.DisplayOrder = -1000;
        end;

        Instance_new_ret.Parent = v149 or v148;
        task.delay(25, function() -- Line: 39
            -- upvalues: Instance_new_ret (copy)
            if Instance_new_ret and Instance_new_ret.Parent then
                Instance_new_ret:Destroy();
            end;
        end);
        local u154, u155 = buildPreloadList(...);
        local u156 = 1.5 / math.max(#u154, 1);
        local task_spawn_ret = task.spawn(function() -- Line: 718
            -- upvalues: u154 (copy), u37 (ref), Instance_new_ret (copy), u155 (copy), ContentProvider (ref), u156 (copy)
            for _, v in ipairs(u154) do
                if not (u37.running and Instance_new_ret.Parent) then
                    return;
                end;

                if u155[v] then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.ImageTransparency = 1;
                    ImageLabel.Size = UDim2.fromOffset(1, 1);
                    ImageLabel.Position = UDim2.fromOffset(-4, -4);
                    ImageLabel.Image = v;
                    ImageLabel.Parent = Instance_new_ret;
                end;

                pcall(function() -- Line: 732
                    -- upvalues: ContentProvider (ref), v (copy)
                    ContentProvider:PreloadAsync({ v });
                end);
                task.wait(u156);
            end;
        end);

        if task_spawn_ret then
            table.insert(u36.tasks, task_spawn_ret);

            if u31 then
                table.insert(u31, task_spawn_ret);
            end;
        end;
    end;

    local function trackGeneratedPartIcles() -- Line: 741
        -- upvalues: Workspace (copy), u36 (copy), u37 (copy), u40 (ref), u31 (copy), stopControllers (copy), trackParticleEffect (copy)
        local v157 = Workspace:FindFirstChildOfClass("Terrain");

        if not v157 then
            return;
        end;

        local EmittedPartsUsingPart_icle = v157:FindFirstChild("EmittedPartsUsingPart_icle");

        if not EmittedPartsUsingPart_icle then
            task.delay(25, function() -- Line: 39
                -- upvalues: EmittedPartsUsingPart_icle (copy)
                if EmittedPartsUsingPart_icle and EmittedPartsUsingPart_icle.Parent then
                    EmittedPartsUsingPart_icle:Destroy();
                end;
            end);
            EmittedPartsUsingPart_icle = Instance.new("Folder");
            EmittedPartsUsingPart_icle.Name = "EmittedPartsUsingPart_icle";
            EmittedPartsUsingPart_icle.Parent = v157;
        end;

        u36.connections.partIclesGenerated = EmittedPartsUsingPart_icle.ChildAdded:Connect(function(u158) -- Line: 753
            -- upvalues: u37 (ref), u40 (ref), u36 (ref), u31 (ref), stopControllers (ref), trackParticleEffect (ref)
            if u37.running and not u40 then
                if u158 then
                    if u158 then
                        pcall(function() -- Line: 275
                            -- upvalues: u158 (copy)
                            u158:SetAttribute("EmoteEffect", true);
                        end);
                    end;

                    for _, descendant in pairs(u158:GetDescendants()) do
                        if descendant then
                            pcall(function() -- Line: 275
                                -- upvalues: descendant (copy)
                                descendant:SetAttribute("EmoteEffect", true);
                            end);
                        end;
                    end;

                    table.insert(u36.objects, u158);

                    if u31 then
                        table.insert(u31, u158);
                    end;

                    local u159 = nil;
                    u159 = task.delay(40, function() -- Line: 312
                        -- upvalues: stopControllers (ref), u158 (copy), u36 (ref), u159 (ref)
                        stopControllers();

                        if u158 then
                            pcall(function() -- Line: 315
                                -- upvalues: u158 (ref)
                                u158:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u36.tasks, u159);

                        if table_find_ret then
                            table.remove(u36.tasks, table_find_ret);
                        end;
                    end);
                    local v160 = u159;

                    if v160 then
                        table.insert(u36.tasks, v160);

                        if u31 then
                            table.insert(u31, v160);
                        end;
                    end;
                end;

                trackParticleEffect(u158);

                for _, descendant in pairs(u158:GetDescendants()) do
                    trackParticleEffect(descendant);
                end;
            end;
        end);
    end;

    local u161 = {};

    local function setupColorSkill() -- Line: 763
        -- upvalues: u35 (copy), Lighting (copy), vegLog (copy), u49 (ref), u55 (ref), u48 (ref), u50 (ref), rememberProperty (copy), u161 (copy)
        if not u35 then
            return nil;
        end;

        local ColorSkills = Lighting:FindFirstChild("ColorSkills");

        if ColorSkills and not ColorSkills:IsA("ColorCorrectionEffect") then
            vegLog("ColorSkill invalid", ColorSkills and (ColorSkills:GetFullName() or "nil") or "nil", ColorSkills.ClassName);

            return nil;
        end;

        if ColorSkills then
            u49 = ColorSkills:GetAttribute("AtomicColorSkill") == true;
        else
            ColorSkills = Instance.new("ColorCorrectionEffect");
            ColorSkills.Name = "ColorSkills";
            ColorSkills.TintColor = Color3.new(1, 1, 1);
            ColorSkills.Brightness = 0;
            task.delay(25, function() -- Line: 39
                -- upvalues: ColorSkills (copy)
                if ColorSkills and ColorSkills.Parent then
                    ColorSkills:Destroy();
                end;
            end);
            ColorSkills.Saturation = 0;
            task.delay(25, function() -- Line: 39
                -- upvalues: ColorSkills (copy)
                if ColorSkills and ColorSkills.Parent then
                    ColorSkills:Destroy();
                end;
            end);
            ColorSkills.Contrast = 0;
            ColorSkills.Enabled = true;
            ColorSkills:SetAttribute("AtomicColorSkill", true);
            ColorSkills.Parent = Lighting;
            u49 = true;
            u55 = ColorSkills;
        end;

        ColorSkills:SetAttribute("AtomicColorSkillActive", true);
        u48 = ColorSkills;
        u50 = {
            TintColor = ColorSkills.TintColor,
            Brightness = ColorSkills.Brightness,
            Saturation = ColorSkills.Saturation,
            Contrast = ColorSkills.Contrast,
            Enabled = ColorSkills.Enabled
        };
        rememberProperty(ColorSkills, "Enabled");
        ColorSkills.Enabled = true;
        table.insert(u161, ColorSkills);
        vegLog("ColorSkill ready", ColorSkills and (ColorSkills:GetFullName() or "nil") or "nil", "created", tostring(u49), "brightness", ColorSkills.Brightness, "saturation", ColorSkills.Saturation, "contrast", ColorSkills.Contrast);

        return ColorSkills;
    end;

    local function fadeColorSkillOut() -- Line: 808
        -- upvalues: u48 (ref), u50 (ref), TweenService (copy), vegLog (copy), u49 (ref)
        local u162 = u48;

        if not (u162 and u162.Parent) then
            return;
        end;

        local u163 = u162:GetAttribute("AtomicColorSkill") == true;
        local u164;

        if u163 then
            u164 = {
                Brightness = 0,
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            };
        else
            u164 = u50;
        end;

        if not u164 then
            return;
        end;

        u162:SetAttribute("AtomicColorSkillActive", false);
        local success, result = pcall(function() -- Line: 824
            -- upvalues: TweenService (ref), u162 (copy), u164 (copy)
            return TweenService:Create(u162, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                TintColor = u164.TintColor,
                Brightness = u164.Brightness,
                Saturation = u164.Saturation,
                Contrast = u164.Contrast
            });
        end);

        if success and result then
            result:Play();
            vegLog("ColorSkill fade out", u162 and (u162:GetFullName() or "nil") or "nil", "vegetableOwned", tostring(u163), "destroyAfter", (tostring(u49)));
        else
            u162.TintColor = u164.TintColor;
            u162.Brightness = u164.Brightness;
            u162.Saturation = u164.Saturation;
            u162.Contrast = u164.Contrast;
        end;

        task.delay(0.6000000000000001, function() -- Line: 841
            -- upvalues: u162 (copy), u164 (copy), u163 (copy), u50 (ref), vegLog (ref)
            if not (u162 and u162.Parent) then
                return;
            end;

            u162.TintColor = u164.TintColor;
            u162.Brightness = u164.Brightness;
            u162.Saturation = u164.Saturation;
            u162.Contrast = u164.Contrast;

            if not u163 and u50 then
                u162.Enabled = u50.Enabled;
            end;

            if u163 and u162:GetAttribute("AtomicColorSkillActive") ~= true then
                local v165 = u162;
                local v166 = v165 and v165:GetFullName() or "nil";
                u162:Destroy();
                vegLog("ColorSkill destroyed", v166);
            end;
        end);
    end;

    local function restoreVegetableLighting() -- Line: 861
        -- upvalues: u51 (ref), u35 (copy), vegLog (copy), fadeColorSkillOut (copy)
        if u51 or not u35 then
            return;
        end;

        u51 = true;

        if shared.originallighting then
            shared.originallighting();
        end;

        vegLog("originallighting fired");
        fadeColorSkillOut();
    end;

    local function u170() -- Line: 873
        -- upvalues: u41 (ref), u42 (ref), u37 (copy), u45 (copy), u36 (copy), u46 (ref), CurrentCamera (copy), u47 (ref), u35 (copy), LocalPlayer (copy), Workspace (copy), u34 (copy), Lighting (copy), u33 (copy), stopControllers (copy), restoreProperties (copy), restoreVegetableLighting (copy), tweenPropertyBack (copy), u161 (copy), u72 (copy)
        if u41 then
            return;
        end;

        u41 = true;
        u42 = false;
        u37.running = false;

        for _, v in pairs(u45) do
            pcall(function() -- Line: 883
                -- upvalues: v (copy)
                v:Stop(0);
                v:Destroy();
            end);
        end;

        table.clear(u45);

        for _, v in ipairs(u36.callbacks) do
            pcall(v);
        end;

        table.clear(u36.callbacks);

        if u46 and CurrentCamera then
            pcall(function() -- Line: 896
                -- upvalues: CurrentCamera (ref), u47 (ref)
                CurrentCamera.CameraType = u47 or Enum.CameraType.Custom;
            end);
            u46 = false;
        end;

        if u35 then
            pcall(function() -- Line: 902
                -- upvalues: LocalPlayer (ref), Workspace (ref), u34 (ref), Lighting (ref), CurrentCamera (ref), u33 (ref)
                local v167 = LocalPlayer and LocalPlayer:GetAttribute("S_DayNight") and not Workspace:GetAttribute("FixedLighting");

                for i, v in pairs(u34) do
                    if i ~= "ClockTime" or not v167 then
                        pcall(function() -- Line: 906
                            -- upvalues: Lighting (ref), i (copy), v (copy)
                            Lighting[i] = v;
                        end);
                    end;
                end;

                if v167 then
                    local v168 = Workspace:FindFirstChildOfClass("Terrain");

                    if v168 then
                        v168 = v168:FindFirstChild("Time");
                    end;

                    if v168 and v168:IsA("ValueBase") then
                        Lighting.ClockTime = v168.Value;
                    end;
                end;

                if CurrentCamera then
                    CurrentCamera.FieldOfView = u33;
                end;
            end);
        end;

        for _, v in pairs(u36.connections) do
            if v then
                pcall(function() -- Line: 925
                    -- upvalues: v (copy)
                    v:Disconnect();
                end);
            end;
        end;

        local coroutine_running_ret = coroutine.running();

        for _, v in pairs(u36.tasks) do
            if v and v ~= coroutine_running_ret then
                pcall(function() -- Line: 933
                    -- upvalues: v (copy)
                    task.cancel(v);
                end);
            end;
        end;

        for _, v in pairs(u36.tweens) do
            if v then
                pcall(function() -- Line: 940
                    -- upvalues: v (copy)
                    v:Cancel();
                end);
            end;
        end;

        stopControllers();

        for _, v in pairs(u36.particles) do
            if v then
                pcall(function() -- Line: 948
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u36.beams) do
            if v then
                pcall(function() -- Line: 955
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u36.trails) do
            if v then
                pcall(function() -- Line: 962
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u36.lights) do
            if v then
                pcall(function() -- Line: 969
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        restoreProperties(true);
        pcall(restoreVegetableLighting);

        if u35 and CurrentCamera then
            if shared.originallighting then
                pcall(shared.originallighting);
            end;

            local u169 = {};
            tweenPropertyBack(CurrentCamera, "FieldOfView", u33, u169);

            for _, v in pairs(u161) do
                v:Destroy();
            end;

            if #u169 > 0 then
                task.delay(0.6000000000000001, function() -- Line: 990
                    -- upvalues: u169 (copy)
                    for _, _ in ipairs(u169) do

                    end;
                end);
            end;
        end;

        for _, v in pairs(u36.objects) do
            if v then
                pcall(function() -- Line: 999
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        end;

        table.clear(u36.connections);
        table.clear(u36.objects);
        table.clear(u36.tweens);
        table.clear(u36.particles);
        table.clear(u36.beams);
        table.clear(u36.trails);
        table.clear(u36.lights);
        table.clear(u36.tasks);
        table.clear(u36.restores);
        table.clear(u72);
        table.clear(u72);
    end;

    local function Clean() -- Line: 1020
        -- upvalues: u40 (ref), u2 (ref), Char (copy), Clean (copy), u39 (ref), u170 (ref), u35 (copy), u55 (ref), u33 (copy), LocalPlayer (copy)
        if u40 then
            return;
        end;

        u40 = true;

        if u2[Char] == Clean then
            u2[Char] = nil;
        end;

        if u39 then
            u39:Disconnect();
            u39 = nil;
        end;

        if u170 then
            u170();
        end;

        if not u35 then
            return;
        end;

        pcall(shared.originallighting, {
            time = 0.5
        });

        if u55 and u55.Parent then
            u55:Destroy();
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if Char == game.Players.LocalPlayer.Character then
            workspace_CurrentCamera.FieldOfView = u33;
        end;

        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

        if not pcall(shared.smoothout, workspace_CurrentCamera.CFrame) then
            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChildOfClass("Humanoid");
            end;

            if Character then
                workspace_CurrentCamera.CameraSubject = Character;
            end;
        end;
    end;

    u2[Char] = Clean;

    if Bind then
        u39 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1067
            -- upvalues: Bind (copy), Clean (copy)
            if not (Bind and Bind.Parent) then
                Clean();
            end;
        end);
    end;

    if u35 then
        u36.connections.characterRemoving = LocalPlayer.CharacterRemoving:Connect(function() -- Line: 1074
            -- upvalues: Clean (copy)
            Clean();
        end);
        local Character = LocalPlayer.Character;

        if Character then
            local v171 = Character:FindFirstChildOfClass("Humanoid");

            if v171 then
                u36.connections.humanoidDied = v171.Died:Connect(function() -- Line: 1081
                    -- upvalues: Clean (copy)
                    Clean();
                end);
            end;

            u36.connections.characterAncestry = Character.AncestryChanged:Connect(function() -- Line: 1085
                -- upvalues: Character (copy), Clean (copy)
                if Character.Parent == nil then
                    Clean();
                end;
            end);
        end;
    end;

    local task_delay_ret = task.delay(40, function() -- Line: 1092
        -- upvalues: Clean (copy)
        Clean();
    end);

    if task_delay_ret then
        table.insert(u36.tasks, task_delay_ret);

        if u31 then
            table.insert(u31, task_delay_ret);
        end;
    end;

    local v172;

    if u54 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u54 = true;
        v172 = false;
    else
        v172 = true;
    end;

    if not v172 then
        Clean();

        return;
    end;

    local function runCutscene() -- Line: 1101
        -- upvalues: u42 (ref), Char (copy), vegLog (copy), Workspace (copy), startPreload (copy), u36 (copy), u31 (copy), stopControllers (copy), trackParticleEffect (copy), trackGeneratedPartIcles (copy), setupColorSkill (copy), u35 (copy), Lighting (copy), LocalPlayer (copy), FrameEvents (ref), u45 (copy), u30 (copy), CurrentCamera (copy), u37 (copy), u47 (ref), u46 (ref), RealAnim (copy), RunService (copy), u41 (ref), u54 (ref), Bind (copy), Clean (copy), updatePropertyKeyframes (copy), executeFrameEvents (copy)
        if u42 then
            return;
        end;

        local v173 = Char and Char:FindFirstChild("HumanoidRootPart");

        if not v173 then
            return;
        end;

        local Misc = script:FindFirstChild("Misc");
        local VFX = script:FindFirstChild("VFX");
        local v174 = v173 and (v173:GetFullName() or "nil") or "nil";
        local v175 = Misc and (Misc:GetFullName() or "nil") or "nil";
        local v176;

        if Misc then
            v176 = Misc:FindFirstChild("BackgroundUI") ~= nil;
        else
            v176 = Misc;
        end;

        vegLog("runCutscene", "root", v174, "misc", v175, "hasBackgroundUI", tostring(v176), "vfxTemplate", VFX and (VFX:GetFullName() or "nil") or "nil");

        if not VFX then
            vegLog("abort", "missing VFX template");

            return;
        end;

        local v177 = Workspace:FindFirstChild("Thrown") or Workspace;
        local OriginalCutscene = script:FindFirstChild("OriginalCutscene");
        local v178;

        if OriginalCutscene then
            v178 = OriginalCutscene:FindFirstChild("Cam");
        else
            v178 = OriginalCutscene;
        end;

        local v179;

        if v178 then
            v179 = v178:FindFirstChild("CameraRig");
        else
            v179 = v178;
        end;

        startPreload(VFX, Misc, v179);
        local v180 = v179 and v179:GetPivot() or CFrame.new();
        local CFrame2 = v173.CFrame;

        local function anchorModelRoot(p181) -- Line: 1124
            if p181 then
                p181 = p181:FindFirstChild("HumanoidRootPart") or p181.PrimaryPart;
            end;

            if p181 and p181:IsA("BasePart") then
                p181.Anchored = true;
            end;
        end;

        local u182 = nil;
        local u183 = nil;

        if v178 then
            v178 = v178:FindFirstChild("CameraRig1");
        end;

        if v179 then
            local v184, v185;
            u182, v184, v185 = v179:Clone();

            if u182 then
                if u182 then
                    pcall(function() -- Line: 275
                        -- upvalues: u182 (copy)
                        u182:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u182:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 275
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u36.objects, u182);

                if u31 and not v185 then
                    table.insert(u31, u182);
                end;

                if not v184 then
                    local u186 = nil;
                    u186 = task.delay(40, function() -- Line: 312
                        -- upvalues: stopControllers (ref), u182 (copy), u36 (ref), u186 (ref)
                        stopControllers();

                        if u182 then
                            pcall(function() -- Line: 315
                                -- upvalues: u182 (ref)
                                u182:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u36.tasks, u186);

                        if table_find_ret then
                            table.remove(u36.tasks, table_find_ret);
                        end;
                    end);
                    local v187 = u186;

                    if v187 then
                        table.insert(u36.tasks, v187);

                        if u31 then
                            table.insert(u31, v187);
                        end;
                    end;
                end;
            end;

            u182.Name = "AtomicCameraRig";
            u182:PivotTo(CFrame2);
            task.delay(25, function() -- Line: 39
                -- upvalues: u182 (copy)
                if u182 and u182.Parent then
                    u182:Destroy();
                end;
            end);
            u182.Parent = v177;
        end;

        if v178 then
            local v188, v189;
            u183, v188, v189 = v178:Clone();

            if u183 then
                if u183 then
                    pcall(function() -- Line: 275
                        -- upvalues: u183 (copy)
                        u183:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u183:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 275
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u36.objects, u183);

                if u31 and not v189 then
                    table.insert(u31, u183);
                end;

                if not v188 then
                    local u190 = nil;
                    u190 = task.delay(40, function() -- Line: 312
                        -- upvalues: stopControllers (ref), u183 (copy), u36 (ref), u190 (ref)
                        stopControllers();

                        if u183 then
                            pcall(function() -- Line: 315
                                -- upvalues: u183 (ref)
                                u183:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u36.tasks, u190);

                        if table_find_ret then
                            table.remove(u36.tasks, table_find_ret);
                        end;
                    end);
                    local v191 = u190;

                    if v191 then
                        table.insert(u36.tasks, v191);

                        if u31 then
                            table.insert(u31, v191);
                        end;
                    end;
                end;
            end;

            u183.Name = "AtomicCameraRig1";
            u183:PivotTo(CFrame2);
            task.delay(25, function() -- Line: 39
                -- upvalues: u183 (copy)
                if u183 and u183.Parent then
                    u183:Destroy();
                end;
            end);
            u183.Parent = v177;
            local v192;

            if u183 then
                v192 = u183:FindFirstChild("HumanoidRootPart") or u183.PrimaryPart;
            end;

            if v192 and v192:IsA("BasePart") then
                v192.Anchored = true;
            end;
        end;

        local u193, v194, v195 = VFX:Clone();

        if u193 then
            if u193 then
                pcall(function() -- Line: 275
                    -- upvalues: u193 (copy)
                    u193:SetAttribute("EmoteEffect", true);
                end);
            end;

            for _, descendant in pairs(u193:GetDescendants()) do
                if descendant then
                    pcall(function() -- Line: 275
                        -- upvalues: descendant (copy)
                        descendant:SetAttribute("EmoteEffect", true);
                    end);
                end;
            end;

            table.insert(u36.objects, u193);

            if u31 and not v195 then
                table.insert(u31, u193);
            end;

            if not v194 then
                local u196 = nil;
                u196 = task.delay(40, function() -- Line: 312
                    -- upvalues: stopControllers (ref), u193 (copy), u36 (ref), u196 (ref)
                    stopControllers();

                    if u193 then
                        pcall(function() -- Line: 315
                            -- upvalues: u193 (ref)
                            u193:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u36.tasks, u196);

                    if table_find_ret then
                        table.remove(u36.tasks, table_find_ret);
                    end;
                end);
                local v197 = u196;

                if v197 then
                    table.insert(u36.tasks, v197);

                    if u31 then
                        table.insert(u31, v197);
                    end;
                end;
            end;
        end;

        task.delay(25, function() -- Line: 39
            -- upvalues: u193 (copy)
            if u193 and u193.Parent then
                u193:Destroy();
            end;
        end);
        u193.Name = "AtomicVFX";
        u193:PivotTo(CFrame2);
        trackParticleEffect(u193);

        for _, descendant in pairs(u193:GetDescendants()) do
            trackParticleEffect(descendant);
        end;

        u193.Parent = v177;
        trackGeneratedPartIcles();
        local v198 = setupColorSkill();

        if u35 then
            for _, v in ipairs({ "DepthOfField", "Bloom", "ColorSkills" }) do
                local u199 = Lighting:FindFirstChild(v);

                if u199 then
                    local Enabled = u199.Enabled;
                    table.insert(u36.callbacks, function() -- Line: 1162
                        -- upvalues: u199 (copy), Enabled (copy)
                        if u199.Parent then
                            pcall(function() -- Line: 1164
                                -- upvalues: u199 (ref), Enabled (ref)
                                u199.Enabled = Enabled;
                            end);
                        end;
                    end);
                    pcall(function() -- Line: 1169
                        -- upvalues: u199 (copy)
                        u199.Enabled = true;
                    end);
                end;
            end;
        end;

        local u200 = nil;
        local v201 = nil;

        if u35 and (Misc and (Misc:FindFirstChild("BackgroundUI") and LocalPlayer)) then
            local v202 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui");

            for _, child in ipairs(v202:GetChildren()) do
                if child:GetAttribute("AtomicBackgroundUI") == true then
                    vegLog("background old clone removed", child and (child:GetFullName() or "nil") or "nil");
                    child:Destroy();
                end;
            end;

            u200 = Misc.BackgroundUI:Clone();
            task.delay(25, function() -- Line: 39
                -- upvalues: u200 (copy)
                if u200 and u200.Parent then
                    u200:Destroy();
                end;
            end);
            u200:SetAttribute("AtomicBackgroundUI", true);

            if u200 then
                if u200 then
                    pcall(function() -- Line: 275
                        -- upvalues: u200 (copy)
                        u200:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u200:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 275
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u36.objects, u200);

                if u31 then
                    table.insert(u31, u200);
                end;

                local u203 = nil;
                u203 = task.delay(40, function() -- Line: 312
                    -- upvalues: stopControllers (ref), u200 (copy), u36 (ref), u203 (ref)
                    stopControllers();

                    if u200 then
                        pcall(function() -- Line: 315
                            -- upvalues: u200 (ref)
                            u200:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u36.tasks, u203);

                    if table_find_ret then
                        table.remove(u36.tasks, table_find_ret);
                    end;
                end);
                local v204 = u203;

                if v204 then
                    table.insert(u36.tasks, v204);

                    if u31 then
                        table.insert(u31, v204);
                    end;
                end;
            end;

            u200.Parent = v202;
            v201 = u200:FindFirstChild("ImageLabel", true);
            local BackgroundUI = Misc.BackgroundUI;
            vegLog("background screenGui parented", "source", BackgroundUI and BackgroundUI:GetFullName() or "nil", "backgroundUI", u200 and (u200:GetFullName() or "nil") or "nil", "class", u200.ClassName, "children", #u200:GetChildren(), "backgroundImage", v201 and (v201:GetFullName() or "nil") or "nil", "displayOrder", u200.DisplayOrder, "enabled", (tostring(u200.Enabled)));

            if v201 then
                vegLog("background image props", "image", v201.Image, "imageTransparency", v201.ImageTransparency, "backgroundTransparency", v201.BackgroundTransparency, "visible", tostring(v201.Visible), "zindex", v201.ZIndex);
            end;
        else
            local v205 = tostring(u35);
            local v206 = Misc and (Misc:GetFullName() or "nil") or "nil";
            local v207;

            if Misc then
                v207 = Misc:FindFirstChild("BackgroundUI") ~= nil;
            else
                v207 = Misc;
            end;

            vegLog("background skipped", "isme", v205, "misc", v206, "hasBackgroundUI", tostring(v207), "player", (tostring(LocalPlayer)));
        end;

        local v208 = nil;
        local u209 = nil;

        if u35 and LocalPlayer then
            local v210 = FrameEvents.preload_assets or FrameEvents.preloadAssets;

            if type(v210) == "table" and #v210 > 0 then
                local v211 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

                if v211 then
                    local v212, v213;
                    u209, v212, v213 = Instance.new("ScreenGui");

                    if u209 then
                        if u209 then
                            pcall(function() -- Line: 275
                                -- upvalues: u209 (copy)
                                u209:SetAttribute("EmoteEffect", true);
                            end);
                        end;

                        for _, descendant in pairs(u209:GetDescendants()) do
                            if descendant then
                                pcall(function() -- Line: 275
                                    -- upvalues: descendant (copy)
                                    descendant:SetAttribute("EmoteEffect", true);
                                end);
                            end;
                        end;

                        table.insert(u36.objects, u209);

                        if u31 and not v213 then
                            table.insert(u31, u209);
                        end;

                        if not v212 then
                            local u214 = nil;
                            u214 = task.delay(40, function() -- Line: 312
                                -- upvalues: stopControllers (ref), u209 (copy), u36 (ref), u214 (ref)
                                stopControllers();

                                if u209 then
                                    pcall(function() -- Line: 315
                                        -- upvalues: u209 (ref)
                                        u209:Destroy();
                                    end);
                                end;

                                local table_find_ret = table.find(u36.tasks, u214);

                                if table_find_ret then
                                    table.remove(u36.tasks, table_find_ret);
                                end;
                            end);
                            local v215 = u214;

                            if v215 then
                                table.insert(u36.tasks, v215);

                                if u31 then
                                    table.insert(u31, v215);
                                end;
                            end;
                        end;
                    end;

                    u209.Name = "AtomicImageCache";
                    u209.IgnoreGuiInset = true;
                    u209.ResetOnSpawn = false;
                    u209.DisplayOrder = -1000;
                    u209.Parent = v211;
                    v208 = {};

                    for i, v in ipairs(v210) do
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "Image" .. i;
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.BorderSizePixel = 0;
                        ImageLabel.Image = v;
                        ImageLabel.ImageTransparency = 0;
                        ImageLabel.Visible = true;
                        ImageLabel.Position = UDim2.fromOffset(0, 0);
                        ImageLabel.Size = UDim2.fromOffset(1, 1);
                        ImageLabel.Parent = u209;
                        v208[v] = ImageLabel;
                    end;
                end;
            end;
        end;

        if OriginalCutscene then
            OriginalCutscene = OriginalCutscene:FindFirstChild("Animations");
        end;

        local function getOrCreateAnimator(p216) -- Line: 1231
            local v217 = p216:FindFirstChildOfClass("Humanoid");

            if v217 then
                local v218 = v217:FindFirstChildOfClass("Animator");

                if not v218 then
                    v218 = Instance.new("Animator");
                    v218.Parent = v217;
                end;

                return v218;
            end;

            local v219 = p216:FindFirstChildOfClass("AnimationController");

            if not v219 then
                v219 = Instance.new("AnimationController");
                v219.Name = "AnimationController";
                v219.Parent = p216;
            end;

            local v220 = v219:FindFirstChildOfClass("Animator");

            if not v220 then
                v220 = Instance.new("Animator");
                v220.Parent = v219;
            end;

            return v220;
        end;

        local function playSynced(u221, p222, p223) -- Line: 1255
            -- upvalues: OriginalCutscene (copy), vegLog (ref), getOrCreateAnimator (copy), u45 (ref)
            local u224 = OriginalCutscene and OriginalCutscene:FindFirstChild(p222);

            if not (u221 and (u224 and u224:IsA("Animation"))) then
                vegLog("playSynced skipped", p223, "model", u221 and u221:GetFullName() or "nil", "anim", u224 and u224:GetFullName() or "nil");

                return;
            end;

            local success, result = pcall(function() -- Line: 1261
                -- upvalues: getOrCreateAnimator (ref), u221 (copy), u224 (copy)
                return getOrCreateAnimator(u221):LoadAnimation(u224);
            end);

            if not (success and result) then
                vegLog("playSynced load failed", p223, (tostring(result)));

                return;
            end;

            result.Looped = false;
            u45[p223] = result;
            result:Play(0);
        end;

        if u182 then
            playSynced(u182, "CameraRig", "camera_rig");
        end;

        if u183 then
            playSynced(u183, "CameraRig1", "camera_rig1");
        end;

        local v225 = {
            camera_rig1 = u183,
            cameraRig1 = u183,
            camera_rig_1 = u183
        };

        local function copyAppearance(p226, p227) -- Line: 1285
            if not (p226 and p227) then
                return;
            end;

            local u228 = p226:FindFirstChildOfClass("Humanoid");

            for _, child in ipairs(p226:GetChildren()) do
                if child:IsA("Shirt") or (child:IsA("Pants") or (child:IsA("BodyColors") or (child:IsA("CharacterMesh") or (child:IsA("Accessory") or child:IsA("ShirtGraphic"))))) then
                    child:Destroy();
                end;
            end;

            for _, child in ipairs(p227:GetChildren()) do
                if child:IsA("Shirt") or (child:IsA("Pants") or (child:IsA("BodyColors") or (child:IsA("CharacterMesh") or child:IsA("ShirtGraphic")))) then
                    child:Clone().Parent = p226;
                elseif child:IsA("Accessory") then
                    local u229 = child:Clone();

                    for _, descendant in ipairs(u229:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Transparency = 0;
                            descendant.Anchored = false;
                            descendant.CanCollide = false;
                        elseif descendant:IsA("Script") or (descendant:IsA("LocalScript") or descendant:IsA("Sound")) then
                            descendant:Destroy();
                        end;
                    end;

                    if u228 then
                        pcall(function() -- Line: 1310
                            -- upvalues: u228 (copy), u229 (copy)
                            u228:AddAccessory(u229);
                        end);
                    else
                        u229.Parent = p226;
                    end;
                end;
            end;

            for _, v in ipairs({ "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
                local u230 = p227:FindFirstChild(v);
                local u231 = p226:FindFirstChild(v);

                if u230 and u231 then
                    pcall(function() -- Line: 1320
                        -- upvalues: u231 (copy), u230 (copy)
                        u231.Color = u230.Color;
                    end);
                    pcall(function() -- Line: 1321
                        -- upvalues: u231 (copy), u230 (copy)
                        u231.Material = u230.Material;
                    end);
                end;
            end;

            local Head = p227:FindFirstChild("Head");
            local Head2 = p226:FindFirstChild("Head");

            if Head and Head2 then
                local v232 = Head:FindFirstChildWhichIsA("DataModelMesh");
                local v233 = Head:FindFirstChildWhichIsA("Decal");

                if v232 then
                    local v234 = Head2:FindFirstChildWhichIsA("DataModelMesh");

                    if v234 then
                        v234:Destroy();
                    end;

                    v232:Clone().Parent = Head2;
                end;

                if v233 then
                    local v235 = Head2:FindFirstChildWhichIsA("Decal");

                    if v235 then
                        v235:Destroy();
                    end;

                    v233:Clone().Parent = Head2;
                end;
            end;
        end;

        if Misc then
            Misc = Misc:FindFirstChild("User1");
        end;

        if Misc then
            local u236, v237, v238 = Misc:Clone();

            if u236 then
                if u236 then
                    pcall(function() -- Line: 275
                        -- upvalues: u236 (copy)
                        u236:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u236:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 275
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u36.objects, u236);

                if u31 and not v238 then
                    table.insert(u31, u236);
                end;

                if not v237 then
                    local u239 = nil;
                    u239 = task.delay(40, function() -- Line: 312
                        -- upvalues: stopControllers (ref), u236 (copy), u36 (ref), u239 (ref)
                        stopControllers();

                        if u236 then
                            pcall(function() -- Line: 315
                                -- upvalues: u236 (ref)
                                u236:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u36.tasks, u239);

                        if table_find_ret then
                            table.remove(u36.tasks, table_find_ret);
                        end;
                    end);
                    local v240 = u239;

                    if v240 then
                        table.insert(u36.tasks, v240);

                        if u31 then
                            table.insert(u31, v240);
                        end;
                    end;
                end;
            end;

            u236.Name = "AtomicUser1";
            copyAppearance(u236, u30);
            u236:SetAttribute("CutsceneRuntime", true);
            u236:PivotTo(CFrame2);
            task.delay(25, function() -- Line: 39
                -- upvalues: u236 (copy)
                if u236 and u236.Parent then
                    u236:Destroy();
                end;
            end);
            u236.Parent = v177;
            local v241;

            if u236 then
                v241 = u236:FindFirstChild("HumanoidRootPart") or u236.PrimaryPart;
            end;

            if v241 and v241:IsA("BasePart") then
                v241.Anchored = true;
            end;

            trackParticleEffect(u236);

            for _, descendant in pairs(u236:GetDescendants()) do
                trackParticleEffect(descendant);
            end;

            playSynced(u236, "User1", "user1");
            v225.user1 = u236;
            v225.User1 = u236;
        end;

        if u30 and u30 ~= Char then
            playSynced(u30, "Victim", "victim");
        end;

        local u242 = {
            character = Char,
            victim = u30,
            Victim = u30,
            camera = CurrentCamera,
            lighting = Lighting,
            cameraRig = u182,
            camera_rig = u182,
            vfx = u193,
            backgroundUI = u200,
            background_ui = u200,
            backgroundImage = v201,
            background_image = v201,
            colorSkill = v198,
            ColorSkill = v198,
            cutscene_origin = CFrame2,
            authored_origin = v180,
            run_context = u37,
            cleanup_objects = u36.objects,
            cleanup_connections = u36.connections,
            cleanup_tasks = u36.tasks,
            cleanup_main = u31,
            isme = u35,
            camera_rig1 = u183,
            cameraRig1 = u183,
            misc_models = v225,
            miscModels = v225,
            cleanup_callbacks = u36.callbacks,
            image_cache = v208,
            imageCache = v208,
            image_cache_gui = u209,
            imageCacheGui = u209
        };
        local v243 = FrameEvents.property_keyframes or (FrameEvents.propertyKeyframes or {});
        local v244 = FrameEvents.frame_events or (FrameEvents.frameEvents or {});
        local v245 = 0;
        local v246 = 0;
        local v247 = 0;

        for _, v in ipairs(v243) do
            v245 = v245 + 1;
            local v248 = v.target or v.Target;
            local v249;

            if type(v248) == "table" then
                v249 = v248.root or (v248.Root or nil);
            else
                v249 = nil;
            end;

            local v250;

            if type(v248) == "table" then
                v250 = v248.path or (v248.Path or nil);
            else
                v250 = nil;
            end;

            if v249 == "backgroundUI" or (v249 == "background_ui" or (v249 == "backgroundImage" or (v249 == "background_image" or (v249 == "impactUI" or (v249 == "impact_ui" or (v249 == "impactImage" or v249 == "impact_image")))))) then
                v246 = v246 + 1;
            elseif v249 == "lighting" and (type(v250) == "table" and v250[1] == "ColorSkills") then
                v247 = v247 + 1;
            end;
        end;

        local v251 = 0;

        for _ in pairs(v244) do
            v251 = v251 + 1;
        end;

        local backgroundUI = u242.backgroundUI;
        local v252 = backgroundUI and backgroundUI:GetFullName() or "nil";
        local backgroundImage = u242.backgroundImage;
        vegLog("objects ready", "backgroundUI", v252, "backgroundImage", backgroundImage and backgroundImage:GetFullName() or "nil", "colorSkill", v198 and v198:GetFullName() or "nil", "propertyTracks", v245, "backgroundTracks", v246, "colorSkillTracks", v247, "frameEvents", v251);

        if v246 == 0 then
            vegLog("warning", "FrameEvents has no background UI/image property tracks");
        end;

        u42 = true;
        local u253 = u182 and (u182:FindFirstChild("Camera") or u182:FindFirstChild("CamPart"));

        local function objectFromKey(p254) -- Line: 1423
            -- upvalues: u242 (copy)
            if type(p254) ~= "string" then
                return nil;
            end;

            return u242[p254] or u242.misc_models and u242.misc_models[p254];
        end;

        local function getCameraPartForFrame(p255) -- Line: 1429
            -- upvalues: FrameEvents (ref), u253 (copy), u242 (copy)
            local v256 = FrameEvents.camera_part_keyframes or FrameEvents.cameraPartKeyframes;

            if type(v256) ~= "table" then
                return u253;
            end;

            local v257 = nil;
            local v258 = nil;

            for i, v in pairs(v256) do
                local v259 = tonumber(i);

                if v259 and (v259 <= p255 and (not v257 or v257 < v259)) then
                    v258 = v;
                    v257 = v259;
                end;
            end;

            if v257 == nil then
                return u253;
            end;

            if v258 == false then
                return nil;
            end;

            if type(v258) ~= "table" then
                return u253;
            end;

            local v260 = v258.object or (v258.rig or v258.model);
            local v261;

            if type(v260) == "string" then
                v261 = u242[v260] or u242.misc_models and u242.misc_models[v260];
            else
                v261 = nil;
            end;

            if not v261 then
                return u253;
            end;

            local v262 = v261:FindFirstChild(v258.part or "CamPart") or v261:FindFirstChild("Camera");

            if not (v262 and (v262:IsA("BasePart") and v262)) then
                v262 = u253;
            end;

            return v262;
        end;

        if u35 and (CurrentCamera and u253) then
            u47 = CurrentCamera.CameraType;
            CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            CurrentCamera.CFrame = u253.CFrame;
            u46 = true;
        end;

        task.delay(24.5, function() -- Line: 1465
            -- upvalues: u35 (ref), u42 (ref), Char (ref), RealAnim (ref), u182 (ref), u183 (ref)
            if not (u35 and u42) then
                return;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "RootAnchor";
            Accessory.Parent = Char;
            game.Debris:AddItem(Accessory, 0.5);
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
            Frame.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;
            Frame.Size = UDim2.new(1, 0, 1, 0);
            game:GetService("TweenService"):Create(Frame, TweenInfo.new(1.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
            task.delay(0.1, function() -- Line: 1485
                shared.smoothout(workspace.CurrentCamera.CFrame);
            end);
            task.delay(0.2, function() -- Line: 1489
                -- upvalues: RealAnim (ref)
                RealAnim:Stop(0.5);
            end);

            for _, descendant in pairs(u182:GetDescendants()) do
                if descendant:IsA("AnimationController") then
                    for _, v in pairs(descendant:GetPlayingAnimationTracks()) do
                        v:Stop();
                    end;
                end;
            end;

            for _, descendant in pairs(u183:GetDescendants()) do
                if descendant:IsA("AnimationController") then
                    for _, v in pairs(descendant:GetPlayingAnimationTracks()) do
                        v:Stop();
                    end;
                end;
            end;
        end);
        local u263 = {};

        if u35 and (LocalPlayer and Char == LocalPlayer.Character) then
            for _, descendant in ipairs(Char:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(u263, descendant);
                end;
            end;
        end;

        local function allTracksLoaded() -- Line: 1519
            -- upvalues: u45 (ref)
            for _, v in pairs(u45) do
                if v.Length <= 0 then
                    return false;
                end;
            end;

            return true;
        end;

        local function startTimeline() -- Line: 1528
            -- upvalues: RealAnim (ref), u242 (copy), u36 (ref), RunService (ref), u41 (ref), u54 (ref), Bind (ref), Clean (ref), FrameEvents (ref), updatePropertyKeyframes (ref), executeFrameEvents (ref), u45 (ref), u263 (copy), u46 (ref), CurrentCamera (ref), getCameraPartForFrame (copy)
            local u264 = os.clock() - (RealAnim and RealAnim.TimePosition or 0);
            u242.timeline_start = u264;
            u36.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 1531
                -- upvalues: u41 (ref), u54 (ref), RealAnim (ref), Bind (ref), Clean (ref), u264 (copy), FrameEvents (ref), u36 (ref), updatePropertyKeyframes (ref), u242 (ref), executeFrameEvents (ref), u45 (ref), u263 (ref), u46 (ref), CurrentCamera (ref), getCameraPartForFrame (ref)
                if u41 then
                    return;
                end;

                local v265;

                if u54 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u54 = true;
                    v265 = false;
                else
                    v265 = true;
                end;

                if not v265 then
                    Clean();

                    return;
                end;

                local v266 = os.clock() - u264;
                local v267 = v266 * 60;
                local v268 = FrameEvents.length_frames or FrameEvents.lengthFrames;

                if typeof(v268) == "number" then
                    if v268 + 30 < v267 then
                        Clean();

                        return u36.connections.renderStepped:Disconnect();
                    end;

                    v267 = math.min(v267, v268);
                end;

                updatePropertyKeyframes(u242, v267);
                executeFrameEvents(v267, u242);

                for _, v in pairs(u45) do
                    if v.Length > 0 then
                        local math_max_ret = math.max(0, v.Length - 0.001);
                        local math_clamp_ret = math.clamp(v266, 0, math_max_ret);

                        if v.Length - 0.03333333333333333 <= v266 then
                            if v.IsPlaying and v.Speed ~= 0 then
                                v:AdjustSpeed(0);
                                pcall(function() -- Line: 1561
                                    -- upvalues: v (copy), math_clamp_ret (copy)
                                    v.TimePosition = math_clamp_ret;
                                end);
                            elseif not v.IsPlaying then
                                v:Play(0);
                                v:AdjustSpeed(0);
                                pcall(function() -- Line: 1568
                                    -- upvalues: v (copy), math_clamp_ret (copy)
                                    v.TimePosition = math_clamp_ret;
                                end);
                            end;
                        elseif math.abs(v.TimePosition - math_clamp_ret) > 0.03333333333333333 then
                            pcall(function() -- Line: 1573
                                -- upvalues: v (copy), math_clamp_ret (copy)
                                v.TimePosition = math_clamp_ret;
                            end);
                        end;
                    end;
                end;

                for _, v in ipairs(u263) do
                    if v.Parent then
                        v.LocalTransparencyModifier = 0;
                    end;
                end;

                local v269 = u46 and (CurrentCamera and getCameraPartForFrame(v267));

                if v269 then
                    CurrentCamera.CFrame = v269.CFrame;
                end;
            end);
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 1594
            -- upvalues: u54 (ref), RealAnim (ref), Bind (ref), u41 (ref), u45 (ref), u242 (copy), u36 (ref), RunService (ref), Clean (ref), FrameEvents (ref), updatePropertyKeyframes (ref), executeFrameEvents (ref), u263 (copy), u46 (ref), CurrentCamera (ref), getCameraPartForFrame (copy)
            local v270 = os.clock() + 5;

            while true do
                local v271;

                if true then
                    if u54 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u54 = true;
                        v271 = false;
                    else
                        v271 = true;
                    end;
                end;

                if not v271 or u41 then
                    break;
                end;

                local v272 = true;

                for _, v in pairs(u45) do
                    if v.Length <= 0 then
                        v272 = false;
                        break;
                    end;
                end;

                if v272 or os.clock() >= v270 then
                    break;
                end;

                task.wait();
            end;

            local v273;

            if u54 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u54 = true;
                v273 = false;
            else
                v273 = true;
            end;

            if not v273 or u41 then
                return;
            end;

            local u274 = os.clock() - (RealAnim and RealAnim.TimePosition or 0);
            u242.timeline_start = u274;
            u36.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 1531
                -- upvalues: u41 (ref), u54 (ref), RealAnim (ref), Bind (ref), Clean (ref), u274 (copy), FrameEvents (ref), u36 (ref), updatePropertyKeyframes (ref), u242 (ref), executeFrameEvents (ref), u45 (ref), u263 (ref), u46 (ref), CurrentCamera (ref), getCameraPartForFrame (ref)
                if u41 then
                    return;
                end;

                local v275;

                if u54 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u54 = true;
                    v275 = false;
                else
                    v275 = true;
                end;

                if not v275 then
                    Clean();

                    return;
                end;

                local v276 = os.clock() - u274;
                local v277 = v276 * 60;
                local v278 = FrameEvents.length_frames or FrameEvents.lengthFrames;

                if typeof(v278) == "number" then
                    if v278 + 30 < v277 then
                        Clean();

                        return u36.connections.renderStepped:Disconnect();
                    end;

                    v277 = math.min(v277, v278);
                end;

                updatePropertyKeyframes(u242, v277);
                executeFrameEvents(v277, u242);

                for _, v in pairs(u45) do
                    if v.Length > 0 then
                        local math_max_ret = math.max(0, v.Length - 0.001);
                        local math_clamp_ret = math.clamp(v276, 0, math_max_ret);

                        if v.Length - 0.03333333333333333 <= v276 then
                            if v.IsPlaying and v.Speed ~= 0 then
                                v:AdjustSpeed(0);
                                pcall(function() -- Line: 1561
                                    -- upvalues: v (copy), math_clamp_ret (copy)
                                    v.TimePosition = math_clamp_ret;
                                end);
                            elseif not v.IsPlaying then
                                v:Play(0);
                                v:AdjustSpeed(0);
                                pcall(function() -- Line: 1568
                                    -- upvalues: v (copy), math_clamp_ret (copy)
                                    v.TimePosition = math_clamp_ret;
                                end);
                            end;
                        elseif math.abs(v.TimePosition - math_clamp_ret) > 0.03333333333333333 then
                            pcall(function() -- Line: 1573
                                -- upvalues: v (copy), math_clamp_ret (copy)
                                v.TimePosition = math_clamp_ret;
                            end);
                        end;
                    end;
                end;

                for _, v in ipairs(u263) do
                    if v.Parent then
                        v.LocalTransparencyModifier = 0;
                    end;
                end;

                local v279 = u46 and (CurrentCamera and getCameraPartForFrame(v277));

                if v279 then
                    CurrentCamera.CFrame = v279.CFrame;
                end;
            end);
        end);

        if task_spawn_ret then
            table.insert(u36.tasks, task_spawn_ret);

            if u31 then
                table.insert(u31, task_spawn_ret);
            end;
        end;
    end;

    if u35 then
        CurrentCamera.CameraType = Enum.CameraType.Custom;
    end;

    u36.connections.playerRemoving = Players.PlayerRemoving:Connect(function(p280) -- Line: 1609
        -- upvalues: LocalPlayer (copy), Clean (copy)
        if p280 == LocalPlayer then
            Clean();
        end;
    end);
    local success, result = pcall(runCutscene);

    if not success then
        warn("Atomic cutscene error:", result);
        Clean();
    end;
end;

return v1;