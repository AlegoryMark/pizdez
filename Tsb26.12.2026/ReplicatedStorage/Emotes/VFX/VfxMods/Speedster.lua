-- ModuleScript: Speedster
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Speedster

-- Decompiled with Potassium's decompiler.

local v1 = {};
local FrameEvents = require(script:WaitForChild("FrameEvents"));

function v1.FirstEvent(p2) -- Line: 8
    -- upvalues: FrameEvents (copy)
    local Char = p2.Char;
    local CleanupTable = p2.CleanupTable;
    local RealAnim = p2.RealAnim;
    local Bind = p2.Bind;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Workspace = game:GetService("Workspace");
    local Lighting = game:GetService("Lighting");
    local TweenService = game:GetService("TweenService");
    local LocalPlayer = Players.LocalPlayer;
    local CurrentCamera = Workspace.CurrentCamera;
    local u3 = LocalPlayer and LocalPlayer:GetAttribute("S_FOV") or (CurrentCamera and (CurrentCamera.FieldOfView or 70) or 70);
    local u4 = {
        Brightness = Lighting.Brightness,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ColorShift_Top = Lighting.ColorShift_Top,
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        ClockTime = Lighting.ClockTime
    };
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
    local u7;

    if LocalPlayer then
        u7 = Char == LocalPlayer.Character;
    else
        u7 = LocalPlayer;
    end;

    if not u7 then
        require(script.Parent.SpeedsterOutside).FirstEvent(p2);

        return;
    end;

    local u8 = {
        connections = {},
        objects = {},
        tweens = {},
        particles = {},
        beams = {},
        trails = {},
        lights = {},
        tasks = {}
    };
    local u9 = {
        running = true
    };
    local u10 = nil;
    local u11 = false;
    local u12 = false;
    local u13 = false;
    local u14 = 0;
    local u15 = -1;
    local u16 = nil;
    local u17 = nil;

    local function cancontinue() -- Line: 84
        -- upvalues: u11 (ref), RealAnim (copy), Bind (copy)
        return not u11 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) and true or false;
    end;

    local function mark(u18) -- Line: 92
        if u18 then
            pcall(function() -- Line: 94
                -- upvalues: u18 (copy)
                u18:SetAttribute("EmoteEffect", true);
            end);
        end;
    end;

    local function markTree(u19) -- Line: 100
        if u19 then
            pcall(function() -- Line: 94
                -- upvalues: u19 (copy)
                u19:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u19:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 94
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;
    end;

    local function destroyLater(u20) -- Line: 107
        task.delay(15, function() -- Line: 108
            -- upvalues: u20 (copy)
            if u20 then
                pcall(function() -- Line: 110
                    -- upvalues: u20 (ref)
                    u20:Destroy();
                end);
            end;
        end);
    end;

    local function trackParticleEffect(p21) -- Line: 117
        -- upvalues: u8 (copy)
        if p21:IsA("ParticleEmitter") then
            table.insert(u8.particles, p21);

            return;
        end;

        if p21:IsA("Beam") then
            table.insert(u8.beams, p21);

            return;
        end;

        if p21:IsA("Trail") then
            table.insert(u8.trails, p21);

            return;
        end;

        if p21:IsA("PointLight") then
            table.insert(u8.lights, p21);
        end;
    end;

    local function trackTreeEffects(p22) -- Line: 129
        -- upvalues: trackParticleEffect (copy)
        trackParticleEffect(p22);

        for _, descendant in pairs(p22:GetDescendants()) do
            trackParticleEffect(descendant);
        end;
    end;

    local function trackInstance(u23, p24, p25) -- Line: 136
        -- upvalues: u8 (copy), CleanupTable (copy)
        if not u23 then
            return u23;
        end;

        if u23 then
            pcall(function() -- Line: 94
                -- upvalues: u23 (copy)
                u23:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u23:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 94
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;

        table.insert(u8.objects, u23);

        if CleanupTable and not p25 then
            table.insert(CleanupTable, u23);
        end;

        if not p24 then
            task.delay(15, function() -- Line: 108
                -- upvalues: u23 (copy)
                if u23 then
                    pcall(function() -- Line: 110
                        -- upvalues: u23 (ref)
                        u23:Destroy();
                    end);
                end;
            end);
        end;

        return u23;
    end;

    local function trackExternal(u26) -- Line: 155
        -- upvalues: u8 (copy), CleanupTable (copy)
        if not u26 then
            return u26;
        end;

        if u26 then
            pcall(function() -- Line: 94
                -- upvalues: u26 (copy)
                u26:SetAttribute("EmoteEffect", true);
            end);
        end;

        table.insert(u8.objects, u26);

        if CleanupTable then
            table.insert(CleanupTable, u26);
        end;

        task.delay(15, function() -- Line: 108
            -- upvalues: u26 (copy)
            if u26 then
                pcall(function() -- Line: 110
                    -- upvalues: u26 (ref)
                    u26:Destroy();
                end);
            end;
        end);

        return u26;
    end;

    local function addTask(p27) -- Line: 169
        -- upvalues: u8 (copy)
        if p27 then
            table.insert(u8.tasks, p27);
        end;

        return p27;
    end;

    local function setModelVisible(p28, p29) -- Line: 176
        if not p28 then
            return;
        end;

        for _, descendant in pairs(p28:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                if p29 then
                    local Attribute = descendant:GetAttribute("CutsceneOriginalTransparency");
                    descendant.Transparency = typeof(Attribute) == "number" and Attribute and Attribute or 0;
                else
                    if descendant:GetAttribute("CutsceneOriginalTransparency") == nil then
                        descendant:SetAttribute("CutsceneOriginalTransparency", descendant.Transparency);
                    end;

                    descendant.Transparency = 1;
                end;
            end;
        end;
    end;

    local function pivotModelToPositionPreservingRotation(p30, p31) -- Line: 196
        local Pivot = p30:GetPivot();
        p30:PivotTo(CFrame.fromMatrix(p31, Pivot.XVector, Pivot.YVector, Pivot.ZVector));
    end;

    local function applyEasing(p32, p33) -- Line: 201
        -- upvalues: u5 (copy), u6 (copy), TweenService (copy)
        if type(p33) ~= "table" then
            return p32;
        end;

        local v34 = p33.Type or (p33.type or p33.Style or (p33.style or "Linear"));

        if v34 == "Constant" then
            return p32 >= 1 and 1 or 0;
        end;

        if v34 == "Linear" then
            return p32;
        end;

        if v34 == "Smoother" then
            return p32 * p32 * p32 * (p32 * (p32 * 6 - 15) + 10);
        end;

        local v35 = u5[v34];
        local v36 = u6[p33.Direction or (p33.direction or "Out")];

        if v35 and v36 then
            return TweenService:GetValue(p32, v35, v36);
        end;

        return p32;
    end;

    local function interpolateValue(p37, p38, p39, p40) -- Line: 226
        -- upvalues: applyEasing (copy)
        if type(p37) ~= "table" or not next(p37) then
            return nil;
        end;

        local v41 = nil;
        local v42 = nil;
        local v43 = nil;
        local v44 = nil;

        for i, v in pairs(p37) do
            local v45 = tonumber(i);

            if v45 then
                if v45 <= p38 and (not v41 or v41 < v45) then
                    v43 = v;
                    v41 = v45;
                end;

                if p38 <= v45 and (not v42 or v45 < v42) then
                    v44 = v;
                    v42 = v45;
                end;
            end;
        end;

        if v41 == v42 or not (v41 and v42) then
            return v43 or v44;
        end;

        if p40 then
            p40 = p40[v41];
        end;

        local v46 = applyEasing((p38 - v41) / (v42 - v41), p40);

        if p39 == "Color3" then
            return v43:lerp(v44, v46);
        end;

        if p39 == "number" then
            return v43 + (v44 - v43) * v46;
        end;

        if p39 == "boolean" then
            return v44;
        end;

        return v44;
    end;

    local function executeFrameEvents(p47, u48) -- Line: 271
        -- upvalues: FrameEvents (ref), u15 (ref), u11 (ref), u8 (copy)
        local v49 = FrameEvents.frame_events or FrameEvents.frameEvents;

        if not v49 then
            return;
        end;

        local math_floor_ret = math.floor(p47 + 0.5);

        if math_floor_ret <= u15 then
            return;
        end;

        for i = math.max(0, u15 + 1), math_floor_ret do
            local u50 = v49[i];
            local v51;

            if u50 then
                local u52 = nil;
                u52 = task.spawn(function() -- Line: 287
                    -- upvalues: u50 (copy), u48 (copy), u11 (ref), i (copy), u8 (ref), u52 (ref)
                    local success, result = pcall(u50, u48);

                    if not (success or u11) then
                        warn("Frame event error at frame", i, ":", result);
                    end;

                    local table_find_ret = table.find(u8.tasks, u52);

                    if table_find_ret then
                        table.remove(u8.tasks, table_find_ret);
                    end;
                end);
                local v53 = u52;

                if v53 then
                    table.insert(u8.tasks, v53);
                end;

                v51 = i;
            else
                v51 = i;
            end;
        end;

        u15 = math_floor_ret;
    end;

    local function getCurrentFrame(p54) -- Line: 305
        return p54 * 60;
    end;

    local function updateFov(p55) -- Line: 309
        -- upvalues: FrameEvents (ref), interpolateValue (copy), CurrentCamera (copy)
        local v56 = FrameEvents.fov_keyframes or FrameEvents.fovKeyframes;

        if not v56 then
            return;
        end;

        local v57 = interpolateValue(v56, p55, "number", FrameEvents.fov_eases or FrameEvents.fovEases);

        if v57 and CurrentCamera then
            CurrentCamera.FieldOfView = v57;
        end;
    end;

    local function updateBrightness(p58) -- Line: 322
        -- upvalues: FrameEvents (ref), interpolateValue (copy), u17 (ref), u8 (copy), CleanupTable (copy), Lighting (copy)
        local v59 = FrameEvents.brightness_keyframes or FrameEvents.brightnessKeyframes;

        if not v59 then
            return;
        end;

        local v60 = interpolateValue(v59, p58, "number");

        if v60 ~= nil then
            if not (u17 and u17.Parent) then
                local ColorCorrectionEffect, v61, v62 = Instance.new("ColorCorrectionEffect");

                if ColorCorrectionEffect then
                    if ColorCorrectionEffect then
                        pcall(function() -- Line: 94
                            -- upvalues: ColorCorrectionEffect (copy)
                            ColorCorrectionEffect:SetAttribute("EmoteEffect", true);
                        end);
                    end;

                    for _, descendant in pairs(ColorCorrectionEffect:GetDescendants()) do
                        if descendant then
                            pcall(function() -- Line: 94
                                -- upvalues: descendant (copy)
                                descendant:SetAttribute("EmoteEffect", true);
                            end);
                        end;
                    end;

                    table.insert(u8.objects, ColorCorrectionEffect);

                    if CleanupTable and not v62 then
                        table.insert(CleanupTable, ColorCorrectionEffect);
                    end;

                    if not v61 then
                        task.delay(15, function() -- Line: 108
                            -- upvalues: ColorCorrectionEffect (copy)
                            if ColorCorrectionEffect then
                                pcall(function() -- Line: 110
                                    -- upvalues: ColorCorrectionEffect (ref)
                                    ColorCorrectionEffect:Destroy();
                                end);
                            end;
                        end);
                    end;
                end;

                u17 = ColorCorrectionEffect;
                u17.Name = "CutsceneBrightnessCorrection";
                u17.Parent = Lighting;
            end;

            u17.Brightness = v60;
        end;
    end;

    local function updateColorCorrection(p63) -- Line: 340
        -- upvalues: FrameEvents (ref), u16 (ref), u8 (copy), CleanupTable (copy), Lighting (copy), interpolateValue (copy)
        local v64 = FrameEvents.color_correction_keyframes or FrameEvents.colorCorrectionKeyframes;

        if not v64 then
            return;
        end;

        if not (u16 and u16.Parent) then
            local ColorCorrectionEffect, v65, v66 = Instance.new("ColorCorrectionEffect");

            if ColorCorrectionEffect then
                if ColorCorrectionEffect then
                    pcall(function() -- Line: 94
                        -- upvalues: ColorCorrectionEffect (copy)
                        ColorCorrectionEffect:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(ColorCorrectionEffect:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 94
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u8.objects, ColorCorrectionEffect);

                if CleanupTable and not v66 then
                    table.insert(CleanupTable, ColorCorrectionEffect);
                end;

                if not v65 then
                    task.delay(15, function() -- Line: 108
                        -- upvalues: ColorCorrectionEffect (copy)
                        if ColorCorrectionEffect then
                            pcall(function() -- Line: 110
                                -- upvalues: ColorCorrectionEffect (ref)
                                ColorCorrectionEffect:Destroy();
                            end);
                        end;
                    end);
                end;
            end;

            u16 = ColorCorrectionEffect;
            u16.Name = "CutsceneColorCorrection";
            u16.Parent = Lighting;
        end;

        local v67 = v64.Brightness and interpolateValue(v64.Brightness, p63, "number");
        local v68 = v64.Contrast and interpolateValue(v64.Contrast, p63, "number");
        local v69 = v64.Saturation and interpolateValue(v64.Saturation, p63, "number");
        local v70 = v64.TintColor and interpolateValue(v64.TintColor, p63, "Color3");

        if v67 ~= nil then
            u16.Brightness = v67;
        end;

        if v68 ~= nil then
            u16.Contrast = v68;
        end;

        if v69 ~= nil then
            u16.Saturation = v69;
        end;

        if v70 ~= nil then
            u16.TintColor = v70;
        end;
    end;

    local function updateAmbient(p71) -- Line: 363
        -- upvalues: FrameEvents (ref), interpolateValue (copy), Lighting (copy)
        local v72 = FrameEvents.ambient_keyframes or FrameEvents.ambientKeyframes;

        if not v72 then
            return;
        end;

        local v73 = v72.Ambient and interpolateValue(v72.Ambient, p71, "Color3");

        if v73 then
            Lighting.Ambient = v73;
        end;

        local v74 = v72.OutdoorAmbient and interpolateValue(v72.OutdoorAmbient, p71, "Color3");

        if v74 then
            Lighting.OutdoorAmbient = v74;
        end;
    end;

    local function updateHighlights(p75, p76) -- Line: 380
        -- upvalues: FrameEvents (ref), interpolateValue (copy)
        local v77 = FrameEvents.highlight_keyframes or FrameEvents.highlightKeyframes;

        if not (p75 and (v77 and v77.user)) then
            return;
        end;

        local user = v77.user;
        local v78 = user.Enabled and interpolateValue(user.Enabled, p76, "boolean");
        local v79 = user.OutlineTransparency and interpolateValue(user.OutlineTransparency, p76, "number");
        local v80 = user.OutlineColor and interpolateValue(user.OutlineColor, p76, "Color3");
        local v81 = user.FillTransparency and interpolateValue(user.FillTransparency, p76, "number");
        local v82 = user.FillColor and interpolateValue(user.FillColor, p76, "Color3");

        if v78 ~= nil then
            p75.Enabled = v78;
        end;

        if v79 ~= nil then
            p75.OutlineTransparency = v79;
        end;

        if v80 ~= nil then
            p75.OutlineColor = v80;
        end;

        if v81 ~= nil then
            p75.FillTransparency = v81;
        end;

        if v82 ~= nil then
            p75.FillColor = v82;
        end;
    end;

    local function updateImageLabel(p83, p84) -- Line: 400
        -- upvalues: FrameEvents (ref), interpolateValue (copy)
        local v85 = FrameEvents.image_keyframes or FrameEvents.imageKeyframes;

        if not (p83 and (v85 and v85.imagelabel)) then
            return;
        end;

        local imagelabel = v85.imagelabel;
        local v86 = imagelabel.ImageColor3 and interpolateValue(imagelabel.ImageColor3, p84, "Color3");

        if v86 then
            p83.ImageColor3 = v86;
        end;

        if imagelabel.ImageTransparency then
            local v87 = interpolateValue(imagelabel.ImageTransparency, p84, "number");

            if v87 ~= nil then
                p83.ImageTransparency = v87;
            end;
        end;
    end;

    local function u88() -- Line: 418
        -- upvalues: u12 (ref), u13 (ref), u9 (copy), u8 (copy), u7 (copy), CurrentCamera (copy), u3 (copy), u4 (copy), Lighting (copy), u16 (ref), u17 (ref)
        if u12 then
            return;
        end;

        u12 = true;
        u13 = false;
        u9.running = false;

        for _, v in pairs(u8.connections) do
            if v then
                pcall(function() -- Line: 429
                    -- upvalues: v (copy)
                    v:Disconnect();
                end);
            end;
        end;

        local coroutine_running_ret = coroutine.running();

        for _, v in pairs(u8.tasks) do
            if v and v ~= coroutine_running_ret then
                pcall(function() -- Line: 438
                    -- upvalues: v (copy)
                    task.cancel(v);
                end);
            end;
        end;

        for _, v in pairs(u8.tweens) do
            if v then
                pcall(function() -- Line: 446
                    -- upvalues: v (copy)
                    v:Cancel();
                end);
            end;
        end;

        for _, v in pairs(u8.particles) do
            if v then
                pcall(function() -- Line: 454
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u8.beams) do
            if v then
                pcall(function() -- Line: 462
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u8.trails) do
            if v then
                pcall(function() -- Line: 470
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u8.lights) do
            if v then
                pcall(function() -- Line: 478
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        if u7 and CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Custom;
            CurrentCamera.FieldOfView = u3;

            for i, v in pairs(u4) do
                Lighting[i] = v;
            end;
        end;

        for _, v in pairs(u8.objects) do
            if v then
                pcall(function() -- Line: 495
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        end;

        u16 = nil;
        u17 = nil;
        u8.connections = {};
        u8.objects = {};
        u8.tweens = {};
        u8.particles = {};
        u8.beams = {};
        u8.trails = {};
        u8.lights = {};
        u8.tasks = {};
    end;

    local function Clean() -- Line: 513
        -- upvalues: u11 (ref), u10 (ref), u88 (ref)
        if u11 then
            return;
        end;

        u11 = true;

        if u10 then
            u10:Disconnect();
            u10 = nil;
        end;

        if u88 then
            u88();
        end;
    end;

    if Bind then
        u10 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 531
            -- upvalues: Bind (copy), u11 (ref), u10 (ref), u88 (ref)
            if not (Bind and Bind.Parent) then
                if u11 then
                    return;
                end;

                u11 = true;

                if u10 then
                    u10:Disconnect();
                    u10 = nil;
                end;

                if u88 then
                    u88();
                end;
            end;
        end);
    end;

    task.delay(15, function() -- Line: 538
        -- upvalues: u11 (ref), u10 (ref), u88 (ref)
        if u11 then
            return;
        end;

        u11 = true;

        if u10 then
            u10:Disconnect();
            u10 = nil;
        end;

        if u88 then
            u88();
        end;
    end);

    if u11 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        if not u11 then
            u11 = true;

            if u10 then
                u10:Disconnect();
                u10 = nil;
            end;

            if u88 then
                u88();
            end;
        end;

        return;
    end;

    local function runCutscene() -- Line: 547
        -- upvalues: u13 (ref), Char (copy), Workspace (copy), u7 (copy), u8 (copy), CleanupTable (copy), FrameEvents (ref), setModelVisible (copy), trackParticleEffect (copy), LocalPlayer (copy), RealAnim (copy), u9 (copy), RunService (copy), u12 (ref), u11 (ref), Bind (copy), u10 (ref), u88 (ref), u14 (ref), interpolateValue (copy), CurrentCamera (copy), updateBrightness (copy), updateColorCorrection (copy), Lighting (copy), updateHighlights (copy), updateImageLabel (copy), executeFrameEvents (copy)
        if u13 then
            return;
        end;

        local v89 = Char and Char:FindFirstChild("HumanoidRootPart");

        if not v89 then
            return;
        end;

        local Misc = script:FindFirstChild("Misc");
        local VFX = script:FindFirstChild("VFX");

        if not (Misc and VFX) then
            return;
        end;

        local v90 = Workspace:FindFirstChild("Thrown") or Workspace;
        local v91 = v89.CFrame * CFrame.new(0, -3, 0);
        local u92;

        if u7 then
            u92 = Char:WaitForChild("CameraRigbasic", 2);

            if u92 then
                if u92 then
                    pcall(function() -- Line: 94
                        -- upvalues: u92 (copy)
                        u92:SetAttribute("EmoteEffect", true);
                    end);
                end;

                table.insert(u8.objects, u92);

                if CleanupTable then
                    table.insert(CleanupTable, u92);
                end;

                task.delay(15, function() -- Line: 108
                    -- upvalues: u92 (copy)
                    if u92 then
                        pcall(function() -- Line: 110
                            -- upvalues: u92 (ref)
                            u92:Destroy();
                        end);
                    end;
                end);
            end;
        else
            u92 = nil;
        end;

        local u93;

        if FrameEvents.highlight_keyframes or FrameEvents.highlightKeyframes then
            local v94, v95;
            u93, v94, v95 = Instance.new("Highlight");

            if u93 then
                if u93 then
                    pcall(function() -- Line: 94
                        -- upvalues: u93 (copy)
                        u93:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u93:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 94
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u8.objects, u93);

                if CleanupTable and not v95 then
                    table.insert(CleanupTable, u93);
                end;

                if not v94 then
                    task.delay(15, function() -- Line: 108
                        -- upvalues: u93 (copy)
                        if u93 then
                            pcall(function() -- Line: 110
                                -- upvalues: u93 (ref)
                                u93:Destroy();
                            end);
                        end;
                    end);
                end;
            end;

            u93.OutlineTransparency = 1;
            u93.FillTransparency = 1;
            u93.Parent = Char;
        else
            u93 = nil;
        end;

        local Mask = Misc:FindFirstChild("Mask");
        local u96;

        if Mask then
            local v97, v98;
            u96, v97, v98 = Mask:Clone();

            if u96 then
                if u96 then
                    pcall(function() -- Line: 94
                        -- upvalues: u96 (copy)
                        u96:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u96:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 94
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u8.objects, u96);

                if CleanupTable and not v98 then
                    table.insert(CleanupTable, u96);
                end;

                if not v97 then
                    task.delay(15, function() -- Line: 108
                        -- upvalues: u96 (copy)
                        if u96 then
                            pcall(function() -- Line: 110
                                -- upvalues: u96 (ref)
                                u96:Destroy();
                            end);
                        end;
                    end);
                end;
            end;

            u96:PivotTo(v91);
            setModelVisible(u96, false);
            local RootPart = u96:FindFirstChild("RootPart");
            local u99 = RootPart and RootPart:FindFirstChild("Torso");
            local Head = Char:FindFirstChild("Head");

            if u99 and Head then
                pcall(function() -- Line: 593
                    -- upvalues: u99 (copy), Head (copy)
                    u99.Part0 = Head;
                end);
            end;

            trackParticleEffect(u96);

            for _, descendant in pairs(u96:GetDescendants()) do
                trackParticleEffect(descendant);
            end;

            u96.Parent = v90;
        else
            u96 = nil;
        end;

        local u100, v101, v102 = VFX:Clone();

        if u100 then
            if u100 then
                pcall(function() -- Line: 94
                    -- upvalues: u100 (copy)
                    u100:SetAttribute("EmoteEffect", true);
                end);
            end;

            for _, descendant in pairs(u100:GetDescendants()) do
                if descendant then
                    pcall(function() -- Line: 94
                        -- upvalues: descendant (copy)
                        descendant:SetAttribute("EmoteEffect", true);
                    end);
                end;
            end;

            table.insert(u8.objects, u100);

            if CleanupTable and not v102 then
                table.insert(CleanupTable, u100);
            end;

            if not v101 then
                task.delay(15, function() -- Line: 108
                    -- upvalues: u100 (copy)
                    if u100 then
                        pcall(function() -- Line: 110
                            -- upvalues: u100 (ref)
                            u100:Destroy();
                        end);
                    end;
                end);
            end;
        end;

        u100.Name = "VFX";
        local Position = v89.Position;
        local Pivot = u100:GetPivot();
        u100:PivotTo(CFrame.fromMatrix(Position, Pivot.XVector, Pivot.YVector, Pivot.ZVector));
        trackParticleEffect(u100);

        for _, descendant in pairs(u100:GetDescendants()) do
            trackParticleEffect(descendant);
        end;

        u100.Parent = v90;
        local v103 = {};
        local characterVFX = Misc:FindFirstChild("characterVFX");

        if characterVFX then
            local Children = characterVFX:GetChildren();

            for _, child in pairs(Char:GetChildren()) do
                if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
                    local v104 = {
                        all = {},
                        byName = {}
                    };
                    v103[child.Name] = v104;
                    local v105 = child;

                    for _, v in pairs(Children) do
                        local u106, v107, v108 = v:Clone();

                        if u106 then
                            if u106 then
                                pcall(function() -- Line: 94
                                    -- upvalues: u106 (copy)
                                    u106:SetAttribute("EmoteEffect", true);
                                end);
                            end;

                            for _, descendant in pairs(u106:GetDescendants()) do
                                if descendant then
                                    pcall(function() -- Line: 94
                                        -- upvalues: descendant (copy)
                                        descendant:SetAttribute("EmoteEffect", true);
                                    end);
                                end;
                            end;

                            table.insert(u8.objects, u106);

                            if CleanupTable and not v108 then
                                table.insert(CleanupTable, u106);
                            end;

                            if not v107 then
                                task.delay(15, function() -- Line: 108
                                    -- upvalues: u106 (copy)
                                    if u106 then
                                        pcall(function() -- Line: 110
                                            -- upvalues: u106 (ref)
                                            u106:Destroy();
                                        end);
                                    end;
                                end);
                            end;
                        end;

                        trackParticleEffect(u106);

                        for _, descendant in pairs(u106:GetDescendants()) do
                            trackParticleEffect(descendant);
                        end;

                        u106.Parent = v105;
                        table.insert(v104.all, u106);
                        local v109 = v104.byName[u106.Name];

                        if not v109 then
                            v109 = {};
                            v104.byName[u106.Name] = v109;
                        end;

                        table.insert(v109, u106);
                    end;
                end;
            end;
        end;

        local u110;

        if u7 and (Misc:FindFirstChild("BackgroundUI") and LocalPlayer) then
            local u111, v112, v113 = Misc.BackgroundUI:Clone();

            if u111 then
                if u111 then
                    pcall(function() -- Line: 94
                        -- upvalues: u111 (copy)
                        u111:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u111:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 94
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u8.objects, u111);

                if CleanupTable and not v113 then
                    table.insert(CleanupTable, u111);
                end;

                if not v112 then
                    task.delay(15, function() -- Line: 108
                        -- upvalues: u111 (copy)
                        if u111 then
                            pcall(function() -- Line: 110
                                -- upvalues: u111 (ref)
                                u111:Destroy();
                            end);
                        end;
                    end);
                end;
            end;

            u111.Parent = LocalPlayer.PlayerGui;
            u110 = u111:FindFirstChild("ImageLabel");
        else
            u110 = nil;
        end;

        local u114 = {
            user = RealAnim
        };

        if u92 and u92:FindFirstChild("AnimationController") then
            for _, v in pairs(u92.AnimationController:GetPlayingAnimationTracks()) do
                u114.cutscene = v;
            end;
        end;

        local u115 = {
            character = Char,
            cameraRig = u92,
            camera_rig = u92,
            Mask = u96,
            mask = u96,
            vfx = u100,
            backgroundImage = u110,
            background_image = u110,
            characterVFX = v103,
            character_vfx = v103,
            run_context = u9,
            cleanup_objects = u8.objects,
            cleanup_connections = u8.connections,
            cleanup_tasks = u8.tasks,
            isme = u7
        };
        u13 = true;
        u8.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 675
            -- upvalues: u12 (ref), u11 (ref), RealAnim (ref), Bind (ref), u10 (ref), u88 (ref), u114 (copy), u14 (ref), u7 (ref), FrameEvents (ref), interpolateValue (ref), CurrentCamera (ref), updateBrightness (ref), updateColorCorrection (ref), Lighting (ref), updateHighlights (ref), u93 (ref), updateImageLabel (ref), u110 (ref), executeFrameEvents (ref), u115 (copy)
            if u12 then
                return;
            end;

            if not u11 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) and true or false then
                u14 = u114.user.TimePosition * 60;

                if u7 then
                    local v116 = u14;
                    local v117 = FrameEvents.fov_keyframes or FrameEvents.fovKeyframes;
                    local v118 = FrameEvents.fov_eases or FrameEvents.fovEases;

                    if v117 then
                        local v119 = interpolateValue(v117, v116, "number", v118);

                        if v119 and CurrentCamera then
                            CurrentCamera.FieldOfView = v119;
                        end;
                    end;

                    updateBrightness(u14);
                    updateColorCorrection(u14);
                    local v120 = u14;
                    local v121 = FrameEvents.ambient_keyframes or FrameEvents.ambientKeyframes;

                    if v121 then
                        local v122 = v121.Ambient and interpolateValue(v121.Ambient, v120, "Color3");

                        if v122 then
                            Lighting.Ambient = v122;
                        end;

                        local v123 = v121.OutdoorAmbient and interpolateValue(v121.OutdoorAmbient, v120, "Color3");

                        if v123 then
                            Lighting.OutdoorAmbient = v123;
                        end;
                    end;

                    updateHighlights(u93, u14);
                    updateImageLabel(u110, u14);
                end;

                executeFrameEvents(u14, u115);

                return;
            end;

            if u11 then
                return;
            end;

            u11 = true;

            if u10 then
                u10:Disconnect();
                u10 = nil;
            end;

            if u88 then
                u88();
            end;
        end);
    end;

    u8.connections.playerRemoving = Players.PlayerRemoving:Connect(function(p124) -- Line: 701
        -- upvalues: LocalPlayer (copy), u11 (ref), u10 (ref), u88 (ref)
        if p124 == LocalPlayer then
            if u11 then
                return;
            end;

            u11 = true;

            if u10 then
                u10:Disconnect();
                u10 = nil;
            end;

            if u88 then
                u88();
            end;
        end;
    end);
    local success, result = pcall(runCutscene);

    if not success then
        warn("Speedster cutscene error:", result);

        if not u11 then
            u11 = true;

            if u10 then
                u10:Disconnect();
                u10 = nil;
            end;

            if u88 then
                u88();
            end;
        end;
    end;
end;

return v1;