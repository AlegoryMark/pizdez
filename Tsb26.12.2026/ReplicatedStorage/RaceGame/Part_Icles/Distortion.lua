-- ModuleScript: Distortion
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Distortion

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Graph = require(script.Parent.Graph);
local Fade = require(script.Parent.Container.Fade);
local Range = require(script.Parent.Range);
local PartConstants = require(script.Parent.PartConstants);
local script_Canvas = require(script.Canvas);
local Log = require(script.Parent.Log);
local u1 = {
    Ripple = 1,
    Wave = 2,
    Noise = 3,
    Bulge = 4,
    Pinch = 5
};
local u2 = false;

return function(u3) -- Line: 38
    -- upvalues: Graph (copy), u1 (copy), RunService (copy), u2 (ref), Log (copy), Range (copy), Fade (copy), PartConstants (copy), script_Canvas (copy)
    function u3._isDistortion(p4) -- Line: 40
        local v5 = p4:IsA("BasePart") and p4:GetAttribute("IsDistortion") == true;

        return v5;
    end;

    local function buildPData(p6, p7, p8, p9) -- Line: 44
        -- upvalues: Graph (ref), u1 (ref)
        local v10 = {
            Amplitude = Graph.GenerateSeed(p7.Amplitude),
            Transparency = Graph.GenerateSeed(p7.Transparency),
            Timescale = Graph.GenerateSeed(p7.Timescale)
        };
        local v11 = Graph.InitialEffectiveElapsed(p7.Timescale, v10.Timescale, p8);
        local v12 = p7.Speed or 3;
        local v13 = {
            Type = "Distortion",
            VisualPart = nil,
            CurrentStep = -1,
            PartLife = 0,
            Events = p7.Events,
            StartTime = os.clock(),
            TotalKeyFrames = math.max(1, p7.TotalKeyFrames),
            LifeTime = p8,
            _sourceItem = p6,
            Graphs = {
                Amplitude = p7.Amplitude,
                Transparency = p7.Transparency,
                Timescale = p7.Timescale
            },
            Seeds = v10,
            _effectiveElapsed = v11,
            _kindId = u1[p7.FieldKind] or 1,
            _wavelength = math.max(p7.Wavelength or 1.5, 0.02),
            _speed = v12,
            _dirRad = math.rad(p7.Direction or 0),
            _noiseScale = math.max(p7.NoiseScale or 2, 0.05),
            _lensRadius = math.max(p7.LensRadius or 1.5, 0.02),
            _screenCenter = p7.EpicenterMode == "ScreenCenter",
            _falloff = p7.Falloff or 0,
            _strength = p7.Strength or 1,
            _amplify = p7.Amplify or 0,
            _allowOver = p7.AllowOverdrive == true
        };
        local math_floor_ret = math.floor(p7.Resolution or 24);
        v13._resolution = math.clamp(math_floor_ret, 8, 96);
        v13._phase = v11 * v12 * 0.1;
        local v14 = math.random() * 100000;
        v13._noiseSeed = math.floor(v14);
        v13._lastOriginPos = p6.Position;
        local v15;

        if p9 then
            v15 = p9._containerDrive or nil;
        else
            v15 = nil;
        end;

        v13._drive = v15;

        if p9 then
            local v16;

            if p9.EventOriginResolver then
                v16 = p9.EventOriginResolver();
            else
                v16 = nil;
            end;

            local v17 = v16 or p9.EventOriginCF;

            if v17 then
                v13._originOverride = v17.Position;
            end;

            if p9._rigPlace then
                v13._parentPlace = p9._rigPlace.Position;
            end;
        end;

        return v13;
    end;

    function u3.EmitDistortion(p18, p19, p20, p21) -- Line: 96
        -- upvalues: RunService (ref), u2 (ref), Log (ref), Range (ref), buildPData (copy), u3 (copy)
        if not (p19 and p19.Parent) then
            return;
        end;

        if not RunService:IsClient() then
            if not u2 then
                u2 = true;
                Log.warn("[Part-Icles] Distortion ignored on the server (no screen).");
            end;

            return;
        end;

        local Data = p18:GetData(p19);

        if not Data then
            return;
        end;

        local v22 = Range.RandomValueFromRange(Data.Lifetime);
        local v23 = buildPData(p19, Data, v22 <= 0 and 0.001 or v22, p21);
        v23._parentLink = p20;
        u3._seedTsOverride(v23, p19);
        p18:_registerEmit(v23, p21);
    end;

    function u3.EmitDistortionAnimate(p24, p25, p26, p27) -- Line: 117
        -- upvalues: RunService (ref), Range (ref), buildPData (copy), u3 (copy)
        if not (p25 and p25.Parent) then
            return;
        end;

        if p24.ActiveAnimates[p25] then
            return;
        end;

        if not RunService:IsClient() then
            return;
        end;

        local Data = p24:GetData(p25);

        if not Data then
            return;
        end;

        local v28 = Range.RandomValueFromRange(Data.Lifetime);
        local v29 = buildPData(p25, Data, v28 <= 0 and 0.001 or v28, p27);
        v29._parentLink = p26;
        v29.IsAnimate = true;
        v29.AnimateItem = p25;
        u3._seedTsOverride(v29, p25);
        p24.ActiveAnimates[p25] = v29;
        p24:_registerEmit(v29, p27);
    end;

    function u3.UpdateDistortion(p30, p31, p32, p33) -- Line: 137
        -- upvalues: Graph (ref), Fade (ref), PartConstants (ref), script_Canvas (ref)
        local math_max_ret = math.max((p33 - p31.StartTime) / p31.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v34;

        if p31._tsOverride == nil or p33 >= (p31._tsOverrideUntil or 0) then
            v34 = p31.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p31.Graphs.Timescale, p31.Seeds.Timescale) or 1) or 1;
        else
            v34 = p31._tsOverride;
        end;

        local v35 = p32 * v34;
        local LifeTime = p31.LifeTime;
        local v36 = (p31._effectiveElapsed or 0) + (p31._timeFrozen and 0 or v35);
        local v37 = v36 < 0 and 0 or v36;

        if LifeTime < v37 then
            v37 = LifeTime;
        end;

        p31._effectiveElapsed = v37;

        if p31.TotalKeyFrames <= 0 then
            return true;
        end;

        local v38;

        if math_min_ret >= 1 then
            v38 = LifeTime <= v37 and true or v37 <= 0;
        else
            v38 = false;
        end;

        if v38 then
            return true;
        end;

        if not p31._timeFrozen then
            p31._phase = p31._phase + v35 * p31._speed * 0.1;
        end;

        local math_max_ret2 = math.max(v37 / LifeTime, 0);
        local v39 = math.min(math_max_ret2, 1) * p31.TotalKeyFrames;
        local math_floor_ret = math.floor(v39);

        if math_floor_ret ~= p31.CurrentStep then
            p31.CurrentStep = math_floor_ret;
            local v40 = math_floor_ret / p31.TotalKeyFrames;
            p31._curAmp = p31.Graphs.Amplitude and (Graph.QueryPointsWithTime(v40, p31.Graphs.Amplitude, p31.Seeds.Amplitude) or 0) or 0;
            local v41 = p31.Graphs.Transparency and Graph.QueryPointsWithTime(v40, p31.Graphs.Transparency, p31.Seeds.Transparency);
            local v42;

            if v41 then
                v42 = math.clamp(v41, 0, 10) or nil;
            else
                v42 = nil;
            end;

            p31._curTrans = v42;
            local v43 = Fade.of(p31._drive);

            if v43 ~= 0 then
                p31._curTrans = Fade.number(math.clamp(v41 or 0, 0, 1), v43);
            end;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return false;
        end;

        local v44 = 0.5;
        local v45 = 0.5;
        local v46 = 1;

        if not p31._screenCenter or p31._falloff > 0 then
            local _originOverride = p31._originOverride;

            if not _originOverride then
                local _parentLink = p31._parentLink;

                if _parentLink and _parentLink.Parent then
                    _originOverride = PartConstants.placeOnLink(_parentLink, p31._parentPlace);
                else
                    local _sourceItem = p31._sourceItem;
                    _originOverride = _sourceItem and (_sourceItem.Parent and _sourceItem.Position) or p31._lastOriginPos;
                end;
            end;

            p31._lastOriginPos = _originOverride;

            if p31._falloff > 0 then
                v46 = math.clamp(1 - (workspace_CurrentCamera.CFrame.Position - _originOverride).Magnitude / p31._falloff, 0, 1);
            end;

            if not p31._screenCenter then
                local v47, _ = workspace_CurrentCamera:WorldToViewportPoint(_originOverride);
                local ViewportSize = workspace_CurrentCamera.ViewportSize;
                v44 = v47.X / math.max(1, ViewportSize.X);
                v45 = 1 - v47.Y / math.max(1, ViewportSize.Y);
                v46 = v46 * math.clamp(v47.Z / 2, 0, 1);
            end;
        end;

        script_Canvas.accumulate(p31._kindId, (p31._curAmp or 0) * p31._strength * v46, p31._wavelength, p31._phase, p31._dirRad, p31._noiseScale, p31._lensRadius, v44, v45, p31._noiseSeed, p31._amplify, p31._allowOver, p31._curTrans, v46, p31._resolution);

        return false;
    end;

    function u3._refreshDistortionAnimate(p48, p49, p50) -- Line: 212
        -- upvalues: u1 (ref)
        p49.Link = nil;
        p49._kindId = u1[p50.FieldKind] or 1;
        p49._wavelength = math.max(p50.Wavelength or 1.5, 0.02);
        p49._speed = p50.Speed or 3;
        p49._dirRad = math.rad(p50.Direction or 0);
        p49._noiseScale = math.max(p50.NoiseScale or 2, 0.05);
        p49._lensRadius = math.max(p50.LensRadius or 1.5, 0.02);
        p49._screenCenter = p50.EpicenterMode == "ScreenCenter";
        p49._falloff = p50.Falloff or 0;
        p49._strength = p50.Strength or 1;
        p49._amplify = p50.Amplify or 0;
        p49._allowOver = p50.AllowOverdrive == true;
        local math_floor_ret = math.floor(p50.Resolution or 24);
        p49._resolution = math.clamp(math_floor_ret, 8, 96);
        p49._curAmp = nil;
        p49._curTrans = nil;
        p49.CurrentStep = -1;
    end;

    function u3._reseedDistortionPhase(p51, p52) -- Line: 231
        if p52._kindId == 1 or (p52._kindId == 4 or p52._kindId == 5) then
            p52._phase = (p52._effectiveElapsed or 0) * p52._speed * 0.1;
        end;
    end;
end;