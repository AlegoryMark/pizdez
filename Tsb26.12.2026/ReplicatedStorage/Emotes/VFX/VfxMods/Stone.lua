-- ModuleScript: Stone
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Stone

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    [292] = true,
    [295] = true,
    [297] = true,
    [299] = true,
    [301] = true,
    [303] = true,
    [305] = true,
    [455] = true,
    [456] = true
};
local FrameEvents = require(script:WaitForChild("FrameEvents"));
require(game.ReplicatedStorage.Resources.EmitModule);
local MoonEmitter = require(game.ReplicatedStorage.Modules.MoonEmitter);
local u3 = setmetatable({}, {
    __mode = "k"
});

function v1.Stop(p4) -- Line: 20
    -- upvalues: u3 (copy)
    if p4 then
        p4 = u3[p4];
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
local u6 = {
    In = Enum.EasingDirection.In,
    Out = Enum.EasingDirection.Out,
    InOut = Enum.EasingDirection.InOut
};

local function cframeFromComponents(p7) -- Line: 50
    if typeof(p7) == "CFrame" then
        return p7;
    end;

    if type(p7) == "table" then
        if #p7 >= 12 then
            return CFrame.new(table.unpack(p7, 1, 12));
        end;

        if #p7 >= 3 then
            return CFrame.new(p7[1] or 0, p7[2] or 0, p7[3] or 0);
        end;
    end;

    return CFrame.new();
end;

local function asNameList(p8, p9) -- Line: 64
    if type(p8) == "table" then
        return p8;
    end;

    return type(p8) == "string" and { p8 } or (type(p9) ~= "table" and (type(p9) == "string" and { p9 } or {}) or p9);
end;

local function getPath(p10, p11) -- Line: 77
    if not p10 then
        return nil;
    end;

    if type(p11) ~= "table" then
        return p10;
    end;

    for _, v in ipairs(p11) do
        if type(v) ~= "string" or not p10 then
            return nil;
        end;

        p10 = p10:FindFirstChild(v);
    end;

    return p10;
end;

local function getChild(p12, ...) -- Line: 94
    for _, v in ipairs({ ... }) do
        if not p12 then
            return nil;
        end;

        p12 = p12:FindFirstChild(v);
    end;

    return p12;
end;

local function applyEasing(p13, p14) -- Line: 105
    -- upvalues: u5 (copy), u6 (copy)
    if type(p14) ~= "table" then
        return p13;
    end;

    local v15 = p14.Type or (p14.type or p14.Style or (p14.style or "Linear"));

    if v15 == "Constant" then
        return p13 >= 1 and 1 or 0;
    end;

    if v15 == "Linear" then
        return p13;
    end;

    if v15 == "Smoother" then
        return p13 * p13 * p13 * (p13 * (p13 * 6 - 15) + 10);
    end;

    local v16 = u5[v15];
    local v17 = u6[p14.Direction or (p14.direction or "Out")];

    if v16 and v17 then
        return game:GetService("TweenService"):GetValue(p13, v16, v17);
    end;

    return p13;
end;

local u18 = {};

local function sortedFrames(p19) -- Line: 127
    -- upvalues: u18 (copy)
    local v20 = u18[p19];

    if not v20 then
        v20 = {};

        for i in pairs(p19) do
            if type(i) == "number" then
                table.insert(v20, i);
            end;
        end;

        table.sort(v20);
        u18[p19] = v20;
    end;

    return v20;
end;

local function interpolateValue(p21, p22, p23, p24) -- Line: 142
    -- upvalues: sortedFrames (copy), applyEasing (copy)
    if type(p21) ~= "table" or not next(p21) then
        return nil;
    end;

    local v25 = sortedFrames(p21);
    local v26 = #v25 + 1;
    local v27 = 0;

    while v26 - v27 > 1 do
        local v28 = (v27 + v26) // 2;

        if v25[v28] <= p22 then
            v27 = v28;
            v28 = v26;
        end;

        v26 = v28;
    end;

    local v29 = v25[v27];
    local v30;

    if v29 == p22 then
        v30 = v29;
    else
        v30 = v25[v26];
    end;

    local v31;

    if v29 then
        v31 = p21[v29];
    else
        v31 = v29;
    end;

    local v32;

    if v30 then
        v32 = p21[v30];
    else
        v32 = v30;
    end;

    if v29 == v30 or not (v29 and v30) then
        return v31 or v32;
    end;

    if p24 then
        p24 = p24[v29];
    end;

    local v33 = applyEasing((p22 - v29) / (v30 - v29), p24);

    if p23 == "Color3" then
        return v31:lerp(v32, v33);
    end;

    if p23 == "Vector3" then
        return v31:Lerp(v32, v33);
    end;

    if p23 == "CFrame" then
        return v31:Lerp(v32, v33);
    end;

    if p23 == "number" then
        return v31 + (v32 - v31) * v33;
    end;

    if p23 == "boolean" then
        if v33 >= 1 then
            v31 = v32 or v31;
        end;

        return v31;
    end;

    if v33 >= 1 then
        v31 = v32 or v31;
    end;

    return v31;
end;

function v1.FirstEvent(p34) -- Line: 181
    -- upvalues: getPath (copy), FrameEvents (copy), interpolateValue (copy), u3 (copy), MoonEmitter (copy), cframeFromComponents (copy), u2 (copy)
    local Char = p34.Char;
    local u35 = p34.targChar or p34.Victim;
    local u36 = p34.CleanupTable or p34.cleanup;
    local RealAnim = p34.RealAnim;
    local Bind = p34.Bind;
    local _ = p34.Outside;
    local u37 = { "Camera", "Lighting", "Bloom" };
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Workspace = game:GetService("Workspace");
    local Lighting = game:GetService("Lighting");
    local TweenService = game:GetService("TweenService");
    local ContentProvider = game:GetService("ContentProvider");
    local LocalPlayer = Players.LocalPlayer;
    local CurrentCamera = Workspace.CurrentCamera;
    local u38 = LocalPlayer and LocalPlayer:GetAttribute("S_FOV") or (CurrentCamera and (CurrentCamera.FieldOfView or 70) or 70);
    local u39 = {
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
    local u40 = LocalPlayer and LocalPlayer.Character and ((Char == LocalPlayer.Character or u35 == LocalPlayer.Character) and true or p34.CutsceneBind == LocalPlayer.Character);
    local u41 = {
        connections = {},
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
    local u42 = {
        running = true
    };
    local u43 = nil;
    local u44 = false;
    local u45 = false;
    local u46 = false;
    local u47 = -1;
    local u48 = false;
    local u49 = {};
    local u50 = nil;
    local u51 = false;
    local u52 = nil;
    local u53 = false;
    local u54 = {};

    local function vegPath(p55) -- Line: 251
        return p55 and p55:GetFullName() or "nil";
    end;

    local function vegLog(...) -- Line: 255
    end;

    vegLog("FirstEvent", "char", Char and (Char:GetFullName() or "nil") or "nil", "victim", u35 and (u35:GetFullName() or "nil") or "nil", "isme", tostring(u40), "realanim", tostring(RealAnim), "bind", Bind and (Bind:GetFullName() or "nil") or "nil");

    local function cancontinue() -- Line: 263
        -- upvalues: u44 (ref), RealAnim (copy), Bind (copy)
        return not u44 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent;
    end;

    local function mark(u56) -- Line: 267
        if u56 then
            pcall(function() -- Line: 269
                -- upvalues: u56 (copy)
                u56:SetAttribute("EmoteEffect", true);
            end);
        end;
    end;

    local function markTree(u57) -- Line: 275
        if u57 then
            pcall(function() -- Line: 269
                -- upvalues: u57 (copy)
                u57:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u57:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 269
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;
    end;

    local function addTask(p58) -- Line: 282
        -- upvalues: u41 (copy), u36 (copy)
        if p58 then
            table.insert(u41.tasks, p58);

            if u36 then
                table.insert(u36, p58);
            end;
        end;

        return p58;
    end;

    local function stopControllers() -- Line: 292
        -- upvalues: u41 (copy)
        for _, v in pairs(u41.controllers) do
            if v and v.Stop then
                pcall(function() -- Line: 295
                    -- upvalues: v (copy)
                    v:Stop();
                end);
            end;
        end;

        table.clear(u41.controllers);
    end;

    local function destroyLater(u59) -- Line: 303
        -- upvalues: stopControllers (copy), u41 (copy), u36 (copy)
        local u60 = nil;
        u60 = task.delay(15, function() -- Line: 305
            -- upvalues: stopControllers (ref), u59 (copy), u41 (ref), u60 (ref)
            stopControllers();

            if u59 then
                pcall(function() -- Line: 308
                    -- upvalues: u59 (ref)
                    u59:Destroy();
                end);
            end;

            local table_find_ret = table.find(u41.tasks, u60);

            if table_find_ret then
                table.remove(u41.tasks, table_find_ret);
            end;
        end);
        local v61 = u60;

        if v61 then
            table.insert(u41.tasks, v61);

            if u36 then
                table.insert(u36, v61);
            end;
        end;
    end;

    local function trackParticleEffect(p62) -- Line: 320
        -- upvalues: u41 (copy)
        if p62:IsA("ParticleEmitter") then
            table.insert(u41.particles, p62);

            return;
        end;

        if p62:IsA("Beam") then
            table.insert(u41.beams, p62);

            return;
        end;

        if p62:IsA("Trail") then
            table.insert(u41.trails, p62);

            return;
        end;

        if p62:IsA("PointLight") then
            table.insert(u41.lights, p62);
        end;
    end;

    local function trackTreeEffects(p63) -- Line: 332
        -- upvalues: trackParticleEffect (copy)
        trackParticleEffect(p63);

        for _, descendant in pairs(p63:GetDescendants()) do
            trackParticleEffect(descendant);
        end;
    end;

    local function trackInstance(u64, p65, p66) -- Line: 339
        -- upvalues: u41 (copy), u36 (copy), stopControllers (copy)
        if not u64 then
            return u64;
        end;

        if u64 then
            pcall(function() -- Line: 269
                -- upvalues: u64 (copy)
                u64:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u64:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 269
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;

        table.insert(u41.objects, u64);

        if u36 and not p66 then
            table.insert(u36, u64);
        end;

        if not p65 then
            local u67 = nil;
            u67 = task.delay(15, function() -- Line: 305
                -- upvalues: stopControllers (ref), u64 (copy), u41 (ref), u67 (ref)
                stopControllers();

                if u64 then
                    pcall(function() -- Line: 308
                        -- upvalues: u64 (ref)
                        u64:Destroy();
                    end);
                end;

                local table_find_ret = table.find(u41.tasks, u67);

                if table_find_ret then
                    table.remove(u41.tasks, table_find_ret);
                end;
            end);
            local v68 = u67;

            if v68 then
                table.insert(u41.tasks, v68);

                if u36 then
                    table.insert(u36, v68);
                end;
            end;
        end;

        return u64;
    end;

    local function trackExternal(u69) -- Line: 354
        -- upvalues: u41 (copy), u36 (copy), stopControllers (copy)
        if not u69 then
            return u69;
        end;

        if u69 then
            pcall(function() -- Line: 269
                -- upvalues: u69 (copy)
                u69:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u69:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 269
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;

        table.insert(u41.objects, u69);

        if u36 then
            table.insert(u36, u69);
        end;

        local u70 = nil;
        u70 = task.delay(15, function() -- Line: 305
            -- upvalues: stopControllers (ref), u69 (copy), u41 (ref), u70 (ref)
            stopControllers();

            if u69 then
                pcall(function() -- Line: 308
                    -- upvalues: u69 (ref)
                    u69:Destroy();
                end);
            end;

            local table_find_ret = table.find(u41.tasks, u70);

            if table_find_ret then
                table.remove(u41.tasks, table_find_ret);
            end;
        end);
        local v71 = u70;

        if v71 then
            table.insert(u41.tasks, v71);

            if u36 then
                table.insert(u36, v71);
            end;
        end;

        return u69;
    end;

    local function rememberProperty(u72, u73) -- Line: 367
        -- upvalues: u41 (copy)
        if not u72 then
            return;
        end;

        for _, v in ipairs(u41.restores) do
            if v.object == u72 and v.property == u73 then
                return;
            end;
        end;

        local success, result = pcall(function() -- Line: 376
            -- upvalues: u72 (copy), u73 (copy)
            return u72[u73];
        end);

        if success then
            table.insert(u41.restores, {
                object = u72,
                property = u73,
                value = result
            });
        end;
    end;

    local function canTweenValue(p74) -- Line: 388
        local v75 = typeof(p74);

        return (v75 == "number" or (v75 == "Color3" or (v75 == "Vector3" or (v75 == "CFrame" or (v75 == "UDim" or v75 == "UDim2"))))) and true or v75 == "Rect";
    end;

    local function isExternalRestoreObject(p76) -- Line: 393
        -- upvalues: u40 (copy), CurrentCamera (copy), Lighting (copy), Workspace (copy)
        if not (u40 and (p76 and p76.Parent)) then
            return false;
        end;

        if p76:GetAttribute("EmoteEffect") then
            return false;
        end;

        return (p76 == CurrentCamera or p76 == Lighting) and true or (p76:IsDescendantOf(Lighting) or p76:IsDescendantOf(Workspace));
    end;

    local function setPropertyNow(u77, u78, u79) -- Line: 403
        if u77 and u77.Parent then
            pcall(function() -- Line: 405
                -- upvalues: u77 (copy), u78 (copy), u79 (copy)
                u77[u78] = u79;
            end);
        end;
    end;

    local function tweenPropertyBack(u80, u81, u82, p83) -- Line: 411
        -- upvalues: isExternalRestoreObject (copy), TweenService (copy), u41 (copy)
        if isExternalRestoreObject(u80) then
            local v84 = typeof(u82);

            if (v84 == "number" or (v84 == "Color3" or (v84 == "Vector3" or (v84 == "CFrame" or (v84 == "UDim" or v84 == "UDim2"))))) and true or v84 == "Rect" then
                local u85 = nil;

                if pcall(function() -- Line: 417
                    -- upvalues: u85 (ref), TweenService (ref), u80 (copy), u81 (copy), u82 (copy)
                    u85 = TweenService:Create(u80, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        [u81] = u82
                    });
                end) and u85 then
                    table.insert(u41.tweens, u85);
                    table.insert(p83, {
                        object = u80,
                        property = u81,
                        value = u82
                    });
                    u85:Play();
                elseif u80 and u80.Parent then
                    pcall(function() -- Line: 405
                        -- upvalues: u80 (copy), u81 (copy), u82 (copy)
                        u80[u81] = u82;
                    end);
                end;

                return;
            end;
        end;

        if u80 and u80.Parent then
            pcall(function() -- Line: 405
                -- upvalues: u80 (copy), u81 (copy), u82 (copy)
                u80[u81] = u82;
            end);
        end;
    end;

    local function restoreProperties(p86) -- Line: 435
        -- upvalues: u41 (copy), tweenPropertyBack (copy)
        local u87 = {};

        for _, v in ipairs(u41.restores) do
            if p86 then
                tweenPropertyBack(v.object, v.property, v.value, u87);
            else
                local object = v.object;
                local property = v.property;
                local value = v.value;

                if object and object.Parent then
                    pcall(function() -- Line: 405
                        -- upvalues: object (copy), property (copy), value (copy)
                        object[property] = value;
                    end);
                end;
            end;
        end;

        table.clear(u41.restores);

        if #u87 > 0 then
            task.delay(0.6000000000000001, function() -- Line: 446
                -- upvalues: u87 (copy)
                for _, v in ipairs(u87) do
                    local object = v.object;
                    local property = v.property;
                    local value = v.value;

                    if object and object.Parent then
                        pcall(function() -- Line: 405
                            -- upvalues: object (copy), property (copy), value (copy)
                            object[property] = value;
                        end);
                    end;
                end;
            end);
        end;
    end;

    local function setModelTransparency(p88, p89) -- Line: 454
        -- upvalues: rememberProperty (copy)
        if not p88 then
            return;
        end;

        if p88:IsA("BasePart") or (p88:IsA("Decal") or p88:IsA("Texture")) then
            rememberProperty(p88, "Transparency");
            p88.Transparency = p89;
        end;

        for _, descendant in ipairs(p88:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                rememberProperty(descendant, "Transparency");
                descendant.Transparency = p89;
            end;
        end;
    end;

    local function setModelVisible(p90, p91) -- Line: 470
        if not p90 then
            return;
        end;

        for _, descendant in pairs(p90:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                if p91 then
                    local Attribute = descendant:GetAttribute("StoneOriginalTransparency");
                    descendant.Transparency = typeof(Attribute) == "number" and Attribute and Attribute or 0;
                else
                    if descendant:GetAttribute("StoneOriginalTransparency") == nil then
                        descendant:SetAttribute("StoneOriginalTransparency", descendant.Transparency);
                    end;

                    descendant.Transparency = 1;
                end;
            end;
        end;
    end;

    local function resolvePropertyRoot(p92, p93) -- Line: 489
        -- upvalues: CurrentCamera (copy), Lighting (copy), Char (copy), u35 (copy), Workspace (copy)
        if p93 == "camera" then
            return CurrentCamera;
        end;

        if p93 == "lighting" then
            return Lighting;
        end;

        if p93 == "vfx" then
            return p92.vfx;
        end;

        if p93 == "character" then
            return Char;
        end;

        if p93 == "victim" or p93 == "Victim" then
            return u35;
        end;

        if p93 == "camera_rig" or p93 == "cameraRig" then
            return p92.camera_rig or p92.cameraRig;
        end;

        if p93 == "workspace" then
            return Workspace;
        end;

        return p92[p93];
    end;

    local function resolvePropertyTarget(p94, p95) -- Line: 500
        -- upvalues: getPath (ref), CurrentCamera (copy), Lighting (copy), Char (copy), u35 (copy), Workspace (copy)
        if typeof(p95) == "Instance" then
            return p95;
        end;

        if type(p95) ~= "table" then
            return nil;
        end;

        local v96 = p95.root or p95.Root;

        if type(v96) ~= "string" then
            return nil;
        end;

        local v97;

        if v96 == "camera" then
            v97 = CurrentCamera;
        elseif v96 == "lighting" then
            v97 = Lighting;
        elseif v96 == "vfx" then
            v97 = p94.vfx;
        elseif v96 == "character" then
            v97 = Char;
        elseif v96 == "victim" or v96 == "Victim" then
            v97 = u35;
        elseif v96 == "camera_rig" or v96 == "cameraRig" then
            v97 = p94.camera_rig or p94.cameraRig;
        elseif v96 == "workspace" then
            v97 = Workspace;
        else
            v97 = p94[v96];
        end;

        return getPath(v97, p95.path or p95.Path);
    end;

    local function shouldApplyTrack(p98) -- Line: 514
        -- upvalues: u40 (copy)
        local v99 = p98.target or p98.Target;
        local v100;

        if type(v99) == "table" then
            v100 = v99.root or v99.Root;
        else
            v100 = false;
        end;

        local v101;

        if type(v99) == "table" then
            v101 = v99.path or v99.Path;
        else
            v101 = false;
        end;

        if v100 == "lighting" and (type(v101) == "table" and v101[1] == "DepthOfField") then
            return false;
        end;

        return v100 ~= "camera" and (v100 ~= "lighting" and v100 ~= "workspace") and true or u40;
    end;

    local function setPropertyValue(p102, u103, u104, p105, p106) -- Line: 527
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
        pcall(function() -- Line: 549
            -- upvalues: u103 (copy), u104 (copy), u109 (ref)
            u103[u104] = u109;
        end);
    end;

    local function updatePropertyKeyframes(p112, p113) -- Line: 554
        -- upvalues: FrameEvents (ref), shouldApplyTrack (copy), getPath (ref), CurrentCamera (copy), Lighting (copy), Char (copy), u35 (copy), Workspace (copy), u54 (copy), vegLog (copy), interpolateValue (ref), u40 (copy), u37 (copy), setPropertyValue (copy)
        local v114 = FrameEvents.property_keyframes or FrameEvents.propertyKeyframes;

        if type(v114) ~= "table" then
            return;
        end;

        for i, v in ipairs(v114) do
            if shouldApplyTrack(v) then
                local v115 = v.target or v.Target;
                local v116;

                if typeof(v115) == "Instance" then
                    v116 = v115;
                elseif type(v115) == "table" then
                    local v117 = v115.root or v115.Root;

                    if type(v117) == "string" then
                        local v118;

                        if v117 == "camera" then
                            v118 = CurrentCamera;
                        elseif v117 == "lighting" then
                            v118 = Lighting;
                        elseif v117 == "vfx" then
                            v118 = p112.vfx;
                        elseif v117 == "character" then
                            v118 = Char;
                        elseif v117 == "victim" or v117 == "Victim" then
                            v118 = u35;
                        elseif v117 == "camera_rig" or v117 == "cameraRig" then
                            v118 = p112.camera_rig or p112.cameraRig;
                        elseif v117 == "workspace" then
                            v118 = Workspace;
                        else
                            v118 = p112[v117];
                        end;

                        v116 = getPath(v118, v115.path or v115.Path);
                    else
                        v116 = nil;
                    end;
                else
                    v116 = nil;
                end;

                local v119 = v.property or v.Property;
                local v120 = v.values or v.Values;
                local v121 = v.value_type or (v.valueType or "number");
                local v122;

                if type(v115) == "table" then
                    v122 = v115.root or (v115.Root or nil);
                else
                    v122 = nil;
                end;

                local v123 = v.name or (v.Name or "track_" .. tostring(i));

                if not (v122 ~= "backgroundUI" and (v122 ~= "background_ui" and (v122 ~= "backgroundImage" and (v122 ~= "background_image" and (v122 ~= "impactUI" and (v122 ~= "impact_ui" and (v122 ~= "impactImage" and v122 ~= "impact_image")))))) or u54[v123]) then
                    u54[v123] = true;
                    vegLog("property track", v123, "root", tostring(v122), "property", tostring(v119), "target", v116 and (v116:GetFullName() or "nil") or "nil", "values", (type(v120)));
                end;

                if v116 and (type(v119) == "string" and type(v120) == "table") then
                    local v124 = interpolateValue(v120, p113, v121, v.eases or v.Eases);

                    if v124 ~= nil then
                        if u40 then
                            setPropertyValue(p112, v116, v119, v124, v);
                        elseif not table.find(u37, (tostring(v116))) then
                            setPropertyValue(p112, v116, v119, v124, v);
                        end;
                    end;
                end;
            end;
        end;
    end;

    local function executeFrameEvents(p125, u126) -- Line: 591
        -- upvalues: FrameEvents (ref), u47 (ref), vegLog (copy), u44 (ref), u41 (copy), u36 (copy)
        local v127 = FrameEvents.frame_events or FrameEvents.frameEvents;

        if not v127 then
            return;
        end;

        local math_floor_ret = math.floor(p125 + 0.5);

        if math_floor_ret <= u47 then
            return;
        end;

        for i = math.max(0, u47 + 1), math_floor_ret do
            local u128 = v127[i];
            local v129;

            if u128 then
                local backgroundUI = u126.backgroundUI;
                local v130 = backgroundUI and backgroundUI:GetFullName() or "nil";
                local backgroundImage = u126.backgroundImage;
                local v131 = backgroundImage and backgroundImage:GetFullName() or "nil";
                local camera_rig = u126.camera_rig;
                local v132 = camera_rig and camera_rig:GetFullName() or "nil";
                local vfx = u126.vfx;
                vegLog("frame event", i, "backgroundUI", v130, "backgroundImage", v131, "cameraRig", v132, "vfx", vfx and vfx:GetFullName() or "nil");
                local u133 = nil;
                u133 = task.spawn(function() -- Line: 606
                    -- upvalues: u128 (copy), u126 (copy), u44 (ref), i (copy), u41 (ref), u133 (ref)
                    local success, result = pcall(u128, u126);

                    if not (success or u44) then
                        warn("Stone frame event error:", i, result);
                    end;

                    local table_find_ret = table.find(u41.tasks, u133);

                    if table_find_ret then
                        table.remove(u41.tasks, table_find_ret);
                    end;
                end);
                local v134 = u133;

                if v134 then
                    table.insert(u41.tasks, v134);

                    if u36 then
                        table.insert(u36, v134);
                    end;
                end;

                v129 = i;
            else
                v129 = i;
            end;
        end;

        u47 = math_floor_ret;
    end;

    local function addPreloadAsset(p135, p136, p137, p138) -- Line: 622
        if type(p137) ~= "string" or (p137 == "" or p136[p137]) then
            return;
        end;

        p136[p137] = true;
        table.insert(p135, p138 or p137);
    end;

    local function collectPreloadAssets(p139, p140, p141, p142) -- Line: 630
        if not p139 then
            return;
        end;

        for _, descendant in ipairs(p139:GetDescendants()) do
            if descendant:IsA("Animation") then
                local AnimationId = descendant.AnimationId;

                if type(AnimationId) == "string" and AnimationId ~= "" then
                    if not p141[AnimationId] then
                        p141[AnimationId] = true;
                        table.insert(p140, descendant or AnimationId);
                    end;
                end;
            elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                local Texture = descendant.Texture;

                if type(Texture) == "string" and (Texture ~= "" and not p141[Texture]) then
                    p141[Texture] = true;
                    table.insert(p140, Texture);
                end;

                local list = p142.list;
                local seen = p142.seen;
                local Texture2 = descendant.Texture;

                if type(Texture2) == "string" and Texture2 ~= "" then
                    if not seen[Texture2] then
                        seen[Texture2] = true;
                        table.insert(list, Texture2);
                    end;
                end;
            elseif descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") then
                local Image = descendant.Image;

                if type(Image) == "string" and (Image ~= "" and not p141[Image]) then
                    p141[Image] = true;
                    table.insert(p140, Image);
                end;

                local list = p142.list;
                local seen = p142.seen;
                local Image2 = descendant.Image;

                if type(Image2) == "string" and Image2 ~= "" then
                    if not seen[Image2] then
                        seen[Image2] = true;
                        table.insert(list, Image2);
                    end;
                end;
            elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                local Texture = descendant.Texture;

                if type(Texture) == "string" and (Texture ~= "" and not p141[Texture]) then
                    p141[Texture] = true;
                    table.insert(p140, Texture);
                end;

                local list = p142.list;
                local seen = p142.seen;

                if type(Texture) == "string" and Texture ~= "" then
                    if not seen[Texture] then
                        seen[Texture] = true;
                        table.insert(list, Texture);
                    end;
                end;
            elseif descendant:IsA("MeshPart") then
                local MeshId = descendant.MeshId;

                if type(MeshId) == "string" and (MeshId ~= "" and not p141[MeshId]) then
                    p141[MeshId] = true;
                    table.insert(p140, descendant or MeshId);
                end;

                local TextureID = descendant.TextureID;

                if type(TextureID) == "string" and TextureID ~= "" then
                    if not p141[TextureID] then
                        p141[TextureID] = true;
                        table.insert(p140, TextureID);
                    end;
                end;
            elseif descendant:IsA("SpecialMesh") then
                local MeshId = descendant.MeshId;

                if type(MeshId) == "string" and (MeshId ~= "" and not p141[MeshId]) then
                    p141[MeshId] = true;
                    table.insert(p140, descendant or MeshId);
                end;

                local TextureId = descendant.TextureId;

                if type(TextureId) == "string" and TextureId ~= "" then
                    if not p141[TextureId] then
                        p141[TextureId] = true;
                        table.insert(p140, TextureId);
                    end;
                end;
            elseif descendant:IsA("Sound") then
                local SoundId = descendant.SoundId;

                if type(SoundId) == "string" and SoundId ~= "" then
                    if not p141[SoundId] then
                        p141[SoundId] = true;
                        table.insert(p140, descendant or SoundId);
                    end;
                end;
            end;
        end;
    end;

    local function buildPreloadList(...) -- Line: 659
        -- upvalues: FrameEvents (ref), collectPreloadAssets (copy)
        local v143 = {};
        local v144 = {};
        local v145 = {
            list = {},
            seen = {}
        };
        local v146 = FrameEvents.preload_assets or FrameEvents.preloadAssets;

        if type(v146) == "table" then
            for _, v in ipairs(v146) do
                if type(v) == "string" and (v ~= "" and not v144[v]) then
                    v144[v] = true;
                    table.insert(v143, v);
                end;

                local list = v145.list;
                local seen = v145.seen;

                if type(v) == "string" and v ~= "" then
                    if not seen[v] then
                        seen[v] = true;
                        table.insert(list, v);
                    end;
                end;
            end;
        end;

        for _, v in ipairs({ ... }) do
            collectPreloadAssets(v, v143, v144, v145);
        end;

        return v143, v145.seen;
    end;

    local function startPreload(...) -- Line: 681
        -- upvalues: u48 (ref), u40 (copy), LocalPlayer (copy), u41 (copy), u36 (copy), stopControllers (copy), buildPreloadList (copy), u42 (copy), ContentProvider (copy)
        if u48 or not (u40 and LocalPlayer) then
            return;
        end;

        u48 = true;
        local v147 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui");
        local v148 = v147:FindFirstChild("MobileJunk") or v147:WaitForChild("MobileJunk", 2);
        local Instance_new_ret, v149, v150 = Instance.new(v148 and "Folder" or "ScreenGui");

        if Instance_new_ret then
            if Instance_new_ret then
                pcall(function() -- Line: 269
                    -- upvalues: Instance_new_ret (copy)
                    Instance_new_ret:SetAttribute("EmoteEffect", true);
                end);
            end;

            for _, descendant in pairs(Instance_new_ret:GetDescendants()) do
                if descendant then
                    pcall(function() -- Line: 269
                        -- upvalues: descendant (copy)
                        descendant:SetAttribute("EmoteEffect", true);
                    end);
                end;
            end;

            table.insert(u41.objects, Instance_new_ret);

            if u36 and not v150 then
                table.insert(u36, Instance_new_ret);
            end;

            if not v149 then
                local u151 = nil;
                u151 = task.delay(15, function() -- Line: 305
                    -- upvalues: stopControllers (ref), Instance_new_ret (copy), u41 (ref), u151 (ref)
                    stopControllers();

                    if Instance_new_ret then
                        pcall(function() -- Line: 308
                            -- upvalues: Instance_new_ret (ref)
                            Instance_new_ret:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u41.tasks, u151);

                    if table_find_ret then
                        table.remove(u41.tasks, table_find_ret);
                    end;
                end);
                local v152 = u151;

                if v152 then
                    table.insert(u41.tasks, v152);

                    if u36 then
                        table.insert(u36, v152);
                    end;
                end;
            end;
        end;

        Instance_new_ret.Name = "StonePreload";

        if Instance_new_ret:IsA("ScreenGui") then
            Instance_new_ret.ResetOnSpawn = false;
            Instance_new_ret.IgnoreGuiInset = true;
            Instance_new_ret.DisplayOrder = -1000;
        end;

        Instance_new_ret.Parent = v148 or v147;
        local u153, u154 = buildPreloadList(...);
        local u155 = 1.5 / math.max(#u153, 1);
        local task_spawn_ret = task.spawn(function() -- Line: 699
            -- upvalues: u153 (copy), u42 (ref), Instance_new_ret (copy), u154 (copy), ContentProvider (ref), u155 (copy)
            for _, v in ipairs(u153) do
                if not (u42.running and Instance_new_ret.Parent) then
                    return;
                end;

                if u154[v] then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.ImageTransparency = 1;
                    ImageLabel.Size = UDim2.fromOffset(1, 1);
                    ImageLabel.Position = UDim2.fromOffset(-4, -4);
                    ImageLabel.Image = v;
                    ImageLabel.Parent = Instance_new_ret;
                end;

                pcall(function() -- Line: 713
                    -- upvalues: ContentProvider (ref), v (copy)
                    ContentProvider:PreloadAsync({ v });
                end);
                task.wait(u155);
            end;
        end);

        if task_spawn_ret then
            table.insert(u41.tasks, task_spawn_ret);

            if u36 then
                table.insert(u36, task_spawn_ret);
            end;
        end;
    end;

    local function trackGeneratedPartIcles() -- Line: 722
        -- upvalues: Workspace (copy), u41 (copy), u42 (copy), u44 (ref), u36 (copy), stopControllers (copy), trackParticleEffect (copy)
        local Thrown = Workspace:FindFirstChild("Thrown");

        if not Thrown then
            return;
        end;

        local EmittedPartsUsingPart_icle = Thrown:FindFirstChild("EmittedPartsUsingPart_icle");

        if not EmittedPartsUsingPart_icle then
            EmittedPartsUsingPart_icle = Instance.new("Folder");
            EmittedPartsUsingPart_icle.Name = "EmittedPartsUsingPart_icle";
            EmittedPartsUsingPart_icle.Parent = Thrown;
        end;

        u41.connections.partIclesGenerated = EmittedPartsUsingPart_icle.ChildAdded:Connect(function(u156) -- Line: 733
            -- upvalues: u42 (ref), u44 (ref), u41 (ref), u36 (ref), stopControllers (ref), trackParticleEffect (ref)
            if u42.running and not u44 then
                if u156 then
                    if u156 then
                        pcall(function() -- Line: 269
                            -- upvalues: u156 (copy)
                            u156:SetAttribute("EmoteEffect", true);
                        end);
                    end;

                    for _, descendant in pairs(u156:GetDescendants()) do
                        if descendant then
                            pcall(function() -- Line: 269
                                -- upvalues: descendant (copy)
                                descendant:SetAttribute("EmoteEffect", true);
                            end);
                        end;
                    end;

                    table.insert(u41.objects, u156);

                    if u36 then
                        table.insert(u36, u156);
                    end;

                    local u157 = nil;
                    u157 = task.delay(15, function() -- Line: 305
                        -- upvalues: stopControllers (ref), u156 (copy), u41 (ref), u157 (ref)
                        stopControllers();

                        if u156 then
                            pcall(function() -- Line: 308
                                -- upvalues: u156 (ref)
                                u156:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u41.tasks, u157);

                        if table_find_ret then
                            table.remove(u41.tasks, table_find_ret);
                        end;
                    end);
                    local v158 = u157;

                    if v158 then
                        table.insert(u41.tasks, v158);

                        if u36 then
                            table.insert(u36, v158);
                        end;
                    end;
                end;

                trackParticleEffect(u156);

                for _, descendant in pairs(u156:GetDescendants()) do
                    trackParticleEffect(descendant);
                end;
            end;
        end);
    end;

    local function setupColorSkill() -- Line: 742
        -- upvalues: u40 (copy), Lighting (copy), vegLog (copy), u51 (ref), u50 (ref), u52 (ref), rememberProperty (copy)
        if not u40 then
            return nil;
        end;

        local ColorSkill = Lighting:FindFirstChild("ColorSkill");

        if ColorSkill and not ColorSkill:IsA("ColorCorrectionEffect") then
            vegLog("ColorSkill invalid", ColorSkill and (ColorSkill:GetFullName() or "nil") or "nil", ColorSkill.ClassName);

            return nil;
        end;

        if ColorSkill then
            u51 = ColorSkill:GetAttribute("StoneColorSkill") == true;
        else
            ColorSkill = Instance.new("ColorCorrectionEffect");
            ColorSkill.Name = "ColorSkill";
            ColorSkill.TintColor = Color3.new(1, 1, 1);
            ColorSkill.Brightness = 0;
            ColorSkill.Saturation = 0;
            ColorSkill.Contrast = 0;
            ColorSkill.Enabled = true;
            ColorSkill:SetAttribute("StoneColorSkill", true);
            ColorSkill.Parent = Lighting;
            u51 = true;
        end;

        ColorSkill:SetAttribute("StoneColorSkillActive", true);
        u50 = ColorSkill;
        u52 = {
            TintColor = ColorSkill.TintColor,
            Brightness = ColorSkill.Brightness,
            Saturation = ColorSkill.Saturation,
            Contrast = ColorSkill.Contrast,
            Enabled = ColorSkill.Enabled
        };
        rememberProperty(ColorSkill, "Enabled");
        ColorSkill.Enabled = true;
        vegLog("ColorSkill ready", ColorSkill and (ColorSkill:GetFullName() or "nil") or "nil", "created", tostring(u51), "brightness", ColorSkill.Brightness, "saturation", ColorSkill.Saturation, "contrast", ColorSkill.Contrast);

        return ColorSkill;
    end;

    local function fadeColorSkillOut() -- Line: 781
        -- upvalues: u50 (ref), u52 (ref), TweenService (copy), vegLog (copy), u51 (ref)
        local u159 = u50;

        if not (u159 and u159.Parent) then
            return;
        end;

        local u160 = u159:GetAttribute("StoneColorSkill") == true;
        local u161;

        if u160 then
            u161 = {
                Brightness = 0,
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            };
        else
            u161 = u52;
        end;

        if not u161 then
            return;
        end;

        u159:SetAttribute("StoneColorSkillActive", false);
        local success, result = pcall(function() -- Line: 797
            -- upvalues: TweenService (ref), u159 (copy), u161 (copy)
            return TweenService:Create(u159, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                TintColor = u161.TintColor,
                Brightness = u161.Brightness,
                Saturation = u161.Saturation,
                Contrast = u161.Contrast
            });
        end);

        if success and result then
            result:Play();
            vegLog("ColorSkill fade out", u159 and (u159:GetFullName() or "nil") or "nil", "vegetableOwned", tostring(u160), "destroyAfter", (tostring(u51)));
        else
            u159.TintColor = u161.TintColor;
            u159.Brightness = u161.Brightness;
            u159.Saturation = u161.Saturation;
            u159.Contrast = u161.Contrast;
        end;

        task.delay(0.6000000000000001, function() -- Line: 814
            -- upvalues: u159 (copy), u161 (copy), u160 (copy), u52 (ref), vegLog (ref)
            if not (u159 and u159.Parent) then
                return;
            end;

            u159.TintColor = u161.TintColor;
            u159.Brightness = u161.Brightness;
            u159.Saturation = u161.Saturation;
            u159.Contrast = u161.Contrast;

            if not u160 and u52 then
                u159.Enabled = u52.Enabled;
            end;

            if u160 and u159:GetAttribute("StoneColorSkillActive") ~= true then
                local v162 = u159;
                local v163 = v162 and v162:GetFullName() or "nil";
                u159:Destroy();
                vegLog("ColorSkill destroyed", v163);
            end;
        end);
    end;

    local function restoreVegetableLighting() -- Line: 833
        -- upvalues: u53 (ref), vegLog (copy), fadeColorSkillOut (copy)
        if u53 then
            return;
        end;

        u53 = true;
        pcall(function() -- Line: 838
            if shared.originallighting then
                shared.originallighting();
            end;
        end);
        vegLog("originallighting fired");
        fadeColorSkillOut();
    end;

    local function u165() -- Line: 847
        -- upvalues: u45 (ref), u46 (ref), u42 (copy), u49 (copy), u41 (copy), stopControllers (copy), restoreProperties (copy), u53 (ref), vegLog (copy), fadeColorSkillOut (copy), u40 (copy), CurrentCamera (copy), tweenPropertyBack (copy), u38 (copy), u39 (copy), Lighting (copy)
        if u45 then
            return;
        end;

        u45 = true;
        u46 = false;
        u42.running = false;

        for _, v in pairs(u49) do
            pcall(function() -- Line: 858
                -- upvalues: v (copy)
                v:Stop(0);
                v:Destroy();
            end);
        end;

        table.clear(u49);

        for _, v in pairs(u41.connections) do
            if v then
                pcall(function() -- Line: 866
                    -- upvalues: v (copy)
                    v:Disconnect();
                end);
            end;
        end;

        local coroutine_running_ret = coroutine.running();

        for _, v in pairs(u41.tasks) do
            if v and v ~= coroutine_running_ret then
                pcall(function() -- Line: 874
                    -- upvalues: v (copy)
                    task.cancel(v);
                end);
            end;
        end;

        for _, v in pairs(u41.tweens) do
            if v then
                pcall(function() -- Line: 881
                    -- upvalues: v (copy)
                    v:Cancel();
                end);
            end;
        end;

        stopControllers();

        for _, v in pairs(u41.particles) do
            if v then
                pcall(function() -- Line: 889
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u41.beams) do
            if v then
                pcall(function() -- Line: 896
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u41.trails) do
            if v then
                pcall(function() -- Line: 903
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u41.lights) do
            if v then
                pcall(function() -- Line: 910
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        restoreProperties(true);

        if not u53 then
            u53 = true;
            pcall(function() -- Line: 838
                if shared.originallighting then
                    shared.originallighting();
                end;
            end);
            vegLog("originallighting fired");
            fadeColorSkillOut();
        end;

        if u40 and CurrentCamera then
            local u164 = {};
            tweenPropertyBack(CurrentCamera, "FieldOfView", u38, u164);

            for i, v in pairs(u39) do
                tweenPropertyBack(Lighting, i, v, u164);
            end;

            if #u164 > 0 then
                task.delay(0.6000000000000001, function() -- Line: 924
                    -- upvalues: u164 (copy)
                    for _, v in ipairs(u164) do
                        local object = v.object;
                        local property = v.property;
                        local value = v.value;

                        if object and object.Parent then
                            pcall(function() -- Line: 405
                                -- upvalues: object (copy), property (copy), value (copy)
                                object[property] = value;
                            end);
                        end;
                    end;
                end);
            end;
        end;

        for _, v in pairs(u41.objects) do
            if v then
                pcall(function() -- Line: 933
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        end;

        table.clear(u41.connections);
        table.clear(u41.objects);
        table.clear(u41.tweens);
        table.clear(u41.particles);
        table.clear(u41.beams);
        table.clear(u41.trails);
        table.clear(u41.lights);
        table.clear(u41.tasks);
        table.clear(u41.restores);

        if u41.player then
            u41.player:Stop();
            u41.player:Destroy();
        end;
    end;

    local function Clean() -- Line: 954
        -- upvalues: u44 (ref), u3 (ref), Char (copy), Clean (copy), u43 (ref), u165 (ref)
        if u44 then
            return;
        end;

        u44 = true;

        if u3[Char] == Clean then
            u3[Char] = nil;
        end;

        if u43 then
            u43:Disconnect();
            u43 = nil;
        end;

        if u165 then
            u165();
        end;
    end;

    u3[Char] = Clean;

    if Bind then
        u43 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 974
            -- upvalues: Bind (copy), u44 (ref), u3 (ref), Char (copy), Clean (copy), u43 (ref), u165 (ref)
            if not (Bind and Bind.Parent) then
                if u44 then
                    return;
                end;

                u44 = true;

                if u3[Char] == Clean then
                    u3[Char] = nil;
                end;

                if u43 then
                    u43:Disconnect();
                    u43 = nil;
                end;

                if u165 then
                    u165();
                end;
            end;
        end);
    end;

    local task_delay_ret = task.delay(15, function() -- Line: 980
        -- upvalues: u44 (ref), u3 (ref), Char (copy), Clean (copy), u43 (ref), u165 (ref)
        if u44 then
            return;
        end;

        u44 = true;

        if u3[Char] == Clean then
            u3[Char] = nil;
        end;

        if u43 then
            u43:Disconnect();
            u43 = nil;
        end;

        if u165 then
            u165();
        end;
    end);

    if task_delay_ret then
        table.insert(u41.tasks, task_delay_ret);

        if u36 then
            table.insert(u36, task_delay_ret);
        end;
    end;

    local v166 = not u44 and (RealAnim and RealAnim.IsPlaying);

    if v166 then
        if Bind then
            v166 = Bind.Parent;
        else
            v166 = Bind;
        end;
    end;

    if not v166 then
        if not u44 then
            u44 = true;

            if u3[Char] == Clean then
                u3[Char] = nil;
            end;

            if u43 then
                u43:Disconnect();
                u43 = nil;
            end;

            if u165 then
                u165();
            end;
        end;

        return;
    end;

    local function runCutscene() -- Line: 989
        -- upvalues: u46 (ref), Char (copy), vegLog (copy), Workspace (copy), startPreload (copy), u40 (copy), MoonEmitter (ref), u41 (copy), u36 (copy), stopControllers (copy), trackParticleEffect (copy), trackGeneratedPartIcles (copy), setupColorSkill (copy), LocalPlayer (copy), u49 (copy), u35 (copy), setModelVisible (copy), u42 (copy), RealAnim (copy), cframeFromComponents (ref), CurrentCamera (copy), Lighting (copy), FrameEvents (ref), RunService (copy), u45 (ref), u44 (ref), Bind (copy), u3 (ref), Clean (copy), u43 (ref), u165 (ref), updatePropertyKeyframes (copy), executeFrameEvents (copy)
        if u46 then
            return;
        end;

        local v167 = Char and Char:FindFirstChild("HumanoidRootPart");

        if not v167 then
            return;
        end;

        local Misc = script:FindFirstChild("Misc");
        local VFX = script:FindFirstChild("VFX");
        local v168 = v167 and (v167:GetFullName() or "nil") or "nil";
        local v169 = Misc and (Misc:GetFullName() or "nil") or "nil";
        local v170;

        if Misc then
            v170 = Misc:FindFirstChild("BackgroundUI") ~= nil;
        else
            v170 = Misc;
        end;

        vegLog("runCutscene", "root", v168, "misc", v169, "hasBackgroundUI", tostring(v170), "vfxTemplate", VFX and (VFX:GetFullName() or "nil") or "nil");

        if not VFX then
            vegLog("abort", "missing VFX template");

            return;
        end;

        local Thrown = Workspace:WaitForChild("Thrown");
        local OriginalCutscene = script:FindFirstChild("OriginalCutscene");
        local v171;

        if OriginalCutscene then
            v171 = OriginalCutscene:FindFirstChild("Cam");
        else
            v171 = OriginalCutscene;
        end;

        if v171 then
            v171 = v171:FindFirstChild("Cam");
        end;

        startPreload(VFX, Misc, v171);
        local v172 = v171 and v171:GetPivot() or CFrame.new();
        local CFrame2 = v167.CFrame;

        local function findLiveCameraRig() -- Line: 1017
            -- upvalues: Char (ref)
            for _, child in ipairs(Char:GetChildren()) do
                if child:IsA("Model") and child:GetAttribute("CameraModel") then
                    return child;
                end;
            end;

            return nil;
        end;

        if u40 then
            local v173 = Misc["TSB stone kill emote MeshEmitter"];

            if v173:FindFirstChild("Fx") then
                v173.Fx.Archivable = false;
            end;

            local v174 = v173:Clone();
            game.Debris:AddItem(v174, 15);
            local DepthOfField = v174:FindFirstChild("DepthOfField");

            if DepthOfField then
                DepthOfField:Destroy();
            end;

            local v175 = MoonEmitter.new(v174);
            v175:Play();
            u41.player = v175;
        end;

        local v176;

        if u40 then
            v176 = findLiveCameraRig() or nil;
        else
            v176 = nil;
        end;

        local u177;

        if u40 then
            for _, v in ipairs(game:GetService("CollectionService"):GetTagged("StoneSkip")) do
                v.Archivable = false;
            end;

            local v178, v179;
            u177, v178, v179 = VFX:Clone();

            if u177 then
                if u177 then
                    pcall(function() -- Line: 269
                        -- upvalues: u177 (copy)
                        u177:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u177:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 269
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u41.objects, u177);

                if u36 and not v179 then
                    table.insert(u36, u177);
                end;

                if not v178 then
                    local u180 = nil;
                    u180 = task.delay(15, function() -- Line: 305
                        -- upvalues: stopControllers (ref), u177 (copy), u41 (ref), u180 (ref)
                        stopControllers();

                        if u177 then
                            pcall(function() -- Line: 308
                                -- upvalues: u177 (ref)
                                u177:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u41.tasks, u180);

                        if table_find_ret then
                            table.remove(u41.tasks, table_find_ret);
                        end;
                    end);
                    local v181 = u180;

                    if v181 then
                        table.insert(u41.tasks, v181);

                        if u36 then
                            table.insert(u36, v181);
                        end;
                    end;
                end;
            end;

            u177.Name = "StoneVFX";
            u177:PivotTo(CFrame2);
            trackParticleEffect(u177);

            for _, descendant in pairs(u177:GetDescendants()) do
                trackParticleEffect(descendant);
            end;

            u177.Parent = Thrown;
            trackGeneratedPartIcles();
        else
            u177 = nil;
        end;

        local v182 = setupColorSkill();
        local u183 = nil;
        local v184 = nil;

        if u40 and (Misc and (Misc:FindFirstChild("BackgroundUI") and LocalPlayer)) then
            local v185 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui");

            for _, child in ipairs(v185:GetChildren()) do
                if child:GetAttribute("StoneBackgroundUI") == true then
                    vegLog("background old clone removed", child and (child:GetFullName() or "nil") or "nil");
                    child:Destroy();
                end;
            end;

            u183 = Misc.BackgroundUI:Clone();
            u183:SetAttribute("StoneBackgroundUI", true);

            if u183 then
                if u183 then
                    pcall(function() -- Line: 269
                        -- upvalues: u183 (copy)
                        u183:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u183:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 269
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u41.objects, u183);

                if u36 then
                    table.insert(u36, u183);
                end;

                local u186 = nil;
                u186 = task.delay(15, function() -- Line: 305
                    -- upvalues: stopControllers (ref), u183 (copy), u41 (ref), u186 (ref)
                    stopControllers();

                    if u183 then
                        pcall(function() -- Line: 308
                            -- upvalues: u183 (ref)
                            u183:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u41.tasks, u186);

                    if table_find_ret then
                        table.remove(u41.tasks, table_find_ret);
                    end;
                end);
                local v187 = u186;

                if v187 then
                    table.insert(u41.tasks, v187);

                    if u36 then
                        table.insert(u36, v187);
                    end;
                end;
            end;

            u183.Parent = v185;
            v184 = u183:FindFirstChild("ImageLabel", true);
            local BackgroundUI = Misc.BackgroundUI;
            vegLog("background screenGui parented", "source", BackgroundUI and BackgroundUI:GetFullName() or "nil", "backgroundUI", u183 and (u183:GetFullName() or "nil") or "nil", "class", u183.ClassName, "children", #u183:GetChildren(), "backgroundImage", v184 and (v184:GetFullName() or "nil") or "nil", "displayOrder", u183.DisplayOrder, "enabled", (tostring(u183.Enabled)));

            if v184 then
                vegLog("background image props", "image", v184.Image, "imageTransparency", v184.ImageTransparency, "backgroundTransparency", v184.BackgroundTransparency, "visible", tostring(v184.Visible), "zindex", v184.ZIndex);
            end;
        else
            local v188 = tostring(u40);
            local v189 = Misc and (Misc:GetFullName() or "nil") or "nil";
            local v190;

            if Misc then
                v190 = Misc:FindFirstChild("BackgroundUI") ~= nil;
            else
                v190 = Misc;
            end;

            vegLog("background skipped", "isme", v188, "misc", v189, "hasBackgroundUI", tostring(v190), "player", (tostring(LocalPlayer)));
        end;

        if OriginalCutscene then
            OriginalCutscene = OriginalCutscene:FindFirstChild("Animations");
        end;

        local function getOrCreateAnimator(p191) -- Line: 1086
            local v192 = p191:FindFirstChildOfClass("Humanoid");

            if v192 then
                local v193 = v192:FindFirstChildOfClass("Animator");

                if not v193 then
                    v193 = Instance.new("Animator");
                    v193.Parent = v192;
                end;

                return v193;
            end;

            local v194 = p191:FindFirstChildOfClass("AnimationController");

            if not v194 then
                v194 = Instance.new("AnimationController");
                v194.Name = "AnimationController";
                v194.Parent = p191;
            end;

            local v195 = v194:FindFirstChildOfClass("Animator");

            if not v195 then
                v195 = Instance.new("Animator");
                v195.Parent = v194;
            end;

            return v195;
        end;

        local function playSynced(u196, p197, p198) -- Line: 1110
            -- upvalues: OriginalCutscene (copy), vegLog (ref), getOrCreateAnimator (copy), u49 (ref), u35 (ref), setModelVisible (ref), u42 (ref), RealAnim (ref), u41 (ref), u36 (ref)
            local u199 = OriginalCutscene and OriginalCutscene:FindFirstChild(p197);

            if not (u196 and (u199 and u199:IsA("Animation"))) then
                vegLog("playSynced skipped", p198, "model", u196 and u196:GetFullName() or "nil", "anim", u199 and u199:GetFullName() or "nil");

                return;
            end;

            local success, result = pcall(function() -- Line: 1116
                -- upvalues: getOrCreateAnimator (ref), u196 (copy), u199 (copy)
                return getOrCreateAnimator(u196):LoadAnimation(u199);
            end);

            if success and result then
                result.Looped = false;
                u49[p198] = result;
                result:Play(0);

                if p198 == "weapon" then
                    result:AdjustSpeed(0);
                end;

                if result.Length == 0 and u196 ~= u35 then
                    setModelVisible(u196, false);
                    local task_spawn_ret = task.spawn(function() -- Line: 1128
                        -- upvalues: u42 (ref), result (copy), RealAnim (ref), setModelVisible (ref), u196 (copy)
                        while u42.running and result.Length == 0 do
                            task.wait();
                        end;

                        if u42.running then
                            local TimePosition = RealAnim.TimePosition;
                            local math_max_ret = math.max(0, result.Length - 0.001);
                            result.TimePosition = math.clamp(TimePosition, 0, math_max_ret);
                            task.wait();
                            setModelVisible(u196, true);
                        end;
                    end);

                    if task_spawn_ret then
                        table.insert(u41.tasks, task_spawn_ret);

                        if u36 then
                            table.insert(u36, task_spawn_ret);
                        end;
                    end;
                end;
            else
                vegLog("playSynced load failed", p198, (tostring(result)));
            end;
        end;

        local v200;

        if Misc then
            v200 = Misc:FindFirstChild("Rock");
        end;

        if v200 and u40 then
            local u201, v202, v203 = v200:Clone();

            if u201 then
                if u201 then
                    pcall(function() -- Line: 269
                        -- upvalues: u201 (copy)
                        u201:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u201:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 269
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u41.objects, u201);

                if u36 and not v203 then
                    table.insert(u36, u201);
                end;

                if not v202 then
                    local u204 = nil;
                    u204 = task.delay(15, function() -- Line: 305
                        -- upvalues: stopControllers (ref), u201 (copy), u41 (ref), u204 (ref)
                        stopControllers();

                        if u201 then
                            pcall(function() -- Line: 308
                                -- upvalues: u201 (ref)
                                u201:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u41.tasks, u204);

                        if table_find_ret then
                            table.remove(u41.tasks, table_find_ret);
                        end;
                    end);
                    local v205 = u204;

                    if v205 then
                        table.insert(u41.tasks, v205);

                        if u36 then
                            table.insert(u36, v205);
                        end;
                    end;
                end;
            end;

            u201.Name = "StoneRock";
            u201:SetAttribute("CutsceneRuntime", true);
            u201:PivotTo(CFrame2);

            for _, descendant in ipairs(u201:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false;
                end;
            end;

            u201.Parent = Thrown;
            trackParticleEffect(u201);

            for _, descendant in pairs(u201:GetDescendants()) do
                trackParticleEffect(descendant);
            end;

            playSynced(u201, "Rock", "rock");
        end;

        if Misc then
            Misc = Misc:FindFirstChild("Weapon");
        end;

        if Misc and v167 then
            local u206, v207, v208 = Misc:Clone();

            if u206 then
                if u206 then
                    pcall(function() -- Line: 269
                        -- upvalues: u206 (copy)
                        u206:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u206:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 269
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u41.objects, u206);

                if u36 and not v208 then
                    table.insert(u36, u206);
                end;

                if not v207 then
                    local u209 = nil;
                    u209 = task.delay(15, function() -- Line: 305
                        -- upvalues: stopControllers (ref), u206 (copy), u41 (ref), u209 (ref)
                        stopControllers();

                        if u206 then
                            pcall(function() -- Line: 308
                                -- upvalues: u206 (ref)
                                u206:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u41.tasks, u209);

                        if table_find_ret then
                            table.remove(u41.tasks, table_find_ret);
                        end;
                    end);
                    local v210 = u209;

                    if v210 then
                        table.insert(u41.tasks, v210);

                        if u36 then
                            table.insert(u36, v210);
                        end;
                    end;
                end;
            end;

            u206.Name = "StoneWeapon";
            u206:SetAttribute("CutsceneRuntime", true);
            u206:PivotTo(CFrame2 * cframeFromComponents({ 0, -3, 0, -1, 0, -8.742277657347586e-8, 0, 1, 0, 8.742277657347586e-8, 0, -1 }));

            for _, descendant in ipairs(u206:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = false;
                    descendant.CanCollide = false;
                    descendant.Massless = true;

                    if not u40 then
                        descendant.CastShadow = false;
                    end;
                end;
            end;

            local RootPart = u206:FindFirstChild("RootPart");

            if RootPart and RootPart:IsA("BasePart") then
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Name = "CutsceneWeaponRoot";
                WeldConstraint.Part0 = RootPart;
                WeldConstraint.Part1 = v167;
                WeldConstraint.Enabled = true;
                WeldConstraint.Parent = RootPart;
            end;

            u206.Parent = Char;
            trackParticleEffect(u206);

            for _, descendant in pairs(u206:GetDescendants()) do
                trackParticleEffect(descendant);
            end;

            playSynced(u206, "Weapon", "weapon");
        end;

        if u35 and u35 ~= Char then
            playSynced(u35, "Victim", "victim");
        end;

        local u211 = {
            character = Char,
            victim = u35,
            Victim = u35,
            camera = CurrentCamera,
            lighting = Lighting,
            cameraRig = v176,
            camera_rig = v176,
            vfx = u177,
            backgroundUI = u183,
            background_ui = u183,
            backgroundImage = v184,
            background_image = v184,
            colorSkill = v182,
            ColorSkill = v182,
            cutscene_origin = CFrame2,
            authored_origin = v172,
            run_context = u42,
            cleanup_objects = u41.objects,
            cleanup_connections = u41.connections,
            cleanup_tasks = u41.tasks,
            cleanup_main = u36,
            isme = u40
        };
        local v212 = FrameEvents.property_keyframes or (FrameEvents.propertyKeyframes or {});
        local v213 = FrameEvents.frame_events or (FrameEvents.frameEvents or {});
        local v214 = 0;
        local v215 = 0;
        local v216 = 0;

        for _, v in ipairs(v212) do
            v214 = v214 + 1;
            local v217 = v.target or v.Target;
            local v218;

            if type(v217) == "table" then
                v218 = v217.root or (v217.Root or nil);
            else
                v218 = nil;
            end;

            local v219;

            if type(v217) == "table" then
                v219 = v217.path or (v217.Path or nil);
            else
                v219 = nil;
            end;

            if v218 == "backgroundUI" or (v218 == "background_ui" or (v218 == "backgroundImage" or (v218 == "background_image" or (v218 == "impactUI" or (v218 == "impact_ui" or (v218 == "impactImage" or v218 == "impact_image")))))) then
                v215 = v215 + 1;
            elseif v218 == "lighting" and (type(v219) == "table" and v219[1] == "ColorSkill") then
                v216 = v216 + 1;
            end;
        end;

        local v220 = 0;

        for _ in pairs(v213) do
            v220 = v220 + 1;
        end;

        local backgroundUI = u211.backgroundUI;
        local v221 = backgroundUI and backgroundUI:GetFullName() or "nil";
        local backgroundImage = u211.backgroundImage;
        vegLog("objects ready", "backgroundUI", v221, "backgroundImage", backgroundImage and backgroundImage:GetFullName() or "nil", "colorSkill", v182 and v182:GetFullName() or "nil", "propertyTracks", v214, "backgroundTracks", v215, "colorSkillTracks", v216, "frameEvents", v220);

        if v215 == 0 then
            vegLog("warning", "FrameEvents has no background UI/image property tracks");
        end;

        u46 = true;
        local v223 = u40 and not u211.camera_rig and task.spawn(function() -- Line: 1249
            -- upvalues: u42 (ref), findLiveCameraRig (copy), u211 (copy)
            for i = 1, 20 do
                if not u42.running then
                    return;
                end;

                task.wait(0.1);
                local v222 = findLiveCameraRig();

                if v222 then
                    u211.camera_rig = v222;
                    u211.cameraRig = v222;

                    return;
                end;

                local _ = i;
            end;
        end);

        if v223 then
            table.insert(u41.tasks, v223);

            if u36 then
                table.insert(u36, v223);
            end;
        end;

        u41.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 1265
            -- upvalues: u45 (ref), u44 (ref), RealAnim (ref), Bind (ref), u3 (ref), Char (ref), Clean (ref), u43 (ref), u165 (ref), FrameEvents (ref), u40 (ref), updatePropertyKeyframes (ref), u211 (copy), executeFrameEvents (ref), u49 (ref)
            if u45 then
                return;
            end;

            if not (not u44 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent) then
                if u44 then
                    return;
                end;

                u44 = true;

                if u3[Char] == Clean then
                    u3[Char] = nil;
                end;

                if u43 then
                    u43:Disconnect();
                    u43 = nil;
                end;

                if u165 then
                    u165();
                end;

                return;
            end;

            local v224 = RealAnim.TimePosition * 60;
            local v225 = FrameEvents.length_frames or FrameEvents.lengthFrames;

            if typeof(v225) == "number" then
                v224 = math.min(v224, v225);
            end;

            if u40 then
                updatePropertyKeyframes(u211, v224);
                executeFrameEvents(v224, u211);
            end;

            local TimePosition = RealAnim.TimePosition;

            for i, v in pairs(u49) do
                if v.Length > 0 and i ~= "weapon" then
                    local math_max_ret = math.max(0, v.Length - 0.001);
                    local math_clamp_ret = math.clamp(TimePosition, 0, math_max_ret);

                    if math.abs(v.TimePosition - math_clamp_ret) > 0.03333333333333333 then
                        pcall(function() -- Line: 1288
                            -- upvalues: v (copy), math_clamp_ret (copy)
                            v.TimePosition = math_clamp_ret;
                        end);
                    end;
                end;
            end;
        end);
    end;

    u41.connections.weaponStep = RunService.PreAnimation:Connect(function(p226) -- Line: 1297
        -- upvalues: u49 (copy), u45 (ref), RealAnim (copy), u2 (ref)
        local weapon = u49.weapon;

        if u45 or (not weapon or weapon.Length <= 0) then
            return;
        end;

        local math_floor_ret = math.floor((RealAnim.TimePosition + p226 * RealAnim.Speed) * 60 + 0.5);
        local v227 = math.floor(weapon.Length * 60) - 1;
        local math_clamp_ret = math.clamp(math_floor_ret, 0, v227);

        while u2[math_clamp_ret] do
            math_clamp_ret = math_clamp_ret - 1;
        end;

        weapon.TimePosition = math_clamp_ret / 60;
    end);
    u41.connections.playerRemoving = Players.PlayerRemoving:Connect(function(p228) -- Line: 1310
        -- upvalues: LocalPlayer (copy), u44 (ref), u3 (ref), Char (copy), Clean (copy), u43 (ref), u165 (ref)
        if p228 == LocalPlayer then
            if u44 then
                return;
            end;

            u44 = true;

            if u3[Char] == Clean then
                u3[Char] = nil;
            end;

            if u43 then
                u43:Disconnect();
                u43 = nil;
            end;

            if u165 then
                u165();
            end;
        end;
    end);
    local success, result = pcall(runCutscene);

    if not success then
        warn("Stone cutscene error:", result);

        if not u44 then
            u44 = true;

            if u3[Char] == Clean then
                u3[Char] = nil;
            end;

            if u43 then
                u43:Disconnect();
                u43 = nil;
            end;

            if u165 then
                u165();
            end;
        end;
    end;
end;

return v1;