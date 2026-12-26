-- ModuleScript: PointLight
-- Path: ReplicatedStorage/RaceGame/Part_Icles/PointLight

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Range = require(script.Parent.Range);
local Pool = require(script.Parent.Pool);
local VisualHost = require(script.Parent.VisualHost);
local NestedEmit = require(script.Parent.NestedEmit);
local PartConstants = require(script.Parent.PartConstants);
local Fade = require(script.Parent.Container.Fade);

return function(u1) -- Line: 21
    -- upvalues: NestedEmit (copy), PartConstants (copy), VisualHost (copy), Graph (copy), Fade (copy), Pool (copy), Range (copy)
    function u1._rideHost(p2, p3, p4, p5) -- Line: 23
        -- upvalues: NestedEmit (ref), PartConstants (ref), VisualHost (ref)
        local v6 = p3.EmitParent or (NestedEmit.cloneOfHolder(p2, p5) or p4);

        if v6 then
            return v6, nil;
        end;

        local Parent = p2.Parent;

        if not (Parent and (Parent:IsA("BasePart") or Parent:IsA("Attachment"))) then
            return Parent, nil;
        end;

        local v7, v8 = PartConstants.playOrigin(PartConstants.resolveLinkCFrame(Parent), p5);

        if v8 then
            v7 = nil;
        end;

        local v9 = VisualHost.acquireCarrier(Parent, v7);

        return v9, v9;
    end;

    function u1._partOfHost(p10, p11) -- Line: 39
        if not (p10 and p10:IsA("Model")) then
            return p10, nil;
        end;

        local v12 = nil;

        for _, child in ipairs(p10:GetChildren()) do
            if child:IsA("BasePart") then
                v12 = v12 or {};
                v12[#v12 + 1] = child;
            end;
        end;

        if not v12 then
            return p10, nil;
        end;

        if p11 and p10:GetAttribute("_lightningBolt") then
            return v12[1], v12;
        end;

        return v12[math.ceil(#v12 / 2)], nil;
    end;

    function u1.UpdatePointLight(p13, p14, p15, p16) -- Line: 53
        -- upvalues: Graph (ref), Fade (ref)
        local math_max_ret = math.max((p16 - p14.StartTime) / p14.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v17;

        if p14._tsOverride == nil or p16 >= (p14._tsOverrideUntil or 0) then
            v17 = p14.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p14.Graphs.Timescale, p14.Seeds.Timescale) or 1) or 1;
        else
            v17 = p14._tsOverride;
        end;

        local LifeTime = p14.LifeTime;
        local v18 = (p14._effectiveElapsed or 0) + (p14._timeFrozen and 0 or p15 * v17);
        local v19 = v18 < 0 and 0 or v18;

        if LifeTime < v19 then
            v19 = LifeTime;
        end;

        p14._effectiveElapsed = v19;

        if not (p14.VisualPart and p14.VisualPart.Parent) then
            return true;
        end;

        if p14.TotalKeyFrames <= 0 then
            return true;
        end;

        local math_max_ret2 = math.max(v19 / LifeTime, 0);
        local v20 = math.min(math_max_ret2, 1) * p14.TotalKeyFrames;
        local math_floor_ret = math.floor(v20);

        if math_floor_ret ~= p14.CurrentStep then
            p14.CurrentStep = math_floor_ret;
            local v21 = p14.CurrentStep / p14.TotalKeyFrames;
            local v22 = nil;
            local v23 = nil;
            local v24 = nil;
            local v25;

            if p14.Graphs.PLRange then
                v25 = Graph.QueryPointsWithTime(v21, p14.Graphs.PLRange, p14.Seeds.PLRange);
                p14.VisualPart.Range = v25;
            else
                v25 = nil;
            end;

            local v26 = Fade.of(p14._drive);

            if (p14.Graphs.PLBrightness or (v26 ~= 0 or p14._lightFaded)) and not p14.SkipTransparency then
                local _lightBase = p14._lightBase;

                if p14.Graphs.PLBrightness then
                    _lightBase = Graph.QueryPointsWithTime(v21, p14.Graphs.PLBrightness, p14.Seeds.PLBrightness);
                end;

                v22 = Fade.light(_lightBase, v26);
                p14._lightFaded = v26 ~= 0;
                p14.VisualPart.Brightness = v22;
            end;

            if p14.Graphs.PLColor and not p14.SkipColor then
                v23 = Graph.QueryColorPointWithTime(v21, p14.Graphs.PLColor);
                p14.VisualPart.Color = v23;
            end;

            if p14._hasCone and p14.Graphs.PLAngle then
                v24 = Graph.QueryPointsWithTime(v21, p14.Graphs.PLAngle, p14.Seeds.PLAngle);
                p14.VisualPart.Angle = v24;
            end;

            local _extraLights = p14._extraLights;

            if _extraLights then
                for i = 1, #_extraLights do
                    local v27 = _extraLights[i];

                    if v25 then
                        v27.Range = v25;
                    end;

                    if v22 then
                        v27.Brightness = v22;
                    end;

                    if v23 then
                        v27.Color = v23;
                    end;

                    local v28;

                    if v24 then
                        v27.Angle = v24;
                        v28 = i;
                    else
                        v28 = i;
                    end;
                end;
            end;
        end;

        return math_min_ret >= 1 and (LifeTime <= v19 or v19 <= 0);
    end;

    function u1.EmitPointLight(p29, p30, p31, p32) -- Line: 123
        -- upvalues: Pool (ref), u1 (copy), Range (ref), Graph (ref), Fade (ref), NestedEmit (ref)
        if not (p30 and p30.Parent) then
            return;
        end;

        local EmitData = p29:GetEmitData(p30, p32);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v33 = Pool.acquireOrClone(EmitData.RenderTemplate, "PointLight", EmitData.Pool);
        v33.Archivable = false;
        v33.Enabled = true;

        if EmitData.Shadows ~= nil then
            v33.Shadows = EmitData.Shadows;
        end;

        local v34, v35 = u1._rideHost(p30, EmitData, p31, p32);
        local v36, v37 = u1._partOfHost(v34, true);
        local v38 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v39 = v38 <= 0 and 0.001 or v38;
        local v40 = EmitData.PLRange and (Graph.GenerateSeed(EmitData.PLRange) or {}) or {};
        local v41 = EmitData.PLBrightness and (Graph.GenerateSeed(EmitData.PLBrightness) or {}) or {};
        local v42 = EmitData.PLAngle and (Graph.GenerateSeed(EmitData.PLAngle) or {}) or {};
        local v43 = Graph.GenerateSeed(EmitData.PLTimescale);

        if EmitData.PLRange then
            v33.Range = Graph.QueryPointsWithTime(0, EmitData.PLRange, v40);
        end;

        if EmitData.PLBrightness then
            v33.Brightness = Graph.QueryPointsWithTime(0, EmitData.PLBrightness, v41);
        end;

        local v44;

        if p32 then
            v44 = p32._containerDrive;
        else
            v44 = p32;
        end;

        local Brightness = v33.Brightness;

        if v44 then
            v33.Brightness = Fade.light(Brightness, v44.transparency);
        end;

        if EmitData.PLColor then
            v33.Color = Graph.QueryColorPointWithTime(0, EmitData.PLColor);
        end;

        local v45 = v33:IsA("SpotLight") or v33:IsA("SurfaceLight");

        if v45 then
            if EmitData.PLFace then
                v33.Face = EmitData.PLFace;
            end;

            if EmitData.PLAngle then
                v33.Angle = Graph.QueryPointsWithTime(0, EmitData.PLAngle, v42);
            end;
        end;

        v33.Parent = v36;
        local v46;

        if v37 and #v37 > 1 then
            v33.Archivable = true;
            v46 = table.create(#v37 - 1);

            for i = 2, #v37 do
                local v47 = v33:Clone();
                v47.Archivable = false;
                v47.Parent = v37[i];
                v46[i - 1] = v47;
                local _ = i;
            end;

            v33.Archivable = false;
        else
            v46 = nil;
        end;

        local v48 = {
            Type = "PointLight",
            CurrentStep = 0,
            _carrier = v35,
            _hasCone = v45,
            VisualPart = v33,
            Events = EmitData.Events,
            StartTime = os.clock(),
            TotalKeyFrames = math.max(1, EmitData.TotalKeyFrames),
            LifeTime = v39,
            PartLife = EmitData.PartLife or 0,
            Graphs = {
                PLRange = EmitData.PLRange,
                PLBrightness = EmitData.PLBrightness,
                PLColor = EmitData.PLColor,
                PLAngle = EmitData.PLAngle,
                Timescale = EmitData.PLTimescale
            },
            Seeds = {
                PLRange = v40,
                PLBrightness = v41,
                PLAngle = v42,
                Timescale = v43
            },
            _effectiveElapsed = Graph.InitialEffectiveElapsed(EmitData.PLTimescale, v43, v39),
            _sourceItem = p30,
            _extraLights = v46,
            _drive = v44,
            _lightBase = Brightness
        };
        local v49;

        if v44 == nil then
            v49 = false;
        else
            v49 = v44.transparency ~= 0;
        end;

        v48._lightFaded = v49;

        if Fade.fading(v44) then
            v48._noPool = true;
        end;

        v48._parentAlive = NestedEmit.parentAliveFor(EmitData, p32);
        u1._seedTsOverride(v48, p30);

        if EmitData.Pool ~= false then
            v48._sourceRT = EmitData.RenderTemplate;
            v48._poolKind = "PointLight";
        end;

        p29:_registerEmit(v48, p32);
    end;
end;