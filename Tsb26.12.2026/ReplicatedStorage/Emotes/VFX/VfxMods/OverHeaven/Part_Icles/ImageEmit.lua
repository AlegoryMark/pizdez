-- ModuleScript: ImageEmit
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/ImageEmit

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Graph = require(script.Parent.Graph);
local Range = require(script.Parent.Range);
local ScreenHost = require(script.Parent.ScreenHost);
local Pool = require(script.Parent.Pool);
local StaticPass = require(script.Parent.StaticPass);
local Log = require(script.Parent.Log);

return function(u1) -- Line: 13
    -- upvalues: ScreenHost (copy), ContentProvider (copy), Graph (copy), Range (copy), Log (copy), StaticPass (copy), Pool (copy)
    local u2 = {};

    local function resolveImageParent(p3, p4, p5) -- Line: 20
        -- upvalues: ScreenHost (ref)
        if p3.EmitParent then
            return p3.EmitParent;
        end;

        if p5 then
            p5 = p5._parentCloneMap;
        end;

        if p5 and (p4 and (p4.Parent and p5[p4.Parent])) then
            return p5[p4.Parent];
        end;

        if p4 then
            local Parent = p4.Parent;

            while Parent and Parent ~= game do
                if Parent:GetAttribute("_PartIcleEmit") then
                    return p4.Parent;
                end;

                Parent = Parent.Parent;
            end;
        end;

        return ScreenHost.get();
    end;

    local function gatherFlipbookDecals(p6) -- Line: 35
        if not p6 then
            return nil;
        end;

        local v7 = {};

        for _, child in ipairs(p6:GetChildren()) do
            if child:IsA("Decal") then
                table.insert(v7, child);
            end;
        end;

        table.sort(v7, function(p8, p9) -- Line: 41
            local v10 = tonumber(p8.Name);
            local v11 = tonumber(p9.Name);

            if v10 and v11 then
                return v10 < v11;
            end;

            return p8.Name < p9.Name;
        end);

        return #v7 > 0 and v7 and v7 or nil;
    end;

    local function preloadEmitAssets(p12, p13) -- Line: 50
        -- upvalues: ContentProvider (ref)
        local u14 = {};

        if p13 then
            for _, v in ipairs(p13) do
                table.insert(u14, v);
            end;
        end;

        if p12.Image and p12.Image ~= "" then
            table.insert(u14, p12.Image);
        end;

        if #u14 == 0 then
            return;
        end;

        task.spawn(function() -- Line: 55
            -- upvalues: ContentProvider (ref), u14 (copy)
            pcall(ContentProvider.PreloadAsync, ContentProvider, u14);
        end);
    end;

    local function preloadAndWait(p15, p16, p17, p18) -- Line: 60
        -- upvalues: ContentProvider (ref)
        if not (p15 and p16) then
            return;
        end;

        local _preloadedAssets = p15._preloadedAssets;

        if not _preloadedAssets then
            return;
        end;

        if _preloadedAssets[p16] then
            return;
        end;

        local v19 = {};

        if p18 then
            for _, v in ipairs(p18) do
                table.insert(v19, v);
            end;
        end;

        if p17.Image and p17.Image ~= "" then
            table.insert(v19, p17.Image);
        end;

        _preloadedAssets[p16] = true;

        if #v19 == 0 then
            return;
        end;

        pcall(ContentProvider.PreloadAsync, ContentProvider, v19);
    end;

    local function resolveFrame(p20, p21, p22) -- Line: 75
        if p21 <= 0 then
            return 0;
        end;

        local FlipbookMode = p20.FlipbookMode;
        local v23;

        if FlipbookMode == Enum.ParticleFlipbookMode.OneShot then
            local v24 = p20.LifeTime > 0 and (math.min(1, p22 / p20.LifeTime) or 1) or 1;
            local math_floor_ret = math.floor(v24 * p21);
            v23 = math.min(math_floor_ret, p21 - 1);
        elseif FlipbookMode == Enum.ParticleFlipbookMode.PingPong then
            local v25 = (p20.LifeTime > 0 and (math.min(1, p22 / p20.LifeTime) or 1) or 1) * 2;
            local v26;

            if v25 <= 1 then
                v26 = math.floor(v25 * p21);
            else
                v26 = math.floor((2 - v25) * p21);
            end;

            local math_min_ret = math.min(v26, p21 - 1);
            v23 = math.max(0, math_min_ret);
        elseif FlipbookMode == Enum.ParticleFlipbookMode.Random then
            local v27 = p20.FlipbookFramerate or 24;
            local math_floor_ret = math.floor(p22 / (v27 > 0 and 1 / v27 or 1));

            if p20._lastRandomInterval ~= math_floor_ret then
                p20._lastRandomInterval = math_floor_ret;
                p20._currentRandomFrame = math.random(0, p21 - 1);
            end;

            v23 = p20._currentRandomFrame or math.random(0, p21 - 1);
        else
            v23 = math.floor(p22 * p20.FlipbookFramerate + (p20.FlipbookStartOffset or 0) * p21) % p21;
        end;

        if p20.FlipbookReverse then
            v23 = p21 - 1 - v23;
        end;

        return v23;
    end;

    local function applyFlipbookFrame(p28, p29) -- Line: 106
        -- upvalues: resolveFrame (copy)
        if not p28.FlipbookFramerate or p28.FlipbookFramerate <= 0 then
            return;
        end;

        if p28.FlipbookSource == "Decals" and p28.FlipbookDecals then
            local v30 = #p28.FlipbookDecals;

            if v30 == 0 then
                return;
            end;

            local v31 = resolveFrame(p28, v30, p29);

            if v31 == p28._lastFlipbookFrame then
                return;
            end;

            p28._lastFlipbookFrame = v31;
            local v32 = p28.FlipbookDecals[v31 + 1];

            if v32 and v32.Texture then
                p28.VisualPart.Image = v32.Texture;
            end;
        elseif p28.FlipbookSource == "Spritesheet" then
            local math_max_ret = math.max(1, p28.GridCols or 1);
            local math_max_ret2 = math.max(1, p28.GridRows or 1);
            local v33 = resolveFrame(p28, math_max_ret * math_max_ret2, p29);
            local SheetSize = p28.SheetSize;

            if not SheetSize then
                return;
            end;

            if v33 == p28._lastFlipbookFrame then
                return;
            end;

            p28._lastFlipbookFrame = v33;
            local v34 = SheetSize.X / math_max_ret;
            local v35 = SheetSize.Y / math_max_ret2;
            p28.VisualPart.ImageRectSize = Vector2.new(v34, v35);
            p28.VisualPart.ImageRectOffset = Vector2.new(v33 % math_max_ret * v34, math.floor(v33 / math_max_ret) * v35);
        end;
    end;

    local function _simulateForward2D(p36, p37, p38, p39, p40) -- Line: 137
        -- upvalues: Graph (ref)
        local v41 = p39 / 60;
        local X = (p36.ImgAcceleration or Vector2.new()).X;
        local Y = (p36.ImgAcceleration or Vector2.new()).Y;
        local v42 = p36.ImgDrag or 0;
        local v43 = 0;
        local v44 = 0;
        local v45 = 0;
        local v46 = 0;

        for i = 1, 60 do
            local v47 = not p36.ImgSpeed and 0 or Graph.QueryPointsWithTime(i / 60, p36.ImgSpeed, p40.ImgSpeed) * 100;
            v44 = v44 + X * 100 * v41;
            v43 = v43 + Y * 100 * v41;

            if v42 > 0 then
                local math_max_ret = math.max(0, 1 - v42 * v41);
                v44 = v44 * math_max_ret;
                v43 = v43 * math_max_ret;
            end;

            v45 = v45 + (v47 * p37 + v44) * v41;
            v46 = v46 + (v47 * p38 + v43) * v41;
            local _ = i;
        end;

        return v45, v46, v44, v43;
    end;

    function u1._computeImageLabelEndState(p48, p49, p50, p51, p52, p53) -- Line: 164
        -- upvalues: _simulateForward2D (copy)
        return _simulateForward2D(p49, p50, p51, p52, p53);
    end;

    local function buildImageLabelPData(p54, p55, p56, p57) -- Line: 169
        -- upvalues: gatherFlipbookDecals (copy), Range (ref), Graph (ref), u2 (copy), Log (ref), _simulateForward2D (copy), StaticPass (ref)
        local v58 = gatherFlipbookDecals(p54.ImageFlipbooks);
        local v59 = p54.ImgSpreadAngle or 0;
        local v60 = (p54.ImgEmissionAngle or 90) + (math.random() * 2 - 1) * v59;
        local math_rad_ret = math.rad(v60);
        local math_cos_ret = math.cos(math_rad_ret);
        local v61 = -math.sin(math_rad_ret);
        local v62 = Range.RandomValueFromRange(p54.Lifetime);
        local v63 = v62 <= 0 and 0.001 or v62;
        local v64 = {
            ImageTransparency = p54.ImageTransparency and (Graph.GenerateSeed(p54.ImageTransparency) or {}) or {},
            BackgroundTransparency = p54.BackgroundTransparency and (Graph.GenerateSeed(p54.BackgroundTransparency) or {}) or {},
            ImgSpeed = p54.ImgSpeed and (Graph.GenerateSeed(p54.ImgSpeed) or {}) or {},
            ImgRotSpeed = p54.ImgRotSpeed and (Graph.GenerateSeed(p54.ImgRotSpeed) or {}) or {},
            SizeScaleX = p54.SizeScaleX and (Graph.GenerateSeed(p54.SizeScaleX) or {}) or {},
            SizeScaleY = p54.SizeScaleY and (Graph.GenerateSeed(p54.SizeScaleY) or {}) or {},
            Timescale = p54.ImgTimescale and (Graph.GenerateSeed(p54.ImgTimescale) or {}) or {}
        };
        local v65 = Range.RandomValueFromRange(p54.ImgRotRange or NumberRange.new(0));
        local v66 = p54.ImgSizeUDim or UDim2.fromOffset(100, 100);

        if p54.ImageTransparency then
            p55.ImageTransparency = Graph.QueryPointsWithTime(0, p54.ImageTransparency, v64.ImageTransparency);
        end;

        if p54.BackgroundTransparency then
            p55.BackgroundTransparency = Graph.QueryPointsWithTime(0, p54.BackgroundTransparency, v64.BackgroundTransparency);
        end;

        if p54.ImageColor3 then
            p55.ImageColor3 = Graph.QueryColorPointWithTime(0, p54.ImageColor3);
        end;

        if p54.BackgroundColor3 then
            p55.BackgroundColor3 = Graph.QueryColorPointWithTime(0, p54.BackgroundColor3);
        end;

        p55.Image = p54.Image or "";
        p55.ScaleType = p54.ImgScaleType or Enum.ScaleType.Stretch;
        p55.ResampleMode = p54.ImgResampleMode or Enum.ResamplerMode.Default;
        p55.AnchorPoint = p54.ImgAnchorPoint or Vector2.new(0.5, 0.5);
        p55.ZIndex = p54.ImgZIndex or 1;
        p55.Rotation = v65;
        local v67 = p54.SizeScaleX and (Graph.QueryPointsWithTime(0, p54.SizeScaleX, v64.SizeScaleX) or 1) or 1;
        local v68 = p54.SizeScaleY and (Graph.QueryPointsWithTime(0, p54.SizeScaleY, v64.SizeScaleY) or 1) or 1;
        p55.Size = UDim2.new(v66.X.Scale * v67, v66.X.Offset * v67, v66.Y.Scale * v68, v66.Y.Offset * v68);
        p55.Position = p54.ImgPosition or UDim2.fromScale(0.5, 0.5);
        local v69 = not p54.ImgFlipbookFramerate and 10 or Range.RandomValueFromRange(p54.ImgFlipbookFramerate);
        local v70 = p54.ImgFlipbookStartRandom and (p54.ImgFlipbookMode or Enum.ParticleFlipbookMode.Loop) == Enum.ParticleFlipbookMode.Loop;
        local v71 = 0;
        local v72 = 0;
        local SheetSize = p54.SheetSize;
        local v73 = p54.ImgFlipbookSource or "Decals";

        if v73 == "Spritesheet" and (not SheetSize and (p54.Image and (p54.Image ~= "" and not u2[p54.Image]))) then
            u2[p54.Image] = true;
            Log.warn(string.format("Part-Icles: Spritesheet flipbook  -  sheet dimensions unknown for %s. Emit will render full sheet until dimensions resolve.", p54.Image));
        end;

        if v73 == "Decals" then
            p55.ImageRectSize = Vector2.new(0, 0);
            p55.ImageRectOffset = Vector2.new(0, 0);

            if v58 and #v58 > 0 then
                local v74 = #v58;

                if v70 then
                    v71 = math.random(0, v74 - 1);
                    v72 = v71 / v74;
                end;

                local v75 = v58[v71 + 1];

                if v75 and (v75.Texture and v75.Texture ~= "") then
                    p55.Image = v75.Texture;
                end;
            end;
        elseif v73 == "Spritesheet" and SheetSize then
            local math_max_ret = math.max(1, p54.ImgGridCols or 1);
            local math_max_ret2 = math.max(1, p54.ImgGridRows or 1);
            local v76 = math_max_ret * math_max_ret2;

            if v70 and v76 > 0 then
                v71 = math.random(0, v76 - 1);
                v72 = v71 / v76;
            end;

            local v77 = SheetSize.X / math_max_ret;
            local v78 = SheetSize.Y / math_max_ret2;
            p55.ImageRectSize = Vector2.new(v77, v78);
            p55.ImageRectOffset = Vector2.new(v71 % math_max_ret * v77, math.floor(v71 / math_max_ret) * v78);
        end;

        local v79 = {
            Type = "ImageLabel",
            VisualPart = p55,
            StartTime = os.clock(),
            LifeTime = v63,
            TotalKeyFrames = math.max(1, p54.TotalKeyFrames or 100),
            CurrentStep = 0,
            PartLife = p54.PartLife or 0,
            BasePosition = p54.ImgPosition or UDim2.fromScale(0.5, 0.5),
            BaseSize = v66,
            DirX = math_cos_ret,
            DirY = v61,
            EnvVelX = 0,
            EnvVelY = 0,
            PosX = 0,
            PosY = 0,
            AccelX = (p54.ImgAcceleration or Vector2.new()).X,
            AccelY = (p54.ImgAcceleration or Vector2.new()).Y,
            Drag = p54.ImgDrag or 0,
            InitialRotation = v65,
            RotMode = p54.ImgRotMode or "OverLife",
            AccRot = 0,
            InvertMotion = p54.ImgInvertMotion or false,
            Graphs = {
                ImageTransparency = p54.ImageTransparency,
                BackgroundTransparency = p54.BackgroundTransparency,
                ImgSpeed = p54.ImgSpeed,
                ImgRotSpeed = p54.ImgRotSpeed,
                SizeScaleX = p54.SizeScaleX,
                SizeScaleY = p54.SizeScaleY,
                ImageColor3 = p54.ImageColor3,
                BackgroundColor3 = p54.BackgroundColor3,
                Timescale = p54.ImgTimescale
            },
            Seeds = v64,
            _effectiveElapsed = Graph.InitialEffectiveElapsed(p54.ImgTimescale, v64.Timescale, v63),
            FlipbookSource = p54.ImgFlipbookSource or "Decals",
            FlipbookMode = p54.ImgFlipbookMode or Enum.ParticleFlipbookMode.Loop,
            FlipbookFramerate = v69,
            FlipbookStartOffset = v72,
            FlipbookReverse = p54.ImgFlipbookReverse or false,
            FlipbookDecals = v58,
            SheetSize = SheetSize,
            GridCols = p54.ImgGridCols or 8,
            GridRows = p54.ImgGridRows or 1,
            IsAnimate = p57 or nil,
            AnimateItem = p57 and p56 and p56 or nil
        };

        if p54.ImgInvertMotion then
            local v80, v81, v82, v83 = _simulateForward2D(p54, math_cos_ret, v61, v63, v64);
            v79.PosX = v80;
            v79.PosY = v81;
            v79.EnvVelX = v82;
            v79.EnvVelY = v83;
            v79._effectiveElapsed = v63;
            v79._invertDtSign = -1;
        end;

        StaticPass.apply(v79);

        if v79._staticSizeScaleX and v79._staticSizeScaleY then
            v79._staticSizeScaleX = nil;
            v79._staticSizeScaleY = nil;
        end;

        return v79;
    end;

    function u1.EmitImageLabel(p84, p85, p86, p87) -- Line: 346
        -- upvalues: preloadAndWait (copy), Pool (ref), buildImageLabelPData (copy), u1 (copy), preloadEmitAssets (copy), resolveImageParent (copy)
        local EmitData = p84:GetEmitData(p85, p87);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        preloadAndWait(p84, EmitData.RenderTemplate, EmitData, nil);
        local v88 = Pool.acquireOrClone(EmitData.RenderTemplate, "ImageLabel", EmitData.Pool);
        v88.Archivable = false;
        v88.Visible = true;
        local ImageFlipbooks = v88:FindFirstChild("ImageFlipbooks");

        if ImageFlipbooks then
            ImageFlipbooks:Destroy();
        end;

        local v89 = buildImageLabelPData(EmitData, v88, p85, false);
        v89.Link = p86;
        v89._sourceItem = p85;
        u1._seedTsOverride(v89, p85);
        v89.Events = EmitData.Events;

        if EmitData.Pool ~= false then
            v89._sourceRT = EmitData.RenderTemplate;
            v89._poolKind = "ImageLabel";
        end;

        preloadEmitAssets(EmitData, v89.FlipbookDecals);
        v88.Parent = resolveImageParent(EmitData, p85, p87);
        p84:_registerEmit(v89, p87);

        for _, descendant in v88:GetDescendants() do
            if descendant:GetAttribute("Transformed") and descendant:IsA("ImageLabel") then
                p84:EnableEmit(descendant, nil, p87);
            end;
        end;
    end;

    function u1.EmitImageLabelAnimate(p90, p91, p92, p93) -- Line: 380
        -- upvalues: preloadAndWait (copy), buildImageLabelPData (copy), u1 (copy), preloadEmitAssets (copy), resolveImageParent (copy)
        if p90.ActiveAnimates[p91] then
            return;
        end;

        local EmitData = p90:GetEmitData(p91, p93);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        preloadAndWait(p90, EmitData.RenderTemplate, EmitData, nil);
        local v94 = EmitData.RenderTemplate:Clone();
        v94.Archivable = false;
        v94.Visible = true;
        v94:SetAttribute("_PartIcleEmit", true);
        local ImageFlipbooks = v94:FindFirstChild("ImageFlipbooks");

        if ImageFlipbooks then
            ImageFlipbooks:Destroy();
        end;

        local v95 = buildImageLabelPData(EmitData, v94, p91, true);
        v95.Link = p92;
        v95._sourceItem = p91;
        u1._seedTsOverride(v95, p91);
        v95.Events = EmitData.Events;
        preloadEmitAssets(EmitData, v95.FlipbookDecals);
        v94.Parent = resolveImageParent(EmitData, p91, p93);
        p90.ActiveAnimates[p91] = v95;
        p90:_registerEmit(v95, p93);

        for _, descendant in v94:GetDescendants() do
            if descendant:GetAttribute("Transformed") and descendant:IsA("ImageLabel") then
                p90:EnableEmit(descendant, nil, p93);
            end;
        end;
    end;

    function u1.UpdateImageLabel(p96, p97, p98, p99) -- Line: 412
        -- upvalues: Graph (ref), applyFlipbookFrame (copy)
        local VisualPart = p97.VisualPart;

        if not (VisualPart and VisualPart.Parent) then
            return true;
        end;

        if p97.TotalKeyFrames <= 0 then
            return true;
        end;

        local math_max_ret = math.max((p99 - p97.StartTime) / p97.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v100;

        if p97._tsOverride == nil or p99 >= (p97._tsOverrideUntil or 0) then
            v100 = p97.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p97.Graphs.Timescale, p97.Seeds.Timescale) or 1) or 1;
        else
            v100 = p97._tsOverride;
        end;

        local v101 = p98 * v100;

        if p97._invertDtSign then
            v101 = v101 * p97._invertDtSign;
        end;

        local LifeTime = p97.LifeTime;
        local v102 = p97._effectiveElapsed or 0;
        local v103 = v102 + (p97._timeFrozen and 0 or v101);
        local v104 = v103 < 0 and 0 or v103;

        if LifeTime < v104 then
            v104 = LifeTime;
        end;

        p97._effectiveElapsed = v104;
        local v105 = v104 / LifeTime;
        local v106 = v105 > 1 and 1 or v105;
        local Graphs = p97.Graphs;
        local Seeds = p97.Seeds;
        p97.AccumulatedDT = (p97.AccumulatedDT or 0) + (v104 - v102);
        local math_floor_ret = math.floor((v106 < 0 and 0 or v106) * p97.TotalKeyFrames);

        if math_floor_ret ~= p97.CurrentStep then
            local AccumulatedDT = p97.AccumulatedDT;
            p97.AccumulatedDT = 0;
            p97.CurrentStep = math_floor_ret;
            local v107 = math_floor_ret / p97.TotalKeyFrames;
            local v108 = 0;

            if p97._staticImgSpeed then
                v108 = p97._staticImgSpeed * 100;
            elseif Graphs.ImgSpeed then
                v108 = Graph.QueryPointsWithTime(v107, Graphs.ImgSpeed, Seeds.ImgSpeed) * 100;
            end;

            if v108 ~= 0 and p97.Drag > 0 then
                v108 = v108 * math.exp(-p97.Drag * v104);
            end;

            p97.EnvVelX = p97.EnvVelX + p97.AccelX * 100 * AccumulatedDT;
            p97.EnvVelY = p97.EnvVelY + p97.AccelY * 100 * AccumulatedDT;

            if p97.Drag > 0 then
                local math_max_ret2 = math.max(0, 1 - p97.Drag * AccumulatedDT);
                p97.EnvVelX = p97.EnvVelX * math_max_ret2;
                p97.EnvVelY = p97.EnvVelY * math_max_ret2;
            end;

            local v109 = v108 * p97.DirY + p97.EnvVelY;
            p97.PosX = p97.PosX + (v108 * p97.DirX + p97.EnvVelX) * AccumulatedDT;
            p97.PosY = p97.PosY + v109 * AccumulatedDT;
            local BasePosition = p97.BasePosition;
            VisualPart.Position = UDim2.new(BasePosition.X.Scale, BasePosition.X.Offset + p97.PosX, BasePosition.Y.Scale, BasePosition.Y.Offset + p97.PosY);
            local v110 = nil;

            if p97._staticImgRotSpeed then
                v110 = p97._staticImgRotSpeed;
            elseif Graphs.ImgRotSpeed then
                v110 = Graph.QueryPointsWithTime(v107, Graphs.ImgRotSpeed, Seeds.ImgRotSpeed);
            end;

            if v110 then
                local v111;

                if p97.RotMode == "Speed" then
                    p97.AccRot = p97.AccRot + v110 * AccumulatedDT;
                    v111 = p97.InitialRotation + p97.AccRot;
                else
                    v111 = p97.InitialRotation + v110;
                end;

                if v111 ~= p97._lastRotation then
                    VisualPart.Rotation = v111;
                    p97._lastRotation = v111;
                end;
            end;

            if (p97._staticSizeScaleX or Graphs.SizeScaleX or (p97._staticSizeScaleY or Graphs.SizeScaleY)) and not p97.SkipSize then
                local v112 = p97._staticSizeScaleX or (Graphs.SizeScaleX and (Graph.QueryPointsWithTime(v107, Graphs.SizeScaleX, Seeds.SizeScaleX) or 1) or 1);
                local v113 = p97._staticSizeScaleY or (Graphs.SizeScaleY and (Graph.QueryPointsWithTime(v107, Graphs.SizeScaleY, Seeds.SizeScaleY) or 1) or 1);

                if v112 ~= p97._lastSizeX or v113 ~= p97._lastSizeY then
                    local BaseSize = p97.BaseSize;
                    VisualPart.Size = UDim2.new(BaseSize.X.Scale * v112, BaseSize.X.Offset * v112, BaseSize.Y.Scale * v113, BaseSize.Y.Offset * v113);
                    p97._lastSizeX = v112;
                    p97._lastSizeY = v113;
                end;
            end;

            if Graphs.ImageTransparency and not p97.SkipTransparency then
                VisualPart.ImageTransparency = Graph.QueryPointsWithTime(v107, Graphs.ImageTransparency, Seeds.ImageTransparency);
            end;

            if Graphs.BackgroundTransparency and not p97.SkipTransparency then
                VisualPart.BackgroundTransparency = Graph.QueryPointsWithTime(v107, Graphs.BackgroundTransparency, Seeds.BackgroundTransparency);
            end;

            if Graphs.ImageColor3 and not p97.SkipColor then
                VisualPart.ImageColor3 = Graph.QueryColorPointWithTime(v107, Graphs.ImageColor3);
            end;

            if Graphs.BackgroundColor3 and not p97.SkipColor then
                VisualPart.BackgroundColor3 = Graph.QueryColorPointWithTime(v107, Graphs.BackgroundColor3);
            end;
        end;

        applyFlipbookFrame(p97, v104);

        return math_min_ret >= 1 and (LifeTime <= v104 or v104 <= 0);
    end;

    function u1._refreshImageLabelAnimateNonSpatial(p114, p115, p116) -- Line: 543
        -- upvalues: Range (ref), gatherFlipbookDecals (copy), Graph (ref)
        if not p116 then
            return;
        end;

        local v117 = p116.ImgSpreadAngle or 0;
        local v118 = (p116.ImgEmissionAngle or 90) + (math.random() * 2 - 1) * v117;
        local math_rad_ret = math.rad(v118);
        local math_cos_ret = math.cos(math_rad_ret);
        local v119 = -math.sin(math_rad_ret);
        p115.DirX = math_cos_ret;
        p115.DirY = v119;

        if p116.ImgAcceleration then
            p115.AccelX = p116.ImgAcceleration.X;
            p115.AccelY = p116.ImgAcceleration.Y;
        end;

        if p116.ImgDrag ~= nil then
            p115.Drag = p116.ImgDrag;
        end;

        if p116.ImgPosition then
            p115.BasePosition = p116.ImgPosition;
        end;

        if p116.ImgSizeUDim then
            p115.BaseSize = p116.ImgSizeUDim;
        end;

        if p116.ImgRotMode then
            p115.RotMode = p116.ImgRotMode;
        end;

        if p116.ImgRotRange then
            p115.InitialRotation = Range.RandomValueFromRange(p116.ImgRotRange);
        end;

        if p116.ImgFlipbookSource then
            p115.FlipbookSource = p116.ImgFlipbookSource;
        end;

        if p116.ImgFlipbookMode then
            p115.FlipbookMode = p116.ImgFlipbookMode;
        end;

        if p116.ImgFlipbookFramerate then
            p115.FlipbookFramerate = Range.RandomValueFromRange(p116.ImgFlipbookFramerate);
        end;

        if p116.ImgFlipbookReverse ~= nil then
            p115.FlipbookReverse = p116.ImgFlipbookReverse;
        end;

        if p116.ImgGridCols then
            p115.GridCols = p116.ImgGridCols;
        end;

        if p116.ImgGridRows then
            p115.GridRows = p116.ImgGridRows;
        end;

        if p116.SheetSize ~= nil then
            p115.SheetSize = p116.SheetSize;
        end;

        if p116.ImageFlipbooks then
            p115.FlipbookDecals = gatherFlipbookDecals(p116.ImageFlipbooks);
        end;

        if p116.ImgTimescale and p115.Graphs then
            p115.Graphs.Timescale = p116.ImgTimescale;
            p115.Seeds.Timescale = Graph.GenerateSeed(p116.ImgTimescale);
        end;
    end;
end;