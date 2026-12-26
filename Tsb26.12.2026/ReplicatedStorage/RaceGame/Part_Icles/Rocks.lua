-- ModuleScript: Rocks
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Rocks

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Fade = require(script.Parent.Container.Fade);
local Range = require(script.Parent.Range);
local Pool = require(script.Parent.Pool);
local Events = require(script.Parent.Events);
local NestedEmit = require(script.Parent.NestedEmit);
local Particles = require(script.Parent.Particles);
local script_Trajectory = require(script.Trajectory);
local script_PDataBuilder = require(script.PDataBuilder);
local CFrame_new_ret = CFrame.new(1000000000, 1000000000, 1000000000);
local u1 = setmetatable({}, {
    __mode = "k"
});

return function(u2) -- Line: 42
    -- upvalues: Pool (copy), CFrame_new_ret (copy), u1 (copy), Graph (copy), Fade (copy), Events (copy), script_Trajectory (copy), Range (copy), script_PDataBuilder (copy), Particles (copy), NestedEmit (copy)
    function u2._isRocks(p3) -- Line: 44
        local v4 = p3:IsA("BasePart") and p3:GetAttribute("IsRocks") == true;

        return v4;
    end;

    local function buildChunk(p5) -- Line: 48
        -- upvalues: Pool (ref)
        local v6 = Pool.copyBare(p5);
        v6.Anchored = true;
        v6.CanCollide = false;
        v6.CanQuery = false;
        v6.CanTouch = false;
        v6.Massless = false;
        v6.Locked = true;
        v6.Archivable = false;
        v6.CastShadow = true;
        v6.Transparency = 0;

        return v6, v6:FindFirstChildWhichIsA("Decal") or v6:FindFirstChildWhichIsA("Texture");
    end;

    local function chunkCapFor(p7) -- Line: 63
        local math_floor_ret = math.floor((p7.ChunkCount and p7.ChunkCount.Max or 10) + 0.5);

        return math.clamp(math_floor_ret, 1, 32);
    end;

    local function buildRig(p8) -- Line: 67
        -- upvalues: Pool (ref), CFrame_new_ret (ref), u1 (ref)
        local math_floor_ret = math.floor((p8.ChunkCount and (p8.ChunkCount.Max or 10) or 10) + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 32);
        local Model = Instance.new("Model");
        Model.Name = "RockBurst";
        Model.Archivable = false;
        local v9 = {
            chunkCap = math_clamp_ret,
            parts = table.create(math_clamp_ret),
            decals = table.create(math_clamp_ret),
            baseSize = table.create(math_clamp_ret),
            halfExt = table.create(math_clamp_ret),
            bounciness = table.create(math_clamp_ret),
            gravity = table.create(math_clamp_ret),
            friction = table.create(math_clamp_ret),
            launchVel = table.create(math_clamp_ret),
            launchAng = table.create(math_clamp_ret),
            spawnPos = table.create(math_clamp_ret),
            spawnRot = table.create(math_clamp_ret),
            trajs = table.create(math_clamp_ret),
            touched = table.create(math_clamp_ret),
            hitDone = table.create(math_clamp_ret),
            writeCFs = table.create(math_clamp_ret)
        };

        for i = 1, math_clamp_ret do
            local v10 = Pool.copyBare(p8.RenderTemplate);
            v10.Anchored = true;
            v10.CanCollide = false;
            v10.CanQuery = false;
            v10.CanTouch = false;
            v10.Massless = false;
            v10.Locked = true;
            v10.Archivable = false;
            v10.CastShadow = true;
            v10.Transparency = 0;
            local v11 = v10:FindFirstChildWhichIsA("Decal") or v10:FindFirstChildWhichIsA("Texture");
            v10.Name = "Chunk" .. i;
            v10.CFrame = CFrame_new_ret;
            v10.Parent = Model;
            v9.parts[i] = v10;
            v9.decals[i] = v11;
            v9.baseSize[i] = v10.Size;
            v9.writeCFs[i] = CFrame_new_ret;
            local _ = i;
        end;

        u1[Model] = v9;

        return Model, v9;
    end;

    local function acquireRocks(p12) -- Line: 104
        -- upvalues: Pool (ref), u1 (ref), buildRig (copy)
        local math_floor_ret = math.floor((p12.ChunkCount and (p12.ChunkCount.Max or 10) or 10) + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 32);
        local u13 = p12.Pool ~= false and Pool.acquire(p12.RenderTemplate, "Rocks");

        if u13 then
            local v14 = u1[u13];

            if v14 and (v14.chunkCap == math_clamp_ret and (v14.parts[1] and v14.parts[1].Parent == u13)) then
                u13:SetAttribute("_PartIcleEmit", true);

                return u13, v14;
            end;

            pcall(function() -- Line: 114
                -- upvalues: u13 (copy)
                u13:Destroy();
            end);
        end;

        local v15, v16 = buildRig(p12);
        v15:SetAttribute("_PartIcleEmit", true);

        return v15, v16;
    end;

    local function writeVisuals(p17, p18) -- Line: 122
        -- upvalues: Graph (ref), Fade (ref)
        local Graphs = p17.Graphs;
        local Seeds = p17.Seeds;
        local v19 = Graphs.Transparency and (Graph.QueryPointsWithTime(p18, Graphs.Transparency, Seeds.Transparency) or 0) or 0;

        if p17.SkipTransparency then
            v19 = p17._curTrans or v19;
        end;

        local v20 = Graphs.Brightness and (Graph.QueryPointsWithTime(p18, Graphs.Brightness, Seeds.Brightness) or 1) or 1;
        local v21;

        if Graphs.Color and not p17.SkipColor then
            local v22 = Graph.QueryColorPointWithTime(p18, Graphs.Color);
            v21 = Color3.new(math.min(v22.R * v20, 1), math.min(v22.G * v20, 1), (math.min(v22.B * v20, 1)));
        else
            v21 = nil;
        end;

        local v23 = Graphs.Scale and Graph.QueryPointsWithTime(p18, Graphs.Scale, Seeds.Scale);
        local _rig = p17._rig;
        local v24;

        if v23 then
            v24 = v23 ~= p17._curScale;
        else
            v24 = v23;
        end;

        if v23 then
            p17._curScale = v23;
        end;

        p17._curTrans = v19;
        local v25 = Fade.number(v19, Fade.of(p17._drive));

        for i = 1, _rig.chunkCap do
            local v26 = _rig.parts[i];
            v26.Transparency = v25;

            if v21 then
                v26.Color = v21;
            end;

            local v27 = _rig.decals[i];

            if v27 then
                v27.Transparency = v25;

                if v21 then
                    v27.Color3 = v21;
                end;
            end;

            local v28;

            if v24 then
                v26.Size = _rig.baseSize[i] * math.max(v23, 0.01);
                v28 = i;
            else
                v28 = i;
            end;
        end;
    end;

    local function buildRockParams(u29, p30) -- Line: 153
        -- upvalues: Events (ref)
        local u31 = Events.makeHitParams(p30);
        u31.RespectCanCollide = true;
        pcall(function() -- Line: 156
            -- upvalues: u31 (copy), u29 (copy)
            u31:AddToFilter(u29:GetFolder());
            u31:AddToFilter(u29:GetPoolFolder());
        end);
        p30._rockParams = u31;

        function p30._raycastFn(p32, p33) -- Line: 161
            -- upvalues: u31 (copy)
            return workspace:Raycast(p32, p33, u31);
        end;
    end;

    local function buildTrajectories(p34, p35) -- Line: 166
        -- upvalues: script_Trajectory (ref)
        local _rig = p34._rig;
        local _raycastFn = p34._raycastFn;
        local v36 = p34._curScale or 1;
        local v37 = p34._trajBuilt + 1;
        local math_min_ret = math.min(p34._chunkCount, p34._trajBuilt + p35);

        for i = v37, math_min_ret do
            local v38 = script_Trajectory.build(_rig.spawnPos[i], _rig.launchVel[i], _rig.spawnRot[i], _rig.launchAng[i], _rig.halfExt[i], v36, _rig.gravity[i], _rig.bounciness[i], _rig.friction[i], _raycastFn);
            _rig.trajs[i] = v38;

            if v38.impactT and v38.impactT < p34._firstImpactT then
                p34._firstImpactT = v38.impactT;
                p34._firstHitInfo = v38.hit;
            end;

            local v39;

            if v38.restT == (1 / 0) then
                p34._trajAnyEndless = true;
                v39 = i;
            elseif v38.restT > p34._trajMaxRest then
                p34._trajMaxRest = v38.restT;
                v39 = i;
            else
                v39 = i;
            end;
        end;

        p34._trajBuilt = math_min_ret;

        if p34._chunkCount <= math_min_ret then
            p34._maxRestT = p34._trajMaxRest > 0 and not p34._trajAnyEndless and (p34._trajMaxRest or (1 / 0)) or (1 / 0);
        end;
    end;

    local function startPhysics(p40, p41) -- Line: 192
        -- upvalues: buildRockParams (copy), script_Trajectory (ref), buildTrajectories (copy)
        buildRockParams(p40, p41);
        local _rig = p41._rig;
        p41._trajBuilt = 0;
        p41._firstImpactT = (1 / 0);
        p41._firstHitInfo = nil;
        p41._trajMaxRest = 0;
        p41._trajAnyEndless = false;
        p41._maxRestT = (1 / 0);
        p41._restWritten = false;
        p41._hitsPending = p41._hitPerChunk and (p41._chunkCount or 0) or 0;

        for i = 1, p41._chunkCount do
            _rig.trajs[i] = script_Trajectory.ballistic(_rig.spawnPos[i], _rig.launchVel[i], _rig.spawnRot[i], _rig.launchAng[i]);
            _rig.hitDone[i] = false;
            local _ = i;
        end;

        buildTrajectories(p41, 8);
    end;

    local function fireChunkHit(p42, p43, p44) -- Line: 210
        -- upvalues: Events (ref)
        local v45 = Events.makePayload(p42, p43, "OnHit", nil);
        v45.HitInstance = p44.Instance;
        v45.Other = p44.Instance;
        v45.HitPosition = p44.Position;
        v45.HitNormal = p44.Normal;
        Events.fire(p42, p43, "OnHit", p43.EventChainCtx, v45);
    end;

    function u2.EmitRocks(p46, p47, p48, p49) -- Line: 219
        -- upvalues: Range (ref), acquireRocks (copy), script_PDataBuilder (ref), u2 (copy), writeVisuals (copy), startPhysics (copy), Pool (ref), Particles (ref), NestedEmit (ref)
        if not (p47 and p47.Parent) then
            return;
        end;

        local EmitData = p46:GetEmitData(p47, p49);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v50 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v51, v52 = acquireRocks(EmitData);
        local v53 = script_PDataBuilder.build(p47, EmitData, v51, v52, v50 <= 0 and 0.001 or v50, p49, p48);
        u2._seedTsOverride(v53, p47);

        if EmitData.Pool ~= false then
            v53._sourceRT = EmitData.RenderTemplate;
            v53._poolKind = "Rocks";
        end;

        p46:_matteCarry(p49, v53, v52.parts);
        writeVisuals(v53, 0);
        v51.Parent = EmitData.EmitParent or p46:GetFolder();
        startPhysics(p46, v53);
        Pool.restoreTrails(v51, "Rocks");
        Particles.EnableEmit(v51, p46:_makeAliveCheck());
        v53._nestedAlive = { true };
        p46:_registerEmit(v53, p49);
        NestedEmit.walk(p46, EmitData.RenderTemplate, v51, v53._nestedAlive, p49);
    end;

    function u2.EmitRocksAnimate(p54, p55, p56, p57) -- Line: 247
        -- upvalues: Range (ref), buildRig (copy), script_PDataBuilder (ref), u2 (copy), writeVisuals (copy), startPhysics (copy), Particles (ref), NestedEmit (ref)
        if not (p55 and p55.Parent) then
            return;
        end;

        if p54.ActiveAnimates[p55] then
            return;
        end;

        local EmitData = p54:GetEmitData(p55, p57);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v58 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v59, v60 = buildRig(EmitData);
        v59:SetAttribute("_PartIcleEmit", true);
        local v61 = script_PDataBuilder.build(p55, EmitData, v59, v60, v58 <= 0 and 0.001 or v58, p57, p56);
        v61.IsAnimate = true;
        v61.AnimateItem = p55;
        v61._animateLink = p56;
        u2._seedTsOverride(v61, p55);
        writeVisuals(v61, 0);
        v59.Parent = EmitData.EmitParent or p54:GetFolder();
        startPhysics(p54, v61);
        Particles.EnableEmit(v59, p54:_makeAliveCheck());
        v61._nestedAlive = { true };
        p54.ActiveAnimates[p55] = v61;
        p54:_registerEmit(v61, p57);
        NestedEmit.walk(p54, EmitData.RenderTemplate, v59, v61._nestedAlive, p57);
    end;

    function u2.UpdateRocks(p62, p63, p64, p65) -- Line: 275
        -- upvalues: Graph (ref), buildTrajectories (copy), script_Trajectory (ref), Events (ref), writeVisuals (copy)
        local math_max_ret = math.max((p65 - p63.StartTime) / p63.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v66;

        if p63._tsOverride == nil or p65 >= (p63._tsOverrideUntil or 0) then
            v66 = p63.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p63.Graphs.Timescale, p63.Seeds.Timescale) or 1) or 1;
        else
            v66 = p63._tsOverride;
        end;

        local LifeTime = p63.LifeTime;
        local v67 = (p63._effectiveElapsed or 0) + (p63._timeFrozen and 0 or p64 * v66);
        local v68 = v67 < 0 and 0 or v67;

        if LifeTime < v68 then
            v68 = LifeTime;
        end;

        p63._effectiveElapsed = v68;
        local VisualPart = p63.VisualPart;

        if not (VisualPart and VisualPart.Parent) then
            return true;
        end;

        if p63.TotalKeyFrames <= 0 then
            return true;
        end;

        local v69;

        if math_min_ret >= 1 then
            v69 = LifeTime <= v68 and true or v68 <= 0;
        else
            v69 = false;
        end;

        if not v69 then
            local _rig = p63._rig;

            if p63._trajBuilt < p63._chunkCount then
                buildTrajectories(p63, 8);
            end;

            local v70 = p63._sinkOut and v68 / LifeTime > 0.85;

            if v68 < p63._maxRestT or (v70 or not p63._restWritten) then
                local v71;

                if v70 then
                    local v72 = (v68 / LifeTime - 0.85) / 0.15000000000000002;
                    v71 = v72 * v72;
                else
                    v71 = 0;
                end;

                for i = 1, p63._chunkCount do
                    local u73 = _rig.trajs[i];
                    local v74;

                    if u73 then
                        local v75 = script_Trajectory.evaluate(u73, v68, _rig.gravity[i]);

                        if v71 > 0 and u73.restT < v68 then
                            local v76 = _rig.baseSize[i];
                            local v77 = math.max(v76.X, v76.Y, v76.Z) * math.max(p63._curScale or 1, 0.01) * 1.5;
                            v75 = v75.Rotation + (v75.Position - (u73.restNormal or Vector3.new(0, 1, 0)) * (v77 * v71));
                        end;

                        _rig.writeCFs[i] = v75;

                        if p63._inheritFloor and (not _rig.touched[i] and (u73.impactT and (u73.impactT <= v68 and u73.hit))) then
                            _rig.touched[i] = true;
                            local u78 = _rig.parts[i];
                            pcall(function() -- Line: 318
                                -- upvalues: u78 (copy), u73 (copy)
                                u78.Material = u73.hit.Instance.Material;
                                u78.Color = u73.hit.Instance.Color;
                            end);
                            p63.SkipColor = true;
                            v74 = i;
                        else
                            v74 = i;
                        end;
                    else
                        v74 = i;
                    end;
                end;

                workspace:BulkMoveTo(_rig.parts, _rig.writeCFs, Enum.BulkMoveMode.FireCFrameChanged);
                local v79;

                if p63._maxRestT <= v68 then
                    v79 = not v70;
                else
                    v79 = false;
                end;

                p63._restWritten = v79;
            end;

            if p63.Events and p63.Events.OnHit then
                if p63._hitPerChunk then
                    if p63._hitsPending > 0 then
                        for i = 1, p63._chunkCount do
                            local v80 = _rig.trajs[i];
                            local v81;

                            if _rig.hitDone[i] or not (v80.impactT and (v80.hit and v80.impactT <= v68)) then
                                v81 = i;
                            else
                                _rig.hitDone[i] = true;
                                p63._hitsPending = p63._hitsPending - 1;
                                local hit = v80.hit;
                                local v82 = Events.makePayload(p62, p63, "OnHit", nil);
                                v82.HitInstance = hit.Instance;
                                v82.Other = hit.Instance;
                                v82.HitPosition = hit.Position;
                                v82.HitNormal = hit.Normal;
                                Events.fire(p62, p63, "OnHit", p63.EventChainCtx, v82);
                                v81 = i;
                            end;
                        end;
                    end;
                elseif not (p63._hitFired or (p63._trajBuilt < p63._chunkCount or (not p63._firstHitInfo or p63._firstImpactT > v68))) then
                    p63._hitFired = true;
                    local _firstHitInfo = p63._firstHitInfo;
                    local v83 = Events.makePayload(p62, p63, "OnHit", nil);
                    v83.HitInstance = _firstHitInfo.Instance;
                    v83.Other = _firstHitInfo.Instance;
                    v83.HitPosition = _firstHitInfo.Position;
                    v83.HitNormal = _firstHitInfo.Normal;
                    Events.fire(p62, p63, "OnHit", p63.EventChainCtx, v83);
                end;
            end;
        end;

        local math_max_ret2 = math.max(v68 / LifeTime, 0);
        local v84 = math.min(math_max_ret2, 1) * p63.TotalKeyFrames;
        local math_floor_ret = math.floor(v84);

        if math_floor_ret ~= p63.CurrentStep then
            p63.CurrentStep = math_floor_ret;
            writeVisuals(p63, math_floor_ret / p63.TotalKeyFrames);
        end;

        return v69;
    end;

    function u2._refreshRocksAnimate(p85, u86, p87) -- Line: 358
        -- upvalues: buildRig (copy), script_PDataBuilder (ref), writeVisuals (copy), startPhysics (copy)
        u86.Link = nil;
        u86._sinkOut = p87.SinkOut ~= false;
        u86._inheritFloor = p87.InheritFloor == true;
        u86._hitPerChunk = p87.HitPerChunk == true;
        u86._hitFired = false;
        u86.SkipColor = nil;
        local math_floor_ret = math.floor((p87.ChunkCount and (p87.ChunkCount.Max or 10) or 10) + 0.5);

        if math.clamp(math_floor_ret, 1, 32) ~= u86._rig.chunkCap and p87.RenderTemplate then
            local VisualPart = u86.VisualPart;
            VisualPart = VisualPart;
            local v88;

            if VisualPart then
                v88 = VisualPart.Parent;
            else
                v88 = VisualPart;
            end;

            local v89, v90 = buildRig(p87);
            v89:SetAttribute("_PartIcleEmit", true);
            u86.VisualPart = v89;
            u86._rig = v90;
            v89.Parent = v88 or p85:GetFolder();

            if VisualPart then
                pcall(function() -- Line: 375
                    -- upvalues: VisualPart (copy)
                    VisualPart:Destroy();
                end);
            end;
        end;

        local u91 = script_PDataBuilder.cloneOrigin(u86, u86._animateLink);
        local AnimateItem = u86.AnimateItem;

        if not u91 and (AnimateItem and AnimateItem.Parent) then
            u91 = AnimateItem.CFrame;
        end;

        if u91 then
            pcall(function() -- Line: 381
                -- upvalues: u86 (copy), u91 (ref)
                u86.VisualPart.WorldPivot = u91;
            end);
        end;

        script_PDataBuilder.rollChunks(u86, p87, u86._rig, u91 or CFrame.new());
        writeVisuals(u86, 0);
        startPhysics(p85, u86);
    end;
end;