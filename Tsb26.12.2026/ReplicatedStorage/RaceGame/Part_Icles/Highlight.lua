-- ModuleScript: Highlight
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Highlight

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Fade = require(script.Parent.Container.Fade);
local Range = require(script.Parent.Range);
local Pool = require(script.Parent.Pool);

return function(u1) -- Line: 20
    -- upvalues: Graph (copy), Fade (copy), Pool (copy), Range (copy)
    function u1.UpdateHighlight(p2, p3, p4, p5) -- Line: 22
        -- upvalues: Graph (ref), Fade (ref)
        local math_max_ret = math.max((p5 - p3.StartTime) / p3.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v6;

        if p3._tsOverride == nil or p5 >= (p3._tsOverrideUntil or 0) then
            v6 = p3.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p3.Graphs.Timescale, p3.Seeds.Timescale) or 1) or 1;
        else
            v6 = p3._tsOverride;
        end;

        local LifeTime = p3.LifeTime;
        local v7 = (p3._effectiveElapsed or 0) + (p3._timeFrozen and 0 or p4 * v6);
        local v8 = v7 < 0 and 0 or v7;

        if LifeTime < v8 then
            v8 = LifeTime;
        end;

        p3._effectiveElapsed = v8;

        if not (p3.VisualPart and p3.VisualPart.Parent) then
            return true;
        end;

        if p3.TotalKeyFrames <= 0 then
            return true;
        end;

        local math_max_ret2 = math.max(v8 / LifeTime, 0);
        local v9 = math.min(math_max_ret2, 1) * p3.TotalKeyFrames;
        local math_floor_ret = math.floor(v9);

        if math_floor_ret ~= p3.CurrentStep then
            p3.CurrentStep = math_floor_ret;
            local v10 = p3.CurrentStep / p3.TotalKeyFrames;

            if p3.Graphs.HLFillColor and not p3.SkipColor then
                p3.VisualPart.FillColor = Graph.QueryColorPointWithTime(v10, p3.Graphs.HLFillColor);
            end;

            local v11 = Fade.of(p3._drive);
            local v12 = v11 ~= 0 and true or p3._hlFaded;
            p3._hlFaded = v11 ~= 0;

            if (p3.Graphs.HLFillTransparency or v12) and not p3.SkipTransparency then
                local _fillBase = p3._fillBase;

                if p3.Graphs.HLFillTransparency then
                    _fillBase = Graph.QueryPointsWithTime(v10, p3.Graphs.HLFillTransparency, p3.Seeds.HLFillTransparency);
                end;

                p3.VisualPart.FillTransparency = Fade.number(_fillBase, v11);
            end;

            if p3.Graphs.HLOutlineColor and not p3.SkipColor then
                p3.VisualPart.OutlineColor = Graph.QueryColorPointWithTime(v10, p3.Graphs.HLOutlineColor);
            end;

            if (p3.Graphs.HLOutlineTransparency or v12) and not p3.SkipTransparency then
                local _outlineBase = p3._outlineBase;

                if p3.Graphs.HLOutlineTransparency then
                    _outlineBase = Graph.QueryPointsWithTime(v10, p3.Graphs.HLOutlineTransparency, p3.Seeds.HLOutlineTransparency);
                end;

                p3.VisualPart.OutlineTransparency = Fade.number(_outlineBase, v11);
            end;
        end;

        return math_min_ret >= 1 and (LifeTime <= v8 or v8 <= 0);
    end;

    local function _resolveAdornee(p13, p14, p15) -- Line: 82
        if p13.Adornee then
            return p13.Adornee;
        end;

        if p15 then
            if p15:IsA("BasePart") or p15:IsA("Model") then
                return p15;
            end;

            if p15:IsA("Attachment") then
                local Parent = p15.Parent;

                if Parent and (Parent:IsA("BasePart") or Parent:IsA("Model")) then
                    return Parent;
                end;
            end;
        end;

        local Adornee = p14.Adornee;

        if Adornee then
            return Adornee;
        end;

        local Parent = p14.Parent;

        if Parent and (Parent:IsA("BasePart") or Parent:IsA("Model")) then
            return Parent;
        end;

        return nil;
    end;

    function u1.EmitHighlight(p16, p17, p18, p19) -- Line: 98
        -- upvalues: Pool (ref), _resolveAdornee (copy), Range (ref), Graph (ref), Fade (ref), u1 (copy)
        if not (p17 and p17.Parent) then
            return;
        end;

        local EmitData = p16:GetEmitData(p17, p19);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v20 = Pool.acquireOrClone(EmitData.RenderTemplate, "Highlight", EmitData.Pool);
        v20.Archivable = false;
        v20.Enabled = true;

        if EmitData.HLDepthMode then
            v20.DepthMode = EmitData.HLDepthMode;
        end;

        v20.Adornee = _resolveAdornee(EmitData, p17, p18);
        local v21 = EmitData.EmitParent or (p18 or p16:GetFolder());
        local v22 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v23 = v22 <= 0 and 0.001 or v22;
        local v24 = EmitData.HLFillTransparency and (Graph.GenerateSeed(EmitData.HLFillTransparency) or {}) or {};
        local v25 = EmitData.HLOutlineTransparency and (Graph.GenerateSeed(EmitData.HLOutlineTransparency) or {}) or {};
        local v26 = Graph.GenerateSeed(EmitData.HLTimescale);

        if EmitData.HLFillColor then
            v20.FillColor = Graph.QueryColorPointWithTime(0, EmitData.HLFillColor);
        end;

        if EmitData.HLFillTransparency then
            v20.FillTransparency = Graph.QueryPointsWithTime(0, EmitData.HLFillTransparency, v24);
        end;

        if EmitData.HLOutlineColor then
            v20.OutlineColor = Graph.QueryColorPointWithTime(0, EmitData.HLOutlineColor);
        end;

        if EmitData.HLOutlineTransparency then
            v20.OutlineTransparency = Graph.QueryPointsWithTime(0, EmitData.HLOutlineTransparency, v25);
        end;

        local v27;

        if p19 then
            v27 = p19._containerDrive;
        else
            v27 = p19;
        end;

        local FillTransparency = v20.FillTransparency;
        local OutlineTransparency = v20.OutlineTransparency;

        if v27 then
            v20.FillTransparency = Fade.number(FillTransparency, v27.transparency);
            v20.OutlineTransparency = Fade.number(OutlineTransparency, v27.transparency);
        end;

        v20.Parent = v21;
        local v28 = {
            Type = "Highlight",
            CurrentStep = 0,
            VisualPart = v20,
            Events = EmitData.Events,
            StartTime = os.clock(),
            TotalKeyFrames = math.max(1, EmitData.TotalKeyFrames),
            LifeTime = v23,
            PartLife = EmitData.PartLife or 0,
            Graphs = {
                HLFillColor = EmitData.HLFillColor,
                HLFillTransparency = EmitData.HLFillTransparency,
                HLOutlineColor = EmitData.HLOutlineColor,
                HLOutlineTransparency = EmitData.HLOutlineTransparency,
                Timescale = EmitData.HLTimescale
            },
            Seeds = {
                HLFillTransparency = v24,
                HLOutlineTransparency = v25,
                Timescale = v26
            },
            _effectiveElapsed = Graph.InitialEffectiveElapsed(EmitData.HLTimescale, v26, v23),
            _sourceItem = p17,
            _drive = v27,
            _fillBase = FillTransparency,
            _outlineBase = OutlineTransparency
        };
        local v29;

        if v27 == nil then
            v29 = false;
        else
            v29 = v27.transparency ~= 0;
        end;

        v28._hlFaded = v29;

        if Fade.fading(v27) then
            v28._noPool = true;
        end;

        u1._seedTsOverride(v28, p17);

        if EmitData.Pool ~= false then
            v28._sourceRT = EmitData.RenderTemplate;
            v28._poolKind = "Highlight";
        end;

        p16:_registerEmit(v28, p19);
    end;

    function u1.EmitHighlightAnimate(p30, p31, p32, p33) -- Line: 174
        -- upvalues: _resolveAdornee (copy), Range (ref), Graph (ref), u1 (copy)
        if not (p31 and p31.Parent) then
            return;
        end;

        if p30.ActiveAnimates[p31] then
            return;
        end;

        local EmitData = p30:GetEmitData(p31, p33);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local RenderTemplate = EmitData.RenderTemplate;
        local v34 = {
            FillColor = RenderTemplate.FillColor,
            FillTransparency = RenderTemplate.FillTransparency,
            OutlineColor = RenderTemplate.OutlineColor,
            OutlineTransparency = RenderTemplate.OutlineTransparency,
            DepthMode = RenderTemplate.DepthMode,
            Adornee = RenderTemplate.Adornee,
            Enabled = RenderTemplate.Enabled
        };
        RenderTemplate.Enabled = true;

        if EmitData.HLDepthMode then
            RenderTemplate.DepthMode = EmitData.HLDepthMode;
        end;

        RenderTemplate.Adornee = _resolveAdornee(EmitData, p31, p32);
        local v35 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v36 = v35 <= 0 and 0.001 or v35;
        local v37 = EmitData.HLFillTransparency and (Graph.GenerateSeed(EmitData.HLFillTransparency) or {}) or {};
        local v38 = EmitData.HLOutlineTransparency and (Graph.GenerateSeed(EmitData.HLOutlineTransparency) or {}) or {};
        local v39 = Graph.GenerateSeed(EmitData.HLTimescale);
        local v40 = {
            Type = "Highlight",
            CurrentStep = 0,
            IsAnimate = true,
            VisualPart = RenderTemplate,
            Events = EmitData.Events,
            StartTime = os.clock(),
            TotalKeyFrames = math.max(1, EmitData.TotalKeyFrames),
            LifeTime = v36,
            PartLife = EmitData.PartLife or 0,
            AnimateItem = p31,
            HighlightSnapshot = v34,
            Graphs = {
                HLFillColor = EmitData.HLFillColor,
                HLFillTransparency = EmitData.HLFillTransparency,
                HLOutlineColor = EmitData.HLOutlineColor,
                HLOutlineTransparency = EmitData.HLOutlineTransparency,
                Timescale = EmitData.HLTimescale
            },
            Seeds = {
                HLFillTransparency = v37,
                HLOutlineTransparency = v38,
                Timescale = v39
            },
            _effectiveElapsed = Graph.InitialEffectiveElapsed(EmitData.HLTimescale, v39, v36),
            _sourceItem = p31
        };
        u1._seedTsOverride(v40, p31);
        p30.ActiveAnimates[p31] = v40;
        p30:_registerEmit(v40, p33);
    end;
end;