-- ModuleScript: OverHeaven
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local HttpService = game:GetService("HttpService");
local u1 = {};
local u2 = script.Parent.Parent:WaitForChild("RealAssets"):WaitForChild("Over Heaven");
local Animations = u2:WaitForChild("Animations");
local u3 = u2:WaitForChild("Actor"):FindFirstChildWhichIsA("Model");
local Name = u3.Name;
local Vector2_new_ret = Vector2.new(0.5, 0.4777777777777778);
local u4 = { "Attachment", "ParticleEmitter", "Beam", "Trail", "RayValue", "Highlight", "Light", "BasePart", "Model", "Motor6D" };
local u5 = {
    RightHand = "Right Arm",
    LeftHand = "Left Arm"
};
local u6 = {
    Sky = true,
    Atmosphere = true,
    SunRaysEffect = true
};
local u7 = {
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
local u8 = { "Color", "Density", "Cover" };
local Color3_fromRGB_ret = Color3.fromRGB(255, 248, 233);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 254, 253);
local u9 = { "Width0_Start", "Width0_End", "Width1_Start", "Width1_End" };
local u10 = nil;
local u11 = 0;
local u12 = false;
local u13 = false;
local u14 = 0;
local u15 = 0;

local function set(p16, p17, p18) -- Line: 69
    p16[p17] = p18;
end;

local function parseEase(p19) -- Line: 73
    if p19 == nil then
        return nil;
    end;

    if p19 == "C" then
        return "C";
    end;

    local string_match_ret, u20 = string.match(p19, "^(%w+),(%w+)$");
    local success, result = pcall(function() -- Line: 77
        -- upvalues: string_match_ret (copy), u20 (copy)
        return {
            style = Enum.EasingStyle[string_match_ret],
            direction = Enum.EasingDirection[u20]
        };
    end);

    if success then
        return result;
    end;

    return nil;
end;

local function lerpValue(p21, p22, p23, p24) -- Line: 83
    if p21 == "number" then
        return p22 + (p23 - p22) * p24;
    end;

    if p21 == "CFrame" or (p21 == "Vector3" or p21 == "Color3") then
        return p22:Lerp(p23, p24);
    end;

    if p24 >= 1 then
        return p23;
    end;

    return p22;
end;

local function sample(p25, p26) -- Line: 92
    -- upvalues: TweenService (copy), lerpValue (copy)
    local frames = p25.frames;
    local v27 = #frames;

    if v27 == 0 then
        return nil;
    end;

    if p26 <= frames[1] then
        return p25.values[1];
    end;

    if frames[v27] <= p26 then
        return p25.values[v27];
    end;

    local cursor = p25.cursor;

    if p26 < frames[cursor] then
        cursor = 1;
    end;

    while frames[cursor + 1] <= p26 do
        cursor = cursor + 1;
    end;

    p25.cursor = cursor;
    local v28 = p25.eases[cursor];

    if v28 == "C" then
        return p25.values[cursor];
    end;

    local v29 = (p26 - frames[cursor]) / (frames[cursor + 1] - frames[cursor]);

    if v28 then
        v29 = TweenService:GetValue(v29, v28.style, v28.direction);
    end;

    return lerpValue(p25.kind, p25.values[cursor], p25.values[cursor + 1], v29);
end;

local function copyTrack(p30, p31) -- Line: 109
    local v32 = {
        cursor = 1,
        frames = p30.frames,
        values = p30.values,
        eases = p30.eases,
        kind = p30.kind
    };

    if p31 then
        v32.values = {};

        for i, v in ipairs(p30.values) do
            v32.values[i] = p31(v);
        end;
    end;

    return v32;
end;

local function load() -- Line: 118
    -- upvalues: u10 (ref)
    if u10 then
        return u10;
    end;

    local script_Tracks = require(script.Tracks);
    local v33 = {};

    for _, v in ipairs(script_Tracks.tracks) do
        local v34 = {
            cursor = 1,
            frames = {},
            values = {},
            eases = {},
            kind = v.kind
        };
        local v35 = v;

        for i, v2 in ipairs(v.keys) do
            v34.frames[i] = v2[1];
            v34.values[i] = v2[2];
            local eases = v34.eases;
            local v36 = v2[3];
            local v37;

            if v36 == nil then
                v37 = nil;
            elseif v36 == "C" then
                v37 = "C";
            else
                local string_match_ret, u38 = string.match(v36, "^(%w+),(%w+)$");
                local v39;
                v39, v37 = pcall(function() -- Line: 77
                    -- upvalues: string_match_ret (copy), u38 (copy)
                    return {
                        style = Enum.EasingStyle[string_match_ret],
                        direction = Enum.EasingDirection[u38]
                    };
                end);

                if not v39 then
                    v37 = nil;
                end;
            end;

            eases[i] = v37;
        end;

        table.insert(v33, {
            root = v35.root,
            path = v35.path,
            property = v35.property,
            track = v34
        });
    end;

    u10 = {
        fps = script_Tracks.fps,
        length = script_Tracks.length,
        tracks = v33,
        markers = require(script.Markers),
        frames = require(script.Frames),
        extras = require(script.Parent:WaitForChild("LegendaryRage"):WaitForChild("ForgeExtras")),
        icles = require(script.Part_Icles)
    };
    u10.icles.SkipServicePreload = true;

    return u10;
end;

local function findPath(p40, p41, p42) -- Line: 144
    for i = p42 or 1, #p41 do
        if not p40 then
            return nil;
        end;

        p40 = p40:FindFirstChild(p41[i]);
        local _ = i;
    end;

    return p40;
end;

local function motorsByPart1(p43) -- Line: 153
    local v44 = {};

    for _, descendant in ipairs(p43:GetDescendants()) do
        if descendant:IsA("Motor6D") and (descendant.Part0 and descendant.Part1) then
            v44[descendant.Part1] = descendant;
        end;
    end;

    return v44;
end;

local function worldCFrame(p45, p46) -- Line: 163
    -- upvalues: worldCFrame (copy)
    local v47 = p46[p45];

    if v47 and v47.Part0 then
        return worldCFrame(v47.Part0, p46) * v47.C0 * v47.Transform * v47.C1:Inverse();
    end;

    return p45.CFrame;
end;

local function flatten(p48) -- Line: 169
    local Vector3_new_ret = Vector3.new(p48.LookVector.X, 0, p48.LookVector.Z);

    return CFrame.lookAt(p48.Position, p48.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit);
end;

local function getAnimator(p49) -- Line: 175
    local v50 = p49:FindFirstChildOfClass("Humanoid") or p49:FindFirstChildOfClass("AnimationController");

    if not v50 then
        v50 = Instance.new("AnimationController");
        v50.Parent = p49;
    end;

    local v51 = v50:FindFirstChildOfClass("Animator");

    if not v51 then
        v51 = Instance.new("Animator");
        v51.Parent = v50;
    end;

    return v51;
end;

local function syncTrack(p52, p53) -- Line: 189
    local Length = p52.Length;

    if Length <= 0 then
        return;
    end;

    local math_min_ret = math.min(p53, Length - 0.001);

    if not p52.IsPlaying then
        p52:Play(0, 1, 0);
    end;

    if p52.Speed ~= 0 then
        p52:AdjustSpeed(0);
    end;

    if p52.TimePosition ~= math_min_ret then
        p52.TimePosition = math_min_ret;
    end;
end;

local function freezeParts(p54) -- Line: 198
    local u55 = {};

    local function findGroup(p56) -- Line: 200
        -- upvalues: u55 (copy)
        while u55[p56] ~= p56 do
            u55[p56] = u55[u55[p56]];
            p56 = u55[p56];
        end;

        return p56;
    end;

    local Descendants = p54:GetDescendants();
    table.insert(Descendants, p54);
    local v57 = {};
    local v58 = {};

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            table.insert(v57, v);
            u55[v] = v;
        elseif v:IsA("JointInstance") or v:IsA("WeldConstraint") then
            table.insert(v58, v);
        end;
    end;

    local v59 = {};

    for _, v in ipairs(v58) do
        local Part0 = v.Part0;
        local Part1 = v.Part1;

        if Part0 and (Part1 and (u55[Part0] and u55[Part1])) then
            local v60 = Part0;

            while u55[Part0] ~= Part0 do
                u55[Part0] = u55[u55[Part0]];
                Part0 = u55[Part0];
            end;

            local v61 = Part1;

            while u55[Part1] ~= Part1 do
                u55[Part1] = u55[u55[Part1]];
                Part1 = u55[Part1];
            end;

            u55[Part0] = Part1;
            v59[v60] = true;
            v59[v61] = true;
        end;
    end;

    local v62 = {};

    for _, v in ipairs(Descendants) do
        local v63 = v:IsA("Model") and v.PrimaryPart;

        if v63 and v59[v63] then
            local v64 = v63;

            while u55[v63] ~= v63 do
                u55[v63] = u55[u55[v63]];
                v63 = u55[v63];
            end;

            v62[v63] = v62[v63] or v64;
        end;
    end;

    for _, v in ipairs(v57) do
        if v59[v] then
            local v65 = v;
            local v66 = v65;
            local v67 = v65;
            v65 = v66;
            v67 = v66;

            while u55[v66] ~= v66 do
                u55[v66] = u55[u55[v66]];
                v66 = u55[v66];
            end;

            if not v62[v66] and v65.Anchored then
                v62[v66] = v65;
            end;
        end;
    end;

    for _, v in ipairs(v57) do
        v.CanCollide = false;
        v.CanTouch = false;
        v.CanQuery = false;
        v.CollisionGroup = "untouchable";

        if v59[v] then
            local v68 = v;
            local v69 = v68;
            local v70 = v68;
            v68 = v69;
            v70 = v69;

            while u55[v69] ~= v69 do
                u55[v69] = u55[u55[v69]];
                v69 = u55[v69];
            end;

            v62[v69] = v62[v69] or v68;
            v68.Anchored = v62[v69] == v68;
        else
            v.Anchored = true;
        end;
    end;
end;

local function moveTree(p71, p72) -- Line: 255
    for _, descendant in ipairs(p71:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CFrame = p72 * descendant.CFrame;
        elseif descendant:IsA("Model") and not descendant.PrimaryPart then
            descendant.WorldPivot = p72 * descendant.WorldPivot;
        end;
    end;
end;

local function markOutsider(p73) -- Line: 265
    for _, descendant in ipairs(p73:GetDescendants()) do
        if descendant:IsA("Beam") then
            local math_max_ret = math.max(descendant.Width0, descendant.Width1);
            local v74 = descendant;

            for i, v in pairs(descendant:GetAttributes()) do
                if typeof(v) == "number" and string.find(i, "Width", 1, true) then
                    math_max_ret = math.max(math_max_ret, v);
                end;
            end;

            if math_max_ret >= 15 then
                v74:SetAttribute("OHOutsiderHide", true);
            end;
        elseif descendant:IsA("BasePart") and descendant.Name == "Start" then
            local v75 = descendant.Material == Enum.Material.Glass;
            local v76 = descendant;

            for _, child in ipairs(descendant.Parent:GetChildren()) do
                if child:IsA("BasePart") and math.max(child.Size.X, child.Size.Y, child.Size.Z) >= 25 then
                    v75 = true;
                end;
            end;

            if v75 then
                v76:SetAttribute("OHOutsiderHide", true);

                for _, child in ipairs(v76:GetChildren()) do
                    child:SetAttribute("OHOutsiderHide", true);
                end;
            end;
        end;
    end;
end;

local function outsiderHidden(p77) -- Line: 286
    if p77:GetAttribute("OHOutsiderHide") then
        return true;
    end;

    for _, child in ipairs(p77:GetChildren()) do
        if child:GetAttribute("OHOutsiderHide") then
            return true;
        end;
    end;

    return false;
end;

local function isPartIcle(p78) -- Line: 294
    local PartIcleProperties = p78:FindFirstChild("PartIcleProperties");
    local v79;

    if PartIcleProperties == nil then
        v79 = false;
    else
        v79 = PartIcleProperties:IsA("Configuration");
    end;

    return v79;
end;

local function coversArea(p80) -- Line: 299
    if (tonumber(p80:GetAttribute("EmitDuration")) or 0) < 1 then
        return false;
    end;

    local v81 = 0;

    for _, v in ipairs(p80.Size.Keypoints) do
        v81 = math.max(v81, v.Value + v.Envelope);
    end;

    return p80.Speed.Max * p80.Lifetime.Max >= 300 and true or v81 >= 300;
end;

local function claim(p82, p83) -- Line: 307
    local stepName = p83.stepName;

    local function mark(p84) -- Line: 309
        -- upvalues: stepName (copy)
        if p84:IsA("Beam") then
            p84:SetAttribute("OverHeavenOwner", stepName);

            return;
        end;

        if p84.Name == "Start" and p84:IsA("BasePart") then
            p84:SetAttribute("OverHeavenOwner", stepName);

            for _, child in ipairs(p84:GetChildren()) do
                child:SetAttribute("OverHeavenOwner", stepName);
            end;
        end;
    end;

    mark(p82);

    for _, descendant in ipairs(p82:GetDescendants()) do
        mark(descendant);
    end;
end;

local function claimed(p85, p86) -- Line: 321
    if p85:GetAttribute("OverHeavenOwner") == p86.stepName then
        return true;
    end;

    for _, child in ipairs(p85:GetChildren()) do
        if child:GetAttribute("OverHeavenOwner") == p86.stepName then
            return true;
        end;
    end;

    return false;
end;

local function isTransplant(p87) -- Line: 329
    -- upvalues: u4 (copy)
    for _, v in ipairs(u4) do
        if p87:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function transplant(u88, p89) -- Line: 336
    -- upvalues: u3 (copy), u4 (copy), u5 (copy)
    local u90 = {
        [u3] = p89
    };
    local u91 = {};

    local function mapClone(p92, p93) -- Line: 339
        -- upvalues: u90 (copy), mapClone (copy)
        u90[p92] = p93;
        local Children = p93:GetChildren();

        for i, child in ipairs(p92:GetChildren()) do
            if Children[i] then
                mapClone(child, Children[i]);
            end;
        end;
    end;

    local function walk(p94, p95) -- Line: 346
        -- upvalues: u90 (copy), walk (copy), u4 (ref), u91 (copy), u88 (copy), mapClone (copy)
        for _, child in ipairs(p94:GetChildren()) do
            local v96 = p95:FindFirstChild(child.Name);

            if v96 and v96.ClassName == child.ClassName then
                u90[child] = v96;
                walk(child, v96);
            elseif child.Name ~= "OverHeavenAura" then
                local v97 = child;
                local v98 = false;

                for _, v in ipairs(u4) do
                    if v97:IsA(v) then
                        v98 = true;
                        break;
                    end;
                end;

                if v98 then
                    local v99 = v97:Clone();
                    table.insert(u91, {
                        template = v97,
                        clone = v99,
                        parent = p95
                    });
                    table.insert(u88.transplanted, v99);
                    mapClone(v97, v99);
                end;
            end;
        end;
    end;

    walk(u3, p89);

    for _, v in ipairs(u91) do
        local Descendants = v.clone:GetDescendants();
        table.insert(Descendants, v.clone);

        for _, v2 in ipairs(Descendants) do
            if v2:IsA("JointInstance") then
                if v2.Part0 and u90[v2.Part0] then
                    v2.Part0 = u90[v2.Part0];
                end;

                if v2.Part1 and u90[v2.Part1] then
                    v2.Part1 = u90[v2.Part1];
                end;
            elseif v2:IsA("BasePart") then
                v2.Anchored = false;
                v2.CanCollide = false;
                v2.CanQuery = false;
                v2.CanTouch = false;
                v2.Massless = true;
            end;
        end;
    end;

    for _, v in ipairs(u91) do
        local v100 = u5[v.template.Name];

        if v100 then
            v100 = p89:FindFirstChild(v100);
        end;

        local v101;

        if v100 and v100:IsA("BasePart") then
            v101 = v;

            for _, descendant in ipairs(v.clone:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm(descendant, v100);
                end;
            end;
        else
            v101 = v;
        end;

        v101.clone.Parent = v101.parent;
    end;

    return u90;
end;

local function resolveScene(p102, p103) -- Line: 390
    -- upvalues: Name (copy), u3 (copy)
    if p103[1] ~= Name then
        if not p102.folder then
            return nil;
        end;

        local folder = p102.folder;

        for i = 1, #p103 do
            if not folder then
                return nil;
            end;

            folder = folder:FindFirstChild(p103[i]);
            local _ = i;
        end;

        return folder;
    end;

    local v104 = u3;

    for i = 2, #p103 do
        if not v104 then
            v104 = nil;
            break;
        end;

        v104 = v104:FindFirstChild(p103[i]);
        local _ = i;
    end;

    if v104 then
        return p102.actorMap[v104];
    end;

    return nil;
end;

local function iclesHold(p105, p106) -- Line: 398
    -- upvalues: u11 (ref)
    if p105.iclesHeld then
        return;
    end;

    p105.iclesHeld = true;
    u11 = u11 + 1;

    if u11 == 1 then
        pcall(p106.icles.Activate, p106.icles);
    end;
end;

local function iclesRelease(p107, p108) -- Line: 405
    -- upvalues: u11 (ref)
    if not p107.iclesHeld then
        return;
    end;

    p107.iclesHeld = false;
    u11 = math.max(0, u11 - 1);

    if u11 == 0 then
        pcall(p108.icles.Deactivate, p108.icles);
    end;
end;

local function swapLighting(p109) -- Line: 412
    -- upvalues: u2 (copy), u6 (copy), Lighting (copy)
    for _, child in ipairs(u2.Lighting:GetChildren()) do
        if not u6[child.ClassName] then
            local v110 = child:Clone();
            v110.Name = "OverHeaven" .. child.Name;
            v110.Parent = Lighting;
            p109.lightingClones[child.Name] = v110;
        end;
    end;
end;

local function bindClouds(p111) -- Line: 423
    -- upvalues: u8 (copy)
    local v112 = workspace.Terrain:FindFirstChildOfClass("Clouds");

    if not v112 then
        local Clouds = Instance.new("Clouds");
        Clouds.Parent = workspace.Terrain;
        p111.cloudsCreated = Clouds;

        return Clouds;
    end;

    p111.cloudsSnapshot = {};

    for _, v in ipairs(u8) do
        p111.cloudsSnapshot[v] = v112[v];
    end;

    p111.cloudsSnapshot.Enabled = v112.Enabled;
    v112.Enabled = true;

    return v112;
end;

local function bindTracks(p113, p114) -- Line: 438
    -- upvalues: Name (copy), u3 (copy), bindClouds (copy)
    for _, v in ipairs(p114.tracks) do
        local v115 = nil;
        local v116 = nil;
        local v117 = false;
        local v118;

        if v.root == "scene" then
            local path = v.path;

            if path[1] == Name then
                local v119 = u3;
                v118 = v;

                for i = 2, #path do
                    if not v119 then
                        v119 = nil;
                        break;
                    end;

                    v119 = v119:FindFirstChild(path[i]);
                    local _ = i;
                end;

                if v119 then
                    v116 = p113.actorMap[v119];
                else
                    v116 = nil;
                end;
            elseif p113.folder then
                v116 = p113.folder;
                v118 = v;

                for i = 1, #path do
                    if not v116 then
                        v116 = nil;
                        break;
                    end;

                    v116 = v116:FindFirstChild(path[i]);
                    local _ = i;
                end;
            else
                v118 = v;
                v116 = nil;
            end;

            v117 = v118.track.kind == "CFrame";
        elseif p113.participant then
            if v.root == "lighting_fx" then
                v116 = p113.lightingClones[v.path[1]];
                local path = v.path;
                v118 = v;

                for i = 2, #path do
                    if not v116 then
                        v116 = nil;
                        break;
                    end;

                    v116 = v116:FindFirstChild(path[i]);
                    local _ = i;
                end;
            elseif v.root == "gui" then
                v116 = p113.gui;
                local path = v.path;
                v118 = v;

                for i = 1, #path do
                    if not v116 then
                        v116 = nil;
                        break;
                    end;

                    v116 = v116:FindFirstChild(path[i]);
                    local _ = i;
                end;
            elseif v.root == "camera" then
                v116 = workspace.CurrentCamera;
                v118 = v;
            elseif v.root == "clouds" then
                p113.clouds = p113.clouds or bindClouds(p113);
                v116 = p113.clouds;
                v118 = v;
            else
                v118 = v;
            end;
        else
            v118 = v;
        end;

        if not v115 then
            local track = v118.track;
            v115 = {
                cursor = 1,
                frames = track.frames,
                values = track.values,
                eases = track.eases,
                kind = track.kind
            };
        end;

        if v116 then
            if v118.root == "camera" and v118.property == "AttachToPart" then
                p113.cameraAttach = v115;
            else
                local v120 = {};

                if v118.root == "gui" and v116:IsA("ImageLabel") then
                    for _, descendant in ipairs(v116:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            table.insert(v120, descendant);
                        end;
                    end;
                end;

                table.insert(p113.bindings, {
                    target = v116,
                    property = v118.property,
                    track = v115,
                    mirrors = v120,
                    camera = v118.root == "camera",
                    relative = v117
                });
            end;
        end;
    end;
end;

local function bindFollowers(p121) -- Line: 473
    for _, descendant in ipairs(p121.folder:GetDescendants()) do
        if descendant:IsA("ObjectValue") and descendant.Name == "OHFollow" then
            local Parent = descendant.Parent;
            local Value = descendant.Value;

            if Parent and (Parent:IsA("BasePart") and (Value and Value:IsA("BasePart"))) then
                local Attribute = descendant:GetAttribute("Offset");
                local followers = p121.followers;
                local v122 = {
                    part = Parent,
                    target = Value
                };

                if typeof(Attribute) ~= "CFrame" then
                    Attribute = CFrame.identity;
                end;

                v122.offset = Attribute;
                v122.inScene = Value:IsDescendantOf(p121.folder);
                table.insert(followers, v122);
            end;
        end;
    end;
end;

local function updateFollowers(p123) -- Line: 490
    -- upvalues: worldCFrame (copy)
    for _, v in ipairs(p123.followers) do
        local target = v.target;

        if target.Parent then
            local v124;

            if v.inScene then
                local motorByPart1 = p123.motorByPart1;
                local v125 = motorByPart1[target];

                if v125 and v125.Part0 then
                    v124 = worldCFrame(v125.Part0, motorByPart1) * v125.C0 * v125.Transform * v125.C1:Inverse();
                else
                    v124 = target.CFrame;
                end;
            else
                v124 = target.CFrame;
            end;

            v.part.CFrame = v124 * v.offset;
        end;
    end;
end;

local function makeContext(u126, u127) -- Line: 500
    -- upvalues: Name (copy), u3 (copy)
    local u140 = {
        scene = function(...) -- Line: 502, Name: scene
            -- upvalues: u126 (copy), Name (ref), u3 (ref)
            local v128 = u126;
            local v129 = { ... };

            if v129[1] ~= Name then
                if not v128.folder then
                    return nil;
                end;

                local folder = v128.folder;

                for i = 1, #v129 do
                    if not folder then
                        return nil;
                    end;

                    folder = folder:FindFirstChild(v129[i]);
                    local _ = i;
                end;

                return folder;
            end;

            local v130 = u3;

            for i = 2, #v129 do
                if not v130 then
                    v130 = nil;
                    break;
                end;

                v130 = v130:FindFirstChild(v129[i]);
                local _ = i;
            end;

            if v130 then
                return v128.actorMap[v130];
            end;

            return nil;
        end,

        emit = function(...) -- Line: 505, Name: emit
            -- upvalues: u126 (copy), u127 (copy)
            local v131 = {};

            for i = 1, select("#", ...) do
                local v132 = select(i, ...);
                local v133;

                if v132 then
                    table.insert(v131, v132);
                    v133 = i;
                else
                    v133 = i;
                end;
            end;

            if #v131 == 0 or not u126.running then
                return;
            end;

            for _, v in ipairs(v131) do
                pcall(u127.extras.emit, u126.extras, v);
            end;

            local shared_vfx = shared.vfx;

            if shared_vfx and shared_vfx.emit then
                task.spawn(pcall, shared_vfx.emit, table.unpack(v131));
            end;
        end,

        icles = function(p134) -- Line: 520, Name: icles
            -- upvalues: u126 (copy), u127 (copy)
            if not (p134 and (u126.running and u126.iclesHeld)) then
                return;
            end;

            local PartIcleProperties = p134:FindFirstChild("PartIcleProperties");
            local v135;

            if PartIcleProperties == nil then
                v135 = false;
            else
                v135 = PartIcleProperties:IsA("Configuration");
            end;

            local v136 = v135 and { p134 } or {};

            for _, descendant in ipairs(p134:GetDescendants()) do
                local PartIcleProperties2 = descendant:FindFirstChild("PartIcleProperties");
                local v137;

                if PartIcleProperties2 == nil then
                    v137 = false;
                else
                    v137 = PartIcleProperties2:IsA("Configuration");
                end;

                if v137 then
                    table.insert(v136, descendant);
                end;
            end;

            for _, v in ipairs(v136) do
                u126.icleItems[v] = true;
            end;

            task.spawn(pcall, u127.icles.AbsoluteEmit, u127.icles, p134);
        end,

        trails = function(p138, p139) -- Line: 529, Name: trails
            -- upvalues: u126 (copy)
            if not (p138 and u126.running) then
                return;
            end;

            for _, descendant in ipairs(p138:GetDescendants()) do
                if descendant:IsA("Trail") then
                    descendant.Enabled = p139;
                end;
            end;
        end
    };

    function u140.after(p141, u142) -- Line: 535
        -- upvalues: u126 (copy), u140 (copy)
        task.delay(p141, function() -- Line: 536
            -- upvalues: u126 (ref), u142 (copy), u140 (ref)
            if u126.running then
                pcall(u142, u140);
            end;
        end);
    end;

    return u140;
end;

local function smooth(p143) -- Line: 543
    local math_clamp_ret = math.clamp(p143, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function fadeAlpha(p144, p145) -- Line: 548
    local first = p145.first;
    local v146 = p145.last + 1;

    if first - 14 <= p144 and p144 < first then
        local math_clamp_ret = math.clamp((p144 - (first - 14)) / 14, 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    end;

    if first <= p144 and p144 < first + 10 then
        local math_clamp_ret = math.clamp((p144 - first) / 10, 0, 1);

        return 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    end;

    if v146 - 10 <= p144 and p144 < v146 then
        local math_clamp_ret = math.clamp((p144 - (v146 - 10)) / 10, 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    end;

    if v146 > p144 or p144 >= v146 + 18 then
        return 0;
    end;

    local math_clamp_ret = math.clamp((p144 - v146) / 18, 0, 1);

    return 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function updateFrames(p147, p148, p149) -- Line: 557
    -- upvalues: fadeAlpha (copy), TweenService (copy), Vector2_new_ret (copy)
    local framesLabel = p147.framesLabel;
    local framesHolder = p147.framesHolder;

    if not (framesLabel and framesHolder) then
        return;
    end;

    local frames = p148.frames;
    local framesFade = p147.framesFade;

    if framesFade then
        local v150 = p147.cameraReleased and 0 or fadeAlpha(p149, frames);
        local v151 = 1 - v150;

        if framesFade.BackgroundTransparency ~= v151 then
            framesFade.BackgroundTransparency = v151;
        end;

        if framesFade.Visible ~= (v150 > 0) then
            framesFade.Visible = v150 > 0;
        end;
    end;

    local v152 = frames.last - frames.first + 1;

    if frames.first <= p149 and (p149 < frames.last + 1 and not p147.cameraReleased) then
        local v153 = math.floor((p149 - frames.first) / v152 * #frames.ids) + 1;
        local math_clamp_ret = math.clamp(v153, 1, #frames.ids);

        if math_clamp_ret ~= p147.frameIndex then
            p147.frameIndex = math_clamp_ret;
            framesLabel.Image = "rbxassetid://" .. frames.ids[math_clamp_ret];

            if p147.framesPortrait then
                p147.framesPortrait.Visible = math_clamp_ret <= 89;
            end;
        end;

        local framesPortrait = p147.framesPortrait;

        if framesPortrait then
            local v154 = p149 - frames.first - 45;
            local Value = TweenService:GetValue(math.clamp(v154 / 100, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local math_clamp_ret2 = math.clamp(v154 / 54, 0, 1);
            framesPortrait.ImageTransparency = 1 - 0.6 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            framesPortrait.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y - 0.1388888888888889 * (1 - Value));
        end;

        if not framesHolder.Visible then
            framesHolder.Visible = true;
        end;
    elseif framesHolder.Visible then
        framesHolder.Visible = false;
    end;
end;

local function wideFactor() -- Line: 589
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize;
    end;

    return (not workspace_CurrentCamera or workspace_CurrentCamera.Y <= 0) and 1 or math.max(1, workspace_CurrentCamera.X / workspace_CurrentCamera.Y / 1.7777777777777777);
end;

local function fitFov(p155) -- Line: 596
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize;
    end;

    local v156 = (not workspace_CurrentCamera or workspace_CurrentCamera.Y <= 0) and 1 or math.max(1, workspace_CurrentCamera.X / workspace_CurrentCamera.Y / 1.7777777777777777);

    if v156 <= 1 then
        return p155;
    end;

    local v157 = math.rad(p155) / 2;
    local v158 = math.tan(v157) / v156;
    local v159 = math.atan(v158) * 2;

    return math.deg(v159);
end;

local function collectCameraFx(p160) -- Line: 602
    -- upvalues: u9 (copy)
    local v161 = p160.folder and p160.folder:FindFirstChild("cam");

    if v161 then
        v161 = v161:FindFirstChild("CamPart");
    end;

    if not v161 then
        return;
    end;

    local CFrame2 = v161.CFrame;
    p160.wideCamPart = v161;
    p160.wideFrames = {};
    p160.wideAttachments = {};
    p160.wideParts = {};
    p160.wideBeams = {};

    for _, descendant in ipairs(v161:GetDescendants()) do
        if descendant:IsA("Attachment") then
            p160.wideFrames[descendant] = CFrame2:ToObjectSpace(descendant.WorldCFrame);
            table.insert(p160.wideAttachments, descendant);
        elseif descendant:IsA("BasePart") then
            p160.wideFrames[descendant] = CFrame2:ToObjectSpace(descendant.CFrame);
            table.insert(p160.wideParts, { descendant, descendant.Size });
        elseif descendant:IsA("Beam") and (descendant.Attachment0 and descendant.Attachment1) then
            local v162 = v161.CFrame:PointToObjectSpace(descendant.Attachment0.WorldPosition);
            local v163 = v161.CFrame:PointToObjectSpace(descendant.Attachment1.WorldPosition);

            if math.abs(v163.X - v162.X) >= math.abs(v163.Y - v162.Y) then
                local v164 = {
                    Width0 = descendant.Width0,
                    Width1 = descendant.Width1
                };
                local v165 = descendant;

                for _, v in ipairs(u9) do
                    local Attribute = v165:GetAttribute(v);

                    if type(Attribute) == "number" then
                        v164[v] = Attribute;
                    end;
                end;

                table.insert(p160.wideBeams, { v165, v164 });
            end;
        end;
    end;
end;

local function fitCameraFx(p166) -- Line: 631
    if not p166.wideAttachments then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize;
    end;

    local v167 = (not workspace_CurrentCamera or workspace_CurrentCamera.Y <= 0) and 1 or math.max(1, workspace_CurrentCamera.X / workspace_CurrentCamera.Y / 1.7777777777777777);

    if p166.wideScale and math.abs(p166.wideScale - v167) < 0.001 then
        return;
    end;

    p166.wideScale = v167;
    local wideCamPart = p166.wideCamPart;
    local wideFrames = p166.wideFrames;
    local v168 = {};

    for _, v in ipairs(p166.wideAttachments) do
        local Parent = v.Parent;
        local v169 = wideFrames[v];
        local v170;

        if Parent == wideCamPart then
            v170 = CFrame.identity;
        else
            v170 = v168[Parent] or wideFrames[Parent];
        end;

        if v169 and v170 then
            local v171 = CFrame.new(v169.X, v169.Y / v167, v169.Z) * v169.Rotation;
            v168[v] = v171;
            v.CFrame = v170:Inverse() * v171;
        end;
    end;

    for _, v in ipairs(p166.wideParts) do
        local v172 = v[1];
        local v173 = v[2];

        if v172.Parent then
            v172.Size = Vector3.new(v173.X, v173.Y / v167, v173.Z);
        end;
    end;

    for _, v in ipairs(p166.wideBeams) do
        local v174 = v[1];
        local v175 = v[2];

        if v174.Parent then
            for i, v2 in pairs(v175) do
                if i == "Width0" or i == "Width1" then
                    v174[i] = v2 / v167;
                else
                    v174:SetAttribute(i, v2 / v167);
                end;
            end;
        end;
    end;
end;

local function returnCamera(u176, u177, u178, u179) -- Line: 664
    -- upvalues: Players (copy), u14 (ref), HttpService (copy), RunService (copy), TweenService (copy)
    local LocalPlayer = Players.LocalPlayer;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (u178 and (workspace_CurrentCamera and (LocalPlayer.Character == u176 and u177 == u14))) then
        return;
    end;

    local u180 = "OverHeavenCameraReturn_" .. HttpService:GenerateGUID(false);
    local os_clock_ret = os.clock();
    local u181 = LocalPlayer:GetAttribute("S_FOV") or 70;
    RunService:BindToRenderStep(u180, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 669
        -- upvalues: u176 (copy), u177 (copy), u14 (ref), LocalPlayer (copy), workspace_CurrentCamera (copy), RunService (ref), u180 (copy), os_clock_ret (copy), u181 (copy), TweenService (ref), u178 (copy), u179 (copy)
        local v182 = u176:FindFirstChildOfClass("Humanoid");

        if u177 ~= u14 or (LocalPlayer.Character ~= u176 or not (v182 and (v182.Health > 0 and (workspace.CurrentCamera == workspace_CurrentCamera and workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable)))) then
            RunService:UnbindFromRenderStep(u180);

            return;
        end;

        local v183 = (os.clock() - os_clock_ret) / 0.6;
        local math_clamp_ret = math.clamp(v183, 0, 1);

        if math_clamp_ret >= 1 then
            workspace_CurrentCamera.FieldOfView = u181;
            RunService:UnbindFromRenderStep(u180);

            return;
        end;

        local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        workspace_CurrentCamera.CFrame = u178:Lerp(workspace_CurrentCamera.CFrame, Value);
        workspace_CurrentCamera.FieldOfView = u179 + (u181 - u179) * Value;
    end);
end;

local function hideFx(p184) -- Line: 688
    if p184:IsA("BasePart") or (p184:IsA("Decal") or p184:IsA("Texture")) then
        p184.Transparency = 1;

        return;
    end;

    if p184:IsA("Beam") or p184:IsA("Trail") then
        p184.Enabled = false;

        return;
    end;

    if p184:IsA("ParticleEmitter") then
        p184.Enabled = false;
        p184:Clear();
    end;
end;

local function hideCameraRig(p185) -- Line: 699
    -- upvalues: hideFx (copy)
    local v186 = p185.folder and p185.folder:FindFirstChild("cam");

    if not v186 then
        return;
    end;

    for _, v in ipairs(p185.bindings) do
        local target = v.target;

        if typeof(target) == "Instance" and target:IsDescendantOf(v186) then
            v.camera = true;

            for _, v2 in ipairs(v.mirrors) do
                if typeof(v2) == "Instance" then
                    hideFx(v2);
                end;
            end;
        end;
    end;

    for _, descendant in ipairs(v186:GetDescendants()) do
        hideFx(descendant);
    end;
end;

local function releaseCamera(p187, p188) -- Line: 714
    -- upvalues: hideCameraRig (copy), u14 (ref), Players (copy), returnCamera (copy)
    if p187.cameraReleased then
        return;
    end;

    p187.cameraReleased = true;
    hideCameraRig(p187);

    if p187.framesHolder then
        p187.framesHolder.Visible = false;
    end;

    if p187.framesFade then
        p187.framesFade.Visible = false;
    end;

    if not p187.participant or p187.generation ~= u14 then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local localCharacter = p187.localCharacter;
    local Character = LocalPlayer.Character;
    local v189;

    if shared.isconsole or shared.ismobile then
        v189 = Enum.CameraType.Track;
    else
        v189 = Enum.CameraType.Custom;
    end;

    workspace_CurrentCamera.CameraType = v189;
    local v190;

    if Character then
        v190 = Character:FindFirstChildOfClass("Humanoid");
    else
        v190 = Character;
    end;

    if v190 then
        workspace_CurrentCamera.CameraSubject = v190;
    end;

    if p188 and Character == localCharacter then
        returnCamera(localCharacter, p187.generation, p187.lastPose, p187.lastFov or workspace_CurrentCamera.FieldOfView);

        return;
    end;

    workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
end;

local function rebase(p191) -- Line: 735
    local root = p191.root;

    if not (root and root.Parent) then
        return;
    end;

    local CFrame2 = root.CFrame;
    local Vector3_new_ret = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z);
    local CFrame_lookAt_ret = CFrame.lookAt(CFrame2.Position, CFrame2.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit);
    local v192 = CFrame_lookAt_ret * p191.base:Inverse();
    local _, v193 = v192:ToAxisAngle();

    if v192.Position.Magnitude < 0.02 and math.abs(v193) < 0.003490658503988659 then
        return;
    end;

    p191.base = CFrame_lookAt_ret;
    p191.offset = CFrame_lookAt_ret * p191.templateInverse;

    for _, v in ipairs(p191.anchoredParts) do
        if v.Parent then
            v.CFrame = v192 * v.CFrame;
        end;
    end;
end;

local function applyFrame(p194, p195, p196) -- Line: 749
    -- upvalues: rebase (copy), syncTrack (copy), sample (copy), set (copy), updateFollowers (copy), Name (copy), u3 (copy), worldCFrame (copy), releaseCamera (copy), updateFrames (copy)
    rebase(p194);

    for _, v in ipairs(p194.rigTracks) do
        syncTrack(v, p196 / p195.fps);
    end;

    for _, v in ipairs(p194.bindings) do
        if not (v.camera and p194.cameraReleased) then
            local v197 = sample(v.track, p196);

            if v197 ~= nil and v.relative then
                v197 = p194.offset * v197;
            end;

            if v197 ~= nil and (v.camera and v.property == "FieldOfView") then
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize;
                end;

                local v198 = (not workspace_CurrentCamera or workspace_CurrentCamera.Y <= 0) and 1 or math.max(1, workspace_CurrentCamera.X / workspace_CurrentCamera.Y / 1.7777777777777777);

                if v198 > 1 then
                    local v199 = math.rad(v197) / 2;
                    local v200 = math.tan(v199) / v198;
                    local v201 = math.atan(v200) * 2;
                    v197 = math.deg(v201);
                end;
            end;

            if v197 ~= nil and v197 ~= v.last then
                v.last = v197;
                pcall(set, v.target, v.property, v197);
                local v202 = v;

                for _, v2 in ipairs(v.mirrors) do
                    pcall(set, v2, v202.property, v197);
                end;
            end;
        end;
    end;

    updateFollowers(p194);

    if p194.cameraAttach and not p194.cameraReleased then
        local v203 = sample(p194.cameraAttach, p196);
        local v204;

        if v203 then
            if v203[1] == Name then
                local v205 = u3;

                for i = 2, #v203 do
                    if not v205 then
                        v205 = nil;
                        break;
                    end;

                    v205 = v205:FindFirstChild(v203[i]);
                    local _ = i;
                end;

                if v205 then
                    v204 = p194.actorMap[v205];
                else
                    v204 = nil;
                end;
            elseif p194.folder then
                v204 = p194.folder;

                for i = 1, #v203 do
                    if not v204 then
                        v204 = nil;
                        break;
                    end;

                    v204 = v204:FindFirstChild(v203[i]);
                    local _ = i;
                end;
            else
                v204 = nil;
            end;
        else
            v204 = nil;
        end;

        if v204 and v204:IsA("BasePart") then
            local workspace_CurrentCamera = workspace.CurrentCamera;
            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            local motorByPart1 = p194.motorByPart1;
            local v206 = motorByPart1[v204];
            local v207;

            if v206 and v206.Part0 then
                v207 = worldCFrame(v206.Part0, motorByPart1) * v206.C0 * v206.Transform * v206.C1:Inverse();
            else
                v207 = v204.CFrame;
            end;

            workspace_CurrentCamera.CFrame = v207;
            local FieldOfView = workspace_CurrentCamera.FieldOfView;
            p194.lastPose = workspace_CurrentCamera.CFrame;
            p194.lastFov = FieldOfView;
        elseif v203 == false and p194.lastPose then
            releaseCamera(p194, true);
        end;
    end;

    updateFrames(p194, p195, p196);

    while p194.nextMarker <= #p195.markers and p195.markers[p194.nextMarker].frame <= p196 do
        local v208 = p195.markers[p194.nextMarker];
        p194.nextMarker = p194.nextMarker + 1;
        task.spawn(pcall, v208.run, p194.context);
    end;

    if p194.isCaster then
        for _, v in ipairs(p194.characterParts) do
            if v.Parent then
                v.LocalTransparencyModifier = 0;
            end;
        end;
    end;
end;

local function restore(p209, p210, p211) -- Line: 792
    -- upvalues: RunService (copy), TweenService (copy), u11 (ref), u7 (copy), set (copy), releaseCamera (copy)
    if not p209.running then
        return;
    end;

    p209.running = false;
    RunService:UnbindFromRenderStep(p209.stepName);

    for _, v in ipairs(p209.connections) do
        v:Disconnect();
    end;

    if p209.audio then
        if p211 then
            TweenService:Create(p209.audio, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                Volume = 0
            }):Play();
            game:GetService("Debris"):AddItem(p209.audio, 2);
        else
            p209.audio:Destroy();
        end;
    end;

    for i in pairs(p209.icleItems) do
        pcall(p210.icles.Disable, p210.icles, i);
    end;

    if p209.iclesHeld then
        p209.iclesHeld = false;
        u11 = math.max(0, u11 - 1);

        if u11 == 0 then
            pcall(p210.icles.Deactivate, p210.icles);
        end;
    end;

    pcall(p210.extras.cleanup, p209.extras);

    for _, v in ipairs(p209.emitted) do
        if v.Parent then
            v:Destroy();
        end;
    end;

    for _, v in ipairs(p209.transplanted) do
        local Attribute = v:GetAttribute("TailTime");

        if Attribute and v.Parent then
            v.Name = v.Name .. "Tail";

            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = false;
                end;
            end;

            game:GetService("Debris"):AddItem(v, Attribute);
        else
            v:Destroy();
        end;
    end;

    for _, v in ipairs(p209.rigTracks) do
        v:Stop(0);
        v:Destroy();
    end;

    if p209.folder then
        p209.folder:Destroy();
    end;

    if p209.gui then
        p209.gui:Destroy();
    end;

    if p209.framesGui then
        p209.framesGui:Destroy();
    end;

    for _, v in pairs(p209.lightingClones) do
        local v212;

        if p211 then
            v212 = u7[v.ClassName];
        else
            v212 = p211;
        end;

        if v212 then
            TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v212):Play();
            game:GetService("Debris"):AddItem(v, 0.6);
        else
            v:Destroy();
        end;
    end;

    if p209.cloudsCreated then
        p209.cloudsCreated:Destroy();
    elseif p209.cloudsSnapshot and p209.clouds then
        for i, v in pairs(p209.cloudsSnapshot) do
            pcall(set, p209.clouds, i, v);
        end;
    end;

    releaseCamera(p209, p211);
end;

local function findTrack(p213, p214) -- Line: 847
    for _, v in ipairs(p213:GetPlayingAnimationTracks()) do
        if v.Animation and v.Animation.AnimationId == p214 then
            return v;
        end;
    end;
end;

function u1.Preload() -- Line: 853
    -- upvalues: u12 (ref), u13 (ref), ContentProvider (copy), u2 (copy), Animations (copy)
    if u12 or u13 then
        return;
    end;

    u12 = true;
    pcall(ContentProvider.PreloadAsync, ContentProvider, { u2, Animations });
    u12 = false;
    u13 = true;
end;

local function findAnimation(p215) -- Line: 860
    -- upvalues: Animations (copy)
    for _, child in ipairs(Animations:GetChildren()) do
        if child:IsA("Animation") and (child:GetAttribute("Rig") == p215 and child.AnimationId:match("%d")) then
            return child;
        end;
    end;
end;

local u216 = { "BasePart", "Accessory", "Humanoid", "BodyColors", "Clothing", "ShirtGraphic", "CharacterMesh", "Model" };
local u217 = { "LuaSourceContainer", "Highlight", "BillboardGui", "ParticleEmitter", "Beam", "Trail", "Light", "Sound", "ForceField", "BaseRemoteEvent", "Constraint" };

local function isAny(p218, p219) -- Line: 871
    for _, v in ipairs(p219) do
        if p218:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function isWeapon(p220) -- Line: 878
    if p220:GetAttribute("ZombieWeapon") then
        return true;
    end;

    for _, v in ipairs(p220:GetTags()) do
        if string.sub(v, 1, 11) == "WeaponModel" then
            return true;
        end;
    end;

    return false;
end;

local function makePortrait(p221) -- Line: 886
    -- upvalues: u216 (copy), isWeapon (copy), u217 (copy)
    local Archivable = p221.Archivable;
    p221.Archivable = true;
    local success, result = pcall(p221.Clone, p221);
    p221.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, child in ipairs(result:GetChildren()) do
        local v222 = child;
        local v223 = false;

        for _, v in ipairs(u216) do
            if v222:IsA(v) then
                v223 = true;
                break;
            end;
        end;

        if v223 then
            v223 = not isWeapon(v222);
        end;

        if v223 and (v222:IsA("Accessory") and not v222:FindFirstChild("Handle")) then
            v223 = false;
        end;

        if not v223 then
            v222:Destroy();
        end;
    end;

    local v224 = {};
    local u225 = {};

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant.Parent then
            local v226 = descendant;

            for _, v in ipairs(descendant:GetTags()) do
                v226:RemoveTag(v);
            end;

            local v227 = false;

            for _, v in ipairs(u217) do
                if v226:IsA(v) then
                    v227 = true;
                    break;
                end;
            end;

            if v227 then
                v226:Destroy();
            elseif v226:IsA("BasePart") then
                v226.Anchored = true;
                v226.CanCollide = false;
                v226.CanQuery = false;
                v226.CanTouch = false;
            elseif v226:IsA("Humanoid") then
                v226.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                v226.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
            end;
        end;
    end;

    for _, descendant in ipairs(result:GetDescendants()) do
        if (descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint")) and (descendant.Part0 and (descendant.Part1 and (descendant.Part0:IsDescendantOf(result) and descendant.Part1:IsDescendantOf(result)))) then
            table.insert(v224, descendant);

            if not descendant:IsA("JointInstance") then
                u225[descendant] = descendant.Part0.CFrame:ToObjectSpace(descendant.Part1.CFrame);
            end;
        end;
    end;

    local HumanoidRootPart = result:FindFirstChild("HumanoidRootPart");
    local Torso = result:FindFirstChild("Torso");

    if not (HumanoidRootPart and Torso) then
        result:Destroy();

        return nil;
    end;

    local u228 = {
        ["Right Shoulder"] = CFrame.Angles(-0, 0, 0),
        ["Left Shoulder"] = CFrame.Angles(-0, 0, 0)
    };

    local function offset(p229) -- Line: 928
        -- upvalues: u225 (copy), u228 (copy)
        if u225[p229] then
            return u225[p229];
        end;

        local v230;

        if p229:IsA("Motor6D") then
            v230 = u228[p229.Name] or CFrame.identity;
        else
            v230 = CFrame.identity;
        end;

        return p229.C0 * v230 * p229.C1:Inverse();
    end;

    HumanoidRootPart.CFrame = CFrame.Angles(0, 0, 3.141592653589793);
    local v231 = true;
    local v232 = {
        [HumanoidRootPart] = true
    };

    while v231 do
        v231 = false;

        for _, v in ipairs(v224) do
            local Part0 = v.Part0;
            local Part1 = v.Part1;

            if v232[Part0] and not v232[Part1] then
                local CFrame2 = Part0.CFrame;
                local v233;

                if u225[v] then
                    v233 = u225[v];
                else
                    local v234;

                    if v:IsA("Motor6D") then
                        v234 = u228[v.Name] or CFrame.identity;
                    else
                        v234 = CFrame.identity;
                    end;

                    v233 = v.C0 * v234 * v.C1:Inverse();
                end;

                Part1.CFrame = CFrame2 * v233;
                v232[Part1] = true;
                v231 = true;
            elseif v232[Part1] and not v232[Part0] then
                local CFrame2 = Part1.CFrame;
                local v235;

                if u225[v] then
                    v235 = u225[v];
                else
                    local v236;

                    if v:IsA("Motor6D") then
                        v236 = u228[v.Name] or CFrame.identity;
                    else
                        v236 = CFrame.identity;
                    end;

                    v235 = v.C0 * v236 * v.C1:Inverse();
                end;

                Part0.CFrame = CFrame2 * v235:Inverse();
                v232[Part0] = true;
                v231 = true;
            end;
        end;
    end;

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") and not v232[descendant] then
            descendant:Destroy();
        end;
    end;

    result:SetAttribute("PortraitCenter", Torso.CFrame * Vector3.new(0, -0.5, 0));

    return result;
end;

local function buildPortrait(p237, p238) -- Line: 958
    -- upvalues: Vector2_new_ret (copy)
    local portraitSource = p237.portraitSource;

    if not portraitSource then
        return;
    end;

    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.Name = "Portrait";
    ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5);
    ViewportFrame.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y);
    ViewportFrame.Size = UDim2.fromScale(0.05833333333333334, 0.1037037037037037);
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Ambient = Color3.fromRGB(190, 190, 190);
    ViewportFrame.LightColor = Color3.new(1, 1, 1);
    ViewportFrame.LightDirection = Vector3.new(0.2, -0.3, 1);
    ViewportFrame.ImageColor3 = Color3.new(0, 0, 0);
    ViewportFrame.ImageTransparency = 1;
    ViewportFrame.ZIndex = 2;
    local v239 = portraitSource:GetAttribute("PortraitCenter") or Vector3.new(0, 0, 0);
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.CFrame = CFrame.lookAt(v239 + Vector3.new(0, 0, -17.651592), v239);
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    portraitSource.Parent = ViewportFrame;
    ViewportFrame.Parent = p238;
    p237.framesPortrait = ViewportFrame;
end;

local function buildFramesGui(p240, p241, p242) -- Line: 986
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), buildPortrait (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "OverHeavenFrames";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 60;
    local Frame = Instance.new("Frame");
    Frame.Name = "Holder";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2);
    UIGradient.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Frame";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ScaleType = Enum.ScaleType.Stretch;
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.AspectRatio = 1.7777777777777777;
    UIAspectRatioConstraint.Parent = ImageLabel;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "EdgeFade";
    UIGradient2.Enabled = false;
    UIGradient2.Parent = ImageLabel;
    ImageLabel.Parent = Frame;
    buildPortrait(p240, ImageLabel);
    Frame.ZIndex = 1;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fade";
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 5;
    Frame2.Visible = false;
    UIGradient:Clone().Parent = Frame2;
    Frame2.Parent = ScreenGui;
    p240.framesFade = Frame2;
    local Folder = Instance.new("Folder");
    Folder.Name = "Pins";

    for _, v in ipairs(p242.frames.ids) do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Size = UDim2.fromOffset(2, 2);
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.ImageTransparency = 0.995;
        ImageLabel2.Image = "rbxassetid://" .. v;
        ImageLabel2.Parent = Folder;
    end;

    Folder.Parent = ScreenGui;
    ScreenGui.Parent = p241:WaitForChild("PlayerGui");
    p240.framesGui = ScreenGui;
    p240.framesHolder = Frame;
    p240.framesLabel = ImageLabel;
    p240.framesEdgeFade = UIGradient2;
end;

local function fitFrameEdges(p243) -- Line: 1046
    local framesEdgeFade = p243.framesEdgeFade;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize;
    end;

    if not (framesEdgeFade and (workspace_CurrentCamera and (workspace_CurrentCamera.X > 0 and workspace_CurrentCamera.Y > 0))) then
        return;
    end;

    local v244 = workspace_CurrentCamera.X / workspace_CurrentCamera.Y / 1.7777777777777777;
    local v245;

    if v244 >= 1 then
        v245 = v244 - 1;
    else
        v245 = 1 / v244 - 1;
    end;

    local math_min_ret = math.min(v245 * 0.25, 0.12);

    if math_min_ret < 0.005 then
        framesEdgeFade.Enabled = false;

        return;
    end;

    framesEdgeFade.Rotation = v244 >= 1 and 0 or 90;
    framesEdgeFade.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(math_min_ret * 0.5, 0.55),
        NumberSequenceKeypoint.new(math_min_ret, 0),
        NumberSequenceKeypoint.new(1 - math_min_ret, 0),
        NumberSequenceKeypoint.new(1 - math_min_ret * 0.5, 0.55),
        NumberSequenceKeypoint.new(1, 1)
    });
    framesEdgeFade.Enabled = true;
end;

function u1.Visuals(p246) -- Line: 1070
    -- upvalues: RunService (copy), u1 (copy), load (copy), findAnimation (copy), findTrack (copy), Players (copy), HttpService (copy), u15 (ref), u14 (ref), u3 (copy), makePortrait (copy), transplant (copy), u2 (copy), moveTree (copy), markOutsider (copy), coversArea (copy), claim (copy), claimed (copy), outsiderHidden (copy), freezeParts (copy), motorsByPart1 (copy), bindFollowers (copy), getAnimator (copy), swapLighting (copy), buildFramesGui (copy), fitFrameEdges (copy), collectCameraFx (copy), fitCameraFx (copy), u11 (ref), bindTracks (copy), makeContext (copy), restore (copy), applyFrame (copy)
    if not RunService:IsClient() then
        return;
    end;

    task.spawn(u1.Preload);
    local Character = p246.Character;
    local RealBind = p246.RealBind;
    local v247;

    if Character then
        v247 = Character:FindFirstChild("HumanoidRootPart");
    else
        v247 = Character;
    end;

    local v248;

    if Character then
        v248 = Character:FindFirstChildOfClass("Humanoid");
    else
        v248 = Character;
    end;

    if not (v247 and (v248 and (RealBind and not RealBind:GetAttribute("OverHeavenActive")))) then
        return;
    end;

    RealBind:SetAttribute("OverHeavenActive", true);
    local u249 = load();
    local AnimationId = findAnimation("DioOH").AnimationId;
    local v250 = os.clock() + 2;
    local u251;

    while true do
        u251 = findTrack(v248, AnimationId);

        if u251 or RealBind.Parent ~= Character then
            break;
        end;

        RunService.Heartbeat:Wait();

        if v250 <= os.clock() then
            break;
        end;
    end;

    if not (u251 and (u251.IsPlaying and RealBind.Parent == Character)) then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local Character2 = LocalPlayer.Character;
    local u252;

    if Character2 == nil then
        u252 = false;
    else
        u252 = Character2 == Character;
    end;

    local u253 = {
        running = true,
        nextMarker = 1,
        participant = u252,
        isCaster = u252,
        localCharacter = Character2,
        rigTracks = {},
        bindings = {},
        followers = {},
        emitted = {},
        icleItems = {},
        transplanted = {},
        connections = {},
        lightingClones = {},
        characterParts = {},
        actorMap = {},
        stepName = "OverHeaven_" .. HttpService:GenerateGUID(false)
    };
    u15 = u15 + 1;

    if u252 then
        u14 = u14 + 1;
        u253.generation = u14;
    end;

    u253.extras = u249.extras.new_session(function() -- Line: 1114
        -- upvalues: u253 (copy)
        return u253.running;
    end);
    u253.root = v247;
    local CFrame2 = u3.HumanoidRootPart.CFrame;
    local Vector3_new_ret = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z);
    u253.templateInverse = CFrame.lookAt(CFrame2.Position, CFrame2.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit):Inverse();
    local CFrame3 = v247.CFrame;
    local Vector3_new_ret2 = Vector3.new(CFrame3.LookVector.X, 0, CFrame3.LookVector.Z);
    u253.base = CFrame.lookAt(CFrame3.Position, CFrame3.Position + (Vector3_new_ret2.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret2).Unit);
    u253.offset = u253.base * u253.templateInverse;
    local success, result = pcall(function() -- Line: 1120
        -- upvalues: u252 (copy), u253 (copy), makePortrait (ref), Character (copy), transplant (ref), u2 (ref), moveTree (ref), markOutsider (ref), coversArea (ref), claim (ref), claimed (ref), outsiderHidden (ref), freezeParts (ref), motorsByPart1 (ref), bindFollowers (ref), findAnimation (ref), getAnimator (ref), swapLighting (ref), LocalPlayer (copy), buildFramesGui (ref), u249 (copy), fitFrameEdges (ref), collectCameraFx (ref), fitCameraFx (ref), u11 (ref), bindTracks (ref), makeContext (ref)
        if u252 then
            u253.portraitSource = makePortrait(Character);
        end;

        u253.actorMap = transplant(u253, Character);

        if u253.isCaster then
            for _, descendant in ipairs(Character:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(u253.characterParts, descendant);
                end;
            end;
        end;

        local v254 = u2.Scene:Clone();
        v254.Name = "OverHeavenScene";
        local cam = v254:FindFirstChild("cam");

        if cam and not u252 then
            cam:Destroy();
            cam = nil;
        end;

        if cam then
            for _, child in ipairs(cam:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Transparency = 1;
                end;
            end;

            for _, descendant in ipairs(cam:GetDescendants()) do
                if descendant:IsA("Decal") or descendant:IsA("Texture") then
                    descendant.Transparency = 1;
                end;
            end;
        end;

        moveTree(v254, u253.offset);
        local BrokenLeftArm = v254:FindFirstChild("BrokenLeftArm");
        local v255 = Character:FindFirstChild("Left Arm");

        if BrokenLeftArm and v255 then
            local paintLikeArm = require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm;

            for _, descendant in ipairs(BrokenLeftArm:GetDescendants()) do
                if descendant:IsA("MeshPart") and descendant.Transparency < 1 then
                    paintLikeArm(descendant, v255);
                end;
            end;
        end;

        for _, descendant in ipairs(v254:GetDescendants()) do
            if descendant:IsA("ObjectValue") and descendant.Value then
                local v256 = u253.actorMap[descendant.Value];

                if v256 then
                    descendant.Value = v256;
                end;
            end;
        end;

        if not u252 then
            markOutsider(v254);

            for _, descendant in ipairs(v254:GetDescendants()) do
                if descendant.Name == "FakeSky" then
                    descendant:Destroy();
                end;
            end;

            for _, descendant in ipairs(v254:GetDescendants()) do
                if descendant.Parent then
                    local PartIcleProperties = descendant:FindFirstChild("PartIcleProperties");
                    local v257;

                    if PartIcleProperties == nil then
                        v257 = false;
                    else
                        v257 = PartIcleProperties:IsA("Configuration");
                    end;

                    if v257 then
                        descendant:Destroy();
                    end;
                end;
            end;

            for _, descendant in ipairs(v254:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and coversArea(descendant) then
                    descendant:Destroy();
                end;
            end;

            local function occlude(p258) -- Line: 1169
                if p258:IsA("Highlight") then
                    p258.DepthMode = Enum.HighlightDepthMode.Occluded;
                end;
            end;

            for _, descendant in ipairs(v254:GetDescendants()) do
                if descendant:IsA("Highlight") then
                    descendant.DepthMode = Enum.HighlightDepthMode.Occluded;
                end;
            end;

            for _, v in ipairs(u253.transplanted) do
                if v:IsA("Highlight") then
                    v.DepthMode = Enum.HighlightDepthMode.Occluded;
                end;

                for _, descendant in ipairs(v:GetDescendants()) do
                    if descendant:IsA("Highlight") then
                        descendant.DepthMode = Enum.HighlightDepthMode.Occluded;
                    end;
                end;
            end;

            table.insert(u253.connections, v254.DescendantAdded:Connect(occlude));
        end;

        claim(v254, u253);

        for _, v in ipairs(u253.transplanted) do
            claim(v, u253);
        end;

        local v259 = workspace:FindFirstChild("Thrown") or workspace;
        v254.Parent = v259;
        table.insert(u253.connections, v259.ChildAdded:Connect(function(u260) -- Line: 1183
            -- upvalues: claimed (ref), u253 (ref), outsiderHidden (ref)
            task.defer(function() -- Line: 1184
                -- upvalues: u260 (copy), claimed (ref), u253 (ref), outsiderHidden (ref)
                if not (u260.Parent and claimed(u260, u253)) then
                    return;
                end;

                if not u253.participant and outsiderHidden(u260) then
                    u260:Destroy();

                    return;
                end;

                if u253.running then
                    table.insert(u253.emitted, u260);

                    return;
                end;

                u260:Destroy();
            end);
        end));
        freezeParts(v254);
        u253.folder = v254;
        u253.anchoredParts = {};

        for _, descendant in ipairs(v254:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Anchored then
                table.insert(u253.anchoredParts, descendant);
            end;
        end;

        for _, descendant in ipairs(v254:GetDescendants()) do
            if descendant:IsA("Humanoid") then
                descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            end;
        end;

        u253.motorByPart1 = motorsByPart1(v254);
        bindFollowers(u253);

        for _, child in ipairs(v254:GetChildren()) do
            local v261 = child:IsA("Model") and findAnimation(child.Name);

            if v261 then
                local v262 = getAnimator(child):LoadAnimation(v261);
                v262.Looped = false;
                v262.Priority = Enum.AnimationPriority.Action4;
                table.insert(u253.rigTracks, v262);
            end;
        end;

        if u252 then
            swapLighting(u253);
            u253.gui = u2.CutsceneEffects:Clone();
            u253.gui.Parent = LocalPlayer:WaitForChild("PlayerGui");
            buildFramesGui(u253, LocalPlayer, u249);
            fitFrameEdges(u253);
            collectCameraFx(u253);
            fitCameraFx(u253);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local connections = u253.connections;
                local PropertyChangedSignal = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize");
                table.insert(connections, PropertyChangedSignal:Connect(function() -- Line: 1220
                    -- upvalues: fitCameraFx (ref), u253 (ref), fitFrameEdges (ref)
                    fitCameraFx(u253);
                    fitFrameEdges(u253);
                end));
            end;

            local v263 = u253;
            local v264 = u249;

            if not v263.iclesHeld then
                v263.iclesHeld = true;
                u11 = u11 + 1;

                if u11 == 1 then
                    pcall(v264.icles.Activate, v264.icles);
                end;
            end;
        end;

        bindTracks(u253, u249);
        u253.context = makeContext(u253, u249);
    end);

    if not success then
        warn("[Over Heaven] " .. tostring(result));
        restore(u253, u249, false);

        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "OverHeavenCutsceneAudio";
    Sound.SoundId = "rbxassetid://111727474640498";
    Sound.Volume = u252 and 4 or 3;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");

    if u252 then
        Sound.Parent = LocalPlayer:WaitForChild("PlayerGui");
    else
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = 15;
        Sound.RollOffMaxDistance = 250;
        Sound.Parent = v247;
    end;

    Sound.TimePosition = u251.TimePosition;
    Sound:Play();
    u253.audio = Sound;

    if not Sound.IsLoaded then
        table.insert(u253.connections, Sound.Loaded:Connect(function() -- Line: 1254
            -- upvalues: u253 (copy), Sound (copy), u251 (ref)
            if u253.running then
                Sound.TimePosition = u251.TimePosition;
            end;
        end));
    end;

    local TimePosition = u251.TimePosition;
    local u265 = false;

    local function finish() -- Line: 1262
        -- upvalues: u253 (copy), TimePosition (ref), u251 (ref), u249 (copy), restore (ref), u265 (ref)
        if not u253.running then
            return;
        end;

        TimePosition = math.max(TimePosition, u251.TimePosition);
        local v266;

        if u251.Length > 0 then
            v266 = math.min(u251.Length, u249.length / u249.fps);
        else
            v266 = u249.length / u249.fps;
        end;

        restore(u253, u249, not u265 and TimePosition >= v266 - 0.15);
    end;

    local function connect(p267, p268) -- Line: 1268
        -- upvalues: u253 (copy)
        table.insert(u253.connections, p267:Connect(p268));
    end;

    table.insert(u253.connections, RealBind.AncestryChanged:Connect(function() -- Line: 1271
        -- upvalues: RealBind (copy), Character (copy), finish (copy)
        if RealBind.Parent ~= Character then
            finish();
        end;
    end));
    table.insert(u253.connections, u251.Stopped:Connect(finish));
    table.insert(u253.connections, v248.Died:Connect(function() -- Line: 1273
        -- upvalues: u265 (ref), finish (copy)
        u265 = true;
        finish();
    end));
    table.insert(u253.connections, Character.Destroying:Connect(finish));

    if u252 then
        table.insert(u253.connections, LocalPlayer.CharacterAdded:Connect(finish));
    end;

    table.insert(u253.connections, Character.ChildAdded:Connect(function(p269) -- Line: 1276
        -- upvalues: u265 (ref)
        local v270 = p269:GetAttribute("DontInterrupt") or p269:GetAttribute("DontInterupt");

        if p269.Name == "CancelEmote" or (p269.Name == "CancelEmote2" or p269.Name == "Ragdoll") or not (p269.Name ~= "Freeze" and (p269.Name ~= "Slowed" and p269.Name ~= "Stunned") or v270) then
            u265 = true;
        end;
    end));
    RunService:BindToRenderStep(u253.stepName, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 1284
        -- upvalues: u253 (copy), u251 (ref), RealBind (copy), Character (copy), finish (copy), TimePosition (ref), u249 (copy), applyFrame (ref), u265 (ref)
        if not u253.running then
            return;
        end;

        if not (u251.IsPlaying and (RealBind.Parent == Character and Character:IsDescendantOf(workspace))) then
            finish();

            return;
        end;

        TimePosition = math.max(TimePosition, u251.TimePosition);
        local math_min_ret = math.min(TimePosition * u249.fps, u249.length);
        local success2, result2 = pcall(applyFrame, u253, u249, math_min_ret);

        if not success2 then
            warn("[Over Heaven] " .. tostring(result2));
            u265 = true;
            finish();
        end;
    end);
end;

return u1;