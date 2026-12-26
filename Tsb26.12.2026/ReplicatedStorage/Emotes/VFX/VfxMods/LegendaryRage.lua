-- ModuleScript: LegendaryRage
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LegendaryRage

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local HttpService = game:GetService("HttpService");
local Debris = game:GetService("Debris");
local u1 = {};
local u2 = script.Parent.Parent:WaitForChild("RealAssets"):WaitForChild("Legendary Rage");
local Animations = u2:WaitForChild("Animations");
local u3 = u2:WaitForChild("Actor"):FindFirstChildWhichIsA("Model");
local Name = u3.Name;
local u4 = { "Attachment", "ParticleEmitter", "Beam", "Trail", "RayValue", "Highlight", "Light" };
local u5 = {
    Ambient = true,
    OutdoorAmbient = true,
    ColorShift_Top = true,
    ColorShift_Bottom = true,
    EnvironmentDiffuseScale = true,
    EnvironmentSpecularScale = true,
    ExposureCompensation = true,
    FogColor = true,
    FogEnd = true,
    FogStart = true,
    GeographicLatitude = true,
    GlobalShadows = true,
    ShadowSoftness = true
};
local u6 = {
    ClockTime = true,
    Brightness = true
};
local u7 = {
    Sky = true,
    Atmosphere = true,
    SunRaysEffect = true
};
local u8 = {
    ColorCorrectionEffect = {
        Brightness = 0,
        Contrast = 0,
        Saturation = 0,
        TintColor = Color3.new(1, 1, 1)
    },
    BloomEffect = {
        Intensity = 0
    },
    BlurEffect = {
        Size = 0
    }
};
local u9 = {
    Rings = true,
    Debris = true,
    Lines = true
};
local u10 = {
    EZ = true
};
local u11 = nil;
local u12 = 0;
local u13 = false;
local u14 = false;
local u15 = 0;
local u16 = 0;

local function set(p17, p18, p19) -- Line: 42
    p17[p18] = p19;
end;

local function parseEase(p20) -- Line: 46
    if p20 == nil then
        return nil;
    end;

    if p20 == "C" then
        return "C";
    end;

    local string_match_ret, u21 = string.match(p20, "^(%w+),(%w+)$");
    local success, result = pcall(function() -- Line: 50
        -- upvalues: string_match_ret (copy), u21 (copy)
        return {
            style = Enum.EasingStyle[string_match_ret],
            direction = Enum.EasingDirection[u21]
        };
    end);

    if success then
        return result;
    end;

    return nil;
end;

local function lerpValue(p22, p23, p24, p25) -- Line: 56
    if p22 == "number" then
        return p23 + (p24 - p23) * p25;
    end;

    if p22 == "CFrame" or (p22 == "Vector3" or p22 == "Color3") then
        return p23:Lerp(p24, p25);
    end;

    if p25 >= 1 then
        return p24;
    end;

    return p23;
end;

local function sample(p26, p27) -- Line: 65
    -- upvalues: TweenService (copy), lerpValue (copy)
    local frames = p26.frames;
    local v28 = #frames;

    if v28 == 0 then
        return nil;
    end;

    if p27 <= frames[1] then
        return p26.values[1];
    end;

    if frames[v28] <= p27 then
        return p26.values[v28];
    end;

    local cursor = p26.cursor;

    if p27 < frames[cursor] then
        cursor = 1;
    end;

    while frames[cursor + 1] <= p27 do
        cursor = cursor + 1;
    end;

    p26.cursor = cursor;
    local v29 = p26.eases[cursor];

    if v29 == "C" then
        return p26.values[cursor];
    end;

    local v30 = (p27 - frames[cursor]) / (frames[cursor + 1] - frames[cursor]);

    if v29 then
        v30 = TweenService:GetValue(v30, v29.style, v29.direction);
    end;

    return lerpValue(p26.kind, p26.values[cursor], p26.values[cursor + 1], v30);
end;

local function copyTrack(p31, p32) -- Line: 82
    local v33 = {
        cursor = 1,
        frames = p31.frames,
        values = p31.values,
        eases = p31.eases,
        kind = p31.kind
    };

    if p32 then
        v33.values = {};

        for i, v in ipairs(p31.values) do
            v33.values[i] = p32(v);
        end;
    end;

    return v33;
end;

local function load() -- Line: 91
    -- upvalues: u11 (ref)
    if u11 then
        return u11;
    end;

    local script_Tracks = require(script.Tracks);
    local v34 = {};

    for _, v in ipairs(script_Tracks.tracks) do
        local v35 = {
            cursor = 1,
            frames = {},
            values = {},
            eases = {},
            kind = v.kind
        };
        local v36 = v;

        for i, v2 in ipairs(v.keys) do
            v35.frames[i] = v2[1];
            v35.values[i] = v2[2];
            local eases = v35.eases;
            local v37 = v2[3];
            local v38;

            if v37 == nil then
                v38 = nil;
            elseif v37 == "C" then
                v38 = "C";
            else
                local string_match_ret, u39 = string.match(v37, "^(%w+),(%w+)$");
                local v40;
                v40, v38 = pcall(function() -- Line: 50
                    -- upvalues: string_match_ret (copy), u39 (copy)
                    return {
                        style = Enum.EasingStyle[string_match_ret],
                        direction = Enum.EasingDirection[u39]
                    };
                end);

                if not v40 then
                    v38 = nil;
                end;
            end;

            eases[i] = v38;
        end;

        table.insert(v34, {
            root = v36.root,
            path = v36.path,
            property = v36.property,
            track = v35
        });
    end;

    u11 = {
        fps = script_Tracks.fps,
        length = script_Tracks.length,
        tracks = v34,
        markers = require(script.Markers),
        extras = require(script.ForgeExtras),
        icles = require(script.Part_Icles)
    };
    u11.icles.SkipServicePreload = true;

    return u11;
end;

local function findPath(p41, p42, p43) -- Line: 116
    for i = p43 or 1, #p42 do
        if not p41 then
            return nil;
        end;

        p41 = p41:FindFirstChild(p42[i]);
        local _ = i;
    end;

    return p41;
end;

local function motorsByPart1(p44) -- Line: 125
    local v45 = {};

    for _, descendant in ipairs(p44:GetDescendants()) do
        if descendant:IsA("Motor6D") and (descendant.Part0 and descendant.Part1) then
            v45[descendant.Part1] = descendant;
        end;
    end;

    return v45;
end;

local function worldCFrame(p46, p47) -- Line: 135
    -- upvalues: worldCFrame (copy)
    local v48 = p47[p46];

    if v48 and v48.Part0 then
        return worldCFrame(v48.Part0, p47) * v48.C0 * v48.Transform * v48.C1:Inverse();
    end;

    return p46.CFrame;
end;

local function flatten(p49) -- Line: 141
    local Vector3_new_ret = Vector3.new(p49.LookVector.X, 0, p49.LookVector.Z);

    return CFrame.lookAt(p49.Position, p49.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit);
end;

local function getAnimator(p50) -- Line: 147
    local v51 = p50:FindFirstChildOfClass("Humanoid") or p50:FindFirstChildOfClass("AnimationController");

    if not v51 then
        v51 = Instance.new("AnimationController");
        v51.Parent = p50;
    end;

    local v52 = v51:FindFirstChildOfClass("Animator");

    if not v52 then
        v52 = Instance.new("Animator");
        v52.Parent = v51;
    end;

    return v52;
end;

local function syncTrack(p53, p54, p55) -- Line: 161
    local Length = p53.Length;

    if Length <= 0 then
        return;
    end;

    local v56 = Length - 2 / p55 <= p54;

    if v56 then
        p54 = Length - 0.001;
    end;

    if not p53.IsPlaying then
        p53:Play(0, 1, 0);
    end;

    if v56 then
        if p53.Speed ~= 0 then
            p53:AdjustSpeed(0);
        end;

        if math.abs(p53.TimePosition - p54) > 0.0005 then
            p53.TimePosition = p54;
        end;
    else
        if p53.Speed ~= 1 then
            p53:AdjustSpeed(1);
        end;

        if math.abs(p53.TimePosition - p54) > 2 / p55 then
            p53.TimePosition = p54;
        end;
    end;
end;

local function freezeParts(p57) -- Line: 176
    local u58 = {};

    local function findGroup(p59) -- Line: 178
        -- upvalues: u58 (copy)
        while u58[p59] ~= p59 do
            u58[p59] = u58[u58[p59]];
            p59 = u58[p59];
        end;

        return p59;
    end;

    local Descendants = p57:GetDescendants();
    table.insert(Descendants, p57);
    local v60 = {};
    local v61 = {};

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            table.insert(v60, v);
            u58[v] = v;
        elseif v:IsA("JointInstance") or v:IsA("WeldConstraint") then
            table.insert(v61, v);
        end;
    end;

    local v62 = {};

    for _, v in ipairs(v61) do
        local Part0 = v.Part0;
        local Part1 = v.Part1;

        if Part0 and (Part1 and (u58[Part0] and u58[Part1])) then
            local v63 = Part0;

            while u58[Part0] ~= Part0 do
                u58[Part0] = u58[u58[Part0]];
                Part0 = u58[Part0];
            end;

            local v64 = Part1;

            while u58[Part1] ~= Part1 do
                u58[Part1] = u58[u58[Part1]];
                Part1 = u58[Part1];
            end;

            u58[Part0] = Part1;
            v62[v63] = true;
            v62[v64] = true;
        end;
    end;

    local v65 = {};

    for _, v in ipairs(Descendants) do
        local v66 = v:IsA("Model") and v.PrimaryPart;

        if v66 and v62[v66] then
            local v67 = v66;

            while u58[v66] ~= v66 do
                u58[v66] = u58[u58[v66]];
                v66 = u58[v66];
            end;

            v65[v66] = v65[v66] or v67;
        end;
    end;

    for _, v in ipairs(v60) do
        if v62[v] then
            local v68 = v;
            local v69 = v68;
            local v70 = v68;
            v68 = v69;
            v70 = v69;

            while u58[v69] ~= v69 do
                u58[v69] = u58[u58[v69]];
                v69 = u58[v69];
            end;

            if not v65[v69] and v68.Anchored then
                v65[v69] = v68;
            end;
        end;
    end;

    for _, v in ipairs(v60) do
        v.CanCollide = false;
        v.CanTouch = false;
        v.CanQuery = false;

        if v62[v] then
            local v71 = v;
            local v72 = v71;
            local v73 = v71;
            v71 = v72;
            v73 = v72;

            while u58[v72] ~= v72 do
                u58[v72] = u58[u58[v72]];
                v72 = u58[v72];
            end;

            v65[v72] = v65[v72] or v71;
            v71.Anchored = v65[v72] == v71;
        else
            v.Anchored = true;
        end;
    end;
end;

local function moveTree(p74, p75) -- Line: 232
    for _, descendant in ipairs(p74:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CFrame = p75 * descendant.CFrame;
        elseif descendant:IsA("Model") and not descendant.PrimaryPart then
            descendant.WorldPivot = p75 * descendant.WorldPivot;
        end;
    end;
end;

local function isPartIcle(p76) -- Line: 242
    local PartIcleProperties = p76:FindFirstChild("PartIcleProperties");
    local v77;

    if PartIcleProperties == nil then
        v77 = false;
    else
        v77 = PartIcleProperties:IsA("Configuration");
    end;

    return v77;
end;

local function coversArea(p78) -- Line: 247
    if (tonumber(p78:GetAttribute("EmitDuration")) or 0) < 1 then
        return false;
    end;

    local v79 = 0;

    for _, v in ipairs(p78.Size.Keypoints) do
        v79 = math.max(v79, v.Value + v.Envelope);
    end;

    return p78.Speed.Max * p78.Lifetime.Max >= 300 and true or v79 >= 300;
end;

local function claim(p80, u81) -- Line: 255
    -- upvalues: u9 (copy)
    local stepName = u81.stepName;

    local function mark(p82) -- Line: 257
        -- upvalues: stepName (copy), u9 (ref), u81 (copy)
        if p82:IsA("Beam") then
            p82:SetAttribute("LegendaryRageOwner", stepName);

            return;
        end;

        if p82.Name ~= "Start" or not p82:IsA("BasePart") then
            if p82:IsA("BasePart") and (p82.Parent and u9[p82.Parent.Name]) then
                p82.Reflectance = u81.marker;
            end;

            return;
        end;

        p82:SetAttribute("LegendaryRageOwner", stepName);

        for _, child in ipairs(p82:GetChildren()) do
            child:SetAttribute("LegendaryRageOwner", stepName);
        end;
    end;

    mark(p80);

    for _, descendant in ipairs(p80:GetDescendants()) do
        mark(descendant);
    end;
end;

local function claimed(p83, p84) -- Line: 271
    if p83:GetAttribute("LegendaryRageOwner") == p84.stepName then
        return true;
    end;

    if p83:IsA("BasePart") and math.abs(p83.Reflectance - p84.marker) < 1e-6 then
        return true;
    end;

    for _, child in ipairs(p83:GetChildren()) do
        if child:GetAttribute("LegendaryRageOwner") == p84.stepName then
            return true;
        end;
    end;

    return false;
end;

local function keepsLighting(p85, p86) -- Line: 280
    -- upvalues: u5 (copy), u6 (copy)
    return u5[p86] or p85.keepClock and u6[p86] or false;
end;

local function isTransplant(p87) -- Line: 284
    -- upvalues: u4 (copy)
    for _, v in ipairs(u4) do
        if p87:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function transplant(u88, p89) -- Line: 291
    -- upvalues: u3 (copy), u4 (copy)
    local u90 = {
        [u3] = p89
    };

    local function mapClone(p91, p92) -- Line: 293
        -- upvalues: u90 (copy), mapClone (copy)
        u90[p91] = p92;
        local Children = p92:GetChildren();

        for i, child in ipairs(p91:GetChildren()) do
            if Children[i] then
                mapClone(child, Children[i]);
            end;
        end;
    end;

    local function walk(p93, p94) -- Line: 300
        -- upvalues: u90 (copy), walk (copy), u4 (ref), u88 (copy), mapClone (copy)
        for _, child in ipairs(p93:GetChildren()) do
            local v95 = p94:FindFirstChild(child.Name);

            if v95 and v95.ClassName == child.ClassName then
                u90[child] = v95;
                walk(child, v95);
            else
                local v96 = child;
                local v97 = false;

                for _, v in ipairs(u4) do
                    if v96:IsA(v) then
                        v97 = true;
                        break;
                    end;
                end;

                if v97 then
                    local v98 = v96:Clone();
                    v98.Parent = p94;
                    table.insert(u88.transplanted, v98);
                    mapClone(v96, v98);
                end;
            end;
        end;
    end;

    walk(u3, p89);

    return u90;
end;

local function resolveScene(p99, p100) -- Line: 318
    -- upvalues: Name (copy), u3 (copy)
    if p100[1] ~= Name then
        if not p99.folder then
            return nil;
        end;

        local folder = p99.folder;

        for i = 1, #p100 do
            if not folder then
                return nil;
            end;

            folder = folder:FindFirstChild(p100[i]);
            local _ = i;
        end;

        return folder;
    end;

    local v101 = u3;

    for i = 2, #p100 do
        if not v101 then
            v101 = nil;
            break;
        end;

        v101 = v101:FindFirstChild(p100[i]);
        local _ = i;
    end;

    if v101 then
        return p99.actorMap[v101];
    end;

    return nil;
end;

local function iclesHold(p102, p103) -- Line: 326
    -- upvalues: u12 (ref)
    if p102.iclesHeld then
        return;
    end;

    p102.iclesHeld = true;
    u12 = u12 + 1;

    if u12 == 1 then
        pcall(p103.icles.Activate, p103.icles);
    end;
end;

local function iclesRelease(p104, p105) -- Line: 333
    -- upvalues: u12 (ref)
    if not p104.iclesHeld then
        return;
    end;

    p104.iclesHeld = false;
    u12 = math.max(0, u12 - 1);

    if u12 == 0 then
        pcall(p105.icles.Deactivate, p105.icles);
    end;
end;

local function swapLighting(p106, p107) -- Line: 340
    -- upvalues: u5 (copy), u6 (copy), Lighting (copy), u2 (copy), u7 (copy)
    for _, v in ipairs(p107.tracks) do
        if v.root == "lighting" then
            local property = v.property;

            if not (u5[property] or p106.keepClock and u6[property]) and p106.lightingProperties[v.property] == nil then
                p106.lightingProperties[v.property] = Lighting[v.property];
            end;
        end;
    end;

    for _, child in ipairs(u2.Lighting:GetChildren()) do
        if not u7[child.ClassName] then
            local v108 = child:Clone();
            v108.Name = "LegendaryRage" .. child.Name;
            v108.Parent = Lighting;
            p106.lightingClones[child.Name] = v108;
        end;
    end;
end;

local function bindTracks(u109, p110) -- Line: 356
    -- upvalues: Name (copy), u3 (copy), copyTrack (copy), u5 (copy), u6 (copy), Lighting (copy)
    for _, v in ipairs(p110.tracks) do
        local v111 = nil;
        local v112 = nil;
        local v113;

        if v.root == "scene" then
            local path = v.path;

            if path[1] == Name then
                local v114 = u3;
                v113 = v;

                for i = 2, #path do
                    if not v114 then
                        v114 = nil;
                        break;
                    end;

                    v114 = v114:FindFirstChild(path[i]);
                    local _ = i;
                end;

                if v114 then
                    v112 = u109.actorMap[v114];
                else
                    v112 = nil;
                end;
            elseif u109.folder then
                v112 = u109.folder;
                v113 = v;

                for i = 1, #path do
                    if not v112 then
                        v112 = nil;
                        break;
                    end;

                    v112 = v112:FindFirstChild(path[i]);
                    local _ = i;
                end;
            else
                v113 = v;
                v112 = nil;
            end;

            if v113.track.kind == "CFrame" then
                v111 = copyTrack(v113.track, function(p115) -- Line: 362
                    -- upvalues: u109 (copy)
                    return u109.offset * p115;
                end);
            end;
        elseif u109.participant then
            if v.root == "lighting" then
                local property = v.property;

                if u5[property] or (u109.keepClock and u6[property] or false) then
                    v113 = v;
                    v112 = nil;
                else
                    v112 = Lighting;
                    v113 = v;
                end;
            elseif v.root == "lighting_fx" then
                v112 = u109.lightingClones[v.path[1]];
                local path = v.path;
                v113 = v;

                for i = 2, #path do
                    if not v112 then
                        v112 = nil;
                        break;
                    end;

                    v112 = v112:FindFirstChild(path[i]);
                    local _ = i;
                end;
            elseif v.root == "gui" then
                v112 = u109.gui;
                local path = v.path;
                v113 = v;

                for i = 1, #path do
                    if not v112 then
                        v112 = nil;
                        break;
                    end;

                    v112 = v112:FindFirstChild(path[i]);
                    local _ = i;
                end;
            elseif v.root == "camera" then
                v112 = workspace.CurrentCamera;
                v113 = v;
            else
                v113 = v;
            end;
        else
            v113 = v;
        end;

        if not v111 then
            local track = v113.track;
            v111 = {
                cursor = 1,
                frames = track.frames,
                values = track.values,
                eases = track.eases,
                kind = track.kind
            };
        end;

        if v112 then
            if v113.root == "camera" and v113.property == "AttachToPart" then
                u109.cameraAttach = v111;
            else
                local v116 = {};

                if v113.root == "gui" and v112:IsA("ImageLabel") then
                    for _, descendant in ipairs(v112:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            table.insert(v116, descendant);
                        end;
                    end;
                end;

                table.insert(u109.bindings, {
                    target = v112,
                    property = v113.property,
                    track = v111,
                    mirrors = v116
                });
            end;
        end;
    end;
end;

local function makeContext(u117, u118) -- Line: 392
    -- upvalues: Name (copy), u3 (copy), u2 (copy), claim (copy), freezeParts (copy), Debris (copy)
    local u128 = {
        scene = function(...) -- Line: 394, Name: scene
            -- upvalues: u117 (copy), Name (ref), u3 (ref)
            local v119 = u117;
            local v120 = { ... };

            if v120[1] ~= Name then
                if not v119.folder then
                    return nil;
                end;

                local folder = v119.folder;

                for i = 1, #v120 do
                    if not folder then
                        return nil;
                    end;

                    folder = folder:FindFirstChild(v120[i]);
                    local _ = i;
                end;

                return folder;
            end;

            local v121 = u3;

            for i = 2, #v120 do
                if not v121 then
                    v121 = nil;
                    break;
                end;

                v121 = v121:FindFirstChild(v120[i]);
                local _ = i;
            end;

            if v121 then
                return v119.actorMap[v121];
            end;

            return nil;
        end,

        emit = function(...) -- Line: 397, Name: emit
            -- upvalues: u117 (copy), u118 (copy)
            local v122 = {};

            for i = 1, select("#", ...) do
                local v123 = select(i, ...);
                local v124;

                if v123 then
                    table.insert(v122, v123);
                    v124 = i;
                else
                    v124 = i;
                end;
            end;

            if #v122 == 0 or not u117.running then
                return;
            end;

            for _, v in ipairs(v122) do
                pcall(u118.extras.emit, u117.extras, v);
            end;

            local shared_vfx = shared.vfx;

            if shared_vfx and shared_vfx.emit then
                task.spawn(pcall, shared_vfx.emit, table.unpack(v122));
            end;

            for _, v in ipairs(v122) do
                local PartIcleProperties = v:FindFirstChild("PartIcleProperties");
                local v125;

                if PartIcleProperties == nil then
                    v125 = false;
                else
                    v125 = PartIcleProperties:IsA("Configuration");
                end;

                local v126 = v125 and { v } or {};

                for _, descendant in ipairs(v:GetDescendants()) do
                    local PartIcleProperties2 = descendant:FindFirstChild("PartIcleProperties");
                    local v127;

                    if PartIcleProperties2 == nil then
                        v127 = false;
                    else
                        v127 = PartIcleProperties2:IsA("Configuration");
                    end;

                    if v127 then
                        table.insert(v126, descendant);
                    end;
                end;

                for _, v2 in ipairs(v126) do
                    u117.icleItems[v2] = true;
                    task.spawn(pcall, u118.icles.EnableEmit, u118.icles, v2);
                end;
            end;
        end
    };

    function u128.scatter(u129) -- Line: 422
        -- upvalues: u117 (copy), u2 (ref), claim (ref), freezeParts (ref), u128 (copy), Debris (ref)
        if not u117.participant then
            return;
        end;

        local u130 = u2.Templates:FindFirstChild(u129.host);
        local u131 = u2.Templates:FindFirstChild(u129.template);

        if not (u130 and u131) then
            return;
        end;

        task.spawn(function() -- Line: 427
            -- upvalues: u117 (ref), u130 (copy), u129 (copy), u131 (copy), claim (ref), freezeParts (ref), u128 (ref), Debris (ref)
            local v132 = u117.offset * u130.CFrame;
            local Size = u130.Size;

            for i = 1, u129.count do
                task.wait(u129.interval);

                if not u117.running then
                    return;
                end;

                local v133 = v132 * CFrame.new(math.random() * Size.X - Size.X / 2, math.random() * Size.Y - Size.Y / 2, math.random() * Size.Z - Size.Z / 2);
                local v134 = u131:Clone();
                claim(v134, u117);
                v134.Parent = workspace.Thrown;

                if v134:IsA("Model") then
                    v134:PivotTo(v133);
                elseif v134:IsA("BasePart") then
                    v134.CFrame = v133;
                end;

                freezeParts(v134);
                table.insert(u117.spawned, v134);
                u128.emit(v134);
                Debris:AddItem(v134, 3);
                local _ = i;
            end;
        end);
    end;

    return u128;
end;

local function applyFrame(p135, p136, p137) -- Line: 456
    -- upvalues: syncTrack (copy), sample (copy), set (copy), Name (copy), u3 (copy), worldCFrame (copy), Lighting (copy)
    for _, v in ipairs(p135.rigTracks) do
        syncTrack(v, p137 / p136.fps, p136.fps);
    end;

    for _, v in ipairs(p135.bindings) do
        local v138 = sample(v.track, p137);

        if v138 ~= nil and v138 ~= v.last then
            v.last = v138;
            pcall(set, v.target, v.property, v138);
            local v139 = v;

            for _, v2 in ipairs(v.mirrors) do
                pcall(set, v2, v139.property, v138);
            end;
        end;
    end;

    if p135.cameraAttach then
        local v140 = sample(p135.cameraAttach, p137);
        local v141;

        if v140 then
            if v140[1] == Name then
                local v142 = u3;

                for i = 2, #v140 do
                    if not v142 then
                        v142 = nil;
                        break;
                    end;

                    v142 = v142:FindFirstChild(v140[i]);
                    local _ = i;
                end;

                if v142 then
                    v141 = p135.actorMap[v142];
                else
                    v141 = nil;
                end;
            elseif p135.folder then
                v141 = p135.folder;

                for i = 1, #v140 do
                    if not v141 then
                        v141 = nil;
                        break;
                    end;

                    v141 = v141:FindFirstChild(v140[i]);
                    local _ = i;
                end;
            else
                v141 = nil;
            end;
        else
            v141 = nil;
        end;

        if v141 and v141:IsA("BasePart") then
            local workspace_CurrentCamera = workspace.CurrentCamera;
            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            local motorByPart1 = p135.motorByPart1;
            local v143 = motorByPart1[v141];
            local v144;

            if v143 and v143.Part0 then
                v144 = worldCFrame(v143.Part0, motorByPart1) * v143.C0 * v143.Transform * v143.C1:Inverse();
            else
                v144 = v141.CFrame;
            end;

            workspace_CurrentCamera.CFrame = v144;
            local FieldOfView = workspace_CurrentCamera.FieldOfView;
            p135.lastPose = workspace_CurrentCamera.CFrame;
            p135.lastFov = FieldOfView;
        end;
    end;

    while p135.nextMarker <= #p136.markers and p136.markers[p135.nextMarker].frame <= p137 do
        local v145 = p136.markers[p135.nextMarker];
        p135.nextMarker = p135.nextMarker + 1;
        task.spawn(pcall, v145.run, p135.context);
    end;

    if p135.isCaster then
        for _, v in ipairs(p135.characterParts) do
            if v.Parent then
                v.LocalTransparencyModifier = 0;
            end;
        end;
    end;

    if p135.dayClock then
        local Value = p135.dayClock.Value;

        if Value ~= p135.lastClock then
            p135.lastClock = Value;
            Lighting.ClockTime = Value;
        end;
    end;
end;

local function returnCamera(u146, u147, u148, u149) -- Line: 497
    -- upvalues: Players (copy), u15 (ref), HttpService (copy), RunService (copy), TweenService (copy)
    local LocalPlayer = Players.LocalPlayer;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (u148 and (workspace_CurrentCamera and (LocalPlayer.Character == u146 and u147 == u15))) then
        return;
    end;

    local u150 = "LegendaryRageCameraReturn_" .. HttpService:GenerateGUID(false);
    local os_clock_ret = os.clock();
    local u151 = LocalPlayer:GetAttribute("S_FOV") or 70;
    RunService:BindToRenderStep(u150, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 502
        -- upvalues: u146 (copy), u147 (copy), u15 (ref), LocalPlayer (copy), workspace_CurrentCamera (copy), RunService (ref), u150 (copy), os_clock_ret (copy), u151 (copy), TweenService (ref), u148 (copy), u149 (copy)
        local v152 = u146:FindFirstChildOfClass("Humanoid");

        if u147 ~= u15 or (LocalPlayer.Character ~= u146 or not (v152 and (v152.Health > 0 and (workspace.CurrentCamera == workspace_CurrentCamera and workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable)))) then
            RunService:UnbindFromRenderStep(u150);

            return;
        end;

        local v153 = (os.clock() - os_clock_ret) / 0.6;
        local math_clamp_ret = math.clamp(v153, 0, 1);

        if math_clamp_ret >= 1 then
            workspace_CurrentCamera.FieldOfView = u151;
            RunService:UnbindFromRenderStep(u150);

            return;
        end;

        local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        workspace_CurrentCamera.CFrame = u148:Lerp(workspace_CurrentCamera.CFrame, Value);
        workspace_CurrentCamera.FieldOfView = u149 + (u151 - u149) * Value;
    end);
end;

local function restore(p154, p155, p156) -- Line: 521
    -- upvalues: RunService (copy), TweenService (copy), Debris (copy), u12 (ref), u8 (copy), set (copy), Lighting (copy), u15 (ref), Players (copy), returnCamera (copy)
    if not p154.running then
        return;
    end;

    p154.running = false;
    RunService:UnbindFromRenderStep(p154.stepName);

    for _, v in ipairs(p154.connections) do
        v:Disconnect();
    end;

    if p154.audio then
        if p156 then
            TweenService:Create(p154.audio, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                Volume = 0
            }):Play();
            Debris:AddItem(p154.audio, 2);
        else
            p154.audio:Destroy();
        end;
    end;

    for i in pairs(p154.icleItems) do
        pcall(p155.icles.Disable, p155.icles, i);
    end;

    if p154.iclesHeld then
        p154.iclesHeld = false;
        u12 = math.max(0, u12 - 1);

        if u12 == 0 then
            pcall(p155.icles.Deactivate, p155.icles);
        end;
    end;

    pcall(p155.extras.cleanup, p154.extras);

    for _, v in ipairs(p154.spawned) do
        if v.Parent then
            v:Destroy();
        end;
    end;

    for _, v in ipairs(p154.emitted) do
        if v.Parent then
            v:Destroy();
        end;
    end;

    for _, v in ipairs(p154.transplanted) do
        v:Destroy();
    end;

    for _, v in ipairs(p154.rigTracks) do
        v:Stop(0);
        v:Destroy();
    end;

    if p154.folder then
        p154.folder:Destroy();
    end;

    if p154.gui then
        p154.gui:Destroy();
    end;

    for _, v in pairs(p154.lightingClones) do
        local v157;

        if p156 then
            v157 = u8[v.ClassName];
        else
            v157 = p156;
        end;

        if v157 then
            TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v157):Play();
            Debris:AddItem(v, 0.6);
        else
            v:Destroy();
        end;
    end;

    for i, v in pairs(p154.lightingProperties) do
        pcall(set, Lighting, i, v);
    end;

    if not p154.participant or p154.generation ~= u15 then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local localCharacter = p154.localCharacter;
    local Character = LocalPlayer.Character;
    local v158;

    if shared.isconsole or shared.ismobile then
        v158 = Enum.CameraType.Track;
    else
        v158 = Enum.CameraType.Custom;
    end;

    workspace_CurrentCamera.CameraType = v158;
    local v159;

    if Character then
        v159 = Character:FindFirstChildOfClass("Humanoid");
    else
        v159 = Character;
    end;

    if v159 then
        workspace_CurrentCamera.CameraSubject = v159;
    end;

    if p156 and Character == localCharacter then
        returnCamera(localCharacter, p154.generation, p154.lastPose, p154.lastFov or workspace_CurrentCamera.FieldOfView);

        return;
    end;

    workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
end;

local function findTrack(p160, p161) -- Line: 575
    for _, v in ipairs(p160:GetPlayingAnimationTracks()) do
        if v.Animation and v.Animation.AnimationId == p161 then
            return v;
        end;
    end;
end;

function u1.Preload() -- Line: 581
    -- upvalues: u13 (ref), u14 (ref), ContentProvider (copy), u2 (copy), Animations (copy)
    if u13 or u14 then
        return;
    end;

    u13 = true;
    pcall(ContentProvider.PreloadAsync, ContentProvider, { u2, Animations });
    u13 = false;
    u14 = true;
end;

local function findAnimation(p162) -- Line: 588
    -- upvalues: Animations (copy)
    for _, child in ipairs(Animations:GetChildren()) do
        if child:IsA("Animation") and (child:GetAttribute("Rig") == p162 and child.AnimationId:match("%d")) then
            return child;
        end;
    end;
end;

function u1.Visuals(p163) -- Line: 596
    -- upvalues: RunService (copy), u1 (copy), load (copy), Animations (copy), findTrack (copy), Players (copy), HttpService (copy), u16 (ref), u15 (ref), u3 (copy), transplant (copy), u2 (copy), moveTree (copy), u10 (copy), coversArea (copy), claim (copy), claimed (copy), freezeParts (copy), motorsByPart1 (copy), findAnimation (copy), getAnimator (copy), swapLighting (copy), u12 (ref), bindTracks (copy), makeContext (copy), restore (copy), applyFrame (copy)
    if not RunService:IsClient() then
        return;
    end;

    task.spawn(u1.Preload);
    local Character = p163.Character;
    local RealBind = p163.RealBind;
    local v164;

    if Character then
        v164 = Character:FindFirstChild("HumanoidRootPart");
    else
        v164 = Character;
    end;

    local v165;

    if Character then
        v165 = Character:FindFirstChildOfClass("Humanoid");
    else
        v165 = Character;
    end;

    if not (v164 and (v165 and (RealBind and not RealBind:GetAttribute("LegendaryRageActive")))) then
        return;
    end;

    RealBind:SetAttribute("LegendaryRageActive", true);
    local u166 = load();
    local AnimationId = Animations.Broly.AnimationId;
    local v167 = os.clock() + 2;
    local u168;

    while true do
        u168 = findTrack(v165, AnimationId);

        if u168 or RealBind.Parent ~= Character then
            break;
        end;

        RunService.Heartbeat:Wait();

        if v167 <= os.clock() then
            break;
        end;
    end;

    if not (u168 and (u168.IsPlaying and RealBind.Parent == Character)) then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local Character2 = LocalPlayer.Character;
    local u169;

    if Character2 == nil then
        u169 = false;
    else
        u169 = Character2 == Character;
    end;

    local u170 = {
        running = true,
        nextMarker = 1,
        participant = u169,
        isCaster = u169,
        keepClock = LocalPlayer:GetAttribute("S_DayNight") == true,
        localCharacter = Character2,
        rigTracks = {},
        bindings = {},
        spawned = {},
        emitted = {},
        icleItems = {},
        transplanted = {},
        connections = {},
        lightingClones = {},
        lightingProperties = {},
        characterParts = {},
        actorMap = {},
        stepName = "LegendaryRage_" .. HttpService:GenerateGUID(false)
    };
    u16 = u16 + 1;
    u170.marker = u16 % 50 * 0.0001 + 0.0042;

    if u169 then
        u15 = u15 + 1;
        u170.generation = u15;
        local v171 = u170.keepClock and workspace.Terrain:FindFirstChild("Time");

        if v171 and v171:IsA("ValueBase") then
            u170.dayClock = v171;
        end;
    end;

    u170.extras = u166.extras.new_session(function() -- Line: 645
        -- upvalues: u170 (copy)
        return u170.running;
    end);
    local CFrame2 = v164.CFrame;
    local Vector3_new_ret = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z);
    local CFrame_lookAt_ret = CFrame.lookAt(CFrame2.Position, CFrame2.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit);
    local CFrame3 = u3.HumanoidRootPart.CFrame;
    local Vector3_new_ret2 = Vector3.new(CFrame3.LookVector.X, 0, CFrame3.LookVector.Z);
    u170.offset = CFrame_lookAt_ret * CFrame.lookAt(CFrame3.Position, CFrame3.Position + (Vector3_new_ret2.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret2).Unit):Inverse();
    local success, result = pcall(function() -- Line: 648
        -- upvalues: u170 (copy), transplant (ref), Character (copy), u2 (ref), u169 (copy), moveTree (ref), u10 (ref), coversArea (ref), claim (ref), claimed (ref), freezeParts (ref), motorsByPart1 (ref), findAnimation (ref), getAnimator (ref), swapLighting (ref), u166 (copy), LocalPlayer (copy), u12 (ref), bindTracks (ref), makeContext (ref)
        u170.actorMap = transplant(u170, Character);

        if u170.isCaster then
            for _, descendant in ipairs(Character:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(u170.characterParts, descendant);
                end;
            end;
        end;

        local v172 = u2.Scene:Clone();
        v172.Name = "LegendaryRageScene";
        local CamRigWithLetterBox = v172:FindFirstChild("CamRigWithLetterBox");

        if CamRigWithLetterBox and not u169 then
            CamRigWithLetterBox:Destroy();
        end;

        moveTree(v172, u170.offset);

        for _, descendant in ipairs(v172:GetDescendants()) do
            if descendant:IsA("ObjectValue") and descendant.Value then
                local v173 = u170.actorMap[descendant.Value];

                if v173 then
                    descendant.Value = v173;
                end;
            end;
        end;

        if not u169 then
            local meshanimate = v172:FindFirstChild("meshanimate");

            if meshanimate then
                for _, child in ipairs(meshanimate:GetChildren()) do
                    if u10[child.Name] or child:FindFirstChildOfClass("Highlight") then
                        child:Destroy();
                    end;
                end;
            end;

            for _, descendant in ipairs(v172:GetDescendants()) do
                if (descendant.Name == "rOCK" or descendant.Name == "Cloud1Fx") and descendant.Parent then
                    descendant:Destroy();
                end;
            end;

            for _, descendant in ipairs(v172:GetDescendants()) do
                if descendant.Parent and descendant:FindFirstChild("PartIcleProperties") then
                    descendant:Destroy();
                end;
            end;

            for _, descendant in ipairs(v172:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and coversArea(descendant) then
                    descendant:Destroy();
                end;
            end;

            local function occlude(p174) -- Line: 685
                if p174:IsA("Highlight") then
                    p174.DepthMode = Enum.HighlightDepthMode.Occluded;
                end;
            end;

            for _, descendant in ipairs(v172:GetDescendants()) do
                if descendant:IsA("Highlight") then
                    descendant.DepthMode = Enum.HighlightDepthMode.Occluded;
                end;
            end;

            for _, v in ipairs(u170.transplanted) do
                if v:IsA("Highlight") then
                    v.DepthMode = Enum.HighlightDepthMode.Occluded;
                end;

                for _, descendant in ipairs(v:GetDescendants()) do
                    if descendant:IsA("Highlight") then
                        descendant.DepthMode = Enum.HighlightDepthMode.Occluded;
                    end;
                end;
            end;

            table.insert(u170.connections, v172.DescendantAdded:Connect(occlude));
        end;

        claim(v172, u170);

        for _, v in ipairs(u170.transplanted) do
            claim(v, u170);
        end;

        local v175 = workspace:FindFirstChild("Thrown") or workspace;
        v172.Parent = v175;
        table.insert(u170.connections, v175.ChildAdded:Connect(function(u176) -- Line: 699
            -- upvalues: claimed (ref), u170 (ref)
            task.defer(function() -- Line: 700
                -- upvalues: u176 (copy), claimed (ref), u170 (ref)
                if not (u176.Parent and claimed(u176, u170)) then
                    return;
                end;

                if u170.running then
                    table.insert(u170.emitted, u176);

                    return;
                end;

                u176:Destroy();
            end);
        end));
        freezeParts(v172);
        u170.folder = v172;

        for _, descendant in ipairs(v172:GetDescendants()) do
            if descendant:IsA("Humanoid") then
                descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            end;
        end;

        u170.motorByPart1 = motorsByPart1(v172);

        for _, child in ipairs(v172:GetChildren()) do
            local v177 = child:IsA("Model") and findAnimation(child.Name);

            if v177 then
                local v178 = getAnimator(child):LoadAnimation(v177);
                v178.Looped = false;
                v178.Priority = Enum.AnimationPriority.Action4;
                table.insert(u170.rigTracks, v178);
            end;
        end;

        if u169 then
            swapLighting(u170, u166);
            u170.gui = u2.CutsceneEffects:Clone();
            u170.gui.Parent = LocalPlayer:WaitForChild("PlayerGui");
        end;

        if u169 then
            local v179 = u170;
            local v180 = u166;

            if not v179.iclesHeld then
                v179.iclesHeld = true;
                u12 = u12 + 1;

                if u12 == 1 then
                    pcall(v180.icles.Activate, v180.icles);
                end;
            end;
        end;

        bindTracks(u170, u166);
        u170.context = makeContext(u170, u166);
    end);

    if not success then
        warn("[Legendary Rage] " .. tostring(result));
        restore(u170, u166, false);

        return;
    end;

    if u169 then
        local Sound = Instance.new("Sound");
        Sound.Name = "LegendaryRageCutsceneAudio";
        Sound.SoundId = "rbxassetid://98573549588668";
        Sound.Volume = 2;
        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
        Sound.Parent = LocalPlayer:WaitForChild("PlayerGui");
        Sound.TimePosition = u168.TimePosition;
        Sound:Play();
        u170.audio = Sound;

        if not Sound.IsLoaded then
            table.insert(u170.connections, Sound.Loaded:Connect(function() -- Line: 746
                -- upvalues: u170 (copy), Sound (copy), u168 (ref)
                if u170.running then
                    Sound.TimePosition = u168.TimePosition;
                end;
            end));
        end;
    end;

    local TimePosition = u168.TimePosition;
    local u181 = false;

    local function finish() -- Line: 754
        -- upvalues: u170 (copy), TimePosition (ref), u168 (ref), u166 (copy), restore (ref), u181 (ref)
        if not u170.running then
            return;
        end;

        TimePosition = math.max(TimePosition, u168.TimePosition);
        local v182;

        if u168.Length > 0 then
            v182 = math.min(u168.Length, u166.length / u166.fps);
        else
            v182 = u166.length / u166.fps;
        end;

        restore(u170, u166, not u181 and TimePosition >= v182 - 0.15);
    end;

    local function connect(p183, p184) -- Line: 760
        -- upvalues: u170 (copy)
        table.insert(u170.connections, p183:Connect(p184));
    end;

    table.insert(u170.connections, RealBind.AncestryChanged:Connect(function() -- Line: 763
        -- upvalues: RealBind (copy), Character (copy), finish (copy)
        if RealBind.Parent ~= Character then
            finish();
        end;
    end));
    table.insert(u170.connections, u168.Stopped:Connect(finish));
    table.insert(u170.connections, v165.Died:Connect(function() -- Line: 765
        -- upvalues: u181 (ref), finish (copy)
        u181 = true;
        finish();
    end));
    table.insert(u170.connections, Character.Destroying:Connect(finish));

    if u169 then
        table.insert(u170.connections, LocalPlayer.CharacterAdded:Connect(finish));
    end;

    table.insert(u170.connections, Character.ChildAdded:Connect(function(p185) -- Line: 768
        -- upvalues: u181 (ref)
        local v186 = p185:GetAttribute("DontInterrupt") or p185:GetAttribute("DontInterupt");

        if p185.Name == "CancelEmote" or (p185.Name == "CancelEmote2" or p185.Name == "Ragdoll") or not (p185.Name ~= "Freeze" and (p185.Name ~= "Slowed" and p185.Name ~= "Stunned") or v186) then
            u181 = true;
        end;
    end));
    RunService:BindToRenderStep(u170.stepName, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 776
        -- upvalues: u170 (copy), u168 (ref), RealBind (copy), Character (copy), finish (copy), TimePosition (ref), u166 (copy), applyFrame (ref), u181 (ref)
        if not u170.running then
            return;
        end;

        if not (u168.IsPlaying and (RealBind.Parent == Character and Character:IsDescendantOf(workspace))) then
            finish();

            return;
        end;

        TimePosition = math.max(TimePosition, u168.TimePosition);
        local math_min_ret = math.min(TimePosition * u166.fps, u166.length);
        local success2, result2 = pcall(applyFrame, u170, u166, math_min_ret);

        if not success2 then
            warn("[Legendary Rage] " .. tostring(result2));
            u181 = true;
            finish();
        end;
    end);
end;

return u1;